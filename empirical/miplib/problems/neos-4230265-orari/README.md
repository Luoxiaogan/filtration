# neos-4230265-orari · Mixed-integer optimization

How small can the objective of this mixed-integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-4230265-orari.html), submitted by Jeff Linderoth, has 32,980 variables and 76,374 constraints. Of the variables, 13,380 are binary, 10 are general integers and 19,590 are continuous. MIPLIB gives no description of the underlying application.

As of 16 December 2026, MIPLIB lists the instance as open. Its version 38 primal value is **53670.01293882429**. The solution history displays **53670.01** for the [submission by Yuji Shinano and Stefan Vigerske](https://miplib.zib.de/downloads/solutions/neos-4230265-orari/4/neos-4230265-orari.sol.gz) dated 4 March 2026. It also reports an integrality violation of $8.7\times10^{-6}$ and a constraint violation of $7\times10^{-7}$. These matter when assessing small improvements.

The [LLM4MIP research record](https://llm4mip.github.io/instances/details/neos-4230265-orari/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reports a primal value of **72572** and a dual lower bound of **31528.00000001231**. The MIPLIB primal is lower. The [published evidence page](https://llm4mip.github.io/instances/details/neos-4230265-orari/EVIDENCE.md) provides no independent verification of the dual bound.

One direction is to investigate whether the 36,490 variable-bound constraints and 14,344 precedence constraints imply tighter bounds on the continuous variables once selected binary decisions are fixed. Such implications could strengthen the linear relaxation and help establish a stronger lower bound for the minimum.

**Source review pending.** The submission table has different values in the reported and exact columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-4230265-orari.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-4230265-orari/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/neos-4230265-orari/4/neos-4230265-orari.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-4230265-orari` or `./run.sh --modal problems/neos-4230265-orari`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
