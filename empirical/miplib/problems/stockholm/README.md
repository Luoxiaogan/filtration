# stockholm · Toll booth placement

How few toll booths can induce drivers to use the Stockholm road network efficiently? The aim is to choose toll locations and prices so that drivers following their own least-cost routes produce a system-optimal traffic flow. The objective is to minimize the number of tolled links.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_stockholm.html), submitted by Paul Rubin, has 20,644 variables, including 962 binary and 19,682 continuous variables, and 57,346 constraints. [Bai and Rubin (2009)](https://pubsonline.informs.org/doi/10.1287/opre.1090.0694) describe the minimum tollbooth problem and a solution method using combinatorial Benders cuts.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **120.0**. Its submission history displays **120** for both the [solution by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/stockholm/6/stockholm.sol.gz) and the [solution by Ed Rothberg](https://miplib.zib.de/downloads/solutions/stockholm/5/stockholm.sol.gz).

The [LLM4MIP comparison](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reports a primal value of **122**, credited to [Mars Davletshin](https://miplib.zib.de/downloads/solutions/stockholm/3/stockholm.sol.gz), and a numerical lower bound of **106**. That lower bound has not been independently verified here.

Can a placement with at most $119$ tolled links support the required flow? One direction is to identify small sets of links that cannot all remain untolled. Combining these restrictions across origin–destination pairs could strengthen the lower bound while reducing the number of placements that require a full toll-pricing feasibility check.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_stockholm.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/stockholm/6/stockholm.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/stockholm` or `./run.sh --modal problems/stockholm`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
