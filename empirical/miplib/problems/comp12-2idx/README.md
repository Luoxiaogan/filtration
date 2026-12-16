# comp12-2idx · Curriculum-based course timetabling

How small can the timetable penalty be when assigning lectures to teaching periods? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_comp12-2idx.html) comes from the International Timetabling Competition 2007. It models the first stage of a decomposition, which assigns times to lectures. The minimization problem has 11,863 variables, including 11,820 binary and 43 general integer variables, and 16,803 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Version 38 lists a primal objective of **274.0** for the [solution](https://miplib.zib.de/downloads/solutions/comp12-2idx/6/comp12-2idx.sol.gz) submitted by Barry Zhang, Tianyi Peng and Elle Najt on 9 November 2026. The submission history gives 274 in both the reported and exact objective columns, down from 277 in July 2024.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/comp12-2idx/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a feasible objective of **277** and a global lower bound of **165** obtained with 1,852 conflict-clique cuts. The lower bound is a floating-point solver result without independent exact verification.

LLM4MIP also reports ruling out objectives $\leq 276$ within Hamming distance 10 of its 277 timetable. Moving a lecture changes two course-period assignments, so an improvement requires at least six lecture moves from that timetable.

One direction is to investigate the neighborhood of the newer 274 timetable. Can coordinated moves among courses sharing curricula yield a penalty below 274? Establishing a local bound around this timetable would clarify how many lectures must move to improve it.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_comp12-2idx.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/comp12-2idx/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/comp12-2idx/6/comp12-2idx.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/comp12-2idx` or `./run.sh --modal problems/comp12-2idx`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
