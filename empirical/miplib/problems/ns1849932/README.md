# ns1849932 · Mixed binary optimization

How small can the objective of this mixed integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ns1849932.html) has 128,521 variables, including 128,164 binary and 357 continuous variables, and 128,880 constraints. It came from the NEOS Server through the MIPLIB 2010 submissions. Its original application is unknown.

As of 16 December 2026, MIPLIB lists the minimization problem as open. The published MIPLIB v38 primal bound is **597.0**. The [reference solution](https://miplib.zib.de/downloads/solutions/ns1849932/10/ns1849932.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt is dated 9 November 2026. The solution history gives 597 in both the reported and exact objective columns. A separate [submission](https://miplib.zib.de/downloads/solutions/ns1849932/9/ns1849932.sol.gz) by Ed Rothberg dated 10 November has objective 617.

In their September 2026 [LLM4MIP research notes](https://llm4mip.github.io/instances/details/ns1849932/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal bound of **624** and a global lower bound of **548**. They attribute the latter to excluding objectives at or below 547 and using objective integrality. That exclusion has not been independently verified here.

A feasible solution with objective $z < 597$ would improve the reference. One direction is to exploit the 358 set covering and 358 cardinality constraints. Investigate which groups of binary variables they couple, then search for coordinated changes across overlapping groups while reoptimizing the continuous variables.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ns1849932.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ns1849932/source.md) · [Historical solution 10](https://miplib.zib.de/downloads/solutions/ns1849932/10/ns1849932.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ns1849932` or `./run.sh --modal problems/ns1849932`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
