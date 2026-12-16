# scpl4 · Weighted set covering

What is the minimum cost of covering all 2,000 rows? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_scpl4.html) has 200,000 binary variables and 2,000,000 nonzero coefficients. Each variable selects a column with an integer cost between 1 and 100. Every row must be covered at least once.

Shunji Umetani generated this instance using the random set covering scheme of Balas and Ho. The [instance generator](https://sites.google.com/site/shunjiumetani/benchmark) describes the problem family.

As of 16 December 2026, MIPLIB lists scpl4 as open, with a v38 primal value of **259.0**. The published solution history progresses from 274 to 263, 262 and 259. [Yuya Hattori’s solution](https://miplib.zib.de/downloads/solutions/scpl4/4/scpl4.sol.gz), submitted on 12 June 2023, selects 259 columns of unit cost.

[LLM4MIP](https://llm4mip.github.io/instances/details/scpl4/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, retains Hattori’s primal value of **259** and reports a lower bound of **214**. The authors describe a dominance reduction to 14,825 columns and a 69-node branch-and-bound tree excluding covers of cost at most 213. Their [evidence notes](https://llm4mip.github.io/instances/details/scpl4/EVIDENCE.md) identify the associated verification scripts. The lower bound has not been independently checked here.

One direction is to search for exchanges among the 1,959 unit-cost columns. Removing several incumbent columns and finding a cheaper way to cover the newly exposed rows could yield a cover of cost $\leq 258$.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_scpl4.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/scpl4/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/scpl4/4/scpl4.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/scpl4` or `./run.sh --modal problems/scpl4`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
