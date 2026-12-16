# neos-3754224-navua · Mixed-integer minimization

How small can the objective of this mixed-integer linear program be under exact feasibility? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-3754224-navua.html) has 150,228 variables, including 3,574 binary and 146,654 continuous variables, and 232,387 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **52,769.6101074**. The solution history displays **52,769.61** for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/neos-3754224-navua/5/neos-3754224-navua.sol.gz) of 16 November 2026, with a reported constraint violation of $9\times10^{-7}$. MIPLIB notes that the instance was initially thought infeasible and that its solution checker accepted a solution within tolerances.

[LLM4MIP](https://llm4mip.github.io/instances/details/neos-3754224-navua/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a strictly feasible rational solution with objective approximately **166,345.7471874**. This improved the authors’ repaired starting solution. Their comparison used the earlier MIPLIB v36 value of 157,909.0677610051.

LLM4MIP reports a numerical lower bound of **56,490.87734419854** and separately describes a rational lower bound of **55,684.414902145356** in its [published evidence](https://llm4mip.github.io/instances/details/neos-3754224-navua/EVIDENCE.md). Both exceed the v38 primal value. Neither has been independently verified here.

A useful first question is whether Rothberg’s binary assignment admits an exactly feasible continuous completion. Fixing those binaries and minimizing over the remaining variables in rational arithmetic could reveal how much the objective must change to eliminate the reported residual, or establish that this assignment has no exact completion.

**Source review pending.** The reported bound is above the MIPLIB value. Resolve the discrepancy before interpreting any gap.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-3754224-navua.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-3754224-navua/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/neos-3754224-navua/5/neos-3754224-navua.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-3754224-navua` or `./run.sh --modal problems/neos-3754224-navua`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
