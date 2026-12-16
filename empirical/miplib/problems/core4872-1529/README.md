# core4872-1529 · Italian railway set covering

What is the minimum cost of covering all requirements in this Italian railway model? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_core4872-1529.html) has 24,656 variables, including 24,645 binary and 11 continuous variables, and 4,875 constraints with 218,762 nonzero coefficients.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **1,526.0**, attained by the [solution](https://miplib.zib.de/downloads/solutions/core4872-1529/6/core4872-1529.sol.gz) of Barry Zhang, Tianyi Peng and Elle Najt dated 9 November 2026. The solution history also reports 1,528 from Ed Rothberg and 1,529 from Caihua Chen. The latter submission is more recent, but its exact objective column is empty.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/core4872-1529/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye retain Edward Rothberg’s earlier [solution of cost 1,530](https://miplib.zib.de/downloads/solutions/core4872-1529/3/core4872-1529.sol.gz) and report a lower bound of **932**. Their analysis identifies 4,872 covering rows and binary columns costing one or two. They select 692 rows with pairwise disjoint sets of eligible columns, then sum the cheapest cost for each row. The reported bound has not been independently checked here.

One direction is to generalize this packing argument by assigning nonnegative weights $y_i$ to covering rows. Each column $j$ should satisfy $\sum_{i\in S_j}y_i\le c_j$, where $S_j$ contains the rows it covers and $c_j$ is its cost. Allowing overlapping rows to share a column’s cost could yield a stronger lower bound. A feasible solution below 1,526 would improve the published primal.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_core4872-1529.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/core4872-1529/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/core4872-1529/6/core4872-1529.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/core4872-1529` or `./run.sh --modal problems/core4872-1529`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
