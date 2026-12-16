# n3700 · Fixed-charge transportation

How cheaply can goods be shipped when using a route incurs a fixed charge in addition to the cost of transporting goods along it?

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_n3700.html), contributed by J. Aronson and imported from MIPLIB 2010, has 10,000 variables, split evenly between binary and continuous variables, and 5,150 constraints. The objective is to minimize total cost while satisfying transportation requirements.

As of 16 December 2026, MIPLIB lists the problem as **open**. Its v38 primal value is **1,177,075.0**. The [reference solution](https://miplib.zib.de/downloads/solutions/n3700/8/n3700.sol.gz) submitted by Barry Zhang, Tianyi Peng and Elle Najt on 9 November 2026 has both reported and exact objective columns of 1,177,075. The solution history previously listed 1,218,975 in April 2022.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/n3700/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **1,247,295** that passed their tolerance check and a numerical lower bound of **1,063,103.147061621** from COPT. A separate candidate at 1,244,035.98328589 failed their independent check. The reported lower bound remains unverified here.

One promising direction is to identify the route activation constraints $x_{ij}\leq U_{ij}y_{ij}$ and reconstruct the transportation network. Starting from the MIPLIB solution, search for groups of routes whose closure saves more in fixed charges than it costs to reroute their shipments. A feasible solution below 1,177,075 would improve the published primal value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_n3700.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/n3700/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/n3700/8/n3700.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/n3700` or `./run.sh --modal problems/n3700`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
