# hgms62 · Hydropower generator maintenance

When should generators be taken offline for maintenance? Each outage must fit its maintenance window, and the generators available at each plant determine how much electricity it can produce. [Rodriguez, Anjos, Côté and Desaulniers](https://www.pure.ed.ac.uk/ws/files/85925053/MILP_Formulations_for_Generator_Maintenance_Scheduling_in_Hydropower_Systems.pdf) model the value of electricity production and stored water less maintenance costs.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_hgms62.html) uses a minimization objective. It has 48,597 variables, including 547 binary and 48,050 continuous variables, and 582,237 constraints.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of $-44837.24534668375$. The submission history displays $-44837.25$ for both Michael Winkler’s 2022 solution and [Caihua Chen’s December 2026 solution](https://miplib.zib.de/downloads/solutions/hgms62/5/hgms62.sol.gz). Those rounded entries alone cannot establish an improvement.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/hgms62/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of $-44837.24534668374$ after repairing and polishing a published MIPLIB solution. The authors report a numerical lower bound of $-44844.328683778513$ and a separate, independently replayed rational lower bound of approximately $-44848.385763050464$. The stronger numerical bound remains uncertified.

Can the lower bound be raised toward the published primal? One direction is to identify combinations of generator outages that maintenance windows rule out across consecutive periods. Inequalities excluding those combinations could strengthen the continuous relaxation while preserving every feasible schedule.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_hgms62.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/hgms62/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/hgms62/5/hgms62.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/hgms62` or `./run.sh --modal problems/hgms62`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
