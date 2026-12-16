# n3709 · Fixed-charge transportation

What is the minimum cost of shipping goods from 50 sources to 100 customers when each route carries a fixed charge in addition to its per-unit cost?

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_n3709.html) comes from the MIPLIB 2010 submissions. Its 10,000 variables comprise 5,000 binary route decisions and 5,000 continuous shipment quantities. The model has 5,150 constraints and 20,000 nonzero coefficients.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **1,169,152.0**, attained by [solution 9](https://miplib.zib.de/downloads/solutions/n3709/9/n3709.sol.gz) from Barry Zhang, Tianyi Peng and Elle Najt. The solution history gives 1,169,152 in both the objective and exact columns. Other entries have only a rounded objective.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/n3709/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye retain an earlier primal of **1,205,801** from [solution 5](https://miplib.zib.de/downloads/solutions/n3709/5/n3709.sol.gz). They report a global lower bound of **1,146,484** using dynamic programming over shipment quantities at individual sources and customers. They round the rational bound upward because an integer-cost optimum exists. This bound has not been independently verified here.

One direction is to strengthen that relaxation by considering pairs of sources jointly. Can compatibility constraints on their shipments to shared customers raise the lower bound while keeping the dynamic programs tractable? A feasible shipping plan costing less than $1{,}169{,}152$ would also improve the MIPLIB reference.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_n3709.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/n3709/source.md) · [Historical solution 9](https://miplib.zib.de/downloads/solutions/n3709/9/n3709.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/n3709` or `./run.sh --modal problems/n3709`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
