# ns1679495 · Uncapacitated commodity flow

How low can the objective of this mixed-integer minimization problem go? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ns1679495.html) has 341,780 variables, including 10,580 binary and 331,200 continuous variables, and 14,928 constraints. It originated as a NEOS Server submission to MIPLIB 2010. Its underlying application is unknown.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal objective is **2,642,035.189963045**. The submission history displays **2,642,035** for both [Caihua Chen’s December 2026 submission](https://miplib.zib.de/downloads/solutions/ns1679495/5/ns1679495.sol.gz) and Michael Winkler’s December 2022 submission. Those rounded entries alone cannot establish the difference between the two solutions.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/ns1679495/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal objective of **2,642,035.19871373** and a numerical lower bound of **2,626,815.66620823**. The authors separately report an exact certificate for the weaker lower bound **2,612,880.60890689**. Neither bound has been independently checked here.

LLM4MIP exploited the uncapacitated commodity flows to reduce the routing problem to shortest paths on 487 arcs. The authors also report exact station pricing and 4,163 conditional exclusions that preserve an optimum.

One research direction is to use exact station pricing to identify which dual constraints fail when the stronger numerical bound is reconstructed in rational arithmetic. Repairing those violations could raise the exact lower bound and narrow the remaining gap to the MIPLIB primal.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ns1679495.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ns1679495/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/ns1679495/5/ns1679495.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ns1679495` or `./run.sh --modal problems/ns1679495`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
