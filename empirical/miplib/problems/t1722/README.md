# t1722 · Telebus vehicle scheduling

How cheaply can Berlin’s [Telebus dial-a-ride service](https://www.zib.de/research/projects/optimization-berlins-telebus-dial-ride-service-handicapped-people-0) schedule its vehicles? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_t1722.html) is a set-partitioning model with 36,630 binary variables, 338 constraints and 133,096 nonzero coefficients. The aim is to select a minimum-cost collection of schedules that covers each request exactly once.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **108,953.0**. The submission history reports a decline from 114,245 in 2018 to 109,137 in 2020. Ed Rothberg submitted the current [reference solution](https://miplib.zib.de/downloads/solutions/t1722/5/t1722.sol.gz) on 8 December 2022. Its reported and exact objective columns both read 108,953.

[LLM4MIP](https://llm4mip.github.io/instances/details/t1722/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports reproducing **108,953** and finding no new lower bound. The researchers grouped schedules covering identical sets of requests, leaving 6,581 distinct sets. They report ruling out every improving connected exchange involving at most five selected schedules in the reduced interaction graph. Their heuristic also explored larger exchanges without finding an improvement. Global optimality remains open.

One next step is to examine connected exchanges of exactly six selected schedules exhaustively. For each group, seek a cheaper partition of the same requests using replacement schedules. A feasible solution with cost $z < 108{,}953$ would improve the reference. Exhausting this neighborhood without improvement would extend the local optimality result.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_t1722.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/t1722/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/t1722/5/t1722.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/t1722` or `./run.sh --modal problems/t1722`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
