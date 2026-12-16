# n3707 · Fixed-charge transportation

What is the minimum cost of meeting demand when each shipping route incurs both a fixed charge for opening it and a variable cost for the quantity shipped?

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_n3707.html), contributed by J. Aronson, has 5,000 binary route decisions, 5,000 continuous flow variables and 5,150 constraints. The challenge is to choose which routes to open while balancing supply and demand.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **1,148,245.0**, from a [solution](https://miplib.zib.de/downloads/solutions/n3707/7/n3707.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt dated 9 November. The solution history gives 1,148,245 in both the displayed and exact objective columns. A later submission dated 6 December reports 1,164,198.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/n3707/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal of **1,185,209** after jointly changing route connections and repairing flows. They report a lower bound of **1,102,426** from transportation star pricing, rounding $1{,}102{,}425.083897$ upward using their argument that an integer optimum exists. This bound has not been independently verified here.

One direction is to search for coordinated changes across several suppliers and customers in the MIPLIB solution. Closing an expensive route may require opening several others. Reoptimizing flows over those routes together could reveal savings that individual route exchanges miss. A feasible solution costing less than $1{,}148{,}245$ would improve the listed primal.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_n3707.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/n3707/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/n3707/7/n3707.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/n3707` or `./run.sh --modal problems/n3707`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
