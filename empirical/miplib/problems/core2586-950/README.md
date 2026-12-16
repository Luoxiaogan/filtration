# core2586-950 · Italian railway set covering

Can the cost of covering all requirements in this Italian railway model be reduced below **944**? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_core2586-950.html) is a minimization problem with 13,226 variables, including 13,215 binary and 11 continuous variables, and 2,589 constraints.

As of 16 December 2026, MIPLIB lists the instance as open, with a v38 primal value of **944.0**. The solution history reports successive objectives of 950, 948, 946 and 944. Mars Davletshin obtained the [944 solution](https://miplib.zib.de/downloads/solutions/core2586-950/4/core2586-950.sol.gz) using Huawei OptVerse in December 2023.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/core2586-950/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **944** and a numerical lower bound of **937**. The authors reconstructed Davletshin’s solution and checked it against the original model. The reported lower bound remains unverified here.

## A smaller open question

LLM4MIP reports an exact reduction to weighted set covering. Fixed columns contribute 68, and a small independent component has minimum cost 19. The remaining component has 2,233 rows and 9,688 columns, giving

$$
\operatorname{OPT}=87+\operatorname{OPT}_{\mathrm{hard}}.
$$

The incumbent costs 857 on this component. Can its rows be covered for **856 or less**? LLM4MIP’s search at that cutoff reached its time limit without finding a cover or proving infeasibility.

One direction is to search for coordinated exchanges involving three or more selected columns. The published neighborhood analysis already rules out improvements from dropping one or two columns and repairing with up to three unit-cost columns.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_core2586-950.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/core2586-950/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/core2586-950/4/core2586-950.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/core2586-950` or `./run.sh --modal problems/core2586-950`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
