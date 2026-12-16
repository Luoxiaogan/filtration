# ex1010-pi · Logic synthesis

Can 232 columns cover all 1,468 rows, or are 233 necessary? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ex1010-pi.html) comes from the pseudo-Boolean competition at the 2010 SAT conference. It is an unweighted set-cover problem with 25,200 binary variables and 102,114 nonzero coefficients. The objective is to minimize $\sum_j x_j$ subject to $Ax \geq \mathbf{1}$.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal value of **233.0**. The submission history gives **233** in both the displayed and exact objective columns for the [solution by Davletshin Mars](https://miplib.zib.de/downloads/solutions/ex1010-pi/6/ex1010-pi.sol.gz) dated 10 October 2023. The submitter combined neural diving techniques with local search.

[LLM4MIP](https://llm4mip.github.io/instances/details/ex1010-pi/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal value of **233** and a solver lower bound of **224**. The latter has not been independently verified. The authors report that removing duplicates and applying dominance reductions yields an equivalent problem with 11,568 columns and 1,466 rows. Their attempt to prove infeasibility under $\sum_j x_j \leq 232$ ended without a conclusion.

One direction is to study exchanges around the 233-column cover. For each selected column, identify the rows it alone covers. Removing several columns requires covering all their private rows with fewer replacements to improve the objective. LLM4MIP’s initial search was inconclusive. Adding constraints for rows that lose multiple covering columns together could help rule out further exchanges.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ex1010-pi.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ex1010-pi/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/ex1010-pi/6/ex1010-pi.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ex1010-pi` or `./run.sh --modal problems/ex1010-pi`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
