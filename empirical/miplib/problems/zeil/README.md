# zeil · Peak power in railway timetabling

How low can peak power consumption be brought by slightly shifting train departures on a small part of the German railway network? Starting from a draft timetable, the aim is to minimize $\max_t P_t$, where $P_t$ is the average power consumption over the $t$-th 15-minute interval of the planning horizon.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_zeil.html), submitted by Andreas Bärmann, has 70,116 variables, including 5,314 binary and 64,802 continuous variables, and 81,558 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 release gives a primal objective of **1,053.4485**. The solution history displays **1,053.448** for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/zeil/9/zeil.sol.gz) dated 9 November 2026.

The [LLM4MIP study](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reports a primal value of **1,081.3584999996644** and a numerical lower bound of **833.8312541332446**. Its comparison also lists a historical COPT lower bound of **834.502247**. Neither numerical lower bound has been independently verified here.

One direction is to build on LLM4MIP’s weighted-window relaxation. For any nonnegative weights summing to one, $\max_t P_t \geq \sum_t w_t P_t$. Can weights concentrated on several competing peak intervals yield a stronger lower bound? The challenge is to exploit constraints linking departure choices across intervals, so that reducing one peak cannot conceal an unavoidable increase elsewhere.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_zeil.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 9](https://miplib.zib.de/downloads/solutions/zeil/9/zeil.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/zeil` or `./run.sh --modal problems/zeil`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
