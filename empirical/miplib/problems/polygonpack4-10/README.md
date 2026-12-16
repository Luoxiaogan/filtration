# polygonpack4-10 · Polygon packing

How much of a rectangle can be covered by a subset of ten polygons? Each selected polygon must lie inside the rectangle without overlapping any other selected polygon. The polygons may be nonconvex, and each can be rotated by $0^\circ$, $90^\circ$, $180^\circ$ or $270^\circ$.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_polygonpack4-10.html), submitted by Antonio Frangioni, minimizes the negative of the total packed area. It has 20,537 variables, including 20,517 binary and 20 continuous variables, and 65,935 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 lists a primal objective of **$-53594508.70758325$**. The solution history displays **$-53594509$** for [Michael Winkler’s November 2023 submission](https://miplib.zib.de/downloads/solutions/polygonpack4-10/2/polygonpack4-10.sol.gz), rounded to an integer.

[LLM4MIP](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal objective of **$-53594508.707583256$** for Winkler’s solution. The difference in the last decimal places does not establish an improved packing. The authors also report a numerical lower bound of **$-76521127.37712$** from a relaxation based on geometric conflicts. No independent certificate is reported for that bound.

One direction is to strengthen the conflict relaxation. LLM4MIP examined incompatible groups of up to six polygons. Larger groups could reveal combinations that fit in every smaller subset but cannot fit together. Proving such incompatibilities would yield additional inequalities and could narrow the gap without finding a new packing.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_polygonpack4-10.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/polygonpack4-10/2/polygonpack4-10.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/polygonpack4-10` or `./run.sh --modal problems/polygonpack4-10`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
