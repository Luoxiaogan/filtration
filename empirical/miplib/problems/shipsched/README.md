# shipsched · Ship scheduling on the Kiel Canal

How small can the total waiting time of ships crossing the Kiel Canal be? Traffic runs in both directions, but large ships can pass each other only in sidings. A schedule must determine which ships wait, where they wait and for how long. Lübbecke, Lübbecke and Möhring describe the [scheduling problem and its formulation](https://optimization-online.org/wp-content/uploads/2014/12/4681.pdf).

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_shipsched.html), imported from MIPLIB 2010, has 13,594 variables, including 10,549 binary and 3,045 continuous variables, and 45,554 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **111919.8337342348**. The solution history displays **111919.8** for Michael Winkler’s [solution 3](https://miplib.zib.de/downloads/solutions/shipsched/3/shipsched.sol.gz) and [solution 4](https://miplib.zib.de/downloads/solutions/shipsched/4/shipsched.sol.gz), both with an integrality violation of $8\times10^{-7}$. The exact objective column gives **111920** for solution 4 and Mars Davletshin’s [solution 5](https://miplib.zib.de/downloads/solutions/shipsched/5/shipsched.sol.gz).

[LLM4MIP](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports the same primal as MIPLIB v38, crediting Winkler’s tolerance-accepted solutions. Its separate numerical candidate has objective **111919.99954622652**. The study reports a numerical lower bound of **85777.6824670317**. Neither the candidate nor the lower bound has been independently certified here.

The [research notes](https://llm4mip.github.io/instances/details/shipsched/EVIDENCE.md) describe searches over ship precedence patterns and inequalities that exclude directed cycles. One promising direction is to identify precedence patterns that are acyclic but leave too little time for ships to reach their next siding. Valid inequalities excluding such patterns could strengthen the lower bound.

**Source review pending.** The submission table has different values in the reported and exact columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_shipsched.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/shipsched/5/shipsched.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/shipsched` or `./run.sh --modal problems/shipsched`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
