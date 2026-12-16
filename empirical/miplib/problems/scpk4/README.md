# scpk4 · Weighted set covering

What is the minimum cost of covering all 2,000 rows? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_scpk4.html) has 100,000 binary variables and 1,000,000 nonzero covering coefficients. Each variable selects a column whose cost is an integer between 1 and 100.

Shunji Umetani submitted this randomly generated instance. The [generator](https://sites.google.com/site/shunjiumetani/benchmark) follows the scheme of Balas and Ho. Every column covers at least one row, and every row has at least two candidate columns.

As of 16 December 2026, MIPLIB lists scpk4 as open, with a v38 primal value of **318.0**. The solution history records both the displayed and exact objectives of [Dongdong Wan’s submission](https://miplib.zib.de/downloads/solutions/scpk4/7/scpk4.sol.gz) of 1 July 2024 as **318**.

[LLM4MIP](https://llm4mip.github.io/instances/details/scpk4/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports that the published solution selects 294 columns at cost **318**. The authors report a lower bound of **283**. They eliminated dominated columns, leaving 13,707, and describe a 27-node branching argument excluding covers of cost at most 282. Their [verification notes](https://llm4mip.github.io/instances/details/scpk4/EVIDENCE.md) accompany the argument. The separate numerical bound of 284 remains uncertified.

Can the branching argument be extended to exclude every cover of cost $\leq 283$? One direction is to identify which reduced-cost fixings cease to apply at this higher target and branch on the newly available columns. Excluding that target would raise the integer lower bound to 284.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_scpk4.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/scpk4/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/scpk4/7/scpk4.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/scpk4` or `./run.sh --modal problems/scpk4`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
