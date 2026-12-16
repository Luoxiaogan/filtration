# neos-4535459-waipa · Flow shop scheduling

How small can the objective be when scheduling 800 jobs on 200 machines? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-4535459-waipa.html) has 961,401 variables, including 640,000 binary and 321,401 continuous variables, and 163,001 constraints. MIPLIB describes it as a NEOS Server submission. The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-4535459-waipa/source.md) identify the flow shop structure and the minimization objective.

As of 16 December 2026, MIPLIB lists the problem as open. Its published v38 primal value is **22,948,588.0**. The solution history separately lists **22,614,615** for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/neos-4535459-waipa/3/neos-4535459-waipa.sol.gz) of 16 November 2026, obtained with Gurobi 14 and an LLM hyper-heuristic. The history displays a rounded objective and leaves the exact-value column blank.

In October 2026, Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye of LLM4MIP reported improving their starting objective from 26,040,609 to **23,331,046** by repeatedly moving a single job to a different position in the sequence.

They also report a lower bound of **15,474,160.819061**, using job head and tail inequalities together with assignment potentials for nested prefixes of the sequence. Their [supporting evidence](https://llm4mip.github.io/instances/details/neos-4535459-waipa/EVIDENCE.md) describes the verification resources. The bound has not been independently checked here.

One direction is to strengthen the assignment relaxation by accounting for pairs of consecutive jobs. Can inequalities capturing the waiting time imposed by their relative order raise the lower bound while remaining valid for every feasible schedule?

**Source review pending.** Solution 3 reports 22614615, below the v38 headline.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-4535459-waipa.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-4535459-waipa/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/neos-4535459-waipa/3/neos-4535459-waipa.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-4535459-waipa` or `./run.sh --modal problems/neos-4535459-waipa`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
