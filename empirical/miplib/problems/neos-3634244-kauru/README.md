# neos-3634244-kauru · Equitable minimax clustering

How small can the worst within-cluster cost be when 175 entities are partitioned into 25 clusters of exactly seven? Each pair has two directed costs. The objective is to minimize the largest cost in either direction among all pairs assigned to the same cluster.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-3634244-kauru.html), submitted by Jeff Linderoth, has 4,376 variables, including 4,375 binary variables and one continuous variable, and 761,450 constraints.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **1398.014670518538**. Its solution history displays **1398.015** for [Michael Winkler’s 2022 submission](https://miplib.zib.de/downloads/solutions/neos-3634244-kauru/2/neos-3634244-kauru.sol.gz), **1398.016** in the Exact column and an integrality violation of $7\times10^{-7}$.

[LLM4MIP](https://llm4mip.github.io/instances/details/neos-3634244-kauru/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, recovered the clustering structure and reconstructed a strictly integral solution from the public incumbent. The authors report an objective of **1398.0156859**, with zero constraint, bound and integrality violations. They claim no incumbent improvement and report no new global lower bound.

One promising direction is to resolve feasibility at $t=1397.4872804$. Join two entities whenever either directed cost exceeds $t$. The resulting graph has 7,725 edges. A feasible partition is precisely a proper 25-coloring with seven vertices of each color.

LLM4MIP’s search at this threshold remained inconclusive. A branch-and-price approach could generate independent sets of size seven as needed, avoiding the memory cost of enumerating them all. A feasible coloring would improve the listed primal, while a proof of infeasibility would establish $\mathrm{OPT}>t$.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-3634244-kauru.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-3634244-kauru/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/neos-3634244-kauru/2/neos-3634244-kauru.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-3634244-kauru` or `./run.sh --modal problems/neos-3634244-kauru`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
