# neos-4292145-piako · Mixed-integer minimization

How small can the objective of this mixed-integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-4292145-piako.html), submitted by Jeff Linderoth, has 32,950 variables, including 13,370 binary and 19,580 continuous variables, and 75,834 constraints. Its structure includes 36,050 variable-bound constraints and 2,360 invariant knapsack constraints.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 lists a primal value of **19229.99836942454**. The solution history displays **19230.0** for the [January 2025 submission](https://miplib.zib.de/downloads/solutions/neos-4292145-piako/9/neos-4292145-piako.sol.gz) by Alex Fender, Alice Boucher, Akif Coerduek, Piotr Sielski, Burcin Bozkaya and Preethi Maulik. It reports integrality and constraint violations of $2.0\times10^{-6}$ and $9.8\times10^{-6}$, respectively.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-4292145-piako/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **27660** and a dual bound of **27570.100000000024**. They also classify the instance as open.

The reported lower bound exceeds the MIPLIB primal value. Both cannot be valid bounds for the same minimization problem under exact feasibility. The published figures alone do not resolve the discrepancy.

One useful direction is to investigate whether the January submission admits a feasible repair near its reported objective. Fixing its binary variables to their nearest integers and studying the remaining continuous problem could reveal which constraints obstruct feasibility. A feasible repair below the reported LLM4MIP dual would directly challenge that bound.

**Source review pending.** The reported bound is above the MIPLIB value. Resolve the discrepancy before interpreting any gap. The submission table has different values in the reported and exact columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-4292145-piako.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-4292145-piako/source.md) · [Historical solution 9](https://miplib.zib.de/downloads/solutions/neos-4292145-piako/9/neos-4292145-piako.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-4292145-piako` or `./run.sh --modal problems/neos-4292145-piako`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
