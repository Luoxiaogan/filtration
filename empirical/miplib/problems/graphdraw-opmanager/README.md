# graphdraw-opmanager · Graph drawing

How small can the placement cost of an entity–relationship diagram be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_graphdraw-opmanager.html) models the first phase of drawing the diagram. It places entities to keep connected pairs close together. Routing the connections is a separate phase.

The model has 4,812 variables, including 4,512 binary, 96 general integer and 204 continuous variables, and 75,395 constraints. Its geometry consists of 48 nonoverlapping rectangles on an $82 \times 82$ grid with 54 relationships. The objective is to minimize

$$
166D+C,
$$

where $D$ is the sum of Manhattan distances over the relationships and $C$ measures deviation from the center of the grid.

As of 16 December 2026, MIPLIB lists the instance as open, with a v38 primal value of **98,309.5**. Its submission history displays **98,309.50** for the [layout by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/graphdraw-opmanager/11/graphdraw-opmanager.sol.gz) and two subsequent submissions.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/graphdraw-opmanager/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report an earlier primal value of **99,445.5** and a geometric lower bound of **58,950**. The latter has not been independently verified here. Their search found no improvement from moving at most four rectangles in the earlier layout while fixing all others. That conclusion applies only to that layout and neighborhood.

One direction is to reoptimize connected groups of five or more rectangles around the MIPLIB layout. Prioritizing groups with long internal edges could reveal coordinated moves that reduce $D$ enough to offset an increase in $C$.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_graphdraw-opmanager.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/graphdraw-opmanager/source.md) · [Historical solution 11](https://miplib.zib.de/downloads/solutions/graphdraw-opmanager/11/graphdraw-opmanager.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/graphdraw-opmanager` or `./run.sh --modal problems/graphdraw-opmanager`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
