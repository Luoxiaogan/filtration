# supportcase38 · Mixed-integer minimization

How small can the objective of this mixed-integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_supportcase38.html) comes from the IBM developerWorks forum. Its application is unknown. The [original model](https://miplib.zib.de/WebData/instances/supportcase38.mps.gz) has 6,296,679 variables, including 2,505 binary variables and 6,294,174 continuous variables, and 4,231,124 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 lists a primal objective of **32559.20896638235**. The submission history displays **32559.21** for [Ed Rothberg’s solution](https://miplib.zib.de/downloads/solutions/supportcase38/5/supportcase38.sol.gz), dated 16 November 2026.

[LLM4MIP](https://llm4mip.github.io/instances/details/supportcase38/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal objective of **32564.500162611843**. The researchers improved [Ed Klotz’s earlier solution](https://miplib.zib.de/downloads/solutions/supportcase38/4/supportcase38.sol.gz) by changing binary decisions and reoptimizing the continuous variables. Their feasibility check used a tolerance of $10^{-9}$. They also report a numerical lower bound of **32476.03269588074** from COPT on the unrestricted model. That bound remains uncertified.

The researchers identified 167 monotone chains of 15 binary variables, each admitting only 16 threshold positions. Their search examined all 16 positions in one chain while holding the other binary decisions fixed.

One direction is to start from Rothberg’s solution and identify chains that share influential continuous variables. Changing their thresholds together and reoptimizing the continuous variables could reveal improvements that single-chain searches miss. A feasible objective below the MIPLIB v38 value would improve the published primal.

This instance has over a million variables. Plan for high RAM usage before loading the model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_supportcase38.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/supportcase38/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/supportcase38/5/supportcase38.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/supportcase38` or `./run.sh --modal problems/supportcase38`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
