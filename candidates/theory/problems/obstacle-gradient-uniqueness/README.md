# Uniqueness for a variational inequality with obstacle and gradient constraints

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Bovo, De Angelis and Issoglio ask in [Section 3, Remark 3.5](https://arxiv.org/pdf/2203.06247#page=7) of [*Variational Inequalities on Unbounded Domains for Zero-Sum Singular Controller vs. Stopper Games*](https://doi.org/10.1287/moor.2023.0029) whether their Problem A has a unique solution.

## Question

Fix $T>0$, $p>d+2$ and data satisfying Assumptions 3.1–3.2 of the paper. Write

$$
Lu=\tfrac12\operatorname{tr}(\sigma\sigma^\top D^2u)+b\cdot\nabla u,
\qquad F[u]=\partial_tu+Lu-ru+h.
$$

Consider $u\in W^{1,2,p}_{\mathrm{loc}}([0,T]\times\mathbb R^d)$ with at most quadratic spatial growth, satisfying $u\ge g$, $|\nabla u|\le f$ and $u(T,\cdot)=g(T,\cdot)$.

On $[0,T)\times\mathbb R^d$, define $C=\{u>g\}$ and $I=\{|\nabla u|<f\}$. [Problem A, equation (3.5)](https://arxiv.org/pdf/2203.06247#page=6) requires

$$
\begin{aligned}
F[u]&=0 &&\text{on }C\cap I,\\
F[u]&\ge0 &&\text{a.e. on }C,\\
F[u]&\le0 &&\text{a.e. on }I.
\end{aligned}
$$

Must any two such solutions coincide? Theorem 3.3 identifies the game value as the maximal solution.

## Reported counterexample

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4221167288_p0) has an accompanying [solution report dated 23 June 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4221167288_p0/solutions/72.pdf). It claims nonuniqueness in one dimension with $b=r=0$, $\sigma=1$ and

$$
g(x)=\tfrac\pi2+\arctan x,\qquad
f(x)=\frac1{1+x^2},\qquad
h(x)=1+\frac{x}{(1+x^2)^2}.
$$

The report proposes a continuum of smooth bounded solutions $u_\lambda(t,x)=g(x)+\lambda(T-t)$ for $0\le\lambda\le1$. Its explanation relies on saturation of the gradient constraint everywhere, leaving $I$ empty. The original assumptions permit equality in $|\nabla g|\le f$.

This is a reported disproof, pending independent assessment.

## Source record

- [Open Problems in OR · W4221167288_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4221167288_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0029) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4221167288_p0/solutions/72.pdf)
