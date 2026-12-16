# polygonpack3-15 · Polygon packing

How much of a rectangle can be covered by a subset of 15 polygons from set 3? Each selected polygon must lie entirely inside the rectangle, without overlapping any other selected polygon. The polygons may be nonconvex and may rotate by $0^\circ$, $90^\circ$, $180^\circ$ or $270^\circ$.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_polygonpack3-15.html) minimizes the negative of the total packed area. It has 44,237 variables, including 44,207 binary and 30 continuous variables, and 144,478 constraints.

As of 16 December 2026, MIPLIB lists the instance as open. Its version 38 primal objective is **$-55657804.17959306$**. The solution history displays $-55657804$ for both [Vitor Sessak’s September submission](https://miplib.zib.de/downloads/solutions/polygonpack3-15/7/polygonpack3-15.sol.gz) and [Ed Rothberg’s November submission](https://miplib.zib.de/downloads/solutions/polygonpack3-15/6/polygonpack3-15.sol.gz). The rounded entries alone cannot distinguish their objectives at full precision.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/polygonpack3-15/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal objective of $-55657792.80846341$ and a dual bound of $-58365098.476$ on 27 September 2026. They leave the question open. The reported lower bound has not been independently verified here.

One direction is to identify small subsets of polygons that cannot fit together under any allowed rotations. For each such subset $C$, a geometric proof of incompatibility would justify the inequality
$$
\sum_{i\in C} x_i \leq |C|-1,
$$
where $x_i$ indicates whether polygon $i$ is selected. These inequalities could strengthen the lower bound, particularly for subsets whose total area alone does not rule out a packing.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_polygonpack3-15.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/polygonpack3-15/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/polygonpack3-15/7/polygonpack3-15.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/polygonpack3-15` or `./run.sh --modal problems/polygonpack3-15`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
