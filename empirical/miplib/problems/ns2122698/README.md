# ns2122698 · Mixed-integer minimization

How small can the objective of this mixed-integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ns2122698.html) comes from the NEOS Server and was imported from the MIPLIB 2010 submissions. Its application is unknown. The model has 155,103 variables, including 16,447 integer variables with bounds $[0,1]$ and 138,656 continuous variables, and 139,280 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 lists a primal objective of **68749.99988531263**. The rounded solution history runs from 69,250 through 68,980 and 68,760 to **68,750**. The latest [submission by Edward Rothberg](https://miplib.zib.de/downloads/solutions/ns2122698/4/ns2122698.sol.gz), dated 17 July 2020, has a reported constraint violation of $10^{-7}$.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/ns2122698/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a strictly feasible repair of Rothberg’s solution with objective **68,750**. They also report an LP dual lower bound of **62,785.565316**. Neither result has been independently checked here. Their stronger numerical lower bound of 65,792.16244869182 remains uncertified.

One direction is to exploit symmetry. The LLM4MIP study found no improvement by varying subsets of the 64 integer-choice groups. The [TU Darmstadt symmetry census](https://wwwopt.mathematik.tu-darmstadt.de/~pfetsch/symmetries/miplib2017-presol-symmetries.pdf) identifies substantial symmetry after presolve. Recovering permutations that preserve the original constraints, variable domains and objective could allow a search to discard equivalent assignments while retaining an optimal representative.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ns2122698.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ns2122698/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/ns2122698/4/ns2122698.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ns2122698` or `./run.sh --modal problems/ns2122698`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
