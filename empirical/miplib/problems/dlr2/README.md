# dlr2 · European energy system planning

How small can the objective be when planning power generation and capacity expansion across Europe? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_dlr2.html), submitted by Felix Cebulla, is a minimization problem with 38,868,107 variables and 7,132,926 constraints. Of the variables, 532,697 are general integers and 38,335,410 are continuous.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal objective is **11,879,820.72148148**. The solution history displays the rounded value **11,879,821** for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/dlr2/2/dlr2.sol.gz) of 16 November 2026, found with Gurobi 14 and an LLM hyper-heuristic. The earlier entry from Gerald Gamrath, dated 28 March 2023, displays **18,311,712**.

In October 2026, [LLM4MIP](https://llm4mip.github.io/instances/details/dlr2/source.md) researchers Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reported a feasible objective of **18,265,839.45029593**, improving their baseline of 18,311,711.896662273. They also reported a numerical lower bound of **11,601,762.345761254** from solving the full model’s linear programming relaxation. That bound has not been independently verified here.

Can the relaxation be strengthened by exploiting the model’s 1,367,290 variable-bound constraints? One direction is to identify groups of continuous variables linked to the same integer decision and derive valid inequalities for those groups. A stronger global lower bound would narrow the gap to the MIPLIB primal. A feasible plan with a smaller objective would improve the primal itself.

This instance has over a million variables. Plan for high RAM usage before loading the model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_dlr2.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/dlr2/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/dlr2/2/dlr2.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/dlr2` or `./run.sh --modal problems/dlr2`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
