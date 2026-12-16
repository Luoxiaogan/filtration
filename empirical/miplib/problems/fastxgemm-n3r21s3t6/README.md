# fastxgemm-n3r21s3t6 · Fast matrix multiplication

How closely can a cyclic construction with 21 scalar multiplications reproduce the product of two $3\times3$ matrices? Ordinary matrix multiplication uses 27 scalar multiplications. This [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_fastxgemm-n3r21s3t6.html) has 18,684 variables, including 378 binary variables, and 219,368 constraints.

The model minimizes $1000E+3K$, where $E$ measures the total absolute error in the multiplication tensor and $3K$ counts nonzero factor coefficients. An exact multiplication algorithm requires $E=0$. The support penalty rewards sparse constructions and does not directly measure the number of additions needed to implement them.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **2,147**. The [September 2026 submission](https://miplib.zib.de/downloads/solutions/fastxgemm-n3r21s3t6/6/fastxgemm-n3r21s3t6.sol.gz) improved on the previous value of 2,168.

[LLM4MIP](https://llm4mip.github.io/instances/details/fastxgemm-n3r21s3t6/source.md) researchers Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report the same primal value. They removed two singleton terms from the rank-23 cyclic construction in [Ballard et al., Appendix B](https://arxiv.org/abs/1801.00843v1). The resulting construction misses two diagonal tensor entries and has $E=2$ and $K=49$, giving $2000+147=2147$.

LLM4MIP also reports a **lower bound of 93**, based in part on excluding exact constructions with $K=30$. That bound has not been independently verified here.

One promising direction is to allow one new nonzero position outside the incumbent’s 49 support locations while permitting deletions and sign changes elsewhere. LLM4MIP reports that restricting changes to the existing support ruled out an improvement, but the enlarged search remains unresolved.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_fastxgemm-n3r21s3t6.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/fastxgemm-n3r21s3t6/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/fastxgemm-n3r21s3t6/6/fastxgemm-n3r21s3t6.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/fastxgemm-n3r21s3t6` or `./run.sh --modal problems/fastxgemm-n3r21s3t6`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
