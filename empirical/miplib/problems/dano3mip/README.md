# dano3mip · Telecommunications network design

How small can the load on the busiest link be? Choose a directed network on 24 nodes, with exactly two incoming and two outgoing links at each node, and route the prescribed traffic between node pairs. The objective is to **minimize the maximum total flow on any link**. The [original research](https://www.columbia.edu/~dano/theses/oktez.pdf#page=41) describes this multicommodity flow problem and develops inequalities for its formulation.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_dano3mip.html), submitted by Daniel Bienstock, has 13,873 variables, including 552 binary link decisions and 13,321 continuous variables, and 3,202 constraints.

As of 16 December 2026, MIPLIB lists the instance as open. Its v38 primal value is **655.0326086956521**. The solution history displays **655.0326** for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/dano3mip/8/dano3mip.sol.gz) of 16 November 2026.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/dano3mip/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a feasible objective of **664.02083333333337** and a solver lower bound of **578.2171855753**. Neither bound has been independently checked here. Their experimental bound of approximately 590.661 came from a restricted neighborhood search and does not establish a global lower bound.

One direction is to exploit the 48 degree equations. Alternating between selected and unselected links along cycles in the bipartite representation preserves every degree when the selections are reversed. Reoptimizing traffic flows after such exchanges could reveal a network with lower peak congestion.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_dano3mip.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/dano3mip/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/dano3mip/8/dano3mip.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/dano3mip` or `./run.sh --modal problems/dano3mip`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
