# hgms30 · Hydropower generator maintenance

How low can the objective go when scheduling generator maintenance in a hydropower system? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_hgms30.html) is a mixed-integer minimization problem with 23,797 variables, including 547 binary variables, and 281,917 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **$-44338.74481265922$**. The solution history displays $-44338.74$ for both Mars Davletshin’s December 2023 submission and [Caihua Chen’s December 2026 submission](https://miplib.zib.de/downloads/solutions/hgms30/4/hgms30.sol.gz). The rounded entries alone cannot distinguish their objective values.

[LLM4MIP](https://llm4mip.github.io/instances/details/hgms30/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal value of $-44338.7448126592095856289605428148148148148148$. Its research notes display $-44338.744812659206$. The authors started from the published MIPLIB solution, repaired hydraulic feasibility and made a small numerical improvement over their repaired baseline. This does not establish an improvement over the v38 value.

LLM4MIP reports a numerical lower bound of **$-44339.653641111276$** and a separate, independently replayed rational lower bound of $-44341.008689461902$. These results have not been independently checked here. Global optimality remains open.

One research direction is to strengthen the rational lower bound by identifying which maintenance decisions allow the relaxation to overestimate generation. Valid inequalities linking those decisions to hydraulic limits could help close the gap while preserving every feasible schedule.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_hgms30.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/hgms30/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/hgms30/4/hgms30.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/hgms30` or `./run.sh --modal problems/hgms30`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
