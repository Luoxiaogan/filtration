# nsr8k · Crew scheduling

How low can the objective of this crew scheduling model go? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_nsr8k.html), carried over from MIPLIB 2010, is a minimization problem with 38,356 variables (32,040 binary and 6,316 continuous), 6,284 constraints and 371,608 nonzero matrix entries.

As of 16 December 2026, MIPLIB lists the problem as open. Its version 38 primal bound is **17,828,246.0**, from a [solution](https://miplib.zib.de/downloads/solutions/nsr8k/8/nsr8k.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt dated 9 November 2026. The submission history lists 17,974,888 for Michael Winkler’s 2023 solution and 17,971,411 for Caihua Chen’s submission dated 6 December 2026.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/nsr8k/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of 17974887.99753601 and a dual lower bound of 17512125.696420353 on 27 September 2026. The primal rounds to the value displayed for Winkler’s submission. The notes leave the problem open, and the [evidence page](https://llm4mip.github.io/instances/details/nsr8k/EVIDENCE.md) provides no independent certificate for the lower bound.

One direction is to compare the November and December schedules and identify binary decisions on which they disagree. Can a better schedule be found by fixing their shared decisions, reoptimizing the remaining binaries and allowing all continuous variables to adjust? If that search stalls, progressively release shared decisions that occur in constraints with the differing binaries. A feasible objective below $17{,}828{,}246$ would improve the MIPLIB reference.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_nsr8k.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/nsr8k/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/nsr8k/8/nsr8k.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/nsr8k` or `./run.sh --modal problems/nsr8k`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
