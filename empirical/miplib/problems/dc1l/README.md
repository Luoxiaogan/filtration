# dc1l · Crew scheduling

What is the minimum cost of a feasible crew schedule for `dc1l`? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_dc1l.html), imported from MIPLIB 2010, has 37,297 variables, of which 35,638 are binary and 1,659 continuous. Its 1,653 constraints contain 448,754 nonzero coefficients.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **1,757,816.6901**. The submission history displays the rounded value **1,757,817** for [solution 8](https://miplib.zib.de/downloads/solutions/dc1l/8/dc1l.sol.gz), submitted by Barry Zhang, Tianyi Peng and Elle Najt on 9 November 2026.

The [LLM4MIP comparison](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reports a primal value of **1,758,647.6800999984**, reproducing [Mars Davletshin’s earlier solution](https://miplib.zib.de/downloads/solutions/dc1l/7/dc1l.sol.gz). The authors note that this numerical solution was not uniformly revalidated. They report a numerical lower bound of **1,748,926.03079** from a Lagrangian relaxation with objective rounding. Their comparison also lists a historical COPT lower bound of **1,751,049.95**. Neither numerical bound has an independent certificate in the published comparison.

A feasible schedule with cost $z < 1{,}757{,}816.6901$ would improve the MIPLIB reference. One direction is to revisit LLM4MIP’s aggregation of duplicate columns and projection of slack variables. Can the resulting smaller covering model yield a stronger lower bound whose validity can be established for the original formulation?

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_dc1l.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/dc1l/8/dc1l.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/dc1l` or `./run.sh --modal problems/dc1l`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
