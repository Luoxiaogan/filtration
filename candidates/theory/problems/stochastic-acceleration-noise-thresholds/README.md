# Sharp noise thresholds for stochastic acceleration

> Research question under review. The scope or open status needs clarification before formalization.

How much multiplicative gradient noise can a momentum method tolerate while retaining accelerated convergence?

Let $f:\mathbb R^d\to\mathbb R$ be $m$-strongly convex and $L$-smooth, with minimizer $x^\star$ and condition number $\kappa=L/m$. A stochastic gradient oracle returns $g(x)=\nabla f(x)+\varepsilon(x)$, where

$$
\mathbb E[\varepsilon(x)\mid x]=0,\qquad
\mathbb E[\|\varepsilon(x)\|^2\mid x]
\leq \delta\|\nabla f(x)\|^2+\sigma^2.
$$

For Nesterov’s accelerated method (NAM), robust momentum (RMM), and implicit accelerated dual averaging (iDAM+), determine the sharp necessary conditions on $\delta$ for acceleration with constant parameters. The target is a uniform bias contraction factor of order $1-\Theta(\kappa^{-1/2})$, compared with $1-\Theta(\kappa^{-1})$ for ordinary stochastic gradient descent.

## Background and progress

Chen, Na, and Kolar’s [Convergence Analysis of Accelerated Stochastic Gradient Descent Under the Growth Condition](https://doi.org/10.1287/moor.2021.0293) establishes sufficient conditions of $\delta<1$ for NAM and iDAM+ and $\delta<1/4$ for RMM. [Section 7](https://arxiv.org/pdf/2006.06782#page=27) asks whether small noise is necessary and how sharp these conditions are. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4389389242_p0) emphasizes lower bounds uniform over parameter choices.

A [June 2026 draft](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389389242_p0/partial_progress/102.pdf) reports impossibility results using one-dimensional quadratics with purely multiplicative noise. Its criterion requires accelerated mean-square convergence from every deterministic initial state.

| Method | Reported impossibility | Gap between reported bounds |
|---|---|---|
| NAM | $\delta\geq2$ | $1\leq\delta<2$ |
| RMM | $\delta\geq1$ | $1/4\leq\delta<1$ |
| Constant-ratio iDAM+ | $\delta\geq2$ | $1\leq\delta<2$ |

The draft explicitly presents partial progress. Determining sharp thresholds requires matching guarantees and obstructions under consistent initialization and performance criteria.

## Source record

- [Open Problems in OR · W4389389242_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4389389242_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2021.0293) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389389242_p0/partial_progress/102.pdf)
