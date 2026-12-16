# graph40-20-1rand · Packing cuts in an undirected graph

Can this 40-vertex graph accommodate 16 pairwise edge-disjoint nonempty cuts, or is 15 the maximum? A cut consists of all edges crossing between a vertex subset and its complement. The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_graph40-20-1rand.html) minimizes the negative of the number of cuts packed. It has 31,243 binary variables, 99,067 constraints and 345,557 nonzero coefficients.

As of 16 December 2026, MIPLIB lists the instance as open, with a v38 primal value of $-15$. The submission history reports $-14$ in 2018 and $-15$ for the [2019 solution](https://miplib.zib.de/downloads/solutions/graph40-20-1rand/2/graph40-20-1rand.sol.gz) by Robert Ashford and Alkis Vazacopoulos.

[LLM4MIP](https://llm4mip.github.io/instances/details/graph40-20-1rand/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a simpler feasible solution with the same objective. The MIPLIB solution uses 14 singleton cuts and one two-vertex cut. LLM4MIP found 15 independent vertices, whose singleton cuts share no edges.

[Bergner, Lübbecke and Witt](https://doi.org/10.1145/2851492) report an optimum of 15 cuts for a related random graph. As [LLM4MIP explains](https://llm4mip.github.io/instances/details/graph40-20-1rand/EVIDENCE.md), the identity of that graph with the MIPLIB graph remains unconfirmed. LLM4MIP records no numerical dual bound for this instance.

One approach is to bound how many singleton cuts can coexist with each choice of larger cuts. Every endpoint of an edge used by a larger cut is unavailable for a singleton cut. The independence number of the remaining graph then bounds the number of singleton cuts that can be added.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_graph40-20-1rand.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/graph40-20-1rand/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/graph40-20-1rand/2/graph40-20-1rand.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/graph40-20-1rand` or `./run.sh --modal problems/graph40-20-1rand`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
