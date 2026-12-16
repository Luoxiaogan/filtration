# bley_xs1noM · Network dimensioning

What is the minimum cost of installing enough link capacity to route every demand along a single path? Each link has a finite set of capacity choices. The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_bley_xs1noM.html), submitted by A. Bley, has 3,243 variables, including 2,360 binary and 883 general integer variables, and 3,290 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **3,855,895.859999944**. The solution history displays the rounded objective **3,855,896** for both the September submission by the LLM4MIP team and the [December submission by Caihua Chen](https://miplib.zib.de/downloads/solutions/bley_xs1noM/6/bley_xs1noM.sol.gz).

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/bley_xs1noM/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a feasible objective of **3,855,895.86**. They transferred [Robert Ashford and Alkis Vazacopoulos’s solution](https://miplib.zib.de/downloads/solutions/bley_xs1/8/bley_xs1.sol.gz) from the related instance `bley_xs1` and checked that it satisfies the tighter variable bounds here.

The team also identified 349 constraints of the form $10^{20}\sum_i z_i \ge x$, where the $z_i$ are binary and $0\le x\le100$. Replacing $10^{20}$ with $100$ preserves integer feasibility and strengthens the relaxation. They report a numerical lower bound of **3,344,924.0428** after this change. That bound has not been independently verified here.

One direction is to derive capacity inequalities for cuts separating groups of demand endpoints. Accounting for unsplittable demands and discrete capacity choices together could strengthen the lower bound beyond what coefficient tightening alone achieves.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_bley_xs1noM.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/bley_xs1noM/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/bley_xs1noM/6/bley_xs1noM.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/bley_xs1noM` or `./run.sh --modal problems/bley_xs1noM`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
