# neos-5041822-cockle · Mixed-binary optimization

How small can the objective of this mixed-integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-5041822-cockle.html) has 227,668 variables, including 149,313 binary and 78,355 continuous variables, and 546,733 constraints. MIPLIB classifies 454,932 of the constraints as precedence constraints. It gives no further description of the underlying application.

As of 16 December 2026, MIPLIB lists the minimization problem as open. Its version 38 primal value is **5,724,245.704462583**. The solution history displays the rounded objective **5,724,246** for both [Caihua Chen’s December 2026 submission](https://miplib.zib.de/downloads/solutions/neos-5041822-cockle/4/neos-5041822-cockle.sol.gz) and Edward Rothberg’s December 2019 submission. Neither entry gives an exact objective in the history table.

In September 2026, Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reported a primal value of **5,724,245.653988138** and a global lower bound of **5,701,917.817099073** in their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-5041822-cockle/source.md). They attribute the small primal change to numerical polishing. The lower numerical value alone does not establish a substantive improvement over MIPLIB’s reference. The reported lower bound has not been independently certified here.

One direction is to extend LLM4MIP’s work on block-value constraints. Identify precedence relations that couple blocks and derive inequalities bounding their joint contribution to the objective. Such inequalities could strengthen the lower bound by ruling out combinations of block decisions that are locally attractive but mutually incompatible.

**Source review pending.** LLM4MIP reports a lower numerical objective than the MIPLIB reference. The two require a common check.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-5041822-cockle.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-5041822-cockle/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/neos-5041822-cockle/4/neos-5041822-cockle.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-5041822-cockle` or `./run.sh --modal problems/neos-5041822-cockle`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
