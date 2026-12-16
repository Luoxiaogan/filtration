# sing17 · Two-week generation scheduling

How small can the objective of this generation scheduling model be while meeting hourly demand and reserve requirements over 336 hours? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_sing17.html), submitted by Daniel Espinoza, has 452,787 variables, including 432,541 binary and 20,246 continuous variables, and 266,802 constraints.

As of 16 December 2026, MIPLIB lists the minimization problem as open. Its v38 primal value is **36,155,955.65007154**. The submission history displays **36,155,956** for [Ed Rothberg’s solution](https://miplib.zib.de/downloads/solutions/sing17/6/sing17.sol.gz) of 10 November 2026.

In September, [LLM4MIP](https://llm4mip.github.io/instances/details/sing17/source.md) researchers Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reported a primal value of **36,161,699.377938689354636741**. Reoptimizing the continuous variables reduced the objective of the then-public schedule by less than $0.001$, leaving every binary decision unchanged.

LLM4MIP reports a numerical lower bound of **35,556,219.47983733**. Its research notes also cite a stronger archived COPT bound of **35,599,182.4**, available only in a PDF without a matching raw log. Neither bound has been independently certified here.

The model decomposes into 50 blocks linked by 672 demand and reserve constraints. LLM4MIP found no improvement when optimizing each block separately with the others fixed. Those results apply only to the earlier schedule and the specified fixings.

One promising direction is to revisit the November schedule by jointly optimizing blocks 9, 10, 15, 16, 20 and 50. These contained every fractional binary variable in LLM4MIP’s linear relaxation, and its joint search over all six ended with a positive conditional gap. Coordinated changes could reveal savings that individual blocks cannot achieve alone.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_sing17.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/sing17/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/sing17/6/sing17.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/sing17` or `./run.sh --modal problems/sing17`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
