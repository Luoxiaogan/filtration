# neos-3691541-lonja · Assignment with group targets

How small can the total assignment cost be when 100 items are distributed among at most 15 of 100 groups? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-3691541-lonja.html) has 10,300 variables, including 10,200 binary variables, and 10,320 constraints. MIPLIB classifies it as `neos-pseudoapplication-13`.

Each item belongs to exactly one group. Fifteen groups have positive weight targets, and at most six groups may deviate from their targets. Consequently, at least nine positive targets must be met exactly by disjoint subsets of items.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **$-0.02423512637$**, marked with an asterisk. The history displays **$-0.0242351$** for [Caihua Chen’s submission](https://miplib.zib.de/downloads/solutions/neos-3691541-lonja/5/neos-3691541-lonja.sol.gz) of 6 December and reports a constraint violation of $8.3\times10^{-6}$.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-3691541-lonja/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a zero-tolerance feasible objective of **$0.0918239856$**. Their September analysis found that an earlier MIPLIB submission with objective $-0.00744145058$ violated 73 constraints under exact arithmetic. That analysis predates Chen’s submission. LLM4MIP reports no global dual value. Its numerical solver bounds remain unverified.

One promising direction is to generate additional exact subsets for the positive targets using column generation. LLM4MIP found that only 14 of the 15 positive targets are individually attainable. Its finite catalogue leaves open whether other combinations of disjoint subsets can substantially reduce the cost while preserving exact feasibility.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-3691541-lonja.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-3691541-lonja/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/neos-3691541-lonja/5/neos-3691541-lonja.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-3691541-lonja` or `./run.sh --modal problems/neos-3691541-lonja`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
