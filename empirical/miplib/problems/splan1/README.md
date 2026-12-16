# splan1 · University course timetabling

How small can the objective of this university course timetabling model be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_splan1.html), submitted by C. Helmberg and A. Lau, originated in MIPLIB 2010. It has 1,317,382 variables, including 90,810 binary, 1,978 general integer and 1,224,594 continuous variables, and 572,800 constraints.

As of 16 December 2026, MIPLIB lists the minimization problem as open. The best published primal objective in MIPLIB v38 is **−194,873.5213**. The submission history displays **−194,873.5** for the [solution](https://miplib.zib.de/downloads/solutions/splan1/9/splan1.sol.gz) submitted by Barry Zhang, Tianyi Peng and Elle Najt on 9 November 2026.

In September 2026, [LLM4MIP](https://llm4mip.github.io/instances/details/splan1/source.md) reported a primal objective of **−194,385.9533424612** and a global lower bound of **−201,513.19679922966**. The November submission improved on that primal result. The reported lower bound has not been independently certified here.

A feasible timetable with objective below −194,873.5213 would improve the published record. A stronger valid lower bound would help establish how much improvement remains possible.

One direction is to revisit LLM4MIP’s Benders decomposition. Fixing the discrete decisions leaves a large continuous linear program. Investigate whether it separates into smaller independent subproblems whose individual Benders cuts strengthen the master relaxation. The [MIPLIB decomposition](https://miplib.zib.de/WebData/decomps_orig/splan1.dec) offers a starting point for identifying candidate blocks.

This instance has over a million variables. Plan for high RAM usage before loading the model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_splan1.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/splan1/source.md) · [Historical solution 9](https://miplib.zib.de/downloads/solutions/splan1/9/splan1.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/splan1` or `./run.sh --modal problems/splan1`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
