# scpj4scip · Weighted set covering

What is the minimum cost of covering all 1,000 rows? This [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_scpj4scip.html), submitted by Shunji Umetani, has 99,947 binary variables and 999,893 nonzero matrix entries. Each column covers a subset of the rows and has an integer cost between 1 and 100.

Writing $A$ for the incidence matrix and $c$ for the column costs, the problem is

$$
\min \{c^\top x : Ax \geq \mathbf{1},\ x \in \{0,1\}^{99947}\}.
$$

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **128**. The submission history records successive objectives of 133, 132, 129 and 128. Yuji Koguma obtained the [published solution](https://miplib.zib.de/downloads/solutions/scpj4scip/4/scpj4scip.sol.gz) using tabu search in September 2020.

[LLM4MIP](https://llm4mip.github.io/instances/details/scpj4scip/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports the same primal value of **128** and a lower bound of **107**. The authors describe a dominance reduction to 6,510 columns and a branching argument using integer-scaled dual solutions to exclude costs through 106. Their search to exclude 107 remained incomplete. The reported lower bound has not been independently verified here.

One direction is to strengthen the relaxation on the reduced instance with cutting planes before branching on the feasibility of $c^\top x \leq 107$. Excluding that target would raise the integer lower bound to 108. On the primal side, any feasible cover costing at most 127 would improve the published solution.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_scpj4scip.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/scpj4scip/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/scpj4scip/4/scpj4scip.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/scpj4scip` or `./run.sh --modal problems/scpj4scip`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
