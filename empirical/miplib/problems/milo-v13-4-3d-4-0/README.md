# milo-v13-4-3d-4-0 · Cantilever design

How light can a three-dimensional cantilever be while satisfying its structural constraints? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_milo-v13-4-3d-4-0.html) has 688 variables, including 160 binary variables, and 1,328 constraints. Each of 80 structural members has two possible cross-sectional areas, $2$ and $100$. The objective minimizes total weight.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **358152.2621937089**. The submission history displays **358152.3** for the [solution](https://miplib.zib.de/downloads/solutions/milo-v13-4-3d-4-0/2/milo-v13-4-3d-4-0.sol.gz) submitted by Robert Ashford and Alkis Vazacopoulos on 18 December 2019, down from **363893.0** in 2018.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/milo-v13-4-3d-4-0/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **358152.26219370891** for the same design and a numerical lower bound of **221230.41433552347**. The lower bound lacks an independently checked exact proof. The authors attribute a slightly smaller solver objective to numerical tolerances because all 80 member choices remained unchanged.

LLM4MIP reports ruling out improvements that change at most seven members. Searches allowing eight or sixteen changes reached their time limits.

One direction is to exploit the three member-length classes. The counts of thick members in each class determine the objective. Enumerating lighter count triples and deriving structural inequalities that exclude whole groups of triples could narrow the search beyond the explored neighborhood.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_milo-v13-4-3d-4-0.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/milo-v13-4-3d-4-0/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/milo-v13-4-3d-4-0/2/milo-v13-4-3d-4-0.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/milo-v13-4-3d-4-0` or `./run.sh --modal problems/milo-v13-4-3d-4-0`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
