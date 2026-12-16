# polygonpack4-7 · Irregular polygon packing

How much total area can be packed into a $350 \times 250$ rectangle using a subset of seven polygons? Each selected polygon must lie inside the rectangle without overlapping another. Rotations by $0^\circ$, $90^\circ$, $180^\circ$ and $270^\circ$ are allowed.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_polygonpack4-7.html), submitted by Antonio Frangioni, has 10,788 variables, including 10,774 binaries and 14 continuous coordinates, and 34,529 constraints. The model minimizes an objective with negative contributions for selected polygons and nonnegative coordinate costs.

As of 16 December 2026, MIPLIB lists the problem as open. Its version 38 primal is **$-51837758.96241999$**. The solution history displays $-51837759$ for the [cuOpt submission](https://miplib.zib.de/downloads/solutions/polygonpack4-7/4/polygonpack4-7.sol.gz) and $-51837708$ in its “Exact” column.

[LLM4MIP](https://llm4mip.github.io/instances/details/polygonpack4-7/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, attributes much of the apparent gain to three binary orientation variables set to $10^{-6}$. The authors report a zero-tolerance repair of [Robert Ashford and Alkis Vazacopoulos’s solution](https://miplib.zib.de/downloads/solutions/polygonpack4-7/2/polygonpack4-7.sol.gz) with objective **$-51837707.95034043267785954996$**. This is worse than the published MIPLIB primal. They report no new global lower bound.

The authors’ objective analysis leaves only 19 of the 128 polygon subsets capable of improving the repaired solution. All 19 remain unresolved. One promising approach is to enumerate orientations for these subsets, then select a permissible relative placement region for each polygon pair. Each resulting placement problem has just 14 continuous variables. Rational infeasibility certificates could eliminate incompatible combinations and progressively narrow the search.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_polygonpack4-7.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/polygonpack4-7/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/polygonpack4-7/4/polygonpack4-7.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/polygonpack4-7` or `./run.sh --modal problems/polygonpack4-7`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
