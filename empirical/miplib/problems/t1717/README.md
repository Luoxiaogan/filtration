# t1717 · Vehicle scheduling

What is the minimum cost of a vehicle schedule for Berlin’s Telebus dial-a-ride service for people with disabilities? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_t1717.html) has 73,885 binary variables, 551 set-partitioning constraints and 325,689 nonzero coefficients.

Each variable selects a candidate route. If $S_j$ is the set of requests served by route $j$ and $c_j$ its cost, the problem is to minimize $\sum_j c_j x_j$ subject to $\sum_{j:\,i\in S_j}x_j=1$ for every request $i$, with $x_j\in\{0,1\}$.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **151,853**. Barry Zhang, Tianyi Peng and Elle Najt submitted the [corresponding solution](https://miplib.zib.de/downloads/solutions/t1717/9/t1717.sol.gz) on 9 November 2026. The preceding entry, submitted by Yuji Shinano in 2020, had objective **158,260**.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/t1717/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **158,260** after canonicalizing an earlier public solution. They report a numerical global lower bound of **137,323.70814993372** and a separate exact lower-bound certificate for **135,070**. Neither bound has been independently verified here.

One direction is to revisit route exchange using the November solution. Identify groups of selected routes linked by inexpensive alternatives that serve requests across several groups. Reoptimize those groups jointly, retaining only the cheapest route for each identical set of requests. A schedule below 151,853 would improve the published primal. Exhausting any one such neighborhood would establish only local optimality.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_t1717.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/t1717/source.md) · [Historical solution 9](https://miplib.zib.de/downloads/solutions/t1717/9/t1717.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/t1717` or `./run.sh --modal problems/t1717`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
