# Scaling limits for dynamic risk measures with Wasserstein penalties

> Research question under review. The scope or open status needs clarification before formalization.

Backhoff-Veraguas and Zhang ask in [Remark 2.4, Section 2.1](https://arxiv.org/pdf/2404.19672#page=7) of [Specific Wasserstein Divergence Between Continuous Martingales](https://doi.org/10.1287/moor.2025.0896) how a discrete robust hedging problem behaves as the trading grid becomes finer.

## Question

Fix $p>0$. Given a reference distribution $P$ on $\mathbb R$, consider the one-step functional

$$
\rho_1(f)=\sup_q\left\{\int f\,dq-\alpha_1(q)\right\},
\qquad \alpha_1(q)=\pm W_1(q,P)^p,
$$

where $W_1$ denotes the 1-Wasserstein distance. Iterating this functional backwards over the coordinates gives $\rho_N$. For a payoff $F^N$ and the coordinate process $X$, determine the appropriate scaling and continuous-time limit of

$$
\inf_{H\text{ predictable}}
\rho_N\bigl(F^N(X)-(H\cdot X)_N\bigr).
$$

Here $(H\cdot X)_N$ is the accumulated trading gain. Equation (2.1) suggests a dual optimization over martingale laws with an additive penalty on conditional distributions. The authors describe this minimax correspondence as formal.

The question leaves the payoff scaling and reference model to be specified. The [database formulation](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7119488906_p0) emphasizes reference laws sampled from continuous paths.

## What is known

Theorem 2.9 identifies the limit of the chain discrepancy multiplied by $N^{p/2-1}$ along dyadic grids for fixed martingale laws under regularity assumptions. Optimization allows the competing laws to change with $N$.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7119488906_p0/partial_progress/43.pdf) reports that rare large jumps can have vanishing normalized cost under a Brownian reference. For $p\ge2$, certain bounded continuous terminal payoffs then contradict the proposed limit obtained by directly substituting the fixed-law divergence. The note also reports that the negative penalty gives infinite risk even at zero payoff on an unbounded state space. A general scaling limit is not established in the sources reviewed.

## Source record

- [Open Problems in OR · W7119488906_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7119488906_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2025.0896) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7119488906_p0/partial_progress/43.pdf)
