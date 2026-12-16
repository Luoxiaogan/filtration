# Ordered simultaneous diagonalization in spectral critical cones

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

## Question

Let $\mathbb S^n$ denote the real symmetric matrices and let $\lambda(X)$ list eigenvalues in nonincreasing order. Consider a lower semicontinuous convex spectral function $g=\theta\circ\lambda$, where $\theta$ is permutation-invariant.

Given $Y\in\partial g(X)$ and a direction $H\in\mathbb S^n$, choose an orthogonal matrix $U$ simultaneously diagonalizing $X$ and $Y$ in nonincreasing order. For each index set $\alpha$ corresponding to a distinct eigenvalue of $X$, define

$$
A_\alpha=\operatorname{Diag}(\lambda(Y)_\alpha),
\qquad B_\alpha=U_\alpha^\top H U_\alpha,
$$

where $U_\alpha$ consists of the columns indexed by $\alpha$.

Find necessary and sufficient algebraic or spectral conditions for every pair $(A_\alpha,B_\alpha)$ to admit a common orthonormal eigenbasis in which both eigenvalue lists are nonincreasing.

## Background and reported progress

Mohammadi and Sarabi raise this question in [Section 5, following Proposition 5.4](https://arxiv.org/pdf/2301.04240#page=25) of [Parabolic Regularity of Spectral Functions](https://doi.org/10.1287/moor.2023.0010). The proposition combines this matrix condition with the vector critical-cone condition $\lambda'(X;H)\in K_\theta(\lambda(X),\lambda(Y))$. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4401514485_p0) isolates the matrix question.

A [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4401514485_p0/partial_progress/130.pdf) claims a complete characterization. Within each $\alpha$, partition the coordinates by decreasing distinct eigenvalues of $Y$. The report requires zero off-diagonal blocks of $B_\alpha$ between these groups and, for consecutive diagonal blocks $C_j,C_{j+1}$,

$$
\lambda_{\min}(C_j)\geq\lambda_{\max}(C_{j+1}).
$$

An earlier [Lemma 7 of Candogan and Chandrasekaran](https://users.cms.caltech.edu/~venkatc/cc_schurhorn_siopt18.pdf#page=8) states the corresponding two-matrix criterion under the name spectral comonotonicity.

The reported characterization has not been independently verified here. Computing the vector critical cone for arbitrary $\theta$ remains outside its scope.

## Source record

- [Open Problems in OR · W4401514485_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4401514485_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0010) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4401514485_p0/partial_progress/130.pdf)
