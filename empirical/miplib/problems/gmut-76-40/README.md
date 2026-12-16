# gmut-76-40 · Timber harvest scheduling

How much net timber revenue can a forest generate while maintaining a steady harvest and meeting a target for the forest’s final age? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_gmut-76-40.html) models a hypothetical forest with 24,332 binary variables, six continuous variables and 2,586 constraints. The published minimization model uses negative revenue as its objective.

Each management unit may be harvested at most once. A harvest can cover an individual unit or a group of units whose combined area respects the clearcut limit. The schedule must also limit changes in harvest volume between consecutive periods and preserve a minimum area-weighted average forest age at the end of the planning horizon.

As of 16 December 2026, MIPLIB lists the instance as open. Its v38 primal value is **$-14169528.9091$**. The solution history displays $-14169529$ for both [Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/gmut-76-40/7/gmut-76-40.sol.gz) and [Caihua Chen](https://miplib.zib.de/downloads/solutions/gmut-76-40/6/gmut-76-40.sol.gz). The rounded display cannot distinguish their objectives.

[LLM4MIP](https://llm4mip.github.io/instances/details/gmut-76-40/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal value of $-14169477.7859$ after repairing [Mars Davletshin’s earlier solution](https://miplib.zib.de/downloads/solutions/gmut-76-40/3/gmut-76-40.sol.gz). The authors rounded 14 nearly integral decisions, reconstructed the six continuous variables and reported exact-decimal feasibility. Their numerical lower bound of $-14171086.31587$ comes from floating-point branch-and-bound. They provide no proof of optimality.

One direction is to identify groups of harvest choices that pairwise share a management unit but have no single unit in common. Clique inequalities limiting each such group to one choice could strengthen the relaxation and raise the lower bound.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_gmut-76-40.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/gmut-76-40/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/gmut-76-40/7/gmut-76-40.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/gmut-76-40` or `./run.sh --modal problems/gmut-76-40`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
