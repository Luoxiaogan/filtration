# snp-10-004-052 · Supply network planning

How small can the objective of this supply network planning model be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_snp-10-004-052.html) has 538,777 variables, including 815 binary, 815 general integer and 537,147 continuous variables, and 300,348 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal objective is **5906642753.448203**. The solution history displays the rounded value **5906642753** for both [Itamar Zernitsky’s submission](https://miplib.zib.de/downloads/solutions/snp-10-004-052/4/snp-10-004-052.sol.gz) of 26 November and [Caihua Chen’s submission](https://miplib.zib.de/downloads/solutions/snp-10-004-052/5/snp-10-004-052.sol.gz) of 6 December. Those entries alone cannot establish which solution has the smaller objective.

[LLM4MIP](https://llm4mip.github.io/instances/details/snp-10-004-052/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a strictly feasible rational solution with archived objective $5906642753.44879653706486474742953574151232792$. Its research notes report a numerical solver lower bound of $5906641320.228776$ and a separate, independently replayed rational lower bound displayed as $5906577753.2988272$. The stronger numerical bound remains uncertified. Neither bound establishes optimality.

One direction is to exploit the small proportion of discrete variables. Fixing them leaves a continuous linear program. Can dual solutions of these subproblems yield Benders cuts that strengthen the lower bound across many integer assignments? A useful first target would be to recover more of the numerical lower bound with independently checkable rational evidence.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_snp-10-004-052.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/snp-10-004-052/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/snp-10-004-052/5/snp-10-004-052.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/snp-10-004-052` or `./run.sh --modal problems/snp-10-004-052`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
