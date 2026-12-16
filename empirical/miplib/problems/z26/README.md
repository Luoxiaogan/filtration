# z26 · Frequency spectrum auction

How many mutually compatible choices can be made in this set packing problem from the U.S. frequency spectrum auction? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_z26.html), developed in collaboration with Ion Media Networks, has 17,937 binary variables and 850,513 constraints.

Each constraint permits at most one of its variables to be selected. The objective is to minimize $-\sum_i x_i$. Equivalently, connect two variables whenever they occur together in a constraint and find a maximum independent set in the resulting graph.

As of 16 December 2026, MIPLIB lists `z26` as open. Its v38 primal value is **−1204.0**. The [solution](https://miplib.zib.de/downloads/solutions/z26/12/z26.sol.gz) submitted by Barry Zhang, Tianyi Peng and Elle Najt on 9 November has objective −1204 in both the reported and exact history columns. Later submissions list −1203 and −1201, with no exact values displayed.

The September [LLM4MIP research notes](https://llm4mip.github.io/instances/details/z26/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye use the earlier MIPLIB primal of **−1198** and report a dual lower bound of **−1646**. Their argument removes 366 dominated vertices and partitions the remaining graph into 1,646 cliques. An independent set can use at most one vertex per clique. The [supporting evidence](https://llm4mip.github.io/instances/details/z26/EVIDENCE.md) has not been independently checked here.

Can an independent set of size 1,205 be found? One promising direction is to exploit the 37 connected components identified by LLM4MIP. Solving smaller components exactly would isolate how much improvement is needed in the largest component, which contains 13,951 vertices.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_z26.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/z26/source.md) · [Historical solution 12](https://miplib.zib.de/downloads/solutions/z26/12/z26.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/z26` or `./run.sh --modal problems/z26`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
