# tpl-tub-ws1617 · University course timetabling

How small can the objective of TU Berlin’s post-enrollment course timetabling model be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_tpl-tub-ws1617.html) has 747,601 variables, including 713,749 binary and 33,852 continuous variables, and 1,154,615 constraints. The task is to minimize the timetable cost given existing student enrollments.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 lists a primal value of **121,064** for the [solution](https://miplib.zib.de/downloads/solutions/tpl-tub-ws1617/8/tpl-tub-ws1617.sol.gz) submitted by Barry Zhang, Tianyi Peng and Elle Najt on 9 November 2026. The solution history records 121,066 in December 2024 and 121,065 in July 2026.

The October [LLM4MIP research notes](https://llm4mip.github.io/instances/details/tpl-tub-ws1617/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of **121,065** and a lower bound of **120,885**. The authors use an integer-objective projection to round the full-model numerical lower bound of $120884.16551379114$ upward. Their argument addresses the continuous variables and preserves the optimal objective. The underlying numerical bound has not been independently certified here.

A feasible timetable below 121,064 would improve the MIPLIB reference. One direction for tightening the lower bound is to extend LLM4MIP’s work on student conflict cliques. Can inequalities combining overlapping cliques across students capture scheduling restrictions that separate student-by-student inequalities miss? Any proposed inequality would need a validity argument for the original model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_tpl-tub-ws1617.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/tpl-tub-ws1617/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/tpl-tub-ws1617/8/tpl-tub-ws1617.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/tpl-tub-ws1617` or `./run.sh --modal problems/tpl-tub-ws1617`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
