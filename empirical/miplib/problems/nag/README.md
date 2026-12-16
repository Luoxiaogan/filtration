# nag · Mixed-integer minimization

Can the objective of `nag` be reduced below $900$, or is $900$ optimal? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_nag.html) comes from the COR@L collection via MIPLIB 2010. Its application is unknown. The original model has 2,884 variables, including 1,350 binary, 35 general integer and 1,499 continuous variables, with 5,840 constraints and 26,499 nonzero coefficients.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **900.0**. [Vitor Sessak](https://miplib.zib.de/downloads/solutions/nag/6/nag.sol.gz) reached 900 in September using a modified OR-Tools CP-SAT solver. [Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/nag/5/nag.sol.gz) matched it in November using SCIP, HiGHS and custom algorithms. MIPLIB gives 900 in the exact objective column for both submissions.

Earlier, [LLM4MIP](https://llm4mip.github.io/instances/details/nag/source.md) researchers Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reported a feasible solution of **930** at tolerance $10^{-9}$ and a lower bound of approximately **550.5405405405405**. The lower bound has not been independently verified here.

One direction is to compare the integer assignments of the two solutions at 900. Where they differ, identify groups of variables linked by the model’s 35 set-partitioning constraints and 317 precedence constraints. Reoptimizing these groups together while leaving the continuous variables free could reveal improvements that isolated changes miss. Establishing a stronger global lower bound would also help resolve how much improvement remains possible.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_nag.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/nag/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/nag/6/nag.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/nag` or `./run.sh --modal problems/nag`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
