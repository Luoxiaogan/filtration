# neos-4232544-orira · Mixed-integer minimization

How small can the objective of this mixed-integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-4232544-orira.html), submitted by Jeff Linderoth, has 87,060 variables and 180,600 constraints. Of the variables, 38,280 are binary, 5,700 are general integers and 43,080 are continuous. MIPLIB gives no application description.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **5,538,597.399999999**. The solution history displays a rounded objective of **5,538,597** for [Mars Davletshin’s submission](https://miplib.zib.de/downloads/solutions/neos-4232544-orira/8/neos-4232544-orira.sol.gz) of 10 October 2024, obtained using large neighborhood search. The same entry reports a constraint violation of $0.9999998$ and an “Exact” value of $1.000000\times10^{100}$. The feasibility of this submission deserves particular scrutiny.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-4232544-orira/source.md) of 27 September 2026, Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **5,547,858.8** and a dual lower bound of **5,099,038.414253532**. They describe the problem as unresolved. The reported lower bound has not been independently verified here.

One useful direction is to investigate whether the MIPLIB objective survives a feasibility repair. Fix the discrete decisions to nearby integers and reoptimize the continuous variables. If that fails, selectively release discrete decisions involved in conflicting constraints. A strictly feasible solution near the published objective would clarify the primal target for further research.

**Source review pending.** The submission table has different values in the reported and exact columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-4232544-orira.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-4232544-orira/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/neos-4232544-orira/8/neos-4232544-orira.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-4232544-orira` or `./run.sh --modal problems/neos-4232544-orira`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
