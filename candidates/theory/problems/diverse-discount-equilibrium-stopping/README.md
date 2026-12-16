# Optimal equilibrium stopping under diverse discount rates

> Research question under review. The scope or open status needs clarification before formalization.

How can one characterize an optimal equilibrium stopping region when a planner aggregates discounted payoffs through a general attitude function?

## Problem

Let $X$ be a one-dimensional diffusion started at $x$, let $g$ be its stopping payoff, and let $F_\rho$ describe the distribution of nonnegative discount rates. For a Borel stopping region $R$, define

$$
\tau_R=\inf\{t>0:X_t\in R\},
\qquad
J(x,R)=\int_0^\infty
\varphi\!\left(\mathbb E_x[e^{-r\tau_R}g(X_{\tau_R})]\right)
\,dF_\rho(r).
$$

Here $\varphi$ determines how the planner evaluates each discount rate's expected payoff before averaging.

A mild equilibrium prescribes stopping wherever $\varphi(g(x))>J(x,R)$ and continuation wherever the reverse strict inequality holds. At equality, the existing decision is retained.

Write $V(x,R)=\max\{\varphi(g(x)),J(x,R)\}$. Characterize, when it exists, a single mild equilibrium $R^*$ satisfying

$$
V(x,R^*)\ge V(x,R)
$$

for every initial state $x$ and every mild equilibrium $R$.

## Source and scope

Deng, Yu and Zhang pose this question in [Section 5.1, Remark 5.3](https://arxiv.org/pdf/2302.07470#page=28) of [On Time-Consistent Equilibrium Stopping Under Aggregation of Diverse Discount Rates](https://doi.org/10.1287/moor.2024.0752).

Their Theorem 4.8 establishes optimality of the smallest barrier equilibrium under additional diffusion and put-payoff assumptions, including monotonicity of $u\varphi'(u)$. Their examples illustrate why this conclusion can fail outside those assumptions.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4417331274_p0) extends the question to general measurable payoffs. The original remark arises in a geometric Brownian put model. A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4417331274_p0/partial_progress/39.pdf) reports results for restricted barrier models and explicitly leaves the general characterization unresolved.

## Source record

- [Open Problems in OR · W4417331274_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4417331274_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0752) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4417331274_p0/partial_progress/39.pdf)
