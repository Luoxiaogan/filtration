#!/usr/bin/env python3
"""Report feasibility independently of progress on a MIPLIB minimization problem."""
import hashlib
import json
import sys
import tomllib
from fractions import Fraction
from pathlib import Path

from mps_check import check, SolutionFormatError

ROOT = Path(__file__).resolve().parent


def evaluate(candidate):
    config = tomllib.loads((ROOT / "problem.toml").read_text())
    model = ROOT / "model.mps.gz"
    with model.open("rb") as stream:
        digest = hashlib.file_digest(stream, "sha256").hexdigest()
    if digest != (ROOT / "model.sha256").read_text().strip():
        raise ValueError("The instance differs from the model downloaded at build time")
    result = check(str(model), candidate)
    result["feasibility"] = "PASS" if result["feasible"] else "FAIL"
    result["tolerances"] = dict(integrality=1e-6, bounds=1e-6, relative_row=1e-6)
    result["instance"] = config["name"]
    result["sha256"] = digest
    result["reference"] = config.get("published", {}).get("objective")
    if result["feasible"] and result["reference"] is not None and config["published"]["compare"]:
        base = Fraction(result["reference"])
        value = Fraction(result["objective_exact"])
        delta = base - value
        result["improvement"] = str(delta)
        if base:
            result["improvement_percent"] = float(100 * delta / abs(base))
    return result


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("Usage: verify answer.sol")
    try:
        report = evaluate(sys.argv[1])
    except (OSError, EOFError, ValueError, ArithmeticError, SolutionFormatError) as exc:
        print(json.dumps({"error": str(exc)}))
        sys.exit(2)
    print(json.dumps(report, indent=2, allow_nan=False))
    sys.exit(0 if report["feasible"] else 1)
