# gsvm2rl11 · Ramp-loss support vector machine

How small can the objective of this support vector machine be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_gsvm2rl11.html) has 2,001 variables, including 500 binary and 1,501 continuous variables, and 1,500 constraints.

The model uses the GSVM2-RL formulation of [Eric J. Hess and J. Paul Brooks (2015)](https://scholarscompass.vcu.edu/ssor_pubs/6/). It minimizes a combination of ramp loss and $\ell_1$ regularization. Ramp loss caps the penalty for each observation, limiting the influence of large classification errors. The $\ell_1$ term encourages sparse classifier weights.

As of 16 December 2026, MIPLIB lists the problem as open. Its version 38 primal value is **18121.6376441351**. The solution history displays **18121.64** for both the original 2018 entry and the [2024 submission](https://miplib.zib.de/downloads/solutions/gsvm2rl11/2/gsvm2rl11.sol.gz) by Peng Lin and Shaowei Cai. The displayed precision does not distinguish their objectives.

[LLM4MIP](https://llm4mip.github.io/instances/details/gsvm2rl11/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal value of **18539.12716192643** that passed its feasibility check at tolerance $10^{-9}$ and a lower bound of **2096.755457820071**. Its slightly smaller raw incumbent, **18539.127113105696**, failed that check. The reported lower bound has no accompanying proof of optimality.

One direction is to tighten the continuous relaxation. Use the incumbent objective to bound the classifier weights, then derive observation-specific bounds on the margins. Can these bounds strengthen the constraints governing capped losses enough to raise the global lower bound?

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_gsvm2rl11.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/gsvm2rl11/source.md) · [Historical solution 2](https://miplib.zib.de/downloads/solutions/gsvm2rl11/2/gsvm2rl11.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/gsvm2rl11` or `./run.sh --modal problems/gsvm2rl11`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
