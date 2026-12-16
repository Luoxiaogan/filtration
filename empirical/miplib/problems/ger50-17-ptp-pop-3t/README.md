# ger50-17-ptp-pop-3t · Multi-layer network design

What is the minimum cost of installing equipment and channels to route 16 commodities across 136 physical links? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_ger50-17-ptp-pop-3t.html) uses a link-flow formulation over a path-flow formulation. It has 4,892 variables and 545 constraints. The 540 general integer variables describe the network design, while 4,352 continuous variables describe directed flows.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **5219.444**, from a [solution](https://miplib.zib.de/downloads/solutions/ger50-17-ptp-pop-3t/6/ger50-17-ptp-pop-3t.sol.gz) by Barry Zhang, Tianyi Peng and Elle Najt dated 9 November 2026. The submission history also lists 5223.765 on 16 November and a rounded 5224.514 in May 2023.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/ger50-17-ptp-pop-3t/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a feasible objective of **5224.5144** after fixing an earlier design and reoptimizing its flows. They report a numerical lower bound of **5183.93592586653** after rescaling the flow variables. That bound remains uncertified. The authors rejected conflicting zero-gap results because the solver also declared a more expensive design optimal.

One direction is to exploit the objective lattice $0.0002\mathbb{Z}$ reported by LLM4MIP. If the published incumbent attains exactly 5219.444, every strictly cheaper design must satisfy $\mathrm{cost}\leq 5219.4438$. An independently checkable proof that this restricted model is infeasible would establish optimality.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_ger50-17-ptp-pop-3t.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/ger50-17-ptp-pop-3t/source.md) · [Historical solution 6](https://miplib.zib.de/downloads/solutions/ger50-17-ptp-pop-3t/6/ger50-17-ptp-pop-3t.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/ger50-17-ptp-pop-3t` or `./run.sh --modal problems/ger50-17-ptp-pop-3t`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
