# cmflsp40-36-2-10 · Capacitated multi-family lot sizing

What is the minimum cost of meeting demand for 40 items in two families over 36 periods, subject to capacity limits? Production decisions involve setups for both individual items and their families.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_cmflsp40-36-2-10.html), submitted by Andrea Arias, has 28,152 variables and 4,266 constraints. The binary variables represent 1,440 item setups and 72 family setups across the planning horizon. The remaining 26,640 variables are continuous.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal objective of **66,452,234.49456009**. Its solution history displays 66,452,234 in the Objective column and 66,452,236 in the Exact column for the [September 2024 submission](https://miplib.zib.de/downloads/solutions/cmflsp40-36-2-10/4/cmflsp40-36-2-10.sol.gz) by Peng Lin and Shaowei Cai.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/cmflsp40-36-2-10/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye describe small integrality deviations in the MIPLIB solution. Rounding the setup decisions and reoptimizing the continuous variables yielded **66,452,236.4536**, slightly worse than the published primal. LLM4MIP reports a numerical lower bound of approximately **65,928,415.306808524**, leaving a gap of about $0.7883\%$. The bound remains uncertified.

LLM4MIP found no improvement in 985 neighborhoods covering every single item, every item pair and every contiguous window of two through six periods. These local results leave global optimality open.

One direction is to jointly reconsider three or more items sharing a family across widely separated periods. Such moves could redistribute production enough to eliminate a family setup while respecting capacity limits.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_cmflsp40-36-2-10.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/cmflsp40-36-2-10/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/cmflsp40-36-2-10/4/cmflsp40-36-2-10.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/cmflsp40-36-2-10` or `./run.sh --modal problems/cmflsp40-36-2-10`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
