# eva1aprime5x5opt · Negative thermal expansion

How much can a periodic frame contract when heated? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_eva1aprime5x5opt.html) asks us to minimize $1000x_1$, the scaled thermally induced displacement of an interface node. A more negative objective means greater contraction.

The model comes from [Hirota and Kanno’s work on periodic frame design](https://doi.org/10.1007/s11081-015-9276-z). Each of 200 candidate members can use either of two materials or be omitted. The design must respect symmetry and exclude crossing members. The model has 1,712 variables (400 binary and 1,312 continuous) and 11,929 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **$-17.94807560443689$**. The solution history displays the rounded value $-17.94808$ for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/eva1aprime5x5opt/4/eva1aprime5x5opt.sol.gz) of 19 May 2023.

[LLM4MIP](https://llm4mip.github.io/instances/details/eva1aprime5x5opt/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, retained the same primal value of $-17.94807560443689$ and reported a lower bound of $-458.919072061$. That bound has not been independently verified here. An apparent improvement to $-17.948224788857717$ failed the study’s stricter feasibility checks.

LLM4MIP reports that no improvement of at least $10^{-6}$ was possible within eight binary changes of the published design. Its search at radius ten remained incomplete.

A promising next step is to search over the 104 symmetry groups of candidate members. Counting changes by group would allow coordinated material substitutions that consume several binary changes apiece, reaching designs beyond the explored neighborhood.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_eva1aprime5x5opt.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/eva1aprime5x5opt/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/eva1aprime5x5opt/4/eva1aprime5x5opt.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/eva1aprime5x5opt` or `./run.sh --modal problems/eva1aprime5x5opt`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
