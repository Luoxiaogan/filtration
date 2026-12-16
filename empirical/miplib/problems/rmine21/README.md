# rmine21 · Open-pit mine scheduling

How small can the objective be when scheduling the extraction of 9,261 mine blocks over 21 periods? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_rmine21.html) models an open pit in a cube. Its 162,547 binary variables indicate whether a block has been extracted by the end of a given period. The 1,441,651 constraints enforce extraction order, consistency across periods and two resource limits per period.

As of 16 December 2026, MIPLIB lists this minimization problem as open. Its version 38 primal value is **$-10618.819696$**. The solution history displays $-10618.820$ for [Erkang Zhu’s submission](https://miplib.zib.de/downloads/solutions/rmine21/8/rmine21.sol.gz) of 1 November 2026.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/rmine21/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a separate primal value of $-10618.7507269999999491342$ after rounding a public solution to binary values and checking every constraint. They report a Lagrangian lower bound of $-10679.232567260660741$ using a matching flow and cut. They also quote a stronger numerical lower bound of $-10674.8943$ from COPT, without a proof trace. These results have not been independently checked here.

Relaxing just 42 resource constraints leaves a minimum-weight closure problem. One research direction is to identify groups of blocks whose combined extraction would exceed a period’s capacity. Can inequalities excluding those combinations strengthen the lower bound while preserving the efficient closure subproblem when the new inequalities are relaxed?

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_rmine21.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/rmine21/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/rmine21/8/rmine21.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/rmine21` or `./run.sh --modal problems/rmine21`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
