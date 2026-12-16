# snp-06-004-052 · Supply network planning

How small can the objective of this supply network planning model be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_snp-06-004-052.html) has 328,461 variables, including 494 binary variables, 494 general integer variables and 327,473 continuous variables, and 183,168 constraints.

As of 16 December 2026, MIPLIB lists the minimization problem as open. MIPLIB v38 lists a primal objective of **1,869,531,794.244977**. Its solution history displays the rounded value 1,869,531,794 for both [Caihua Chen’s December 2026 submission](https://miplib.zib.de/downloads/solutions/snp-06-004-052/4/snp-06-004-052.sol.gz) and Mars Davletshin’s July 2024 submission. Those rounded entries do not establish how the two solutions compare at higher precision.

[LLM4MIP](https://llm4mip.github.io/instances/details/snp-06-004-052/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a rational feasible solution with objective $1869531794.24497734141876132645546088912270632$. The authors describe a small numerical improvement after repairing a published MIPLIB solution with the integer decisions fixed. The reported objective agrees with the v38 value to six decimal places.

LLM4MIP reports a numerical lower bound of **1,869,530,183.5742903** and separately reports an independently replayed rational lower bound of approximately **1,869,197,590.1467428**. The stronger numerical bound leaves a gap of about 1,611 objective units. Global optimality remains open.

One direction is to exploit the model’s 2,860 variable-bound constraints to derive stronger inequalities linking integer decisions to continuous quantities. A useful goal would be a rational lower bound approaching the numerical result.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_snp-06-004-052.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/snp-06-004-052/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/snp-06-004-052/4/snp-06-004-052.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/snp-06-004-052` or `./run.sh --modal problems/snp-06-004-052`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
