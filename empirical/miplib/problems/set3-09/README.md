# set3-09 · Multilevel lot sizing with backlogging

What is the minimum cost of a production plan for 78 items over 16 periods? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_set3-09.html) comes from Akartunalı and Miller’s MULTILSB collection. Production must respect resource capacities and component requirements. Items can share family setups, and demand can be backlogged. The model has 4,019 variables, including 1,424 binary setup decisions, and 3,747 constraints.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **176497.15**. Its solution history displays **176497.2** for both Edward Rothberg’s June 2020 submission and Caihua Chen’s December 2026 submission. The rounded values alone cannot distinguish their costs.

The September [LLM4MIP research notes](https://llm4mip.github.io/instances/details/set3-09/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report an objective of $176497.15242401615$ for Rothberg’s solution, with small residuals in the balance equations. Their best reconstruction with zero decimal residuals changed two setup decisions and cost $176497.1524256825$ approximately. It did not improve the tolerance-feasible reference. The study reports a numerical lower bound of $100003.1907$ in one full-model run and supplies no global optimality certificate.

One direction is to extend [Akartunalı and Miller’s work on lower bounds](https://optimization-online.org/2007/05/1668/) by deriving inequalities that link shared family setups to cumulative component demand across several periods. Accounting explicitly for backlogs would allow these inequalities to cover plans that defer production.

**Source review pending.** See the study for the exact repaired value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_set3-09.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/set3-09/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/set3-09/4/set3-09.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/set3-09` or `./run.sh --modal problems/set3-09`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
