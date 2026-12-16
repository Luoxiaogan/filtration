# scpn2 · Weighted set covering

What is the minimum cost of covering all 5,000 rows? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_scpn2.html) has 1,000,000 binary variables and 12,500,000 nonzero coefficients. Each variable selects a column whose cost is an integer drawn from $[1,100]$. Every row must be covered by at least one selected column.

Shunji Umetani contributed this randomly generated instance, which follows the generation scheme of Balas and Ho.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **485.0**. The solution history shows an improvement from 489 in December 2023 to [485 by Yuya Hattori and Masaaki Hirose](https://miplib.zib.de/downloads/solutions/scpn2/11/scpn2.sol.gz) in October 2024. Both the reported and exact objective columns give 485 for that submission. The authors describe selecting low-cost columns and applying a local search heuristic with row weighting.

[LLM4MIP](https://llm4mip.github.io/instances/details/scpn2/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal value of **485** and a lower bound of **352**. The latter comes from rounding the full-model numerical bound of $351.0207653022212$ upward because the objective is integral. The authors separately report a rational price certificate for **351**. Neither result has been independently checked here.

One research direction is to seek nonnegative row prices totaling more than 351 while keeping the sum of prices on each column within its cost. An exact construction satisfying all one million column inequalities would establish a lower bound of 352.

This instance has over a million variables. Plan for high RAM usage before loading the model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_scpn2.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/scpn2/source.md) · [Historical solution 11](https://miplib.zib.de/downloads/solutions/scpn2/11/scpn2.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/scpn2` or `./run.sh --modal problems/scpn2`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
