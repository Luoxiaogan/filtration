# neos-4285819-pedja · Mixed-integer minimization

How small can the objective of this mixed-integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-4285819-pedja.html) has 721,438 variables, comprising 686,647 binary and 34,791 continuous variables, and 1,518,618 constraints. Its structure includes set partitioning, precedence and variable-bound constraints. MIPLIB gives no application description.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **66.39348827658775**. The solution history displays **66.39349** for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/neos-4285819-pedja/6/neos-4285819-pedja.sol.gz), dated 9 November 2026.

The October [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-4285819-pedja/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report an unchanged primal value of **88.49933630640803** and a numerical global lower bound of **62.376611386884534**. The researchers used exact interval propagation for both values of the controlling binary variables to tighten 617,068 big-$M$ constraints. They audited the resulting model and obtained the lower bound from a full-model COPT search. The numerical bound remains independently uncertified.

Can the binary decisions be exploited jointly to strengthen the relaxation further? One direction is to identify groups of big-$M$ constraints whose controlling variables belong to the same set partitioning constraint. Exactly one variable in each such group must equal one. Deriving inequalities valid across all those alternatives could improve the global lower bound. A feasible solution below the MIPLIB value would improve the primal side.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-4285819-pedja.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-4285819-pedja/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/neos-4285819-pedja/6/neos-4285819-pedja.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-4285819-pedja` or `./run.sh --modal problems/neos-4285819-pedja`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
