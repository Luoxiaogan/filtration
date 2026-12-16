# lr1dr04vc05v17a-t360 · Maritime inventory routing

What is the minimum cost of routing vessels over 360 time periods while keeping inventories at the ports within their prescribed limits? The challenge is to coordinate vessel movements and cargo transfers so that decisions made early in the horizon leave enough capacity to meet later requirements.

This [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_lr1dr04vc05v17a-t360.html) belongs to Group 2 of the [Maritime Inventory Routing Problem Library](https://mirplib.scl.gatech.edu/instances) developed by Dimitri Papageorgiou and colleagues. The original model has 36,912 variables, including 15,326 binary, 17,979 other integer and 3,607 continuous variables, and 12,600 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Version 38 gives a primal objective of **248532.5315894108**. The solution history displays **248532.5** for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/lr1dr04vc05v17a-t360/10/lr1dr04vc05v17a-t360.sol.gz) dated 9 November 2026.

On 27 September 2026, [LLM4MIP](https://llm4mip.github.io/instances/details/lr1dr04vc05v17a-t360/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reported a primal objective of **251302.15103616536** and a numerical dual bound of **247852.13666420686**. Their research note leaves the problem open. The reported lower bound has not been independently certified.

One direction is to derive inequalities for consecutive time periods. For each port, use inventory limits and cumulative production or demand to bound the cargo that must move during an interval. Translating these requirements into minimum numbers of vessel visits could strengthen the relaxation and help narrow the remaining gap.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_lr1dr04vc05v17a-t360.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/lr1dr04vc05v17a-t360/source.md) · [Historical solution 10](https://miplib.zib.de/downloads/solutions/lr1dr04vc05v17a-t360/10/lr1dr04vc05v17a-t360.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/lr1dr04vc05v17a-t360` or `./run.sh --modal problems/lr1dr04vc05v17a-t360`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
