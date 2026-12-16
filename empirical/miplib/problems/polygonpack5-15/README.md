# polygonpack5-15 · Polygon packing

Which subset of 15 possibly nonconvex polygons has the largest total area that fits inside a $400 \times 200$ rectangle without overlap? Each polygon can be rotated by $0^\circ$, $90^\circ$, $180^\circ$ or $270^\circ$.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_polygonpack5-15.html) has 48,163 variables, including 48,133 binary variables, and 163,429 constraints. The model minimizes an objective with negative coefficients for selecting oriented polygons and positive costs for their placement coordinates.

As of 16 December 2026, MIPLIB lists the instance as open. Its v38 primal value is **$-57934982.59153126$**. The solution history reports $-57934983$ for Ed Rothberg’s November submission. The December [submission by Caihua Chen](https://miplib.zib.de/downloads/solutions/polygonpack5-15/10/polygonpack5-15.sol.gz) has the same rounded value.

In September, [LLM4MIP](https://llm4mip.github.io/instances/details/polygonpack5-15/source.md) researchers Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reported a repaired solution with objective $-55494687.647606651289\ldots$ and zero violations in an 80-digit decimal evaluation. It improved on the only one of seven earlier submissions that passed their zero-tolerance test. It fell slightly short of the September MIPLIB primal and is worse than the v38 value. The authors reported no new global lower bound.

One promising direction is to revisit their screening of all $2^{15}$ subsets. Summing the cheapest orientation coefficient for each selected polygon left 1,141 subsets potentially competitive with their repaired solution. Repeat the screen against the v38 value, then use pairwise geometric incompatibilities to rule out combinations of rotations within the surviving subsets.

**Source review pending.** See the study for the exact repaired value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_polygonpack5-15.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/polygonpack5-15/source.md) · [Historical solution 10](https://miplib.zib.de/downloads/solutions/polygonpack5-15/10/polygonpack5-15.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/polygonpack5-15` or `./run.sh --modal problems/polygonpack5-15`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
