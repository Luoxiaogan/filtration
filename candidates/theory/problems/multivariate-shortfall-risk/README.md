# Finite-sample bounds for multivariate shortfall risk estimation

> Research question under review. The scope or open status needs clarification before formalization.

How accurately can multivariate shortfall risk and its associated capital allocation be estimated after observing $n$ independent samples?

Hegde, Menon, Prashanth and Jagannathan raise this question in [Section 9](https://arxiv.org/pdf/2111.08805#page=33) of [Online Estimation and Optimization of Utility-Based Shortfall Risk](https://doi.org/10.1287/moor.2022.0266). Their univariate analysis provides mean-square and high-probability bounds for recursive estimators.

## Mathematical setting

Following [Armenti et al.](https://arxiv.org/abs/1507.05351), let $X$ be a random vector of losses in $\mathbb R^d$, with $d\ge 2$, and let $\ell$ be a multivariate convex loss function. For a prescribed acceptance threshold $\tau$, define

$$
A(X)=\{m\in\mathbb R^d:\mathbb E[\ell(X-m)]\le\tau\}.
$$

The minimum total capital required for acceptance is

$$
R(X)=\inf_{m\in A(X)}\sum_{j=1}^d m_j.
$$

An allocation attaining this infimum is an optimal risk allocation. The loss convention here corresponds to negating the financial position in the [database formulation](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3214544052_p0), which additionally specifies bounded observations and an i.i.d. stream.

## Research question

Develop explicit non-asymptotic error bounds for multivariate shortfall risk estimation. Of particular interest are recursive estimators of the optimal allocation, with assumptions identifying when the allocation exists and is unique.

[Kaakaï, Matoussi and Tamtalini](https://arxiv.org/abs/2211.16159) establish consistency and asymptotic normality for stochastic estimators. A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3214544052_p0/partial_progress/68.pdf) reports an $O(1/n)$ mean-square bound for a projected recursion under additional quantitative stability and boundedness assumptions.

An important remaining question is whether comparable guarantees hold under the weaker stability assumptions of the asymptotic analysis, without requiring advance knowledge of a sufficiently small neighborhood of the unknown solution.

## Source record

- [Open Problems in OR · W3214544052_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3214544052_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0266) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3214544052_p0/partial_progress/68.pdf)
