# fastxgemm-n3r23s5t6 · Fast matrix multiplication

How sparse can a cyclic algorithm for multiplying two $3\times3$ matrices be if it uses 23 scalar multiplications? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_fastxgemm-n3r23s5t6.html) has 20,394 variables, including 414 binary variables, and 240,116 constraints.

The [formulation by Laurent Sorber and Marc Van Barel](https://github.com/lsorber/fast-matrix-multiplication/blob/master/latex/fast-matrix-multiplication.pdf) uses coefficients in $\{-1,0,1\}$. This instance has five fixed terms and six cyclic triples. It minimizes the total number of nonzero factor coefficients plus a penalty for errors in the multiplication tensor. For an exact decomposition, the objective is $3K$, where $K$ counts nonzeros in the cyclic core. This measures sparsity before any reuse of intermediate sums.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **153.0**. The submission history displays **153.000** for three entries, each with 153 in the exact column, including [Manan Gupta’s submission](https://miplib.zib.de/downloads/solutions/fastxgemm-n3r23s5t6/8/fastxgemm-n3r23s5t6.sol.gz).

[LLM4MIP](https://llm4mip.github.io/instances/details/fastxgemm-n3r23s5t6/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal value of **153** from transcribing the construction in [Ballard et al., Appendix B](https://arxiv.org/abs/1801.00843v1). The authors also report a lower bound of **90** from a combinatorial argument excluding $K=29$. That bound has not been independently verified here.

Can an exact decomposition achieve $K\leq50$? One direction is to extend the argument to $K=30$. Classify how rows with exactly three nonzeros occupy the 23 multiplication positions, then test whether the remaining positions can satisfy all three cyclically related factors.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_fastxgemm-n3r23s5t6.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/fastxgemm-n3r23s5t6/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/fastxgemm-n3r23s5t6/8/fastxgemm-n3r23s5t6.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/fastxgemm-n3r23s5t6` or `./run.sh --modal problems/fastxgemm-n3r23s5t6`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
