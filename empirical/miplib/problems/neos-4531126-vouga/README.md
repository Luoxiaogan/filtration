# neos-4531126-vouga · Binary optimization

How small can the objective be when every decision variable is exactly zero or one? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-4531126-vouga.html) has 169,996 binary variables and 7,694 constraints. Its structure includes set partitioning, bin packing and cardinality constraints. MIPLIB gives no application description.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **13,216.63396836053**. The submission history displays **13,216.63** for the [January 2025 solution](https://miplib.zib.de/downloads/solutions/neos-4531126-vouga/4/neos-4531126-vouga.sol.gz), with an integrality violation of $6\times10^{-7}$ and a constraint violation of $1.78\times10^{-5}$. The Exact column reads `1.000000e+100`. An [earlier solution](https://miplib.zib.de/downloads/solutions/neos-4531126-vouga/3/neos-4531126-vouga.sol.gz) by Michael Winkler is listed at **525,030.88**, with zero reported violations.

[LLM4MIP](https://llm4mip.github.io/instances/details/neos-4531126-vouga/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal value of **525,030.8846193** and a global lower bound of **524,657.381878**. The researchers used branch-and-price with dynamic programming for pricing. They excluded the much smaller objective as a large-$M$ tolerance artifact.

The reported lower bound exceeds the MIPLIB primal. The two cannot both hold for the same minimization problem under exact feasibility. Neither claim has been independently verified here.

A useful first step is to identify which large-$M$ constraints become violated when the 2025 submission is rounded to binary decisions. Deriving tighter coefficients for those constraints could help distinguish genuine improvements from numerical artifacts.

**Source review pending.** The reported bound is above the MIPLIB value. Resolve the discrepancy before interpreting any gap. The submission table has different values in the reported and exact columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-4531126-vouga.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-4531126-vouga/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/neos-4531126-vouga/4/neos-4531126-vouga.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-4531126-vouga` or `./run.sh --modal problems/neos-4531126-vouga`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
