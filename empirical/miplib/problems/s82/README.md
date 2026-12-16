# s82 · Wine scheduling

How small can the weighted objective be when scheduling 82 wine production jobs on four processing machines? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_s82.html) has 1,690,631 variables, including 1,690,577 binary variables and 54 continuous variables, and 87,878 constraints.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal objective of **$-33.79954881685328$**. The solution history displays $-33.79955$ for both the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/s82/6/s82.sol.gz) and the [submission by Ed Rothberg](https://miplib.zib.de/downloads/solutions/s82/5/s82.sol.gz). The displayed precision does not distinguish their objectives.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/s82/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal of $-33.7970576238223$ from a published MIPLIB solution. They establish a structural result for the 42 high-level acceptance variables:

$$
\max \sum_j A8_j = 36.
$$

Five variables are individually fixed to zero. Two further constraints force a sixth to zero, and the solution studied attains 36. The full objective also depends on volume, routing and timing. LLM4MIP reports no numerical dual bound for that objective.

The authors found no improvement when reoptimizing line 4 with the other three paths fixed. A useful next step is to reoptimize pairs of production lines jointly, allowing jobs to move between them. This could reveal improvements that require coordinated changes to routing and timing.

This instance has over a million variables. Plan for high RAM usage before loading the model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_s82.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/s82/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/s82/6/s82.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/s82` or `./run.sh --modal problems/s82`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
