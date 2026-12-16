# cdma · Wireless multiplexing

How small can the objective of this 3G wireless multiplexing model be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_cdma.html), originally included in MIPLIB 2010, has 7,891 variables, including 4,235 binary and 3,656 continuous variables, and 9,095 constraints.

As of 16 December 2026, MIPLIB lists the minimization problem as open. Its v38 primal value is $-2.48\times10^{16}$. The solution history displays $-2.477848\times10^{16}$ for [Edward Rothberg’s submission](https://miplib.zib.de/downloads/solutions/cdma/4/cdma.sol.gz) of 11 June 2020. Both figures are rounded. The history gives no exact objective and reports an integrality violation of $4.4\times10^{-6}$.

[LLM4MIP](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal objective of $-24778478399999989.9324$ and a numerical lower bound of $-27006692630251240$. The [research notes](https://llm4mip.github.io/instances/details/cdma/EVIDENCE.md) describe repairing the binary pattern from the published MIPLIB solution and recomputing the continuous variables. The rounded MIPLIB figures alone cannot establish whether the repair improves the objective. The reported lower bound comes from a numerical optimization of a lower estimator of the objective and remains unverified here.

One direction is to identify groups of binary decisions that share continuous constraints. Allowing those groups to change together while reoptimizing the continuous variables could uncover improvements missed by isolated binary changes. Comparing candidates at full precision under common feasibility tolerances would help distinguish genuine gains from rounding effects.

**Source review pending.** The headline objective is rounded.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_cdma.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/cdma/4/cdma.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/cdma` or `./run.sh --modal problems/cdma`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
