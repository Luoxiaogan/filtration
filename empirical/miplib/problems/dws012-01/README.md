# dws012-01 · Water supply design

How small can the objective be for a decentralized drinking water system in a skyscraper? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_dws012-01.html) has 26,148 variables, including 15,576 binary variables, and 14,280 constraints. The model chooses a network layout and then determines pump speeds and switching decisions under water demand scenarios. MIPLIB cites [Altherr et al. (2016)](https://miplib.zib.de/instance_details_dws012-01.html#reference) for the underlying design problem.

As of 16 December 2026, MIPLIB lists this minimization problem as open. Its v38 primal value is **82030.53014261134**. The solution history displays **82030.53** for [Michael Winkler’s submission](https://miplib.zib.de/downloads/solutions/dws012-01/2/dws012-01.sol.gz) of 16 July 2024, with **82030.55** in the “Exact” column and a constraint violation of $7\times10^{-7}$.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/dws012-01/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report that both historical submissions share the same binary decisions. Reoptimizing the continuous variables for that design yielded a primal value of **82030.5522222395466198** under tighter numerical tolerances. This establishes optimality only for the fixed design according to their numerical results. Their reported global lower bound of **44641.72316928** is numerical and has no accompanying proof trace.

One research direction is to implement the proposed compact formulation. LLM4MIP identifies 217 joint pump states and 19 diameter states per candidate pipe. Encoding these choices would require $66(8+5)=924$ binary variables. The reduced model remains unsolved. Comparing its relaxation with the original formulation could reveal whether this encoding strengthens the global lower bound.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_dws012-01.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/dws012-01/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/dws012-01/2/dws012-01.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/dws012-01` or `./run.sh --modal problems/dws012-01`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
