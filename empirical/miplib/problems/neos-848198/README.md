# neos-848198 · Mixed binary optimization

How small can the objective of this mixed binary linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-848198.html) has 10,164 variables, including 462 binary and 9,702 continuous variables, and 924 constraints. MIPLIB identifies it as a NEOS Server submission imported from the MIPLIB 2010 submissions. It gives no further application description.

As of 16 December 2026, MIPLIB lists the problem as open. Version 38 lists a primal objective of **51,659.0**. The solution history reports **51,659** for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/neos-848198/6/neos-848198.sol.gz). Its “Exact” column displays **46,427.51** for three submissions with different reported objectives. This discrepancy remains unresolved.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-848198/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal objective of **51,797** after repairing the continuous variables of a published MIPLIB solution. They report a numerical lower bound of **49,843** and a separate rational lower bound of **49,567** that they independently replayed. Neither bound has been independently checked here.

One direction is to exploit the relatively small number of binary variables. Fixing them leaves a continuous linear program. Its dual solutions could yield Benders cuts that rule out families of expensive binary assignments. A feasible solution with $z < 51{,}659$ would improve on the published v38 primal.

**Source review pending.** The submission table has different values in the reported and exact columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-848198.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-848198/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/neos-848198/6/neos-848198.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-848198` or `./run.sh --modal problems/neos-848198`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
