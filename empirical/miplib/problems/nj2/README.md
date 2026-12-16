# nj2 · Electoral district design

How small can the total weighted boundary between electoral districts be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_nj2.html) asks for a partition of 595 geographic units into 12 connected districts, each with a population between 696,025 and 769,290. The model breaks symmetry by requiring each district’s connectivity root to be its lowest-indexed unit. It has 85,224 variables, including 14,280 binary and 70,944 continuous variables, and 118,975 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal objective is **370.3666467487998**. The solution history displays **370.3666** for submissions by Ed Rothberg, Barry Zhang with Tianyi Peng and Elle Najt, and Caihua Chen. The displayed precision does not distinguish these submissions.

[LLM4MIP](https://llm4mip.github.io/instances/details/nj2/source.md) researchers Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye previously reported a feasible objective of **382.0606208032**. Their [evidence notes](https://llm4mip.github.io/instances/details/nj2/EVIDENCE.md) describe the result relative to MIPLIB v36. They report no new nontrivial global lower bound.

At that earlier solution, the researchers found no improvement by repartitioning any adjacent pair of districts. Their searches over connected groups of three and four districts also found no improvement, with one geographic unit fixed in each district.

One direction is to revisit those larger groups around the newer MIPLIB solutions while allowing the fixed units to change districts. This would admit partitions excluded by the earlier searches. A feasible objective below $370.3666467487998$ would improve the published primal value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_nj2.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/nj2/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/nj2/6/nj2.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/nj2` or `./run.sh --modal problems/nj2`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
