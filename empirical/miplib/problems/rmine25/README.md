# rmine25 · Open-pit mine scheduling

How low can the objective of this open-pit mining model go? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_rmine25.html) asks when to extract blocks from a cube of 15,625 blocks over 25 periods. Extraction must respect spatial precedence and two resource limits per period. The minimization model has 326,599 binary variables and 2,953,849 constraints. Each variable $x_{b,t}$ indicates whether block $b$ has been extracted by the end of period $t$.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **−15,543.100312**. Its solution history displays **−15,543.100** for the [9 November submission](https://miplib.zib.de/downloads/solutions/rmine25/8/rmine25.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/rmine25/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a separate primal value of $-15541.66927699999998289011$ after rounding a solution to binary values and checking every constraint. They report a Lagrangian lower bound of $-15667.918862520611901$ and describe a [flow and cut certificate](https://llm4mip.github.io/instances/details/rmine25/EVIDENCE.md). Their slightly stronger numerical COPT bound of $-15667.8428$ lacks a proof trace. Neither lower bound has been independently checked here.

One direction is to strengthen the lower bound by exploiting the two resource limits jointly. Relaxing all 50 capacity constraints leaves a minimum-weight closure problem. Can inequalities excluding combinations of blocks that would overload a period tighten this relaxation while preserving an efficient closure subproblem?

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_rmine25.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/rmine25/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/rmine25/8/rmine25.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/rmine25` or `./run.sh --modal problems/rmine25`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
