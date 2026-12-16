# Riemannian ADMM without smoothing

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Let $\mathcal M\subseteq\mathbb R^n$ be an embedded Riemannian submanifold and $A:\mathbb R^n\to\mathbb R^m$ a linear map. Consider

$$
\min_{x\in\mathcal M} f(x)+g(Ax),
$$

where $f$ is smooth and possibly nonconvex, and $g$ is convex and possibly nonsmooth.

**Question.** Can one design an alternating direction method of multipliers (ADMM) for this problem that avoids smoothing $g$ and admits rigorous convergence guarantees?

Introducing $y=Ax$ gives the split problem

$$
\min_{x\in\mathcal M,\ y\in\mathbb R^m}
f(x)+g(y)
\quad\text{subject to}\quad Ax-y=0.
$$

An unsmoothed method can use a proximal update for $g$ directly. The challenge is to control the multiplier updates while the tangent space changes with the manifold iterate.

## Source and scope

Li, Ma and Srivastava pose the question in [Section 5 of *A Riemannian ADMM*](https://arxiv.org/pdf/2211.02163#page=20), published as [*A Riemannian Alternating Direction Method of Multipliers*](https://doi.org/10.1287/moor.2023.0068). Their convergence analysis assumes a compact complete embedded manifold, Lipschitz continuous $\nabla f$, and Lipschitz continuous convex $g$. The [database extraction](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4405624370_p0) also allows extended-valued convex functions.

## Reported progress

[Deng, Jin, Hu and Wang](https://arxiv.org/abs/2510.18617) report an adaptive unsmoothed ADMM achieving an $\varepsilon$-approximate KKT point in $O(\varepsilon^{-3})$ iterations under compactness, Lipschitz and lower-boundedness assumptions.

The supplied [corrected technical note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4405624370_p0/partial_progress/142.pdf) also claims this complexity in the Lipschitz setting. Its extension requires uniformly bounded proximal subgradients. These reports address the motivating design question under explicit assumptions. They do not establish the same guarantee for arbitrary extended-valued convex $g$.

## Source record

- [Open Problems in OR · W4405624370_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4405624370_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0068) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4405624370_p0/partial_progress/142.pdf)
