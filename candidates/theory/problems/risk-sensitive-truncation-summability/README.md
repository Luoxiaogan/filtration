# Direct truncation schedules for risk-sensitive policy gradients

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Moharrami, Murthy, Roy and Srikant ask in [Section 7 of *A Policy Gradient Algorithm for the Risk-Sensitive Exponential Cost MDP*](https://arxiv.org/pdf/2202.04157#page=12) whether the truncation schedule observed to work in their simulations satisfies the hypotheses of their convergence theorem.

## Question

Consider the finite-state Markov chain under Assumptions 1–3 of the paper. Fix a risk parameter $\alpha>0$, a regeneration state $x^\ast$, and its first positive return time $\tau$. Write

$$
H_\theta(\lambda)=
\exp\left(\sum_{i=0}^{\tau-1}
(\alpha C_\theta(\Phi_i)-\lambda)\right).
$$

For $M>1$, define $\phi_M(z)=z$ when $z\le M$ and otherwise set

$$
\phi_M(z)=M\sum_{j=0}^{4}
\frac{(\log(z/M))^j}{j!}.
$$

Let $\Lambda_\theta^{(M)}$ be the unique root of
$\mathbb E^\theta_{x^\ast}[\phi_M(H_\theta(\lambda))]=1$.

For positive step sizes $\gamma_m\downarrow0$ satisfying Assumption 5, fix $0<\beta<1/2$ and suppose $\sum_m\gamma_m^{2(1-\beta)}<\infty$. Can one use $M_m=\gamma_m^{-\beta}$ directly in [Theorem 1(ii)](https://arxiv.org/pdf/2202.04157#page=11), dispensing with rounding down to a specially chosen sequence? The key requirement is [Assumption 4](https://arxiv.org/pdf/2202.04157#page=10),

$$
\sum_{m=0}^{\infty}\sup_{\theta\in\mathbb R^\ell}
\left(\Lambda_\theta^{(M_{m+1})}
-\Lambda_\theta^{(M_m)}\right)<\infty.
$$

## Reported progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4392646050_p0) isolates this summability question. A [June 2026 solution note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4392646050_p0/solutions/112.pdf) claims the bound for every deterministic, eventually nondecreasing sequence $M_m>1$ tending to infinity. It reports a uniform estimate $0\le\partial_M\Lambda_\theta^{(M)}\le AM^{-1-\varepsilon}$ for sufficiently large $M$, with $\varepsilon>0$. The separate noise summability requirement remains in force. The reported solution has not been independently verified here.

## Source record

- [Open Problems in OR · W4392646050_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4392646050_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0139) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4392646050_p0/solutions/112.pdf)
