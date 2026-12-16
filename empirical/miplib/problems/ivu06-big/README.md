# ivu06-big · Public transport duty scheduling

What is the minimum cost of a set of duties that covers every required piece of work exactly once? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ivu06-big.html) comes from a column generation algorithm for public transport duty scheduling. It has 2,277,736 binary variables and 1,177 set partitioning constraints.

Each column represents a candidate duty. If $A$ records which pieces of work each duty covers and $c$ gives the duty costs, the problem is to minimize $c^\top x$ subject to $Ax=\mathbf{1}$ and $x\in\{0,1\}^{2,277,736}$.

As of 16 December 2026, MIPLIB lists the problem as open, with a version 38 primal value of **136.612331743**. Its solution history displays **136.6123** for [Ed Rothberg’s submission](https://miplib.zib.de/downloads/solutions/ivu06-big/5/ivu06-big.sol.gz) of 16 November 2026.

In October 2026, [LLM4MIP](https://llm4mip.github.io/instances/details/ivu06-big/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reported a 111-duty solution costing **140.412332083**, improving its starting value of 140.74366634. The authors report a numerical COPT lower bound of **135.44891253182323** on the original model. They separately describe a branch-and-price certificate for the lower bound $67723688451/500000000$. Neither bound has been independently verified here.

One direction is to use the tighter MIPLIB primal value to revisit the surviving branches in the [LLM4MIP research record](https://llm4mip.github.io/instances/details/ivu06-big/source.md). Which branches can now be eliminated by reduced-cost fixing? Any global lower bound must account for duties omitted from restricted column pools.

This instance has over a million variables. Plan for high RAM usage before loading the model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ivu06-big.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ivu06-big/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/ivu06-big/5/ivu06-big.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ivu06-big` or `./run.sh --modal problems/ivu06-big`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
