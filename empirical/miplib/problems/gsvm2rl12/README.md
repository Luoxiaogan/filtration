# gsvm2rl12 · Support vector machine with ramp loss

How small can the regularized training objective of this support vector machine be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_gsvm2rl12.html) has 2,001 variables, including 500 binary variables, and 1,500 constraints.

The GSVM2-RL formulation comes from [Hess and Brooks (2015)](https://scholarscompass.vcu.edu/ssor_pubs/6/). It combines ramp loss, which caps the penalty for individual classification errors, with $\ell_1$ regularization, which penalizes the sum of the absolute classifier weights.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **21.90385635871968**. The solution history records **22.12012** in 2018 and **21.90386** for [Mars Davletshin’s 2023 submission](https://miplib.zib.de/downloads/solutions/gsvm2rl12/2/gsvm2rl12.sol.gz). The latter entry also displays **59.57025** in the “Exact” column. That discrepancy remains unresolved.

[LLM4MIP](https://llm4mip.github.io/instances/details/gsvm2rl12/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a repaired primal of **21.903856358719684055196879295780590021238** derived from Davletshin’s submission. The authors count the repair as establishing a feasible baseline, with no primal improvement.

LLM4MIP reports a numerical lower bound of **12.099305681214467** and a separate rational lower bound of **8.3333333330760002** that the authors report independently replaying. Neither result has been independently checked here.

One research direction is to identify groups of observations whose margin requirements cannot all be met within a given regularization budget. Valid inequalities expressing those conflicts could strengthen the relaxation and raise the lower bound.

**Source review pending.** The submission table has different values in the reported and exact columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_gsvm2rl12.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/gsvm2rl12/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/gsvm2rl12/2/gsvm2rl12.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/gsvm2rl12` or `./run.sh --modal problems/gsvm2rl12`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
