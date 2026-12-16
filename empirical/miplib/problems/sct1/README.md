# sct1 · Assembly line balancing

How low can the objective go when balancing an assembly line for printed circuit board production? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_sct1.html), submitted by Siemens, is a minimization problem with 22,886 variables and 12,154 constraints. MIPLIB classifies 10,312 variables as binary and 12,574 as continuous.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **$-188.2365918595863$**. The solution history displays **$-188.2366$** for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/sct1/3/sct1.sol.gz) of 10 November 2026, obtained with Gurobi 14 and an LLM hyper-heuristic.

The [LLM4MIP study](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reports a primal value of $-187.52765083903063$ from [Edward Rothberg’s earlier submission](https://miplib.zib.de/downloads/solutions/sct1/2/sct1.sol.gz). That solution was accepted within numerical tolerances. A strict repair changes its objective.

LLM4MIP also reports a numerical lower bound of **$-199.81870652161473$** from Gurobi after strengthening the formulation by imposing integrality on 818 activation variables. The study reports no independent certificate for this bound.

One direction is to revisit the study’s local branching approach around the November solution. Allow binary decisions that compete for the same tight resources to change together, then reoptimize the continuous variables. A feasible solution with objective below $-188.2365918595863$ would improve the published primal value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_sct1.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/sct1/3/sct1.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/sct1` or `./run.sh --modal problems/sct1`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
