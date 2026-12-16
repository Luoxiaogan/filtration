# rmine15 · Open-pit mine scheduling

How low can the objective of this open-pit mine scheduling model go? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_rmine15.html) models a cubic deposit of 3,375 blocks over 15 periods. It has 42,438 binary variables, 358,395 constraints and 879,732 nonzero coefficients. The variables track whether each block has been extracted by a given period. Spatial and temporal precedence constraints govern extraction, with two resource limits per period.

As of 16 December 2026, MIPLIB lists the minimization problem as **open**. MIPLIB v38 lists a primal objective of $-5019.008559999999$ for the [solution by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/rmine15/5/rmine15.sol.gz), dated 9 November. The submission history displays $-5019.009$ after rounding. A later submission by Caihua Chen, dated 6 December, is listed at $-5018.826$.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/rmine15/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal objective of $-5018.823005000000004879$ after rescheduling 34 blocks across periods 7–9. They report a lower bound of $-5042.036233392018593$ using precedence-induced pair and clique inequalities. Their separate numerical COPT bound of $-5026.70481$ lacks a portable proof trace. Neither bound has been independently verified here.

One direction is to reoptimize overlapping four- or five-period windows around the v38 schedule. LLM4MIP reports that its own schedule resisted every consecutive three-period exchange with the outside schedule and final pit fixed. Wider windows could reveal improvements requiring coordinated changes across more periods.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_rmine15.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/rmine15/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/rmine15/5/rmine15.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/rmine15` or `./run.sh --modal problems/rmine15`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
