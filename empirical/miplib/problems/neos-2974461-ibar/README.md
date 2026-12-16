# neos-2974461-ibar · Integer optimization with precedence constraints

How small can the objective of this integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-2974461-ibar.html), submitted by Jeff Linderoth, has 214,730 variables, including 200,352 binary and 14,378 general integer variables, and 214,107 constraints. MIPLIB classifies 195,112 constraints as precedence constraints. The model also contains set partitioning, set packing and integer knapsack constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal objective is **468,906,174.771**. The [solution](https://miplib.zib.de/downloads/solutions/neos-2974461-ibar/1/neos-2974461-ibar.sol.gz) found during MIPLIB 2017 problem selection appears in the history dated 16 October 2018 with the rounded objective **468,906,175**.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-2974461-ibar/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report an unchanged primal objective of **468,906,174.771** and a numerical lower bound of **443,920,829.19063455**. The lower bound comes from COPT on the full model. The authors exclude bounds from restricted primal searches. The reported lower bound has not been independently certified.

One direction is to investigate how the precedence constraints interact with the 3,364 set partitioning constraints. For each binary choice in a partition, propagate its implications through the precedence constraints and look for incompatible choices in other partitions. If two choices $x_i$ and $x_j$ cannot coexist, the inequality $x_i+x_j\leq 1$ may strengthen the linear relaxation. Establishing these incompatibilities for the full model could help raise the lower bound.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-2974461-ibar.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-2974461-ibar/source.md) · [Historical solution 1](https://miplib.zib.de/downloads/solutions/neos-2974461-ibar/1/neos-2974461-ibar.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-2974461-ibar` or `./run.sh --modal problems/neos-2974461-ibar`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
