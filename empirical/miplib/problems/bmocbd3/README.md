# bmocbd3 · Production planning and logistics

How small can the objective be when each customer order must be fulfilled from a single facility? In this [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_bmocbd3.html), submitted by Sean MacDermant, binary variables enforce the single-source requirement. The minimization model has 403,771 variables, including 125,467 binary and 278,304 continuous variables, and 152,791 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal objective is **$-373596215.4434082$**. The solution history displays the rounded value $-373596215$ for [Caihua Chen’s submission](https://miplib.zib.de/downloads/solutions/bmocbd3/8/bmocbd3.sol.gz) of 6 December 2026. The history leaves the exact objective column blank for that submission.

In their [September 2026 research notes](https://llm4mip.github.io/instances/details/bmocbd3/source.md), LLM4MIP authors Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal objective of $-373587239.24169505$ and a global dual lower bound of $-373603474.459638$. They used resource column generation and global tree search, alongside primal improvement on the original model. The subsequent MIPLIB primal is lower. The reported dual bound has not been independently verified here.

One direction is to search for coordinated changes to the sourcing decisions. Select a small group of facilities, allow their orders to move among them, and reoptimize the continuous decisions while keeping other assignments fixed. Such a search could uncover exchanges that improve the objective even when moving any one order alone cannot. A feasible plan below the v38 objective would improve the published primal.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_bmocbd3.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/bmocbd3/source.md) · [Historical solution 8](https://miplib.zib.de/downloads/solutions/bmocbd3/8/bmocbd3.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/bmocbd3` or `./run.sh --modal problems/bmocbd3`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
