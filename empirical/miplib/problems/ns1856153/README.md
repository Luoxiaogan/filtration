# ns1856153 · Sensor placement

How small can the objective of this sensor placement model be while maintaining connectivity? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ns1856153.html), originally collected for MIPLIB 2010, has 11,998 variables, including 11,956 binary and 42 continuous variables, and 35,407 constraints.

As of 16 December 2026, MIPLIB lists the minimization problem as open. Its v38 primal value is **34.0165195190948**. The solution history displays **34.01652** for [Caihua Chen’s submission](https://miplib.zib.de/downloads/solutions/ns1856153/6/ns1856153.sol.gz) of 6 December 2026. It reports a row violation of $5\times10^{-5}$ and leaves the exact objective column blank.

[LLM4MIP](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports an earlier primal value of **34.01697312588408** and a numerical lower bound of **32.6971654879775**. The researchers replaced the staged connectivity constraints with an equivalent formulation requiring an edge across every nontrivial cut. They obtained the numerical bound by branch-and-cut and separately reported a combinatorial lower bound of $7936/707$. The numerical bound remains unverified here.

One direction is to strengthen the connection between sensor positions and the edges crossing each cut. For a candidate objective cutoff, derive which edges can still connect the two sides given the allowable coordinate ranges. Cuts that exclude impossible crossings could tighten the relaxation and help establish a stronger lower bound.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ns1856153.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/ns1856153/6/ns1856153.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ns1856153` or `./run.sh --modal problems/ns1856153`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
