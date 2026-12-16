# scpm1 · Weighted set covering

What is the minimum cost of covering all 5,000 rows of this [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_scpm1.html)? There are 500,000 binary variables, one per column, and 5,000 covering constraints. Shunji Umetani submitted this randomly generated instance. Column costs are integers from 1 to 100.

Let $S_j$ be the rows covered by column $j$ and $c_j$ its cost. The problem is

$$
\min \sum_j c_j x_j
\quad\text{subject to}\quad
\sum_{j:\,i\in S_j} x_j \ge 1 \quad \text{for every row } i,
\qquad x_j\in\{0,1\}.
$$

As of 16 December 2026, MIPLIB lists scpm1 as open. Its v38 objective is **540.0**. The solution history records a [cover of cost 537](https://miplib.zib.de/downloads/solutions/scpm1/8/scpm1.sol.gz) submitted by Yuya Hattori and Masaaki Hirose on 16 October 2024. Both the displayed and exact objective columns give 537. The authors restricted their search to the cheapest columns and used a local search heuristic with row weighting.

The [LLM4MIP comparison](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reports the same primal value of **537** and a numerical lower bound of **416**. The study separately reports an exact lower-bound certificate for **414**. The argument for 416 relies on a numerical solver result after reduced-cost filtering.

One research direction is to seek an independently checkable proof that no cover costs at most 415. The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/scpm1/EVIDENCE.md) provide a starting point for reconstructing the reduced problem. On the primal side, any cover costing at most 536 would improve the published submission.

**Source review pending.** Solution 8 reports 537, below the v38 headline.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_scpm1.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/scpm1/8/scpm1.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/scpm1` or `./run.sh --modal problems/scpm1`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
