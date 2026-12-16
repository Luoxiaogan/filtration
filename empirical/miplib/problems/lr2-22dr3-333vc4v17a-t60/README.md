# lr2-22dr3-333vc4v17a-t60 · Maritime inventory routing

How low can the objective go when vessel routes and cargo transfers must keep port inventories within their limits? This [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_lr2-22dr3-333vc4v17a-t60.html) belongs to Group 1 of the [Maritime Inventory Routing Problem Library](https://mirplib.scl.gatech.edu/instances), introduced by Dimitri Papageorgiou and colleagues. The minimization model has 109,519 variables, including 92,865 binary and 16,654 continuous variables, and 108,566 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its version 38 primal objective is **$-27926.19794000842$**. The solution history displays **$-27926.20$** for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/lr2-22dr3-333vc4v17a-t60/2/lr2-22dr3-333vc4v17a-t60.sol.gz) dated 9 November 2026, improving on the displayed $-27262.59$ from June 2024.

In September 2026, [LLM4MIP](https://llm4mip.github.io/instances/details/lr2-22dr3-333vc4v17a-t60/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reported a primal objective of $-27640.919481503304$ and a global lower bound of $-30627.15922614767$. Their research combined freight-network modeling, branch search and neighborhood improvement. The November MIPLIB submission improves on their reported primal. The reported lower bound has not been independently verified here.

One direction is to derive inequalities linking cumulative deliveries over a time interval to the vessel visits needed to prevent inventory shortages. Can these inequalities strengthen the relaxation enough to raise the lower bound? A feasible schedule with an objective below the full-precision MIPLIB value would also advance the problem.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_lr2-22dr3-333vc4v17a-t60.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/lr2-22dr3-333vc4v17a-t60/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/lr2-22dr3-333vc4v17a-t60/2/lr2-22dr3-333vc4v17a-t60.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/lr2-22dr3-333vc4v17a-t60` or `./run.sh --modal problems/lr2-22dr3-333vc4v17a-t60`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
