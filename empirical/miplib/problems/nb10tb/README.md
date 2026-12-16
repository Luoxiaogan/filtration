# nb10tb · Forestry industry

How small can the objective of this forestry industry model be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_nb10tb.html), submitted by Serge Bisaillon and imported from MIPLIB 2010, has 73,340 variables, including 16,880 binary and 56,460 continuous variables, and 150,495 constraints.

As of 16 December 2026, MIPLIB lists the minimization problem as open. Its version 38 primal value is **13,796,452,423.08137**. The solution history displays **13,796,452,423** for [Michael Winkler’s submission](https://miplib.zib.de/downloads/solutions/nb10tb/3/nb10tb.sol.gz) of 24 August 2022 and gives **13,796,453,600** in the separate “Exact” column.

[LLM4MIP](https://llm4mip.github.io/instances/details/nb10tb/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal value of **13,796,451,833.325733** in its research notes. Its archived primal record gives **13,796,451,833.34**. Both values are below the MIPLIB listing. The reported dual bound is **13,794,494,287.470173**. The [evidence page](https://llm4mip.github.io/instances/details/nb10tb/EVIDENCE.md) links back to the research notes. These proposed improvements and the lower bound have not been independently verified here.

One direction is to strengthen the relaxation using the model’s 69,278 set-packing constraints. Look for groups of binary variables whose members are pairwise incompatible across different rows. For each such group $C$, the inequality $\sum_{i\in C}x_i\leq 1$ is valid. Finding groups that violate this inequality at a fractional solution could raise the lower bound and help narrow the remaining gap.

**Source review pending.** LLM4MIP reports a lower numerical objective than the MIPLIB reference. The two require a common check.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_nb10tb.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/nb10tb/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/nb10tb/3/nb10tb.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/nb10tb` or `./run.sh --modal problems/nb10tb`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
