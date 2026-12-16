# fastxgemm-n3r22s4t6 · Fast matrix multiplication

How accurately can two $3\times3$ matrices be multiplied using just 22 scalar multiplications? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_fastxgemm-n3r22s4t6.html) uses the [formulation of Laurent Sorber and Marc Van Barel](https://github.com/lsorber/fast-matrix-multiplication/blob/master/latex/fast-matrix-multiplication.pdf). It has 19,539 variables, including 396 binary variables, and 229,742 constraints.

The model minimizes $1000E+3K$, where $E$ measures the residual error in the matrix multiplication tensor and $K$ counts nonzero coefficient locations in the cyclic representation. An exact multiplication scheme would have $E=0$.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **1,150**. Its submission history improved from 1,171.000 to 1,150.000 in September 2026. The [latest solution](https://miplib.zib.de/downloads/solutions/fastxgemm-n3r22s4t6/7/fastxgemm-n3r22s4t6.sol.gz) is credited to Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye.

Their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/fastxgemm-n3r22s4t6/source.md) report a primal value of **1,150** and a lower bound of **90**. The lower bound has not been independently verified here. The team removed one singleton term from the rank-23 cyclic decomposition in [Ballard et al., Appendix B](https://arxiv.org/abs/1801.00843v1), obtaining $E=1$ and $K=50$.

One promising direction is to search for a pattern with $E=1$ and $K\leq49$. LLM4MIP reports that changing signs or deleting coefficients within either of its two existing supports cannot improve the objective. Allowing new coefficient locations while reorganizing several terms could reach patterns outside those neighborhoods. Whether an exact 22-product scheme exists under the model's restrictions also remains open.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_fastxgemm-n3r22s4t6.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/fastxgemm-n3r22s4t6/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/fastxgemm-n3r22s4t6/7/fastxgemm-n3r22s4t6.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/fastxgemm-n3r22s4t6` or `./run.sh --modal problems/fastxgemm-n3r22s4t6`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
