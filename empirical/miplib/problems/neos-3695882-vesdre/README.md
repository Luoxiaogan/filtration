# neos-3695882-vesdre · Vehicle routing with time windows

What is the minimum objective attainable by five routes serving 34 customers subject to time windows and a capacity of 25 per route? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-3695882-vesdre.html) has 6,135 variables, including 5,955 binary and 180 continuous variables, and 191,504 constraints. It comes from a collection of anonymous submissions to the NEOS Server for Optimization.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **518.0526087188509**. Its solution history displays **518.0526** for the [submission by Yuji Shinano and Stefan Vigerske](https://miplib.zib.de/downloads/solutions/neos-3695882-vesdre/6/neos-3695882-vesdre.sol.gz), dated 9 June 2026. The same entry gives **518.5** in the Exact column and an integrality violation of $5\times10^{-6}$.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-3695882-vesdre/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a strictly feasible primal value of **518.5** after rounding the published route choices and repairing the continuous variables. They report a global lower bound of **517.4** from dynamic programming over a relaxation of the feasible routes, followed by rounding to the objective lattice of tenths. These results have not been independently verified here.

One direction is to strengthen the route relaxation by tracking more than the seven customers distinguished in the published dynamic program. Selecting customers that recur in low-cost relaxed routes could tighten the lower bound while keeping the state space manageable. A strictly feasible solution below $518.5$ would improve the repaired primal.

**Source review pending.** The submission table has different values in the reported and exact columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-3695882-vesdre.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-3695882-vesdre/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/neos-3695882-vesdre/6/neos-3695882-vesdre.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-3695882-vesdre` or `./run.sh --modal problems/neos-3695882-vesdre`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
