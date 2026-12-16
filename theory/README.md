# Theory

Each problem has a short mathematical description and a Lean proposition named `Conjecture`. All problems share the same Lean and mathlib versions, Docker image recipe and verification script.

- [Impartial selection with one nomination](problems/impartial-selection/) · [Lean statement](problems/impartial-selection/Statement.lean)

## Start a session

From `theory/`, choose one command. See the [setup instructions](../README.md) for dependencies and Modal costs.

```sh
./run.sh --local problems/impartial-selection
./run.sh --modal problems/impartial-selection --timeout 24h
```

The build checks the selected statement. The shell opens in `/app`, with `README.md`, `Statement.lean` and `verify.sh`. Save your proof under `/work`. Locally this maps to `theory/work/impartial-selection/`. On Modal it maps to the volume `filtration-impartial-selection`.

## Check a proof or disproof

Write a file called `/work/Proof.lean`. Start with `import Statement`, then declare a top-level theorem named `solution`. Use exactly one of these signatures and supply the proof after `by`.

```lean
import Statement

theorem solution : Conjecture := by
  -- Your proof here.
```

For a disproof, use `theorem solution : ¬ Conjecture := by` instead. In the sandbox, run

```sh
./verify.sh /work/Proof.lean
```

The script builds the statement, compiles your file in a fresh temporary directory and checks the theorem in a second Lean process. It prints compiler diagnostics and exits with a nonzero status on failure. It requires the declared type above and allows only `propext`, `Classical.choice` and `Quot.sound` in the theorem's axiom dependencies. A proof that relies on `sorry` fails this check.

This is a research check for your own files. Lean code can execute commands in your session. Independent review of the statement and a clean verification environment are necessary before accepting an external submission.

## Add a problem

Create `problems/<slug>/README.md` with the question, source and modeling choices. In `Statement.lean`, put supporting definitions in a problem-specific namespace, then define a top-level `def Conjecture : Prop`. Keep proof attempts out of the problem directory.
