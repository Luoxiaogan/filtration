# seqsolve1 · Assigning people to sites

How small can the total staffing shortfall be when assigning people to sites in blocks of time across the week? Can a feasible assignment improve on **4,277**, or is that value optimal?

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_seqsolve1.html) is the first of three models in a hierarchical optimization problem submitted by Irv Lustig. A solution to each stage can serve as a starting point for the next. This first minimization model has 207,665 variables, including 123,834 binary and 82,835 other integer variables, and 242,243 constraints.

As of 16 December 2026, MIPLIB lists the instance as open. Its v38 primal value is **4,277.0**. The solution history shows an improvement from 4,279 in October 2018 to [Edward Rothberg’s solution](https://miplib.zib.de/downloads/solutions/seqsolve1/2/seqsolve1.sol.gz) of 4,277 in September 2020.

The [LLM4MIP study](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reports the same primal value and a numerical lower bound of **4,275**. The [research notes](https://llm4mip.github.io/instances/details/seqsolve1/EVIDENCE.md) describe capacity relaxations and rounding arguments. The reported lower bound remains unverified here.

One direction is to strengthen the capacity relaxation by considering several days together. For each site, compare its demand over a subset of days with the hours that eligible people can collectively supply under their assignment restrictions. Such inequalities could help determine whether an assignment with objective $z \leq 4{,}276$ exists.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_seqsolve1.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/seqsolve1/2/seqsolve1.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/seqsolve1` or `./run.sh --modal problems/seqsolve1`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
