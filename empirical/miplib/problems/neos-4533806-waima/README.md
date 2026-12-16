# neos-4533806-waima · Network and covering constraints

Can the objective be reduced below $4{,}870$, or is that value optimal? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-4533806-waima.html) is a minimization problem with 93,304 binary variables, 14 continuous variables and 52,983 constraints. MIPLIB groups it under `neos-pseudoapplication-31` and gives no application description.

As of 16 December 2026, MIPLIB lists the problem as open. Its version 38 primal bound is **4,870**. The [reference solution](https://miplib.zib.de/downloads/solutions/neos-4533806-waima/1/neos-4533806-waima.sol.gz), found during MIPLIB 2017 problem selection, dates from 16 October 2018. Both the reported and exact objective columns in the solution history give 4,870.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-4533806-waima/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal bound of **4,870** and a numerical lower bound of **3,956**. The latter comes from floating-point optimization and has no accompanying exact certificate.

LLM4MIP reduced the model to 44,904 integer variables and 7,621 constraints by eliminating reconstructible variables and aggregating equivalent columns. Pairwise interactions among the 12 variable groups form four disjoint three-group paths. Another 21 covering constraints link the groups globally. Reoptimizing each path and every pair of paths while fixing the rest yielded no improvement.

One direction is to relax the 21 global covering constraints with Lagrange multipliers. This would separate the four paths while allowing all of them to change simultaneously. Rigorous lower bounds for the individual path problems could then be combined into a global lower bound.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-4533806-waima.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-4533806-waima/source.md) · [Historical solution 1](https://miplib.zib.de/downloads/solutions/neos-4533806-waima/1/neos-4533806-waima.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-4533806-waima` or `./run.sh --modal problems/neos-4533806-waima`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
