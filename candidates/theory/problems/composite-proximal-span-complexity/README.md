# Tight complexity for composite proximal methods under affine constraints

> Research question under review. The scope or open status needs clarification before formalization.

The paper asks whether the lower bound for Algorithm Class 1 can be matched. The unrestricted representation has a reported counterexample. The question below is a narrower variant. It assumes a Lipschitz outer function, full row rank and a feasible starting point. The last condition is an additional modeling choice.

Consider the problem

$$
\min_{x\in\mathbb R^d} F(x)=f(x)+g(x)
\quad\text{subject to }Ax+b=0,
\qquad g(x)=\bar g(\bar Ax+\bar b).
$$

Assume $F$ is bounded below, $f$ has $L$-Lipschitz gradient and may be nonconvex, and $\bar g$ is finite, convex and globally Lipschitz. Require the stacked matrix $B=[\bar A;A]$ to have full row rank. Write $\kappa(B)=\sigma_{\max}(B)/\sigma_{\min}(B)$ and $\Delta=F(x_0)-\inf_x F(x)$.

Can one deterministic Algorithm Class 1 method, starting from a feasible $x_0$, find an iterate $x$ admitting $v\in\partial g(x)$ and a multiplier $\gamma$ with

$$
\max\{\|\nabla f(x)+v+A^\top\gamma\|,\|Ax+b\|\}\le\varepsilon
$$

in $\widetilde O(\kappa(B)(1+L\Delta/\varepsilon^2))$ oracle calls?

Each call returns $\nabla f(u),Au,A^\top z,\operatorname{prox}_{\eta g}(u)$. The [span rules in §1.1](https://arxiv.org/pdf/2502.17770#page=2) additionally require

$$
\xi_t\in\operatorname{span}\{x_s,\nabla f(x_s),A^\top b,A^\top Ax_s:s<t\},
\quad
x_t\in\operatorname{span}\{\xi_t,\operatorname{prox}_{\eta_tg}(\xi_t)\}.
$$

[Liu, Lin and Xu](https://doi.org/10.1287/moor.2023.0377) establish the lower bound in Theorem 1. Their [discussion before §4](https://arxiv.org/pdf/2502.17770#page=24) motivates this restricted conjecture. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411234993_p0) follows the broader question in [§4](https://arxiv.org/pdf/2502.17770#page=25).

The [supplied progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411234993_p0/partial_progress/14.pdf) argues that adding ignored coordinates can improve the displayed condition number while preserving the oracle and spans. Its construction loses full row rank. The [subsequent upper bound](https://arxiv.org/abs/2503.22927) uses separate access to the factorization. Neither establishes the requested guarantee in this model.

## Source record

- [Open Problems in OR · W4411234993_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411234993_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0377) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411234993_p0/partial_progress/14.pdf)
