# Generic stochastic subgradient convergence beyond weak convexity

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Bianchi, Hachem and Schechtman ask in [Section 5.2 and Remark 4](https://arxiv.org/pdf/2108.02072#page=14) of [Stochastic Subgradient Descent Escapes Active Strict Saddles on Weakly Convex Functions](https://doi.org/10.1287/moor.2021.0194) whether their generic convergence guarantee extends beyond weak convexity.

## Question

Let $f:\mathbb R^d\to\mathbb R$ be locally Lipschitz and definable in an o-minimal expansion of the real field. For a linear tilt $u$, write $f_u(x)=f(x)-\langle u,x\rangle$. Consider stochastic subgradient descent

$$
x_{n+1}=x_n-\gamma_n v_n+\gamma_n\eta_{n+1},
\qquad v_n\in\partial_C f_u(x_n),
$$

where $\partial_C$ denotes the Clarke subdifferential and the selections are adapted. Take $\gamma_n\asymp n^{-\alpha}$ with $1/2<\alpha\leq1$, and martingale-difference noise satisfying the conditional fourth-moment and directional excitation conditions of Corollary 1.

For Lebesgue-almost every $u$, must every such process almost surely either be unbounded or converge to a local minimizer of $f_u$?

The difficulty is to exclude convergence both to active strict saddles and to sharply repulsive critical points. The latter can minimize the restriction to an active manifold while admitting descent away from it.

## Reported resolution

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4309864804_p0) records the question, and a [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4309864804_p0/partial_progress/75.pdf) covers a restricted Clarke-regular setting.

In October 2026, [Li and Hu](https://arxiv.org/abs/2610.07777) reported a counterexample in dimension two. For an open ball of tilts and a ball of initial points, independent uniform ball noise reportedly yields almost-sure convergence to a nonminimal sharply repulsive point. Their result would invalidate the proposed general guarantee even for coercive objectives. They also report an avoidance theorem under Gaussian noise. These claims have not been independently verified here.

## Source record

- [Open Problems in OR · W4309864804_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4309864804_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2021.0194) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4309864804_p0/partial_progress/75.pdf)
