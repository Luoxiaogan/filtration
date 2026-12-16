# neos-5151569-mologa · Mixed binary optimization

How small can the objective of this mixed integer linear program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-5151569-mologa.html), submitted by Jeff Linderoth, has 108,116 variables and 45,671 constraints. Of the variables, 22,230 are binary and 85,886 are continuous. MIPLIB classifies the instance in the `neos-pseudoapplication-82` group and gives no further application description.

As of 16 December 2026, MIPLIB lists the problem as open. Its version 38 primal objective is **686,717,818.038609**. The solution history displays **686,717,818** for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/neos-5151569-mologa/10/neos-5151569-mologa.sol.gz) dated 9 November 2026. The rounded history entry does not establish an integer objective.

In their [26 September research notes](https://llm4mip.github.io/instances/details/neos-5151569-mologa/source.md), the LLM4MIP team, including Madeleine Udell, reports a primal objective of **686,721,918.741876557859** and a numerical lower bound of **686,532,411.3768101**. The authors report that their rational solution satisfies every original constraint and variable domain. Their improvement was relative to an earlier public solution. The November MIPLIB value is lower. The reported dual bound has no accompanying exact optimality proof.

One direction is to exploit the 855 set-packing constraints. Each permits at most one of its binary variables to equal one. Where these constraints overlap, can larger groups of mutually incompatible variables be identified? Adding the corresponding clique inequalities could strengthen the linear relaxation and help establish a tighter lower bound.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-5151569-mologa.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-5151569-mologa/source.md) · [Historical solution 10](https://miplib.zib.de/downloads/solutions/neos-5151569-mologa/10/neos-5151569-mologa.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-5151569-mologa` or `./run.sh --modal problems/neos-5151569-mologa`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
