# supportcase22 · Binary optimization

How small can the objective of this binary linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_supportcase22.html) has 7,129 binary variables and 260,602 constraints. Michael Winkler contributed the model, which was collected from the Gurobi forum. Its original application is unknown. MIPLIB identifies set covering, bin packing and knapsack constraints among its structural features.

As of 16 December 2026, MIPLIB lists the minimization problem as open, with a best known primal value of **110.0** in version 38. The solution history records successive objectives of 117, 111 and 110. [Dongdong Wan’s submission](https://miplib.zib.de/downloads/solutions/supportcase22/3/supportcase22.sol.gz), dated 1 July 2024, has objective 110 in both the displayed and exact columns.

[LLM4MIP](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, retains Wan’s primal value of **110** and reports a numerical lower bound of **6.4**. Its comparison separately records an independently derived lower bound of 6.0. Neither bound has been independently verified here.

The researchers generated violated constraints from the original model and exploited the fact that objective values lie on the lattice $\frac{1}{5}\mathbb{Z}$. One direction is to extend their analysis of which combinations of objective-bearing variables can occur in a feasible solution. Ruling out every combination with objective below 6.4 by exact reasoning would substantiate the reported numerical bound. A feasible solution with objective at most $109.8$ would improve the MIPLIB reference.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_supportcase22.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/supportcase22/3/supportcase22.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/supportcase22` or `./run.sh --modal problems/supportcase22`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
