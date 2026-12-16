# core4284-1064 · Italian railway set covering

What is the minimum cost of a collection of sets that covers every requirement in this Italian railway model? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_core4284-1064.html) has 21,714 variables, including 21,705 binary and nine continuous variables, and 4,287 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Version 38 lists a primal objective of **1,061**. The [corresponding solution](https://miplib.zib.de/downloads/solutions/core4284-1064/5/core4284-1064.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt was submitted on 9 November 2026. The submission history shows a progression from 1,067 in 2018 to 1,062 in 2023 and 1,061 in 2026.

In their September 2026 [LLM4MIP research notes](https://llm4mip.github.io/instances/details/core4284-1064/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report checking the earlier MIPLIB solution of **1,062** and obtaining a lower bound of **1,055**. Their reduction fixes 20 columns of total cost 26, leaving 3,384 rows and 15,272 columns. They report a rational LP dual value of $1054.054387455$ including the fixed cost, which rounds up to 1,055 by objective integrality. The [supporting evidence](https://llm4mip.github.io/instances/details/core4284-1064/EVIDENCE.md) has not been independently checked here.

Can a cover of cost at most $1060$ be found? One direction is to use the published 1,061 solution to identify groups of selected columns that cover overlapping requirements, then search for cheaper replacements while preserving coverage outside each group. Ruling out all covers of cost at most $1060$ would establish optimality.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_core4284-1064.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/core4284-1064/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/core4284-1064/5/core4284-1064.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/core4284-1064` or `./run.sh --modal problems/core4284-1064`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
