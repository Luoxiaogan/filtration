# gsvm2rl9 · Ramp-loss support vector machine

How small can the regularized classification loss be on these 200 samples? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_gsvm2rl9.html) uses the GSVM2-RL formulation of [Hess and Brooks](https://scholarscompass.vcu.edu/ssor_pubs/6/). It has 801 variables, including 200 binary decisions, and 600 constraints.

The model minimizes
$$
\sum_j |u_j| + \sum_i C_i(\xi_i + 2z_i),
$$
where $u$ contains the kernel coefficients, $C_i$ weights the two classes, and $\xi_i \in [0,2]$ measures margin shortfall. Setting $z_i=1$ relaxes the margin requirement by 100 at a fixed cost of $2C_i$.

As of 16 December 2026, MIPLIB lists the instance as open. Its v38 primal is **7438.181021170049**. The submission history displays **7438.181** for the [solution](https://miplib.zib.de/downloads/solutions/gsvm2rl9/1/gsvm2rl9.sol.gz) submitted by Peng Lin and Shaowei Cai using [PartiMIP](https://doi.org/10.4230/LIPIcs.CP.2025.26).

[LLM4MIP research notes](https://llm4mip.github.io/instances/details/gsvm2rl9/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal of **7438.181167767967** after rounding the binary variables and reoptimizing the continuous variables. They attribute the difference to small integrality residuals amplified by the coefficient 100. Their reported global lower bound is **2289.659530409**. Neither bound has been independently verified here.

The authors report that changing at most eight binary decisions cannot reach the published MIPLIB target. This leaves room for smaller improvements over the rounded solution.

One promising direction is to strengthen the lower bound when at least one of the last 20 highly similar samples has $z_i=0$. The reported lower bound of **6093.430103120** applies only when all 20 have $z_i=1$.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_gsvm2rl9.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/gsvm2rl9/source.md) · [Historical solution 1](https://miplib.zib.de/downloads/solutions/gsvm2rl9/1/gsvm2rl9.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/gsvm2rl9` or `./run.sh --modal problems/gsvm2rl9`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
