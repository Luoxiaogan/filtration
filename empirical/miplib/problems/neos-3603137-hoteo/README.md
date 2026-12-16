# neos-3603137-hoteo · Integer feasibility

Does there exist an integer assignment satisfying all 10,510 constraints? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-3603137-hoteo.html), submitted by Jeff Linderoth, has 4,003 variables, including 3,913 binary variables and 90 other integer variables. This is a feasibility problem. Any feasible assignment would answer the question, with no objective value to improve.

As of 16 December 2026, MIPLIB lists the instance as open. Version 38 gives no primal value, and the submission history contains no entries. Whether the constraints are mutually consistent remains unknown.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-3603137-hoteo/source.md) from Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye describe a reformulation using 54 small-domain integers and Boolean indicators for comparisons. An independent finite-domain SAT encoding covers all 10,510 original rows and uses 2,005 Boolean variables and 99,814 clauses. Both constraint programming and SAT returned `UNKNOWN`. The authors report neither a feasible assignment for the original model nor a numerical dual bound or complete proof of infeasibility.

One direction is to partition the search by the relative order of selected small-domain integers. For a pair $x_i,x_j$, the cases $x_i<x_j$, $x_i=x_j$ and $x_i>x_j$ exhaust the possibilities. Comparisons that determine many indicators could simplify several constraints at once. A feasible case would need an assignment reconstructed in the original variables. An infeasibility argument would need to cover every case and justify the reformulation.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-3603137-hoteo.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-3603137-hoteo/source.md)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-3603137-hoteo` or `./run.sh --modal problems/neos-3603137-hoteo`. The original instance is available in the sandbox at `/app/model.mps.gz`.
