# milo-v12-6-r1-75-1 · Cantilever design

How light can a two-dimensional cantilever be if each of its 385 structural members must take one of six cross-section sizes? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_milo-v12-6-r1-75-1.html) minimizes total weight subject to 12,243 constraints. It has 5,698 variables, of which 1,925 are binary and 3,773 continuous. The available sizes are $2, 10, 25, 100, 200, 500$.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **1,153,756.39820567**. Its submission history displays the rounded value **1,153,756** for [DeepMind’s design](https://miplib.zib.de/downloads/solutions/milo-v12-6-r1-75-1/3/milo-v12-6-r1-75-1.sol.gz), found using machine learning–based large neighborhood search in 2020.

[LLM4MIP](https://llm4mip.github.io/instances/details/milo-v12-6-r1-75-1/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal value of **1,153,756.398205675** for the public design and a numerical lower bound of **1,125,907.0416245167**, leaving a reported gap of $2.4138\%$. The lower bound has not been independently certified.

Fixing all member sizes leaves a linear program. LLM4MIP reports that the solver classified every one of 236 single-member reductions and the 5,000 paired exchanges with the largest potential weight savings as infeasible.

A useful next step is to investigate the remaining 38,512 potentially improving exchanges that shrink one member and enlarge another. Smaller savings may allow enough reinforcement elsewhere to preserve feasibility. Even ruling out every such exchange would leave coordinated changes to three or more members unexplored.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_milo-v12-6-r1-75-1.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/milo-v12-6-r1-75-1/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/milo-v12-6-r1-75-1/3/milo-v12-6-r1-75-1.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/milo-v12-6-r1-75-1` or `./run.sh --modal problems/milo-v12-6-r1-75-1`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
