# n370b · Fixed-charge transportation

What is the minimum cost of meeting all transportation demands? Shipping along a route incurs a fixed charge for opening it as well as a cost proportional to the quantity shipped. The challenge is to choose which routes to open and how much to ship on each while respecting supply and demand constraints.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_n370b.html), submitted by J. Aronson, has 10,000 variables, including 5,000 binary route decisions and 5,000 continuous shipment quantities, and 5,150 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **1,180,058**. The [reference solution](https://miplib.zib.de/downloads/solutions/n370b/9/n370b.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt is dated 9 November 2026. The solution history gives the same value in its exact objective column.

In their 4 October [LLM4MIP research notes](https://llm4mip.github.io/instances/details/n370b/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **1,212,433** and a lower bound of **1,166,799**. They improved their solution by changing shipment quantities and route decisions together. Their lower bound uses quantity-dependent cost splitting and two independent dynamic programs over routes incident to individual nodes. The reported bound has not been independently verified here.

One direction is to strengthen the lower bound by coupling small groups of supply and demand nodes. Requiring their local solutions to agree on shared routes could rule out incompatible shipment patterns while retaining much of the decomposition. A feasible solution with cost $z < 1{,}180{,}058$ would also improve the MIPLIB reference.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_n370b.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/n370b/source.md) · [Historical solution 9](https://miplib.zib.de/downloads/solutions/n370b/9/n370b.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/n370b` or `./run.sh --modal problems/n370b`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
