# supportcase30 · Set covering with fixed quotas

Can 114 selections cover all 1,024 rows while meeting four prescribed quotas? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_supportcase30.html) has 1,024 binary variables, 1,028 constraints and 12,288 nonzero coefficients. It originated on the IBM developerWorks forum. Its application is unknown.

The variables form four groups of 256. A feasible solution must select exactly 30, 30, 24 and 30 variables from the respective groups. Each variable covers 11 rows, and each row must be covered at least once. The original problem asks only for feasibility. An equivalent optimization problem maximizes the number of covered rows subject to the quotas. Its optimum is 1,024 precisely when the original problem is feasible.

As of 16 December 2026, MIPLIB v38 lists the instance as open, with no published feasible solution or objective value. The submission history is empty.

[LLM4MIP](https://llm4mip.github.io/instances/details/supportcase30/source.md) reports a selection meeting all four quotas and covering **987 of 1,024 rows**. The 37 uncovered rows leave feasibility unresolved. The study reports no global dual bound establishing a coverage limit below 1,024.

One promising direction is to exploit the tightest block of 256 rows. Each of these rows has nine candidates in the third group and one each in the second and fourth groups. The quotas provide only $9 \times 24 + 30 + 30 = 276$ covering incidences across this block. Can the other three blocks force more than 20 redundant incidences here, ruling out full coverage?

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_supportcase30.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/supportcase30/source.md)

From [the MIPLIB directory](../../), run `./run.sh --local problems/supportcase30` or `./run.sh --modal problems/supportcase30`. The original instance is available in the sandbox at `/app/model.mps.gz`.
