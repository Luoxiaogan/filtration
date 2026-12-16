# Constraint stationarity with unbounded stochastic gradient errors

> Natural-language research question. A faithful formalization is pending.

Consider the equality-constrained problem
$$
\min_{x\in\mathbb R^n} f(x)=\mathbb E[F(x,\iota)]
\qquad\text{subject to}\qquad c(x)=0,
$$
where the constraint Jacobian $J(x)=Dc(x)$ may be rank deficient.

Berahas, Curtis, O’Neill and Robinson propose a stochastic sequential quadratic programming method in [A Stochastic Sequential Quadratic Optimization Algorithm for Nonlinear-Equality-Constrained Optimization with Rank-Deficient Jacobians](https://doi.org/10.1287/moor.2021.0154). Their [Algorithm 1](https://arxiv.org/pdf/2106.13015#page=11) balances objective reduction and constraint satisfaction through the merit function
$$
\phi(x,\tau)=\tau f(x)+\|c(x)\|_2.
$$

## Question

Can the constraint-stationarity guarantee of [Section 4.2](https://arxiv.org/pdf/2106.13015#page=20) be extended to runs on which
$$
\tau_k\downarrow0
\quad\text{and}\quad
\sup_k\|g_k-\nabla f(x_k)\|_2=\infty?
$$

Here $g_k$ is the stochastic objective gradient. Conditional unbiasedness and a uniform conditional second-moment bound on its error are compatible with unbounded realized errors.

The natural target, following Theorem 3, is
$$
\liminf_{k\to\infty}\|J(x_k)^\top c(x_k)\|_2=0.
$$
This measures stationarity of squared constraint violation and allows infeasible stationary points. Large gradient estimates can influence the search direction even when the objective weight becomes small.

## Scope and progress

The authors raise this question in [Section 4.4](https://arxiv.org/pdf/2106.13015#page=26). The [Open Problems in OR entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3176856692_p0) broadens it to stochastic SQP methods generally. Here the focus remains on their original algorithm.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3176856692_p0/partial_progress/65.pdf) reports a conditional result requiring control of accumulated gradient errors and sufficiently frequent steps dominated by the normal component. Whether comparable guarantees follow under the original stochastic assumptions remains unresolved in the sources reviewed.

## Source record

- [Open Problems in OR · W3176856692_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3176856692_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2021.0154) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3176856692_p0/partial_progress/65.pdf)
