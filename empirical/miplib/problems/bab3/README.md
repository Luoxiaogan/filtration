# bab3 · Vehicle routing with profits and crew scheduling

How small can the objective be when vehicle routes and crew schedules are chosen jointly? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_bab3.html) formulates the problem as two coupled multicommodity flows. The minimization model has 393,800 binary variables, 23,069 constraints and 3,301,838 nonzero coefficients.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **$-656214.9542$**. The solution history displays $-656215.0$ for the [submission](https://miplib.zib.de/downloads/solutions/bab3/2/bab3.sol.gz) by Robert Ashford and Alkis Vazacopoulos dated 18 December 2019. That entry is rounded, and its exact-objective field is blank.

[LLM4MIP](https://llm4mip.github.io/instances/details/bab3/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports the same primal value and no new dual bound.

The authors identified 224 blocks of 271 alternatives each. With all variables outside these blocks fixed at their incumbent values, the blocks formed 28 components of eight blocks each. After filtering and eliminating dominated alternatives, the authors tested 752,334 combinations across the components. They found just one feasible combination per component and no improvement. This establishes optimality only within the restricted neighborhood they examined.

A useful next step is to identify variables outside the blocks that link multiple components. Allowing selected linking variables to change while jointly reoptimizing the affected components could reveal improvements that the restricted search excluded. A feasible objective below $-656214.9542$ would improve the published primal value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_bab3.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/bab3/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/bab3/2/bab3.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/bab3` or `./run.sh --modal problems/bab3`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
