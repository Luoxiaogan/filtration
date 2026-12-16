# sing11 · Mixed-binary optimization

How small can the objective of `sing11` be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_sing11.html) is a minimization problem with 175,352 variables (165,337 binary and 10,015 continuous), 105,858 constraints and 479,075 nonzero coefficients. Daniel Espinoza submitted the model, which MIPLIB imported from its 2010 submissions.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **19,108,302.20044156**. The solution history displays the rounded value 19,108,302 for the [9 November 2026 submission](https://miplib.zib.de/downloads/solutions/sing11/4/sing11.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt.

In their earlier [LLM4MIP research notes](https://llm4mip.github.io/instances/details/sing11/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **19,108,639.4603941927675439822**. They retained the binary decisions of the 2025 submission and reoptimized the continuous variables to repair a constraint violation. Root-node cutting planes yielded a reported numerical lower bound of **18,853,382.0323116**. This bound has no independently checked rational certificate.

A separate proposal of 19,108,242.665048763 remains unverified.

The [original decomposition](https://miplib.zib.de/WebData/decomps_orig/sing11.dec) has 74 blocks linked by 336 master constraints. LLM4MIP found no improvement when freeing each block individually or six selected groups while fixing all remaining variables. Those results apply only to the earlier solution and the neighborhoods examined.

One promising direction is to identify blocks that compete for slack in the same master constraints and reoptimize them jointly around the November solution. Coordinated changes could admit improvements that no single block can achieve alone.

**Source review pending.** Small numerical improvements require a tolerance review.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_sing11.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/sing11/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/sing11/4/sing11.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/sing11` or `./run.sh --modal problems/sing11`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
