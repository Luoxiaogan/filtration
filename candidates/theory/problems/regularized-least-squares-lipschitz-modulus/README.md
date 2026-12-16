# Exact Lipschitz modulus for regularized least squares

> Research question under review. The scope or open status needs clarification before formalization.

Let $X,Y$ be finite-dimensional Euclidean spaces and $g:X\to\mathbb R\cup\{+\infty\}$ a proper, closed convex function. For a linear operator $A:X\to Y$, data $b\in Y$ and $\mu>0$, define

$$
S(A,b,\mu)=\operatorname*{argmin}_{x\in X}
\left\{\frac{\|Ax-b\|^2}{2\mu}+g(x)\right\}.
$$

Suppose $S$ is single-valued and Lipschitz near $\bar p=(\bar A,\bar b,\bar\mu)$. Write $\bar x=S(\bar p)$ and $\bar z=\bar A^*(\bar b-\bar A\bar x)/\bar\mu$. Assume the Fenchel conjugate $g^*$ is $C^2$-cone reducible at $\bar z$, as in the source paper.

**Question.** How can one compute the exact local Lipschitz modulus

$$
\operatorname{lip}S(\bar p)=
\limsup_{\substack{p,q\to\bar p\\p\ne q}}
\frac{\|S(p)-S(q)\|}{\|p-q\|}
$$

without using second-order information about $g$?

All three parameters may vary simultaneously. Following the [partial progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7118180028_p0/partial_progress/42.pdf), use the Euclidean product norm with the Frobenius norm on operators.

## Background

Cui, Hoheisel, Nghia and Sun establish in Theorem 3.8 of [*Lipschitz Stability of Least-Squares Problems Regularized by Functions with $C^2$-Cone Reducible Conjugates*](https://doi.org/10.1287/moor.2024.0692) that stability is equivalent to

$$
\ker\bar A\cap\operatorname{par}\partial g^*(\bar z)=\{0\},
$$

where $\operatorname{par}C$ denotes the direction space of the affine hull of $C$. Their [Section 5](https://arxiv.org/pdf/2409.13118#page=19) asks how to recover the quantitative modulus.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7118180028_p0) also invites estimates. The June 2026 note reports a conditional upper bound and examples showing that it can be arbitrarily loose. It also identifies limitations of pointwise subgradient data. The exact computation remains unresolved in the sources reviewed as of 16 December 2026.

## Source record

- [Open Problems in OR · W7118180028_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7118180028_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0692) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7118180028_p0/partial_progress/42.pdf)
