# nj1 · Electoral district design

How small can the total weighted boundary between electoral districts be? Partition 595 geographic units into 12 connected districts, each with a population within approximately $5\%$ of the ideal size of $8{,}791{,}894/12$.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_nj1.html), contributed by Jonathan Eckstein, has 78,084 variables, including 14,280 binary and 63,804 continuous variables, and 97,579 constraints. The model uses flows to enforce connectivity and includes symmetry-breaking constraints.

As of 16 December 2026, MIPLIB lists the minimization problem as open, with a v38 primal value of **370.3666467488**. Its solution history displays **370.3666** for submissions by [Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/nj1/6/nj1.sol.gz), [Ed Rothberg](https://miplib.zib.de/downloads/solutions/nj1/5/nj1.sol.gz) and [Caihua Chen](https://miplib.zib.de/downloads/solutions/nj1/4/nj1.sol.gz). The displayed precision does not distinguish their objectives.

Earlier, [LLM4MIP](https://llm4mip.github.io/instances/details/nj1/source.md) authors Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye [reported a feasible partition](https://llm4mip.github.io/instances/details/nj1/EVIDENCE.md) of **382.0606208032**. They found no improvement when repartitioning 21 adjacent district pairs, 39 connected triples and 67 connected quadruples around that partition. The triple and quadruple searches kept one designated unit per district in place. The authors report no new strict global lower bound.

One direction is to revisit connected groups of four districts around the newer MIPLIB solutions, allowing two formerly separate anchor units to enter the same district. This would explore partitions excluded by the earlier searches. A feasible partition below $370.3666467488$ would improve the published primal value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_nj1.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/nj1/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/nj1/6/nj1.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/nj1` or `./run.sh --modal problems/nj1`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
