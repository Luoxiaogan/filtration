# nj3 · Electoral district design

How small can the total weight of edges crossing district boundaries be? Partition the graph into 12 connected electoral districts, each with a population between $696{,}025$ and $769{,}290$. The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_nj3.html) has 85,224 variables, including 14,280 binary variables, and 118,986 constraints. Its symmetry-breaking constraints restrict how districts can be labelled.

As of 16 December 2026, MIPLIB lists `nj3` as open, with a v38 primal value of **370.3666467488**. The solution history displays **370.3666** for both the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/nj3/7/nj3.sol.gz) and the [submission by Ed Rothberg](https://miplib.zib.de/downloads/solutions/nj3/6/nj3.sol.gz).

Earlier, [LLM4MIP](https://llm4mip.github.io/instances/details/nj3/source.md) researchers Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reported a feasible objective of **382.0606208032**. They transferred a partition from `nj2` by swapping district labels, then improved it through local search. Their [evidence notes](https://llm4mip.github.io/instances/details/nj3/EVIDENCE.md) describe feasibility checks on the original model. They claim no new nontrivial global lower bound. A full-model run returned a numerical lower bound of **19.284562911019115**, without an independent proof.

One direction is to revisit the newer MIPLIB partitions using larger district exchanges. LLM4MIP found no improvement around its earlier partition when repartitioning connected groups of three or four districts with one fixed anchor per district. Allowing two former anchors to share a district would open up previously excluded partitions. Can such an exchange bring the objective below $370.3666467488$?

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_nj3.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/nj3/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/nj3/7/nj3.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/nj3` or `./run.sh --modal problems/nj3`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
