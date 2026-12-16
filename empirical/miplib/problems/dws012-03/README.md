# dws012-03 · Decentralized water supply

What is the minimum cost of designing and operating a decentralized drinking water supply system for a skyscraper across several demand scenarios? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_dws012-03.html) has 76,068 variables, including 44,616 binary and 31,452 continuous variables, and 38,484 constraints.

The first stage chooses a common system layout. The second stage determines which pumps run and how fast they rotate under each demand scenario. The model uses aggregated convex combinations to represent nonlinear pump characteristics. [Müller and colleagues](https://doi.org/10.1007/s11081-020-09553-4) describe the underlying engineering trade-offs between investment and operating costs.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 gives a primal objective of **139953.3961534441**. Its solution history displays **139953.4** for [Caihua Chen’s submission](https://miplib.zib.de/downloads/solutions/dws012-03/4/dws012-03.sol.gz) of 6 December 2026.

On 27 September 2026, [LLM4MIP](https://llm4mip.github.io/instances/details/dws012-03/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reported a primal objective of **140473.62938903295** and a dual lower bound of **114206.30519394217**. The authors report that the gap remained open. The lower bound has not been independently verified here.

One direction is to relax the requirement that every scenario share the same layout, then use Lagrangian multipliers to penalize disagreements between scenarios. Can this decomposition yield a valid lower bound above $114206.30519394217$ while retaining binary pump switching decisions?

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_dws012-03.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/dws012-03/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/dws012-03/4/dws012-03.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/dws012-03` or `./run.sh --modal problems/dws012-03`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
