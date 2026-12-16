# supportcase41 · Mixed-binary optimization

How small can the objective of this mixed-integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_supportcase41.html) originated on the IBM developerWorks forum. Its application is unknown. The model has 4,725 variables, including 2,000 binary and 2,725 continuous variables, and 28,923 constraints.

As of 16 December 2026, MIPLIB lists the minimization problem as **open**. Its v38 primal value is **32.00076832127569**. The submission history shows rounded objectives of 32.03377 in October 2018 and 32.00077 for [Dongdong Wan’s submission](https://miplib.zib.de/downloads/solutions/supportcase41/2/supportcase41.sol.gz) in July 2024.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/supportcase41/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a strictly feasible primal objective of 32.000768324847208 after repairing the published MIPLIB solution. The authors report no primal improvement.

LLM4MIP reports a numerical lower bound of **31.811145469906361** and a separate rational lower bound of **31.796298676360003** that the authors independently replayed. Neither result has been independently checked here. The numerical bound leaves a reported gap of about $0.59\%$.

## Research direction

Can the model’s 2,122 precedence constraints and 2,880 variable-bound constraints help establish a lower bound of $32$? One approach is to impose an objective cutoff below $32$, propagate the resulting variable bounds through these constraints, and derive valid inequalities from incompatible binary assignments. A proof that every feasible solution has objective at least $32$ would substantially narrow the remaining gap.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_supportcase41.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/supportcase41/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/supportcase41/2/supportcase41.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/supportcase41` or `./run.sh --modal problems/supportcase41`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
