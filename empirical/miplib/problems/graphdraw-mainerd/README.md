# graphdraw-mainerd · Graph drawing

How closely can connected entities be placed in a diagram without overlapping? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_graphdraw-mainerd.html) models the placement phase of the graph drawing problem studied by [Silva and Santos](https://doi.org/10.1016/j.endm.2017.03.027). Routing the connections is a separate phase.

The model places 31 rectangles on a $62 \times 62$ integer grid. It minimizes

$$126L + D,$$

where $L$ is the sum of Manhattan distances between the centers of rectangles joined by the 33 edges, and $D$ is the total Manhattan distance of the rectangle centers from the drawing center. The model has 2,050 variables, including 1,860 binary, 62 general integer and 128 continuous variables, and 20,661 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **38841.9999999991**. The submission history displays **38,842** for [Mars Davletshin’s July 2024 solution](https://miplib.zib.de/downloads/solutions/graphdraw-mainerd/6/graphdraw-mainerd.sol.gz).

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/graphdraw-mainerd/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a reconstructed primal value of **38,842** and a geometric lower bound of **31,882**. The lower bound has not been independently verified here.

LLM4MIP also reports that moving at most six rectangles cannot improve the reconstructed layout. The search allowing seven moves was inconclusive. One promising direction is to reposition larger connected groups around edges whose lengths most exceed their geometric minima, freeing nearby rectangles that obstruct shorter connections. The half-integer objective spacing makes $38{,}841.5$ the next target for a better layout.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_graphdraw-mainerd.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/graphdraw-mainerd/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/graphdraw-mainerd/6/graphdraw-mainerd.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/graphdraw-mainerd` or `./run.sh --modal problems/graphdraw-mainerd`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
