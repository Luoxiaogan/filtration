# rmine13 · Open-pit mine scheduling

How small can the objective of this open-pit production schedule be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_rmine13.html) models a cube of $13^3$ blocks over 13 periods. Extraction must respect spatial and temporal precedence constraints and two resource limits per period. The minimization model has 23,980 binary variables and 197,155 constraints.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal objective of **$-3495.434776$**. Its solution history displays **$-3495.435$** for the [9 November submission](https://miplib.zib.de/downloads/solutions/rmine13/4/rmine13.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt.

In their September [LLM4MIP research notes](https://llm4mip.github.io/instances/details/rmine13/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a feasible objective of $-3495.3706609999999806509$ after rounding [Edward Rothberg’s earlier solution](https://miplib.zib.de/downloads/solutions/rmine13/2/rmine13.sol.gz). They report a lower bound of $-3504.68995907391278$ from a Lagrangian relaxation with matching flow and cut values. They also report a stronger numerical lower bound of $-3496.99083$ from COPT without a portable proof. Neither bound has been independently verified here.

One direction is to search for coordinated changes across several period boundaries. LLM4MIP ruled out improvements within twelve restricted searches that each considered one boundary. Moving groups of blocks across multiple boundaries together could release capacity for earlier extraction while preserving precedence. A feasible schedule below $-3495.434776$ would improve the published primal.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_rmine13.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/rmine13/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/rmine13/4/rmine13.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/rmine13` or `./run.sh --modal problems/rmine13`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
