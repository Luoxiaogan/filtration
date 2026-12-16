# d20200 · Multiple-choice knapsack

How small can the total cost be when exactly one option must be selected from each of 200 groups, subject to 1,302 shared knapsack constraints? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_d20200.html) has 4,000 binary variables, 1,502 constraints and 189,389 nonzero coefficients. It comes from the COR@L test set via MIPLIB 2010. Its original application is unknown.

As of 16 December 2026, the minimum remains open. MIPLIB v38 publishes a best primal value of **12,236.0**. The solution history displays **12,236** for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/d20200/5/d20200.sol.gz) dated 9 November 2026.

[LLM4MIP](https://llm4mip.github.io/instances/details/d20200/source.md) reports an earlier primal value of **12,237**, from [Mars Davletshin’s solution](https://miplib.zib.de/downloads/solutions/d20200/4/d20200.sol.gz), and a solver lower bound of **12,232**. The authors separately report a rational Lagrangian lower bound of **12,230**. Their search for solutions of cost at most 12,232 left 33 subtrees unresolved. That study does not establish a bound of **12,233**.

One direction is to revisit those subtrees with cuts that exclude combinations of choices exceeding a shared capacity. Proving that every remaining branch exceeds 12,232 would establish a lower bound of 12,233 by integrality. A feasible selection costing at most 12,235 would improve the current primal record.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_d20200.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/d20200/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/d20200/5/d20200.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/d20200` or `./run.sh --modal problems/d20200`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
