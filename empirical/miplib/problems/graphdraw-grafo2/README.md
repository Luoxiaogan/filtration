# graphdraw-grafo2 · Graph drawing

How close together can connected entities be placed in an entity–relationship diagram? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_graphdraw-grafo2.html) models the first phase of drawing the diagram. It minimizes the total distance between connected entities. Routing the connections to avoid excessive bends and crowding is a separate, subsequent problem.

The model has 9,258 variables, including 8,844 binary, 134 general integer and 280 continuous variables, and 203,455 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **67,378.5**, attained by the [solution submitted by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/graphdraw-grafo2/11/graphdraw-grafo2.sol.gz) on 9 November. A December submission by Caihua Chen displays the same objective in the solution history, with the exact-value field left blank.

The [LLM4MIP study](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reports an earlier primal value of **68,590.5** and a numerical lower bound of **53,513.5**. The latter has not been independently verified here.

One direction is to strengthen the lower bound using the study’s decomposition into edge-disjoint stars. Each star captures the placement cost of a central entity and its neighbors. Two stars can share an entity even when they share no edges. Requiring their local placements to agree on shared entities could yield stronger inequalities for the full model. A feasible placement with objective $z < 67{,}378.5$ would also improve the published primal value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_graphdraw-grafo2.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 11](https://miplib.zib.de/downloads/solutions/graphdraw-grafo2/11/graphdraw-grafo2.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/graphdraw-grafo2` or `./run.sh --modal problems/graphdraw-grafo2`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
