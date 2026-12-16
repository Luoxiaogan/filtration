# ivu59 · Public transport duty scheduling

What is the minimum cost of a set of duties that covers each required piece of work exactly once? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ivu59.html) comes from a column generation algorithm for public transport duty scheduling. It has 2,569,996 binary variables and 3,436 set partitioning constraints. Each variable selects a candidate duty.

As of 16 December 2026, MIPLIB lists the instance as open. Its description mentions a CPLEX solve in June 2014, but gives no corresponding optimal objective or proof. MIPLIB v38 lists a primal objective of **889.6683342400001**. The solution history displays **889.6683** for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/ivu59/7/ivu59.sol.gz) of 16 November 2026, obtained using Gurobi 14 with an LLM hyper-heuristic.

In October 2026, [LLM4MIP](https://llm4mip.github.io/instances/details/ivu59/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reported improving an earlier primal objective of $912.70015745$ to $911.94105059$ through exchanges of duties. The team reports a numerical lower bound of **885** from reduced-cost exclusions and a restricted COPT search. It also describes a separate exact parity-price certificate for $884462983177/1000000000$. Neither result has been independently checked here. The reduced costs used to propose primal exchanges carry no claim of dual feasibility.

One direction is to strengthen the parity-price bound by identifying additional groups of rows whose coverage imposes parity restrictions on the selected duties. Can such restrictions yield a checkable lower bound above $885$ across all original columns?

This instance has over a million variables. Plan for high RAM usage before loading the model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ivu59.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ivu59/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/ivu59/7/ivu59.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ivu59` or `./run.sh --modal problems/ivu59`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
