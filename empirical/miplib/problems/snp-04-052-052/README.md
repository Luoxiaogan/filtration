# snp-04-052-052 · Supply network planning

How low can the total cost of a supply network plan be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_snp-04-052-052.html) is a minimization problem with 221,438 variables, including 4,546 binary and 4,546 general integer variables, and 129,662 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 lists a best primal objective of **880,645,913.9779229**. The submission history displays the rounded objective 880,645,914 for the [solution by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/snp-04-052-052/13/snp-04-052-052.sol.gz), dated 9 November 2026. Its “Exact” column reads `1e+100`, leaving the exact objective unresolved.

In their 4 October 2026 [LLM4MIP research notes](https://llm4mip.github.io/instances/details/snp-04-052-052/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal objective of **881,740,229.202574** and a numerical lower bound of **880,540,652.1100941**. They improved their starting solution by jointly adjusting procurement, production and inventory decisions. Their lower bound uses cuts derived from cumulative inventory balances, resource grids and piecewise capacity constraints. The authors report a small nonzero constraint residual for their primal solution. The numerical lower bound has no independent certification here.

One research direction is to derive inequalities that combine cumulative inventory requirements with discrete resource capacity across consecutive periods. Can these inequalities exclude fractional production plans that survive the existing cuts? A stronger valid lower bound would help narrow the remaining gap to the MIPLIB objective.

**Source review pending.** The submission table has different values in the reported and exact columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_snp-04-052-052.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/snp-04-052-052/source.md) · [Historical solution 13](https://miplib.zib.de/downloads/solutions/snp-04-052-052/13/snp-04-052-052.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/snp-04-052-052` or `./run.sh --modal problems/snp-04-052-052`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
