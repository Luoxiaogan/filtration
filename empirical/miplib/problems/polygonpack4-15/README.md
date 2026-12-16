# polygonpack4-15 · Polygon packing

What is the largest total area that can be packed into a $350 \times 250$ rectangle using a subset of 15 possibly nonconvex polygons? Each selected polygon must lie inside the rectangle without overlapping another. Rotations of $0^\circ$, $90^\circ$, $180^\circ$ and $270^\circ$ are allowed.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_polygonpack4-15.html), submitted by Antonio Frangioni, has 44,237 variables, including 44,207 binary variables, and 144,478 constraints. The model minimizes an objective with negative coefficients for polygon selections and positive costs for placement coordinates.

As of 16 December 2026, MIPLIB lists the instance as open, with a v38 primal value of **−63,613,643.56171419**. The history entry for [submission 5](https://miplib.zib.de/downloads/solutions/polygonpack4-15/5/polygonpack4-15.sol.gz) displays **−63,613,644** under “Objective” and **−63,613,612** under “Exact”. It also records small integrality and constraint violations.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/polygonpack4-15/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye attribute the apparent gain in submission 5 to fractional orientation variables. They report a repaired packing with objective approximately **−63,613,612.4112532** and zero violations in their decimal audit. This is worse than the published MIPLIB value. They report no new global lower bound or proof of optimality.

LLM4MIP screened all $2^{15}$ polygon subsets using objective coefficients alone. Of these, 11,510 remain possible improvements over the repaired packing. One direction is to derive geometric incompatibility constraints for triples of polygons across their allowed rotations, then use them to eliminate further subsets before optimizing placement coordinates.

**Source review pending.** See the study for the exact repaired value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_polygonpack4-15.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/polygonpack4-15/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/polygonpack4-15/5/polygonpack4-15.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/polygonpack4-15` or `./run.sh --modal problems/polygonpack4-15`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
