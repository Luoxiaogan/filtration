# neos-4264598-oueme · Mixed-integer minimization

How small can the objective of this mixed-integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-4264598-oueme.html) has 54,550 variables, including 13,370 binary and 41,180 continuous variables, and 54,714 constraints with 191,146 nonzero coefficients. MIPLIB identifies Jeff Linderoth as the submitter and provides no application description or bibliographic reference.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **5,756,860.80881009**. The solution history displays **5,756,861** for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/neos-4264598-oueme/4/neos-4264598-oueme.sol.gz) of 10 November 2026, described as using Gurobi 14 with an LLM hyper-heuristic. The history reports an integrality violation of $9.8 \times 10^{-6}$, so exact feasibility deserves attention.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-4264598-oueme/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **6,207,553.6** and a dual lower bound of **5,468,401.531838727**. Their [evidence page](https://llm4mip.github.io/instances/details/neos-4264598-oueme/EVIDENCE.md) links back to the research record. The reported lower bound has not been independently certified here.

One direction is to exploit the 14,334 precedence constraints and 12,530 variable-bound constraints. Can tighter bounds propagated along precedence chains strengthen the linear relaxation? A valid lower bound above the LLM4MIP figure would narrow the reported gap. On the primal side, an exactly feasible solution below the MIPLIB v38 value would improve the published reference.

**Source review pending.** The submission table has different values in the reported and exact columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-4264598-oueme.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-4264598-oueme/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/neos-4264598-oueme/4/neos-4264598-oueme.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-4264598-oueme` or `./run.sh --modal problems/neos-4264598-oueme`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
