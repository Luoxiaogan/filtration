# ds-big · Bus driver duty scheduling

What is the minimum cost of a set of bus driver duties that covers each required piece of work exactly once? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ds-big.html), submitted by Steffen Weider and imported from MIPLIB 2010, has 174,997 binary variables and 1,042 set partitioning constraints.

Each variable selects a candidate duty. With duty costs $c_j$ and a coverage matrix $A$, the problem is to minimize $c^\top x$ subject to $Ax=\mathbf{1}$ and $x_j\in\{0,1\}$.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **187.3335805**. The solution history displays **187.3336** for the [submission](https://miplib.zib.de/downloads/solutions/ds-big/8/ds-big.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt dated 9 November 2026.

In their October [LLM4MIP research notes](https://llm4mip.github.io/instances/details/ds-big/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **194.49841415** and a numerical lower bound of **178.14457882305123**. They obtain the latter by taking the minimum across an exhaustive partition based on dummy counts and parity. They separately report exact certificates for a weaker lower bound of **118.008983109**. Neither result has been independently verified here.

One direction is to identify the partition classes that determine the numerical minimum and derive stronger inequalities for those classes. A global improvement requires accounting for every remaining class. On the primal side, a feasible schedule costing less than 187.3335805 would improve the published MIPLIB value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ds-big.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ds-big/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/ds-big/8/ds-big.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ds-big` or `./run.sh --modal problems/ds-big`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
