# neos-1420546 · Mixed binary optimization

How small can the objective of this mixed binary linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-1420546.html) has 26,055 variables, including 1,125 binary and 24,930 continuous variables, and 12,671 constraints. MIPLIB identifies it as a NEOS Server submission imported from the MIPLIB 2010 submissions. It gives no further application description.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **22936.28497777**. The solution history displays **22936.28** for submissions by [Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/neos-1420546/6/neos-1420546.sol.gz) and [Ed Rothberg](https://miplib.zib.de/downloads/solutions/neos-1420546/5/neos-1420546.sol.gz). The displayed precision does not establish whether their objectives agree exactly.

[LLM4MIP](https://llm4mip.github.io/), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal value of **22936.28497777**. Its [research notes](https://llm4mip.github.io/instances/details/neos-1420546/source.md) give the more detailed value $22936.284977769999$ and report an independently replayed rational lower bound of **22629.32917678247**, stronger than the numerical solver bound of $22618.025646072001$. The [published evidence](https://llm4mip.github.io/instances/details/neos-1420546/EVIDENCE.md) has not been independently checked here. Optimality remains open.

One direction is to exploit the 125 set-partitioning constraints. Each requires exactly one choice among its binary variables. Investigate whether the remaining mixed binary constraints rule out pairs of choices across different rows. Valid inequalities derived from these conflicts could strengthen the relaxation and raise the lower bound.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-1420546.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-1420546/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/neos-1420546/6/neos-1420546.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-1420546` or `./run.sh --modal problems/neos-1420546`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
