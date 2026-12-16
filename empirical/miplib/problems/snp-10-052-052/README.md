# snp-10-052-052 · Supply network planning

What is the minimum cost of a feasible supply network plan? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_snp-10-052-052.html) has 549,021 variables, including 11,059 binary, 11,059 general integer and 526,903 continuous variables, and 320,836 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal bound is **6,059,084,186.985547**. The solution history displays **6,059,084,187** for [Itamar Zernitsky’s submission](https://miplib.zib.de/downloads/solutions/snp-10-052-052/9/snp-10-052-052.sol.gz) of 22 November 2026. Zernitsky reports using a graph-based optimization method with HiGHS to solve subproblems.

In their [26 September 2026 study](https://llm4mip.github.io/instances/details/snp-10-052-052/source.md), LLM4MIP researchers Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a feasible objective of **6,059,234,264.498658** (rounded). They report checking a rational solution against every original constraint and variable domain. Their numerical lower bound of **6,055,563,163.869654** comes from a parallel dual search. It remains uncertified.

The later MIPLIB primal leaves a gap of about $0.0581\%$ relative to the reported lower bound. Can the network structure also help strengthen that bound? One direction is to identify constraints linking otherwise separate blocks of variables and relax them with Lagrange multipliers. Solving the resulting integer subproblems could retain structure lost in a continuous relaxation. A rigorous lower bound would require valid bounds for every subproblem and an independently checkable aggregation.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_snp-10-052-052.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/snp-10-052-052/source.md) · [Historical solution 9](https://miplib.zib.de/downloads/solutions/snp-10-052-052/9/snp-10-052-052.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/snp-10-052-052` or `./run.sh --modal problems/snp-10-052-052`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
