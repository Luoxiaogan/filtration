# sorrell7 · Single asymmetric error correction

How many 11-bit words can a binary code contain if it must correct any single error that changes a 1 to a 0? Can a code with 199 words be constructed?

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_sorrell7.html) comes from [Neil Sloane’s independent-set challenges](https://oeis.org/A265032/a265032.html). It has 2,048 binary variables, one per word, and 78,848 constraints. Two words conflict if they differ in one position, or if they differ in two positions and contain equally many ones. The model minimizes $-\sum_w x_w$, where $x_w$ indicates whether word $w$ belongs to the code.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **−198.0**. The submission history records **−198** for [Mars Davletshin’s solution](https://miplib.zib.de/downloads/solutions/sorrell7/8/sorrell7.sol.gz) of 25 October 2023.

[LLM4MIP](https://llm4mip.github.io/instances/details/sorrell7/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports the same primal value of **−198** and a dual bound of **−210**. The latter comes from the upper bound of 210 codewords attributed to [Butenko and colleagues](https://doi.org/10.1007/978-0-387-98096-6_12). Neither bound was independently checked here.

LLM4MIP also reports that any improvement must remove at least 13 words from Davletshin’s code and add at least 14. This local result leaves global optimality open.

One promising direction is to search for coordinated exchanges involving at least 13 removals. Grouping equivalent choices under coordinate permutations and complementation could reduce the number of distinct subproblems needed to find a 199-word code.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_sorrell7.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/sorrell7/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/sorrell7/8/sorrell7.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/sorrell7` or `./run.sh --modal problems/sorrell7`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
