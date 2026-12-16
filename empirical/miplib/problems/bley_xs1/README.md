# bley_xs1 · Network dimensioning

What is the minimum cost of installing enough link capacity to route every demand along a single path? Each link has a finite set of capacity choices, and demands cannot be split across paths. The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_bley_xs1.html), submitted by A. Bley, has 3,243 variables, including 2,360 binary and 883 general integer variables, and 3,290 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **3,855,895.859999982**. The solution history displays **3,855,896** for [solution 8](https://miplib.zib.de/downloads/solutions/bley_xs1/8/bley_xs1.sol.gz), submitted by Robert Ashford and Alkis Vazacopoulos on 30 September 2025.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/bley_xs1/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a feasible objective of **3,855,895.86** and a global lower bound of **3,532,608.74061**. The lower bound has not been independently verified here.

LLM4MIP also reports that a search over groups of paths appeared to reduce the cost by about $0.099$. Inspection revealed two deviations from integrality and four constraint residuals near $9.63 \times 10^{-7}$. Rounding the integer variables restored feasibility at the original cost. The model contains coefficients as large as $10^{20}$.

One direction is to strengthen the lower bound using network cuts. For each cut, identify combinations of link capacities that cannot carry the demands crossing it. Inequalities excluding those combinations could tighten the relaxation while preserving every feasible routing.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_bley_xs1.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/bley_xs1/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/bley_xs1/8/bley_xs1.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/bley_xs1` or `./run.sh --modal problems/bley_xs1`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
