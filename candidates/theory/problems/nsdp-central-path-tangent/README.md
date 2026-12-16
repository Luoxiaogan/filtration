# Tangential convergence of the nonlinear semidefinite central path

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

In [Analysis of the Primal-Dual Central Path for Nonlinear Semidefinite Optimization Without the Nondegeneracy Condition](https://doi.org/10.1287/moor.2022.0298), Takayuki Okuno asks whether the primal central path approaches its limiting point with a convergent velocity. The conjecture appears in [Section 4, page 19](https://arxiv.org/pdf/2210.00838#page=19).

## Question

Consider the nonlinear semidefinite program

$$
\min_{x\in\mathbb R^n} f(x)
\quad\text{subject to}\quad G(x)\succeq0,\quad h(x)=0,
$$

where all three maps are twice continuously differentiable and $G$ takes values in the real symmetric matrices.

At a KKT point $x^*$, assume strict complementarity for at least one multiplier, the enhanced second-order sufficient condition for every multiplier, and the Mangasarian–Fromovitz constraint qualification. Nondegeneracy is not required.

Let $(x(\mu),Y(\mu),z(\mu))$ be the unique local central path converging to $x^*$ and its analytic-center multipliers. Along this path, stationarity and equality feasibility hold, with $G(x(\mu)),Y(\mu)\succ0$ and $G(x(\mu))Y(\mu)=\mu I$.

Proposition 5 identifies $\xi^*$ as the unique primal component of the solutions to equations (3.18)–(3.20). Theorem 2 establishes

$$
\lim_{\mu\downarrow0}\frac{x(\mu)-x^*}{\mu}=\xi^*.
$$

Must the derivative itself satisfy

$$
\lim_{\mu\downarrow0}\frac{dx}{d\mu}(\mu)=\xi^*?
$$

## Reported progress

The [operations research database](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411957271_p0) supplies a [solution report dated June 24, 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411957271_p0/solutions/20.pdf). Its Theorem 1.1 claims an affirmative answer under Okuno’s original assumptions. The argument uses a Schur complement to separate normal and tangential directions in the differentiated barrier equations. The report makes no corresponding claim for the full dual derivative. Its proposed resolution has not been independently verified here.

## Source record

- [Open Problems in OR · W4411957271_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411957271_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0298) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411957271_p0/solutions/20.pdf)
