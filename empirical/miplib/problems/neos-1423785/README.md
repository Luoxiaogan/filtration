# neos-1423785 · Mixed binary optimization

How small can the objective of this mixed-integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-1423785.html) has 21,506 variables, including 1,920 binary and 19,586 continuous variables, and 25,721 constraints. MIPLIB traces the model to the MIPLIB 2010 submissions but gives no application description.

As of 16 December 2026, MIPLIB lists the minimization problem as open. Its version 38 primal value is **21,893.26**. The solution history gives the same rounded objective for [Edward Rothberg’s July 2020 submission](https://miplib.zib.de/downloads/solutions/neos-1423785/3/neos-1423785.sol.gz), with **21,893.33** in the “Exact” column and a reported constraint violation of $10^{-6}$.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-1423785/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye explain the discrepancy. The published vector has objective $21893.263821736073$ but failed their absolute feasibility tolerance of $10^{-9}$. Keeping its integer decisions and repairing the continuous variables gave a primal objective of **21893.333343320162**. Small residuals remained. The authors report a numerical Lagrangian lower bound of **20707.764318452540** without an optimality proof.

One direction is to exploit the 960 complementary pairs identified by LLM4MIP. Represent each pair by a single binary decision, then group decisions that share continuous constraints. Can coordinated changes across several groups, followed by reoptimization of the continuous variables, produce a feasible solution below the published MIPLIB objective?

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-1423785.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-1423785/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/neos-1423785/3/neos-1423785.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-1423785` or `./run.sh --modal problems/neos-1423785`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
