# neos-3355323-arnon · Feasibility of rank assignments

Can 144 integer ranks be assigned values in $\{1,\ldots,11\}$ so that all the required comparisons and pattern constraints hold? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-3355323-arnon.html), submitted by Jeff Linderoth, has 10,248 variables, including 10,104 binary variables, and 21,216 constraints. The objective is identically zero. Any feasible assignment would therefore be optimal.

As of 16 December 2026, MIPLIB lists the problem as open. Release 38 gives no primal value, and the solution history contains no submissions. A feasible assignment or a proof of infeasibility would settle the question.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-3355323-arnon/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye describe a reduction to an ordering problem. The ranks form 24 chains of six elements each. The researchers identified 1,248 forbidden assignments to groups of six comparisons and 36 families of pattern constraints. Both a search using difference constraints and a Boolean satisfiability formulation ended without a feasible assignment or an infeasibility proof. LLM4MIP reports neither a primal value nor a numerical dual bound.

One direction is to exploit the limited range of each rank. Enumerate the admissible assignments within each chain, then use comparisons between chains to eliminate incompatible combinations. The [published implementation references](https://llm4mip.github.io/instances/details/neos-3355323-arnon/EVIDENCE.md) provide a starting point for relating any surviving assignment back to the original model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-3355323-arnon.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-3355323-arnon/source.md)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-3355323-arnon` or `./run.sh --modal problems/neos-3355323-arnon`. The original instance is available in the sandbox at `/app/model.mps.gz`.
