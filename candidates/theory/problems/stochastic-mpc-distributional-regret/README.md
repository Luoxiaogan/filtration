# Dynamic regret of stochastic MPC under distributional uncertainty

> Research question under review. The scope or open status needs clarification before formalization.

How does inaccurate knowledge of the disturbance distribution affect the performance of stochastic model predictive control (SMPC)?

Shin, Na and Anitescu raise this question in [Remark 5](https://arxiv.org/pdf/2210.08599#page=7) and [Section 4](https://arxiv.org/pdf/2210.08599#page=13) of [*Near-Optimal Performance of Stochastic Model Predictive Control*](https://doi.org/10.1287/moor.2023.0159). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7125931785_p0) suggests distributionally robust optimization as one possible formulation.

## Problem

Consider stages $t=0,\ldots,T$ with linear dynamics

$$
x_t=A(\xi_t)x_{t-1}+B(\xi_t)u_{t-1}+d(\xi_t)
$$

and random quadratic stage costs with linear terms. Fix the initial pair $w_{-1}=(x_{-1},u_{-1})$ and initial observation $\xi_0$. Each control $u_t$ may depend on the observed history $\xi_{0:t}$.

At stage $\tau$, nominal SMPC uses a law $Q$ to minimize conditional expected cost over stages $\tau$ through $\min\{\tau+W,T\}$. It implements the first control and repeats. Write $\pi_Q^W$ for the resulting policy.

Obtain quantitative bounds on

$$
J_P(\pi_Q^W)-J_P^\star,
$$

where both costs use the true law $P$ and $J_P^\star$ is the full-horizon optimum over nonanticipative policies. How do the bounds depend on $W$, $T$ and the discrepancy between $P$ and $Q$? For a controller optimized against an ambiguity set, what guarantees hold uniformly over its possible true laws?

## Progress

For the exact law, Theorem 3 gives exponential decay in $W$ under the paper’s assumptions. A [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7125931785_p0/partial_progress/44.pdf) reports a nominal-policy bound of

$$
B_T\rho^W+4M_T\,\mathrm{TV}(P,Q)
$$

on a common finite scenario tree with uniformly positive node probabilities and uniform system assumptions. Its robust-policy extension assumes a separate bound on the loss from truncating the robust optimization problem. Establishing that bound remains a gap in the report.

## Source record

- [Open Problems in OR · W7125931785_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7125931785_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0159) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7125931785_p0/partial_progress/44.pdf)
