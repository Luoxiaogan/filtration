# sct5 · Assembly line balancing

How small can the objective be when balancing an assembly line for printed circuit board production? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_sct5.html), contributed by Siemens and imported from MIPLIB 2010, is a mixed-integer minimization problem. It has 37,265 variables, including 23,004 binary and 14,261 continuous variables, and 13,304 constraints with 147,037 nonzero coefficients.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 gives a best primal value of $-228.1314544555559$. Its solution history displays $-228.1315$ for the [submission by Michael Winkler and Ed Klotz](https://miplib.zib.de/downloads/solutions/sct5/5/sct5.sol.gz) dated 21 July 2026. Two earlier submissions from 2025 both display $-228.1292$.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/sct5/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of $-228.12919207179488$ and a dual lower bound of $-228.1478805738048$ on 27 September 2026. The authors report that the gap remains open. The MIPLIB v38 primal is lower than the LLM4MIP primal. The reported dual bound has not been independently verified here.

MIPLIB classifies 11,601 of the original constraints as precedence constraints. One research direction is to investigate whether combining precedence relations with the model’s knapsack constraints yields valid inequalities that strengthen the linear relaxation. A stronger lower bound could narrow the gap, while a feasible solution below $-228.1314544555559$ would improve the published primal.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_sct5.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/sct5/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/sct5/5/sct5.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/sct5` or `./run.sh --modal problems/sct5`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
