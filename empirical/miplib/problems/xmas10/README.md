# xmas10 · Longest induced grid path

How many vertices can an induced path visit in this FHNW puzzle? An induced path cannot have two nonconsecutive vertices that are neighbors in the grid. The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_xmas10.html) combines degree and flow constraints to enforce a single path between the prescribed endpoints. The original model has 8,100 variables, including 900 binary and 7,200 continuous variables, and 9,080 constraints.

The model minimizes $z=-L$, where $L$ is the number of vertices on the path. Every feasible path has odd $L$, so the next improvement over a 497-vertex path requires at least 499 vertices.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **−497.0**. The submission history records −495 in 2018 and [Mars Davletshin’s solution](https://miplib.zib.de/downloads/solutions/xmas10/2/xmas10.sol.gz) of −497 in November 2023.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/xmas10/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report the same primal value of **−497** and a lower bound of **−507**. The authors describe an exact argument using forests in overlapping grid strips, separate from their numerical solver bound of −511. Their [supporting evidence](https://llm4mip.github.io/instances/details/xmas10/EVIDENCE.md) has not been independently checked here.

One direction is to strengthen the strip relaxation. Each strip may contain disconnected path segments. Tracking which boundary connections can coexist across adjacent strips could exclude forests that cannot extend to a single induced path and tighten the upper bound on $L$.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_xmas10.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/xmas10/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/xmas10/2/xmas10.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/xmas10` or `./run.sh --modal problems/xmas10`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
