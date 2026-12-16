# xmas10-2 · Longest path on a grid

Can a path through this $30 \times 30$ grid visit more than 497 cells? This FHNW puzzle has two fixed endpoints and 192 cells whose selection is prescribed. The path must satisfy local degree constraints, remain connected and avoid filling any $2 \times 2$ square.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_xmas10-2.html) has 8,100 variables, including 900 binary cell variables and 7,200 continuous flow variables, and 8,184 constraints. The model minimizes $-L$, where $L$ is the number of selected cells.

As of 16 December 2026, MIPLIB lists the problem as open. Its solution history reports objectives of $-489$, $-495$ and $-497$. The published v38 primal is **$-497$**, attained by [DeepMind’s 2020 solution](https://miplib.zib.de/downloads/solutions/xmas10-2/3/xmas10-2.sol.gz). The instance description gives the range $497 \leq L \leq 511$.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/xmas10-2/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report reproducing the primal of $-497$ from DeepMind’s path and reconstructing the continuous flow. Their reported dual bound of $-515$ corresponds to at most 515 cells, weaker than MIPLIB’s stated 511. Neither upper bound has been independently verified here.

LLM4MIP found no improvement through extensive searches within rectangular regions. One direction is to optimize several separated regions jointly, tracking how path segments connect across their boundaries. This could reveal improvements that require rerouting distant segments together.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_xmas10-2.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/xmas10-2/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/xmas10-2/3/xmas10-2.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/xmas10-2` or `./run.sh --modal problems/xmas10-2`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
