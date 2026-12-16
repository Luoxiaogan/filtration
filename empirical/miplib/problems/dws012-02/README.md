# dws012-02 · Drinking water supply

What is the minimum cost of designing and operating a decentralized drinking water supply system for a skyscraper? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_dws012-02.html) has 51,108 variables, including 30,096 binary variables, and 26,382 constraints. The first stage determines the system layout. The second chooses which pumps to switch on and how fast to run them under different water demand scenarios.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal bound of $119443.3107243443$. Its solution history displays $119443.3$ for both the June and September 2026 submissions. The rounded entries alone cannot distinguish their objectives.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/dws012-02/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal bound of $119443.31072434435$, about 450 below the MIPLIB v36 reference. They transferred a design change from the related [dws012-01 instance](https://miplib.zib.de/instance_details_dws012-01.html) and reoptimized the continuous variables.

LLM4MIP also reports a lower bound of $23459.58492171858$ from a relaxation that retained integrality only for the 264 design variables. This bound has not been independently verified here. Global optimality remains open.

The authors found no further improvement from single design exchanges with pump switching decisions fixed. A useful next step is to explore simultaneous design exchanges while allowing the affected pumps to change their switching schedules. This could reveal cheaper layouts that require different operating decisions to meet demand.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_dws012-02.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/dws012-02/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/dws012-02/7/dws012-02.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/dws012-02` or `./run.sh --modal problems/dws012-02`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
