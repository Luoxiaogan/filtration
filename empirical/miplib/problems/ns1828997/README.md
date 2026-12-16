# ns1828997 · Binary selection with pairwise costs

Can the objective be reduced to $7$ or less, or is $8$ optimal? This [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ns1828997.html) is a minimization problem with 27,275 binary variables, 81,725 constraints and 190,670 nonzero coefficients. It came from the NEOS Server through the MIPLIB 2010 submissions. Its original application is unknown.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 publishes a primal value of **7.99999999999967**. The solution history displays **8** for both Gerald Gamrath’s [COPT solution](https://miplib.zib.de/downloads/solutions/ns1828997/5/ns1828997.sol.gz) and the [local-search solution](https://miplib.zib.de/downloads/solutions/ns1828997/4/ns1828997.sol.gz) by Peng Lin, Shaowei Cai, Mengchuan Zou and Jinkun Lin.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/ns1828997/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **8**. Their audit found the local-search solution exactly feasible at $8$ and reproduced the published decimal from the COPT solution. They report no new numerical dual bound.

LLM4MIP reduced the model to 375 choices in 15 blocks. Each block requires exactly five of its 25 choices. There are 710 forbidden pairs and 2,058 pairs that incur a positive cost. Their SAT search for a solution of cost at most $7$ remained inconclusive.

One direction is to partition the search by the five choices in a highly connected block. For each case, propagate forbidden pairs and bound the unavoidable cost in neighboring blocks. Ruling out every case at the $7$ cutoff would establish optimality.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ns1828997.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ns1828997/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/ns1828997/5/ns1828997.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ns1828997` or `./run.sh --modal problems/ns1828997`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
