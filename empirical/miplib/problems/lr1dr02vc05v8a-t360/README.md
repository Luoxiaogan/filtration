# lr1dr02vc05v8a-t360 · Maritime inventory routing

What is the minimum cost of routing vessels among three ports over 360 periods while meeting inventory requirements? This [MIRPLib Group 2 model](https://mirplib.scl.gatech.edu/sites/default/files/Group2_MIP_Model.pdf) has five vessel classes. The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_lr1dr02vc05v8a-t360.html) has 20,810 variables, including 12,174 binary variables, and 7,560 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **121524.5860054017**. The solution history displays **121524.6** for the [submission by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/lr1dr02vc05v8a-t360/7/lr1dr02vc05v8a-t360.sol.gz).

[LLM4MIP](https://llm4mip.github.io/instances/details/lr1dr02vc05v8a-t360/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports reconstructing a published solution at **123046.81611861245** and obtaining no new lower bound. Its route search found no improvement over that solution. The researchers also report that fixing the integer decisions associated with the historical MIRPLib value $122598$ and completing the continuous variables yielded $123336.00281376469$ on the MIPLIB model.

A [2025 study of beam search and iterated local search](https://arxiv.org/abs/2505.13522) reports lower costs than the LLM4MIP reconstruction. LLM4MIP lacked public solution vectors to establish their feasibility on this model.

One direction is to optimize trip timing jointly across several vessels. LLM4MIP tested replacing one trip of capacity $300$ with two of capacity $150$, but every reconstructed exchange violated inventory limits. Allowing neighboring voyages to shift as well could preserve inventory feasibility while reducing cost below the MIPLIB reference.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_lr1dr02vc05v8a-t360.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/lr1dr02vc05v8a-t360/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/lr1dr02vc05v8a-t360/7/lr1dr02vc05v8a-t360.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/lr1dr02vc05v8a-t360` or `./run.sh --modal problems/lr1dr02vc05v8a-t360`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
