# neos-4545615-waita · Network flow and covering

What is the minimum objective value of this mixed-integer program? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-4545615-waita.html) has 654,950 variables, including 654,930 binary variables, and 345,152 constraints. MIPLIB groups it with NEOS pseudoapplications. Its underlying application is unspecified.

As of 16 December 2026, MIPLIB lists the problem as open. Version 38 lists a primal value of **6,305**. The [reference solution](https://miplib.zib.de/downloads/solutions/neos-4545615-waita/5/neos-4545615-waita.sol.gz) submitted by Barry Zhang, Tianyi Peng and Elle Najt on 9 November has 6,305 in the exact objective column. Ed Rothberg’s 16 November submission also displays 6,305, with no exact value listed.

[LLM4MIP](https://llm4mip.github.io/instances/details/neos-4545615-waita/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a feasible objective of **6,311** and a lower bound of **6,021**. Its October research notes predate the November submissions.

The authors identify six identical blocks coupled by covering constraints. They relax each block to three resource-constrained depot paths and independent binary variables. Dynamic programming with Lagrange multipliers for the covering constraints yields a reported bound of $6020.217$, which they round up using objective integrality. The [supporting evidence](https://llm4mip.github.io/instances/details/neos-4545615-waita/EVIDENCE.md) has not been independently checked here.

Can some of the omitted constraints within each block be restored while keeping the dynamic program tractable? A stronger relaxation could raise the lower bound. A feasible solution below 6,305 would improve the MIPLIB reference.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-4545615-waita.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-4545615-waita/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/neos-4545615-waita/5/neos-4545615-waita.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-4545615-waita` or `./run.sh --modal problems/neos-4545615-waita`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
