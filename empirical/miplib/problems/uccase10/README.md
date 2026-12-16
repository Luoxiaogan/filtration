# uccase10 · Mixed-integer optimization

How small can the objective of this mixed-integer minimization problem be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_uccase10.html) has 110,818 variables, including 16,800 binary and 94,018 continuous variables, and 196,498 constraints. Daniel Espinoza submitted the model for MIPLIB 2010. The public description gives no further application details.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal objective is **39,133.57668760105**. The solution history displays **39,133.58** for both [Caihua Chen’s December 2026 submission](https://miplib.zib.de/downloads/solutions/uccase10/3/uccase10.sol.gz) and [Mars Davletshin’s October 2024 submission](https://miplib.zib.de/downloads/solutions/uccase10/2/uccase10.sol.gz). Those rounded entries alone cannot establish the difference between the two solutions.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/uccase10/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal objective of $39133.58410999998$ and a dual lower bound of $39122.06011237759$. They also classify the problem as open. The reported lower bound has not been independently verified here.

One direction is to strengthen the linear programming relaxation using the model’s precedence and variable-bound constraints. Can implications between binary decisions yield tighter bounds on the continuous variables? A valid lower bound above the LLM4MIP figure would narrow the gap. A feasible solution below the MIPLIB v38 objective would improve the published primal value.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_uccase10.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/uccase10/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/uccase10/3/uccase10.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/uccase10` or `./run.sh --modal problems/uccase10`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
