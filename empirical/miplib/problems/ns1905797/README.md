# ns1905797 · Vehicle routing

Can four routes serve all 60 ordinary visits at a total cost below $13.59658$, or is that value optimal? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ns1905797.html), imported from MIPLIB 2010, is a minimization problem with 18,192 variables (17,676 binary, 4 general integer and 512 continuous) and 51,884 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **13.59658**. The [reference solution](https://miplib.zib.de/downloads/solutions/ns1905797/7/ns1905797.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt and a submission by Ed Rothberg both have this value in the exact objective column. Caihua Chen’s later submission displays the same objective, with the exact column left blank.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/ns1905797/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye describe how they recovered the routing structure from the anonymized model. They constructed four routes separately and improved the combined solution with COPT. They report a primal value of **13.98258**, checked using exact rational arithmetic, and a numerical lower bound of **12.38858**. The lower bound remains unverified.

One direction is to exploit the four interchangeable route blocks. Only 60 constraints link them, assigning each ordinary visit to exactly one route. A set-partitioning formulation could select four feasible routes while enforcing time windows and workload limits within each route. Exact column generation could then test whether this formulation yields a stronger lower bound.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ns1905797.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ns1905797/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/ns1905797/7/ns1905797.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ns1905797` or `./run.sh --modal problems/ns1905797`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
