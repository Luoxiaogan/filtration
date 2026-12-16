# ivu06 · Public transit duty scheduling

What is the minimum cost of a set of duties that covers every required piece of work exactly once? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ivu06.html) comes from a column generation algorithm for public transportation. It has 787,239 binary variables and 1,177 set-partitioning constraints. Each variable selects a candidate duty.

As of 16 December 2026, MIPLIB v38 lists the problem as open with a primal value of **136.8149979**. The solution history displays **136.8150** for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/ivu06/5/ivu06.sol.gz) dated 9 November 2026. The instance description also reports a solve in June 2014, without giving an optimal objective or explaining the current open status.

In their September 2026 [LLM4MIP research notes](https://llm4mip.github.io/instances/details/ivu06/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **142.864331576** and a dual lower bound of **135.900242315**. They describe checking rational row multipliers against every column using integer arithmetic. That [audit](https://llm4mip.github.io/instances/details/ivu06/EVIDENCE.md) has not been independently reproduced here.

One direction is to search for exchanges involving four or more duties in the November solution. The earlier study found no improvement by replacing single duties, pairs or selected triples in its incumbent. A candidate duty that overlaps four selected duties could guide a larger exchange. Can the work covered by those four duties be repartitioned at lower total cost?

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ivu06.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ivu06/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/ivu06/5/ivu06.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ivu06` or `./run.sh --modal problems/ivu06`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
