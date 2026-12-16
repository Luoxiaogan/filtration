# seqsolve3short4288excess384 · Scheduling people across sites

How low can the objective be in the third stage of this scheduling problem? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_seqsolve3short4288excess384.html) comes from a hierarchical optimization process that assigns people to sites and time blocks on different days of the week. A solution from each stage can serve as a starting point for the next.

The minimization model has 207,665 variables, including 123,834 binary, 82,835 general integer and 996 continuous variables, and 242,245 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **$-40{,}207$**. Barry Zhang, Tianyi Peng and Elle Najt submitted the [reference solution](https://miplib.zib.de/downloads/solutions/seqsolve3short4288excess384/4/seqsolve3short4288excess384.sol.gz) on 9 November. The solution history gives the same value in both its displayed and exact objective columns, following earlier submissions of $-40{,}035$ and $-40{,}051$ by Yuji Shinano and Stefan Vigerske.

The October [LLM4MIP research notes](https://llm4mip.github.io/instances/details/seqsolve3short4288excess384/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report an unchanged primal of $-40{,}035$ and a numerical lower bound of $-41{,}168$. The authors rounded $-41{,}168.198039877134$ upward using the integer objective lattice. This bound has not been independently certified.

One direction is to study where good second-stage schedules disagree with the November solution. Reoptimizing assignments around those differences while retaining the third-stage constraints could reveal coordinated changes across sites and days. A feasible objective of $-40{,}208$ or lower would improve the reference.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_seqsolve3short4288excess384.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/seqsolve3short4288excess384/source.md) · [Historical solution 4](https://miplib.zib.de/downloads/solutions/seqsolve3short4288excess384/4/seqsolve3short4288excess384.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/seqsolve3short4288excess384` or `./run.sh --modal problems/seqsolve3short4288excess384`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
