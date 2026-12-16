# pb-gfrd-pnc · Binary minimization

How low can the objective of this binary optimization problem go? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_pb-gfrd-pnc.html) comes from a collection of MiniZinc Challenge models from 2012–2016. It has 27,888 binary variables, 874 constraints and 60,737 nonzero constraint coefficients. MIPLIB classifies 548 of the constraints as knapsack equations.

As of 16 December 2026, MIPLIB lists the problem as **open**, with a primal value of **8,696.0** in version 38. The [reference solution](https://miplib.zib.de/downloads/solutions/pb-gfrd-pnc/6/pb-gfrd-pnc.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt is dated 9 November 2026. The solution history gives 8,696 in both the reported and exact objective columns, improving on July’s 8,754.

[LLM4MIP](https://llm4mip.github.io/instances/details/pb-gfrd-pnc/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a feasible objective of **8,844** and a numerical lower bound of **8,566**. The authors report exact decimal checks of their feasible solution. The lower bound comes from a time-limited solver run without an exact proof trace.

Their reformulation exploits interchangeable variables. Each group of $k$ identical columns can be replaced by a single integer count $y \in \{0,\ldots,k\}$, preserving attainable objective values. This reduces the model to 17,944 variables.

One direction is to derive valid inequalities from the knapsack equations in this smaller formulation. Can they strengthen the relaxation enough to rule out every objective below 8,696? Alternatively, a feasible assignment below that value would improve the published primal.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_pb-gfrd-pnc.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/pb-gfrd-pnc/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/pb-gfrd-pnc/6/pb-gfrd-pnc.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/pb-gfrd-pnc` or `./run.sh --modal problems/pb-gfrd-pnc`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
