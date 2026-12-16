# Stronger learning guarantees for liquid welfare

> Research question under review. The scope or open status needs clarification before formalization.

In [Liquid Welfare Guarantees for No-Regret Learning in Sequential Budgeted Auctions](https://arxiv.org/abs/2210.07502), Giannis Fikioris and Éva Tardos ask in [Section 8](https://arxiv.org/pdf/2210.07502#page=18) whether stronger learning guarantees improve liquid welfare, particularly when bidders have nearly optimal utility relative to their benchmark.

## Question

Consider $T$ sequential first-price auctions with $n$ bidders, hard budgets $B_i>0$ and additive item values $v_{it}\in[0,1]$. Write $V_i$ and $P_i$ for realized total value and payment. For budget-feasible play, utility is $U_i=V_i-P_i$. Liquid welfare is

$$
\mathrm{LW}=\sum_i\min\{B_i,V_i\}.
$$

Let $\mathrm{LW}^*$ be its maximum over all allocations.

The original benchmark compares each bidder with every fixed multiplier $\lambda\in[0,1]$, bidding $\lambda v_{it}$ capped by the counterfactual remaining budget against realized competing bids. At competitive ratio $\gamma=1$ with sublinear regret, the paper gives a welfare approximation factor of $1+\sqrt2$, up to additive losses, and a lower bound of $2$.

Can this guarantee be improved by comparing bidders with the best Lipschitz function mapping values to bids? Does sampling values from a distribution improve the guarantee even under fixed shading? The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4396905249_p0) additionally asks for sharp factors as functions of the learning parameters.

## Reported progress

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4396905249_p0/partial_progress/120.pdf) reports a sharp asymptotic factor of $\max\{\gamma,2\}$ against arbitrary budget-feasible hindsight bid sequences. It extends this guarantee to unrestricted Lipschitz maps when each bidder's realized values are distinct.

The note leaves two questions unresolved within its analysis. What follows when the Lipschitz constant is fixed before observing values? Can stochastic values alone improve the fixed-shading guarantee?

## Source record

- [Open Problems in OR · W4396905249_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4396905249_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0274) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4396905249_p0/partial_progress/120.pdf)
