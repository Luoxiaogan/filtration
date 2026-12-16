# r4l4-02-tree-bounds-50 · Periodic timetabling

How small can the objective of this periodic public-transport timetable be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_r4l4-02-tree-bounds-50.html) is a minimization problem with 11,468 variables, including 1,938 binary and 2,830 general integer variables, and 4,768 constraints. Its data originate from [LinTim](https://lintim.math.uni-goettingen.de/) and [PESPlib](https://num.math.uni-goettingen.de/~m.goerigk/pesplib/).

As of 16 December 2026, MIPLIB lists the problem as open. The best published primal value in MIPLIB v38 is **497,771,600**. The [reference solution](https://miplib.zib.de/downloads/solutions/r4l4-02-tree-bounds-50/13/r4l4-02-tree-bounds-50.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt has that value in both objective columns of the submission history.

[LLM4MIP](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) reports a primal value of **499,061,405**. For that submission, MIPLIB records **499,061,074** in its separate exact-objective column. Both values have since been improved. LLM4MIP also reports a numerical lower bound of **483,755,247.8932753** from a formulation that eliminates event times along a spanning tree. This bound has not been independently verified here.

One direction is to strengthen the lower bound using overlapping cycles. Around each cycle, the signed sum of activity durations must be an integer multiple of the timetable period. Can inequalities derived jointly from cycles that share activities capture restrictions missed when treating each cycle separately?

A feasible timetable below 497,771,600 would improve the published primal record. Establishing a matching lower bound would settle optimality.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_r4l4-02-tree-bounds-50.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 13](https://miplib.zib.de/downloads/solutions/r4l4-02-tree-bounds-50/13/r4l4-02-tree-bounds-50.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/r4l4-02-tree-bounds-50` or `./run.sh --modal problems/r4l4-02-tree-bounds-50`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
