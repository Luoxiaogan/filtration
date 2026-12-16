# shs1014 · Truck scheduling and inventory management

How low can the cost of coordinating truck schedules and inventory across several warehouses be? Trucks move pallets between warehouses to meet known demand and prepare for uncertain orders. The [case study by Christoph Helmberg and Stefan Röhl](https://webdoc.sub.gwdg.de/ebook/serien/ah/reports/ZIBreport/ZR-05-11.pdf) links transport decisions to the expected number of pallets that will still need moving.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_shs1014.html) is a minimization problem with 444,474 variables, including 1,296 binary and 440,754 other integer variables, and 134,322 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal objective is **22671.19386227264**. The solution history displays **22671.19** for [Caihua Chen’s submission](https://miplib.zib.de/downloads/solutions/shs1014/3/shs1014.sol.gz) of 6 December 2026 and **22671.20** for Michael Winkler’s submission of January 2024. Both history entries are rounded.

[LLM4MIP](https://llm4mip.github.io/instances/details/shs1014/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports an exact feasible witness with objective **22671.197441887947** and a numerical lower bound of **22555.8775122676** from a network projection. The authors excluded conflicting higher dual estimates. The retained lower bound remains independently unverified.

One research direction is to strengthen the network projection with inequalities linking truck capacity to inventory requirements over consecutive periods. Establishing their validity for the original integer model could help raise the lower bound and clarify how much room remains for better schedules.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_shs1014.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/shs1014/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/shs1014/3/shs1014.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/shs1014` or `./run.sh --modal problems/shs1014`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
