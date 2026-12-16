# mining · Mining optimization

How low can the objective of this mining model go while respecting precedence and resource constraints? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_mining.html) has 348,921 variables, including 348,920 binary variables, and 661,133 constraints. MIPLIB gives no further details about the mining application.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is $-833595653.7633708$. The solution history displays $-833595654$ for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/mining/7/mining.sol.gz), dated 9 November 2026.

In their September [LLM4MIP research notes](https://llm4mip.github.io/instances/details/mining/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of $-833589149.2736538586882046$ from evaluating an earlier MIPLIB solution and a dual lower bound of $-835361895.5863052144840282387439$. These figures have not been independently verified here.

## Research direction

MIPLIB credits Mark Zuckerberg with observing that the ones in each group of 20 binary variables form a contiguous suffix. Each group therefore has just 21 possible states, including the all-zero state. LLM4MIP reports that the resulting precedence relations form 967 disjoint directed paths. Relaxing 40 capacity constraints with Lagrange multipliers lets the authors optimize each path separately by dynamic programming.

One direction is to retain selected capacity constraints when optimizing groups of paths that compete for the same resource in the same period. This could strengthen the lower bound by excluding combinations that exceed capacity. For this minimization problem, a stronger lower bound is less negative. A feasible solution below the MIPLIB v38 value would improve the primal result.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_mining.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/mining/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/mining/7/mining.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/mining` or `./run.sh --modal problems/mining`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
