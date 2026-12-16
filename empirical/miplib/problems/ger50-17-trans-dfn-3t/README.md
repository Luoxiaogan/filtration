# ger50-17-trans-dfn-3t · Multilayer network design

What is the minimum cost of a network that can carry the required traffic across its layers? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ger50-17-trans-dfn-3t.html) combines a link-flow formulation in one layer with a path-flow formulation in the other. It has 22,414 variables, including 18,062 general integers and 4,352 continuous variables, and 499 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **3,968.4334**. The submission history displays **3,968.433** for the [solution by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/ger50-17-trans-dfn-3t/4/ger50-17-trans-dfn-3t.sol.gz), dated 9 November 2026, and **3,969.433** for [Edward Rothberg’s earlier solution](https://miplib.zib.de/downloads/solutions/ger50-17-trans-dfn-3t/3/ger50-17-trans-dfn-3t.sol.gz).

The [LLM4MIP study](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reports a primal value of **3,969.433399999999** and a numerical lower bound of **3,934.3152**. The researchers strengthened the formulation with rounded inequalities combining traffic balances and capacities, then rounded the solver bound using an objective lattice with spacing $1/5000$. They report no independent certificate for the lower bound.

One research direction is to look for network cuts where several traffic demands compete for the same physical capacity. Can inequalities that account for both layers simultaneously strengthen the lower bound? A feasible design costing less than $3968.4334$ would improve the published primal value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ger50-17-trans-dfn-3t.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/ger50-17-trans-dfn-3t/4/ger50-17-trans-dfn-3t.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ger50-17-trans-dfn-3t` or `./run.sh --modal problems/ger50-17-trans-dfn-3t`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
