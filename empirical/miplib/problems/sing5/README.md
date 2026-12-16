# sing5 · Block-structured mixed-integer optimization

How small can the objective of `sing5` be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_sing5.html) comes from the MIPLIB 2010 submissions. This minimization problem has 154,463 variables, including 146,210 binary and 8,253 continuous variables, and 92,183 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **18,778,435.6074791**. The submission history displays the rounded objective 18,778,436 for all three entries, including [Caihua Chen’s submission](https://miplib.zib.de/downloads/solutions/sing5/3/sing5.sol.gz) of 6 December 2026.

In their September [LLM4MIP research notes](https://llm4mip.github.io/instances/details/sing5/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **18,778,435.60767737** from evaluating an earlier public solution. They report a numerical lower bound of **18,462,676.77864** and cite a stronger historical COPT bound of **18,605,207.3** available only from an archived PDF. Neither lower bound has an independent proof certificate in the study.

The [MIPLIB decomposition](https://miplib.zib.de/WebData/decomps_orig/sing5.dec) divides the model into 68 blocks coupled by 336 master constraints. LLM4MIP found no improvement when reoptimizing individual blocks or six selected groups while fixing the remaining variables outside each neighborhood. Global optimality remains open.

One direction is to select new groups of blocks by the linking variables they share. Reoptimizing several tightly coupled blocks together could expose coordinated binary changes that the earlier neighborhoods excluded. A feasible solution with objective $z < 18{,}778{,}435.6074791$ would improve the published v38 value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_sing5.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/sing5/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/sing5/3/sing5.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/sing5` or `./run.sh --modal problems/sing5`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
