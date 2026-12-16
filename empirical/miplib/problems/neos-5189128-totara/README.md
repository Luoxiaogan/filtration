# neos-5189128-totara · Fruit distribution

How small can the objective of this fruit distribution model be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-5189128-totara.html), submitted by Hans Mittelmann, is a minimization problem with 36,025 variables, including 35,640 binary and 385 continuous variables, and 213,702 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its version 38 primal value is **2,669,619.635233123**. The solution history displays the rounded objective 2,669,620 for both the 9 November submission by Barry Zhang, Tianyi Peng and Elle Najt and the 16 November submission by Ed Rothberg. The displayed values alone cannot establish which submission has the smaller objective at full precision.

On 27 September 2026, [LLM4MIP](https://llm4mip.github.io/instances/details/neos-5189128-totara/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reported a primal value of **2,901,877.800154694** and a dual lower bound of **2,494,433.172719**. Their research note leaves the problem open. The reported lower bound has not been independently certified.

A feasible solution with objective $z < 2{,}669{,}619.635233123$ would improve the MIPLIB reference. A stronger valid lower bound would also advance the problem.

One direction is to exploit the 54 set-partitioning constraints and 660 cardinality constraints. Investigating how their binary choices interact with the continuous variables could yield valid inequalities that strengthen the linear relaxation and help narrow the remaining gap.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-5189128-totara.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-5189128-totara/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/neos-5189128-totara/6/neos-5189128-totara.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-5189128-totara` or `./run.sh --modal problems/neos-5189128-totara`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
