# kottenpark09 · Educational timetabling

What is the minimum penalty achievable by a feasible timetable for Kottenpark09? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_kottenpark09.html) has 2,893,026 variables, including 2,892,333 binary variables and 693 general integer variables, and 325,547 constraints.

The problem comes from a collection of real educational timetabling instances expressed in the [XHSTT format](https://link.springer.com/article/10.1007/s10479-011-1012-2). Fonseca, Santos, Carrano and Stidsen describe the [integer programming formulation](https://www.sciencedirect.com/science/article/pii/S0377221717302242).

As of 16 December 2026, MIPLIB lists the problem as open. Version 38 lists a primal objective of **370.0**. The solution history displays **370** for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/kottenpark09/5/kottenpark09.sol.gz) of 16 November 2026 and **1,705** for a later submission by Peng Lin and Shaowei Cai. Neither entry supplies an exact objective in the history table.

In their October 2026 [LLM4MIP research notes](https://llm4mip.github.io/instances/details/kottenpark09/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal objective of **1,715** and a global lower bound of **230**. They relaxed integrality on 2,734,670 assignment variables and added 7,920 inequalities involving daily assignments. Their numerical solver bound of approximately $229.2$ rounds up to $230$ because feasible objectives are multiples of five. The lower bound has not been independently certified here.

One direction is to derive stronger inequalities linking assignments across days. A global lower bound above $230$ would narrow the gap. On the primal side, the next improvement target is a feasible timetable with objective at most $365$.

This instance has over a million variables. Plan for high RAM usage before loading the model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_kottenpark09.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/kottenpark09/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/kottenpark09/5/kottenpark09.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/kottenpark09` or `./run.sh --modal problems/kottenpark09`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
