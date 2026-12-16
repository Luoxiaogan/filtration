# momentum3 · UMTS radio network planning

How small can the objective of this snapshot-based UMTS radio network planning model be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_momentum3.html) has 13,532 variables, including 6,598 binary variables, one other integer variable and 6,933 continuous variables, and 56,822 constraints. MIPLIB warns that the matrix coefficients span a very wide range, making the model prone to numerical instability.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **170594.3130859724**. The solution history displays **170594.3** for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/momentum3/7/momentum3.sol.gz) of 16 November 2026, obtained using Gurobi 14 with an LLM hyper-heuristic. The history leaves the exact objective column blank for this submission.

In their 4 October 2026 [LLM4MIP research notes](https://llm4mip.github.io/instances/details/momentum3/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **173202.18557350038** and a numerical lower bound of **107995.45322036758**. Their searches over stations, users and power levels left the baseline integer decisions unchanged. Scaling the original constraints and adding power, conflict and clique inequalities strengthened the reported lower bound. That bound has not been independently certified here.

One direction is to look for groups of user assignments that are individually compatible but jointly exceed a station’s available power. Deriving valid inequalities for such groups could strengthen the relaxation beyond pairwise conflicts. Given the coefficient range, an important step would be to establish their validity against the original, unscaled constraints.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_momentum3.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/momentum3/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/momentum3/7/momentum3.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/momentum3` or `./run.sh --modal problems/momentum3`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
