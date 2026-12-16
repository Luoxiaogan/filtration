# Semi-strict graphical derivatives of decomposable convex functions

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Hang and Sarabi ask in [Section 3, following Theorem 3.9](https://arxiv.org/pdf/2307.15627#page=18) of [Convergence of Augmented Lagrangian Methods for Composite Optimization Problems](https://doi.org/10.1287/moor.2023.0324) whether their derivative identity (3.14) holds for every $C^2$-decomposable convex function.

Let $g$ be a proper lower-semicontinuous convex function on a finite-dimensional real Hilbert space $Y$. At a point $\bar u$ where $g$ is finite, suppose that locally
$$
g(u)=g(\bar u)+\vartheta(\Xi(u)),
$$
where $\Xi$ is $C^2$, $\Xi(\bar u)=0$, and $\vartheta$ is proper, lower-semicontinuous and sublinear.

For every $\bar y\in\partial g(\bar u)$ and $w\in Y$, must
$$
D^b(\partial g)(\bar u,\bar y)(w)
=\operatorname{cl}\bigl(D(\partial g)(\bar u,\bar y)(w)
-K_g(\bar u,\bar y)^*\bigr)
$$
hold? Here $K_g=\{v:dg(\bar u)(v)=\langle\bar y,v\rangle\}$ is the critical cone and $K_g^*$ its negative polar. The semi-strict graphical derivative $D^b$ allows the reference subgradient to approach $\bar y$ within $\partial g(\bar u)$, whereas the ordinary graphical derivative $D$ fixes it.

## Reported counterexample

[Database problem 146](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4408446556_p0) includes an [earlier partial-progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4408446556_p0/partial_progress/146.pdf) involving a degenerate decomposition.

A [subsequent AI-generated report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4408446556_p0/solutions/146.pdf) dated 27 August 2026 claims a negative answer using the support function of
$$
C=\{(p,q,r):p,q\ge0,\ r^2\le p+q\le1\}.
$$
At $(\bar u,\bar y)=(0,0)$ and $w=(-1,-1,0)$, it reports that the left side contains $(1,-1,0)$ while the right side equals $\mathbb R_-^2\times\mathbb R$. The proposed decomposition also satisfies the paper’s nondegeneracy condition. This is a reported resolution, without independent verification here.

## Source record

- [Open Problems in OR · W4408446556_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4408446556_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0324) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4408446556_p0/solutions/146.pdf) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4408446556_p0/partial_progress/146.pdf)
