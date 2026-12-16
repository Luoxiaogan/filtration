# liu · Circuit layout

How small can the objective of this VLSI floorplanning model be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_liu.html) has 1,156 variables, including 1,089 binary variables, and 2,178 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. The [reference solution](https://miplib.zib.de/downloads/solutions/liu/10/liu.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt has objective **1,076**. [LLM4MIP](https://llm4mip.github.io/instances/details/liu/source.md) reports a lower bound of **1,074**. This sandbox has not independently certified that bound.

A feasible layout below 1,076 would improve the reference. A valid stronger lower bound would narrow the search even if it falls short of proving optimality.

## Explore

From this directory, choose one [launch mode](../../../README.md). Both provide the original model at `/app/liu.mps.gz` and the reference vector at `/app/1076.sol`. The build downloads these from MIPLIB and checks the hashes in [problem.toml](problem.toml).

```sh
./run.sh --local
# or
./run.sh --modal --cpu 4 --memory 16GiB --timeout 2h
```

Inside the shell, inspect the reference and check it.

```sh
head /app/1076.sol
verify /app/1076.sol
```

Write your solution to `/work/answer.sol`, one variable name and numeric value per line. Omitted variables are zero. An optional `=obj=` header is checked against the recomputed objective. Run `verify /work/answer.sol` for feedback.

## Check a local file independently

Run this on the host from this directory. The build requires network access. The check runs in a fresh, read-only container without networking.

```sh
./run.sh --local --check work/answer.sol
```

The JSON report names unknown variables, bound violations and violated rows. It uses rational arithmetic, with absolute tolerances of 10⁻⁶ for integrality and bounds and a row tolerance of 10⁻⁶ × max(1, |RHS|). A feasible solution passes regardless of its cost. Positive improvement means the cost dropped from 1,076. Check `strictly_feasible` before interpreting small gains. A tolerance-only gain needs further review.

Exit codes are 0 for feasible, 1 for infeasible and 2 for an input error. This checker handles primal solutions only. It cannot certify a lower bound or optimality.

Thanks to [LLM4MIP](https://llm4mip.github.io/) authors Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye for publishing their results and research notes.
