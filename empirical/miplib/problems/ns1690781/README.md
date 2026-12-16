# ns1690781 · Project scheduling structure

How small can the objective of this mixed-integer minimization problem be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ns1690781.html) has 5,736 variables, including 2,880 binary and 2,856 continuous variables, and 11,181 constraints. MIPLIB describes it as a NEOS Server submission of unknown application imported from the MIPLIB 2010 submissions.

As of 16 December 2026, MIPLIB lists the problem as open. Its version 38 primal value is **$-929.7106224059996$**. The solution history displays $-929.7106$ for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/ns1690781/6/ns1690781.sol.gz) of 10 November 2026, obtained using Gurobi 14 with an LLM hyper-heuristic.

In October 2026, [LLM4MIP](https://llm4mip.github.io/instances/details/ns1690781/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, identified a structure of 68 projects across 40 periods. The authors report a feasible objective of $-928.1888286539681$ and a numerical global lower bound of $-932.7213054566289$. The subsequent MIPLIB submission improves on that primal.

LLM4MIP partitions the possible project openings into 1,404 cases. The authors report excluding 1,402 using integer arithmetic and obtaining the stronger numerical bound from the remaining two. They separately report an independently replayed exact lower bound of $-935.3800281901563$.

One research direction is to revisit the two remaining cases with the November incumbent as the cutoff. Can exact arguments exclude every solution with a smaller objective in both cases? This would address the part of the numerical argument that still depends on solver results.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ns1690781.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ns1690781/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/ns1690781/6/ns1690781.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ns1690781` or `./run.sh --modal problems/ns1690781`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
