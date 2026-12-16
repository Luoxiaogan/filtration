# ns1904248 · Sensor placement

How small can the objective of this sensor placement model be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ns1904248.html), imported from MIPLIB 2010, is a minimization problem with 38,458 variables, including 38,416 binary and 42 continuous variables, and 149,437 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **35.26253511097558**. The submission history displays **35.26254** for both [Caihua Chen’s December submission](https://miplib.zib.de/downloads/solutions/ns1904248/8/ns1904248.sol.gz) and Ed Rothberg’s November submission. The displayed precision alone cannot distinguish their objectives.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/ns1904248/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **35.26253512665094**. Their search alternated changes to geometric connectivity with continuous coordinate repair. They measured improvement against a repaired public solution with objective $37.017633016848471$, excluding objectives obtained from weakened models.

LLM4MIP also reports a numerical lower bound of **23.69999969999989** and a separate exact projection bound of **14.130475165555**. The [published evidence](https://llm4mip.github.io/instances/details/ns1904248/EVIDENCE.md) distinguishes the rational projection argument from the numerical branch-and-bound result. Neither has been independently checked here.

One research direction is to strengthen the projection by identifying subsets of sensors whose connectivity requirements force additional geometric separation. Deriving valid inequalities for those subsets and incorporating them into a rational relaxation could raise the exact lower bound toward the numerical one.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ns1904248.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ns1904248/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/ns1904248/8/ns1904248.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ns1904248` or `./run.sh --modal problems/ns1904248`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
