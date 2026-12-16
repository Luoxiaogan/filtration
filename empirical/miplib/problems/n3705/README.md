# n3705 · Fixed-charge transportation

What is the minimum cost of meeting demand when each shipping route incurs a fixed charge for its use in addition to a cost per unit shipped?

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_n3705.html) has 5,000 binary route decisions, 5,000 continuous shipment variables and 5,150 constraints, with 20,000 nonzero coefficients. MIPLIB traces the instance to MIPLIB 2010 and cites [Sun et al. (1998)](https://miplib.zib.de/instance_details_n3705.html#reference) on tabu search for fixed-charge transportation.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **1,168,495**. The [reference solution](https://miplib.zib.de/downloads/solutions/n3705/10/n3705.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt is dated 9 November 2026. A later submission by Caihua Chen on 6 December has a reported objective of 1,189,885, with no entry in the exact-value column.

In their October [LLM4MIP research notes](https://llm4mip.github.io/instances/details/n3705/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **1,208,356** and a lower bound of **1,129,725**. They derive the latter by rounding a Lagrangian bound of $1{,}129{,}724.250837$ upward using an integer-optimum argument. This bound has not been independently verified here.

One direction is to reoptimize groups of routes around several origins and destinations simultaneously, starting from the MIPLIB solution. Coordinated changes may eliminate fixed charges that no single route exchange can save. A feasible shipping plan costing less than $1{,}168{,}495$ would improve the published primal.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_n3705.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/n3705/source.md) · [Historical solution 10](https://miplib.zib.de/downloads/solutions/n3705/10/n3705.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/n3705` or `./run.sh --modal problems/n3705`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
