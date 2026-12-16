# tokyometro · Tokyo Metro map layout

How small can the layout cost of a schematic Tokyo Metro map be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_tokyometro.html) comes from a [dataset by H.-Y. Wu and S. Takahashi](https://miplib.zib.de/instance_details_tokyometro.html#reference). It has 4,537 integer variables, including 2,496 binary variables, and 7,719 constraints.

The model places 239 stations on a grid and draws 311 links along horizontal, vertical or diagonal lines. It minimizes a weighted sum of relative-position penalties, bends, link lengths and differences between adjacent link lengths.

As of 16 December 2026, MIPLIB lists the instance as **open**. MIPLIB v38 gives the primal value `8263.099999999999`. The solution history lists **8,263.1** in both the reported and exact objective columns for [Edward Rothberg’s submission](https://miplib.zib.de/downloads/solutions/tokyometro/4/tokyometro.sol.gz) of 12 July 2022, down from 8,471.9 in 2018.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/tokyometro/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report an exact feasibility check at **8,263.1** and a numerical lower bound of **7,117.5**. The lower bound comes from a time-limited solver run and has no independently checkable certificate.

One direction is to strengthen the relaxation by replacing each link’s geometry constraints with the convex-hull formulation described in the notes. Since every attainable objective $z$ is a multiple of $0.1$, the precise question is whether a feasible layout satisfies $10z \le 82630$. Such a layout would improve the incumbent. A proof of infeasibility at that cutoff would establish optimality.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_tokyometro.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/tokyometro/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/tokyometro/4/tokyometro.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/tokyometro` or `./run.sh --modal problems/tokyometro`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
