# pb-grow22 · Binary optimization

How small can the objective of this binary linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_pb-grow22.html) has 25,124 binary variables, 1,320 constraints and 154,694 nonzero coefficients. MIPLIB classifies it as a knapsack and equation knapsack problem. The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/pb-grow22/source.md) identify it as a fixed-point conversion of the Netlib linear program `grow22` for pseudo-Boolean optimization.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal objective is **$-449544.0$**. The [reference solution](https://miplib.zib.de/downloads/solutions/pb-grow22/14/pb-grow22.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt is dated 9 November 2026. The solution history gives $-449544$ in both the reported and exact objective columns. A later submission by Ed Rothberg has objective $-449542$.

In September 2026, the [LLM4MIP](https://llm4mip.github.io/) team, including Madeleine Udell, reported the then-public primal of $-449536$ and a numerical lower bound of $-449546$. The authors did not obtain a complete proof of that bound. The newer MIPLIB primal leaves just two objective units between the published incumbent and the reported lower bound.

LLM4MIP also identified 17,909 groups of interchangeable binary variables. Each group can be replaced by a bounded integer counting how many members are selected, preserving the objective and constraints.

One direction is to use this reduced model to decide whether a feasible solution with objective $z\leq -449545$ exists. A solution would improve the incumbent. A checkable proof of infeasibility at that cutoff would establish optimality for the integer-valued objective.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_pb-grow22.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/pb-grow22/source.md) · [Historical solution 14](https://miplib.zib.de/downloads/solutions/pb-grow22/14/pb-grow22.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/pb-grow22` or `./run.sh --modal problems/pb-grow22`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
