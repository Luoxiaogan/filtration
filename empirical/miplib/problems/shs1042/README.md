# shs1042 · Truck scheduling and inventory management

How small can the total cost of scheduling trucks and managing inventory across multiple warehouses be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_shs1042.html) has 467,589 variables, including 864 binary and 464,295 general integer variables, and 133,377 constraints. The [original case study](https://optimization-online.org/wp-content/uploads/2005/01/1051.pdf) describes how truck capacity and loading decisions link the movement of pallets to inventory costs.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **11070.7015802402**. The submission history displays **11070.70** for [Edward Rothberg’s solution](https://miplib.zib.de/downloads/solutions/shs1042/3/shs1042.sol.gz) and records small integrality and constraint violations.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/shs1042/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a repaired primal of **11070.7016616034** after rounding 40 integer variables. The repair slightly increases the objective. They report a full-model lower bound of **10905.7397762548**. The [Smoothie Phase I report](https://optimization-online.org/wp-content/uploads/2025/10/Smoothie-PhaseI.pdf) gives a stronger lower bound of **11067.84**. Neither lower bound has been independently verified here.

LLM4MIP found no improvement when reoptimizing all 400 article flows with the truck plan fixed. It also found no gain of at least $10^{-5}$ when at most two of 1,728 binary or ternary truck decisions changed.

A promising next step is to search for coordinated changes to three or more truck decisions. A decomposition could select schedules in a master problem and use the resulting pallet flows to derive cuts that account for shared capacity.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_shs1042.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/shs1042/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/shs1042/3/shs1042.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/shs1042` or `./run.sh --modal problems/shs1042`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
