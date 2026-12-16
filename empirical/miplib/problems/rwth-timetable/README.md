# rwth-timetable · University course timetabling

How small can the total cost of a feasible course timetable for RWTH Aachen University be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_rwth-timetable.html) is a minimization problem with 923,564 variables, including 317,079 binary and 606,485 continuous variables, and 440,134 constraints. MIPLIB cites G. Lach, M. Lach and E. Zorn’s 2015 paper *Solving huge real-world timetabling instances*.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **770,804**. The corresponding [timetable submitted by Joachim Ehrenthal](https://miplib.zib.de/downloads/solutions/rwth-timetable/10/rwth-timetable.sol.gz) is dated 1 December 2026. The submission history displays the same objective but leaves the exact-value column blank.

[LLM4MIP](https://llm4mip.github.io/instances/details/rwth-timetable/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a feasible objective of **772,258**, improving its baseline of 772,347. The authors recombined patterns from published timetables and repaired candidate assignments against the original model.

Their numerical search reports a lower bound of **755,608.6597750485**. They separately report a rational lower bound of approximately **643,439.1612**. Neither bound has been independently verified here.

One direction is to strengthen the room-cost relaxation by identifying groups of courses that compete for the same rooms in overlapping periods. Can inequalities that account for their combined demand raise the lower bound while preserving every feasible timetable? A feasible timetable with cost $z<770{,}804$ would also improve the MIPLIB reference.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_rwth-timetable.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/rwth-timetable/source.md) · [Historical solution 10](https://miplib.zib.de/downloads/solutions/rwth-timetable/10/rwth-timetable.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/rwth-timetable` or `./run.sh --modal problems/rwth-timetable`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
