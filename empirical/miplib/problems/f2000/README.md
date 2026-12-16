# f2000 · Minimum prime implicant

How few of 2,000 Boolean variables must be assigned to make at least one literal true in every one of 8,500 clauses? The objective is to minimize the number of assigned variables while keeping the assignment consistent. Equivalently, the problem asks for a minimum-size prime implicant.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_f2000.html) reformulates a SAT problem from the 2010 SAT conference pseudo-Boolean competition. Its 4,000 binary variables represent the two possible literals of each Boolean variable. The 10,500 constraints require coverage of every clause and prevent selection of opposite literals.

As of 16 December 2026, MIPLIB lists the instance as open, with a v38 primal value of **1,810**. The submission history reports successive objectives of 1,846, 1,835, 1,811 and 1,810. Edward Rothberg submitted the [reference solution](https://miplib.zib.de/downloads/solutions/f2000/4/f2000.sol.gz) on 25 November 2020.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/f2000/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **1,810**, leaving 190 variables unassigned. They also report a rounded root lower bound of **1,332**. That bound has not been independently verified. Their subsequent search left optimality open.

One direction is to encode the additional cardinality constraint $\sum_{\ell} x_\ell \leq 1809$, where $x_\ell$ indicates selection of literal $\ell$. A satisfying assignment would improve the published primal. A checkable proof of unsatisfiability would establish that 1,810 is optimal.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_f2000.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/f2000/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/f2000/4/f2000.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/f2000` or `./run.sh --modal problems/f2000`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
