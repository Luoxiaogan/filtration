# seqsolve2short4288 · Scheduling people across sites

Can people be assigned to sites and time blocks throughout the week with a second-stage objective of $83$ or less?

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_seqsolve2short4288.html), submitted by Irv Lustig, is the second of three hierarchical scheduling problems. A solution from one stage can serve as the starting point for the next. This minimization model has 207,665 variables, including 123,834 binary variables, 82,835 general integer variables and 996 continuous variables, and 242,244 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **83.9999999999994**. The solution history displays **84** for [Michael Winkler’s submission](https://miplib.zib.de/downloads/solutions/seqsolve2short4288/1/seqsolve2short4288.sol.gz) of 16 January 2024.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/seqsolve2short4288/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **83.99999983543596**. They attribute the small difference from $84$ to numerical polishing and report no discrete improvement. Their reported global lower bound is **17**, obtained by rounding the numerical bound $16.876334243370593$ upward using the integrality of the objective. This bound has not been independently verified here.

One direction is to extend LLM4MIP’s site-gap inequalities to groups of sites that compete for the same people during overlapping time blocks. A joint inequality could capture staffing conflicts that separate site bounds miss. Establishing its validity for the full model would allow it to strengthen the global relaxation.

**Source review pending.** LLM4MIP reports a lower numerical objective than the MIPLIB reference. The two require a common check.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_seqsolve2short4288.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/seqsolve2short4288/source.md) · [Historical solution 1](https://miplib.zib.de/downloads/solutions/seqsolve2short4288/1/seqsolve2short4288.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/seqsolve2short4288` or `./run.sh --modal problems/seqsolve2short4288`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
