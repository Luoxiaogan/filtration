# cdc7-4-3-2 · Constant-dimension codes

How many three-dimensional subspaces of $\mathbb F_2^7$ can we select if every two distinct subspaces intersect in dimension at most one? The maximum is denoted by $A_2(7,4;3)$. A code of size 381 would give a binary $q$-analog of the Fano plane.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_cdc7-4-3-2.html) has 11,811 binary variables, 14,478 set-packing constraints and 259,842 nonzero coefficients. Each variable selects a candidate subspace. The model minimizes the negative of the code size, so larger codes give smaller objectives.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **−333.0**. The [reference solution](https://miplib.zib.de/downloads/solutions/cdc7-4-3-2/11/cdc7-4-3-2.sol.gz), submitted by Alfonso Gippini Requeijo on 28 August 2026, cites the [333-word construction](https://arxiv.org/abs/1708.06224) of Daniel Heinlein, Michael Kiermaier, Sascha Kurz and Alfred Wassermann.

[LLM4MIP](https://llm4mip.github.io/instances/details/cdc7-4-3-2/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal objective of **−307** and a dual bound of **−381**. The latter has not been independently verified here. The authors report ruling out improving exchanges through $4\to5$ for their 307-word code. Their $5\to6$ search remained incomplete.

Can we reach 334 codewords? One direction is to study exchanges around the 333-word construction. Group candidate subspaces by which selected codewords they conflict with, then look for mutually compatible candidates that outnumber the codewords they would displace.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_cdc7-4-3-2.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/cdc7-4-3-2/source.md) · [Historical solution 11](https://miplib.zib.de/downloads/solutions/cdc7-4-3-2/11/cdc7-4-3-2.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/cdc7-4-3-2` or `./run.sh --modal problems/cdc7-4-3-2`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
