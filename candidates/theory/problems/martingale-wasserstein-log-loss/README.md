# Removing logarithmic losses in the multivariate martingale CLT

> Research question under review. The scope or open status needs clarification before formalization.

## Question

Let $(m_k)_{k\ge1}$ be an $\mathbb R^d$-valued martingale difference sequence adapted to a filtration $(\mathcal F_k)_{k\ge0}$. Write

$$
W_n=\frac1{\sqrt n}\sum_{k=1}^n m_k,\qquad
\Sigma_k=\mathbb E[m_km_k^\top\mid\mathcal F_{k-1}].
$$

Suppose the increments have finite $(2+\beta)$-moments for some $\beta\in(0,1)$, and let $\Sigma_\infty$ be a positive definite limiting covariance matrix.

Which additional, verifiable assumptions on the increments and their conditional distributions yield

$$
W_1\bigl(\mathcal L(W_n),\mathcal N(0,\Sigma_\infty)\bigr)
=O(n^{-1/2})?
$$

Here $W_1$ is the Wasserstein distance defined using real-valued 1-Lipschitz test functions for the Euclidean norm. The aim is to retain meaningful martingale dependence while eliminating the logarithmic loss in the normal approximation.

## Source and scope

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414783466_p0) follows R. Srikant’s [Rates of Convergence in the Central Limit Theorem for Markov Chains, with an Application to TD Learning](https://doi.org/10.1287/moor.2024.0444), [version 4, Section 5](https://arxiv.org/pdf/2401.15719v4#page=19). That version asks about the $O(\log n/\sqrt n)$ rate in Theorem 1.

The [revised Section 5](https://arxiv.org/pdf/2401.15719v5#page=27) instead asks about the $O((\log n)^2/\sqrt n)$ rate in Theorem 2 for stationary irreducible finite-state Markov chains. This entry retains the earlier martingale question.

## Progress

A [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414783466_p0/partial_progress/32.pdf) reports the desired rate under conditional Gaussian moment matching through order three and uniformly bounded fourth moments. [Zhang and Xie](https://arxiv.org/abs/2601.08184) obtain the rate for geometrically ergodic Markov chains under their assumptions.

These results supply meaningful sufficient conditions. The original question leaves the desired generality unspecified, so identifying a further unresolved conjecture requires choosing a precise class of dependent sequences.

## Source record

- [Open Problems in OR · W4414783466_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414783466_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0444) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414783466_p0/partial_progress/32.pdf)
