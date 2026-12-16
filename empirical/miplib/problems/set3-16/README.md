# set3-16 · Multi-item lot-sizing with backlogging

How low can the total cost of holding inventory and backlogging demand be? Production decisions for several items compete for limited capacity over time. Producing early incurs inventory costs, while postponing production can leave demand outstanding.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_set3-16.html) comes from the [MULTILSB collection](http://personal.strath.ac.uk/kerem.akartunali/research/multi-lsb/). The minimization model has 4,019 variables, including 1,424 binary and 2,595 continuous variables, and 3,747 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 lists a primal value of **134040.4097522878**. The submission history displays rounded objectives of 143789.3 in 2018 and 134040.4 for the [2019 solution](https://miplib.zib.de/downloads/solutions/set3-16/2/set3-16.sol.gz) by Robert Ashford and Alkis Vazacopoulos.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/set3-16/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **134040.40975228781** and no primal improvement. They report raising the numerical global lower bound from 77286.32183166768 to **101848.66004485569**, leaving a relative gap of about $24.02\%$. The solver reached its time limit. The published replay does not independently establish this lower bound.

One direction is to strengthen the inequalities that link production decisions across time windows. Can overlapping windows capture more of the competition for capacity near period boundaries? A useful first step would be to derive valid lower bounds for the overlapping subproblems and show how to combine them without counting inventory or backlog costs twice.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_set3-16.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/set3-16/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/set3-16/2/set3-16.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/set3-16` or `./run.sh --modal problems/set3-16`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
