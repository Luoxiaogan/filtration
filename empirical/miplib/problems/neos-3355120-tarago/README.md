# neos-3355120-tarago · Integer minimization

How small can the objective of this integer program be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-3355120-tarago.html) comes from a collection of anonymous submissions to the NEOS Server for Optimization. Its original application is unspecified. The model has 7,800 variables, comprising 4,700 binary and 3,100 general integer variables, and 86,633 constraints.

As of 16 December 2026, MIPLIB lists the problem as open. MIPLIB v38 gives a primal objective of **$-11116112.21661853$**. The submission history displays the rounded value $-11116112$ for the [solution](https://miplib.zib.de/downloads/solutions/neos-3355120-tarago/5/neos-3355120-tarago.sol.gz) submitted by Barry Zhang, Tianyi Peng and Elle Najt on 9 November 2026.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-3355120-tarago/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report an earlier feasible objective of $-11110906.689290017$ and an approximate lower bound of **$-11123832.676970437$**. The project summary gives the primal as $-11110906.689290019$. The authors report numerical feasibility checks and no proof of optimality. The lower bound remains uncertified here.

One direction is to search for improving exchanges among binary variables with identical coefficients in every equality constraint. Switching one such variable from $1$ to $0$ and another from $0$ to $1$ preserves all equalities. The remaining constraints determine which exchanges are feasible. LLM4MIP proposed this approach, but its implementation failed before producing a result. Testing these exchanges around the November solution could reveal whether larger coordinated moves are needed.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-3355120-tarago.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-3355120-tarago/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/neos-3355120-tarago/5/neos-3355120-tarago.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-3355120-tarago` or `./run.sh --modal problems/neos-3355120-tarago`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
