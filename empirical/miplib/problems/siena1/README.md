# siena1 · Crew scheduling

What is the minimum objective value of this crew scheduling problem? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_siena1.html) was submitted by Double-Click SAS and imported from MIPLIB 2010. It has 13,741 variables, including 11,775 binary and 1,966 continuous variables, and 2,220 constraints. MIPLIB classifies 310 constraints as set covering and 1,910 as mixed binary.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **10,338,684.9**. The solution history displays **10,338,685** for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/siena1/7/siena1.sol.gz), dated 9 November 2026. The rounded history entry does not establish the objective to decimal precision.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/siena1/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a feasible objective of **10,449,008.9**, checked at tolerance $10^{-9}$, and a numerical lower bound of approximately **10,219,502.195349596**. The lower bound remains independently unverified. Their custom decomposition attempts yielded no checked solution or bound.

One direction is to investigate how the mixed binary constraints restrict combinations of choices that satisfy the covering rows. Valid inequalities that capture these interactions could strengthen the linear relaxation and raise the lower bound. On the primal side, a feasible schedule with objective below $10{,}338{,}684.9$ would improve the published MIPLIB value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_siena1.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/siena1/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/siena1/7/siena1.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/siena1` or `./run.sh --modal problems/siena1`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
