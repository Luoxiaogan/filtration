#!/bin/bash
# The clean image reads only the candidate source from stdin.
set -euo pipefail
if [[ $# != 1 || ( "$1" != - && ! -f "$1" ) ]]; then
    echo "Usage: ./verify.sh /work/Proof.lean" >&2
    exit 2
fi
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
if [[ "$1" == - ]]; then
    cat > "$tmp/Proof.lean"
else
    cp -- "$1" "$tmp/Proof.lean"
fi
cd "$(dirname "$0")"

# Statement.olean is built into both images. The verifier filesystem is read-only.
echo "Compiling Proof.lean"
lake env lean -R "$tmp" -o "$tmp/Proof.olean" "$tmp/Proof.lean"

# Check the imported declaration in a fresh Lean process. Resolve the names
# directly so a local notation or an open namespace cannot redirect the check.
cat > "$tmp/Audit.lean" <<'LEAN'
import Lean
import Statement
import Proof

open Lean in
run_cmd do
  let some (.thmInfo thm) := (← getEnv).find? `solution
    | throwError "Expected a top-level theorem named solution"
  let goal := mkConst `Conjecture
  let neg := mkApp (mkConst `Not) goal
  unless thm.type == goal || thm.type == neg do
    throwError m!"Expected Conjecture or ¬ Conjecture, got {thm.type}"
  let axioms ← collectAxioms `solution
  let allowed := [`propext, `Classical.choice, `Quot.sound]
  let extra := axioms.filter fun ax => !allowed.contains ax
  unless extra.isEmpty do
    throwError m!"Unapproved axioms in solution: {extra.toList}"
  let result := if thm.type == goal then "Conjecture" else "¬ Conjecture"
  logInfo m!"PASS — solution proves {result}. Axioms: {axioms.toList}"
LEAN
echo "Checking the theorem type and its axioms"
LEAN_PATH="$tmp${LEAN_PATH:+:$LEAN_PATH}" lake env lean "$tmp/Audit.lean"
