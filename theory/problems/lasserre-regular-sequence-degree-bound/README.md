# Degree bounds for Lasserre relaxation under a regular sequence hypothesis

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Zheng Hua and Zheng Qu ask in [Section 8, p. 21](https://arxiv.org/pdf/2110.13766#page=21) of [*Exactness and Effective Degree Bound of Lasserre’s Relaxation for Polynomial Optimization over Finite Variety*](https://doi.org/10.1287/moor.2024.0483) how far their degree bound extends when solutions at infinity are allowed.

## Question

Minimize a real polynomial $f$ in $n$ variables subject to $g_i=0$ for $1\le i\le k$ and $h_j\ge0$ for $1\le j\le m$, where $k\ge n$. Assume the complex equality variety is finite, the real feasible set is nonempty, and the equality Jacobian has rank $n$ at every global minimizer.

Suppose the homogenizations of $g_1,\ldots,g_n$ form a regular sequence. Their leading forms may have a common nonzero complex zero.

Find an explicit relaxation order $d$, in terms of the input degrees and possibly algebraic invariants, guaranteeing a certificate

$$
f-f^*=\sum_{i=1}^k\lambda_i g_i+\sum_{j=0}^m\sigma_j h_j,
$$

where $f^*$ is the minimum, $h_0=1$, each $\sigma_j$ is a sum of squares, and every displayed product has degree at most $2d$.

The difficulty is that the original generators may lose the $H$-basis property, which controls degrees in ideal representations.

## Reported progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411879499_p0) supplies a [June 2026 report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411879499_p0/partial_progress/19.pdf) subsequently classified as partial progress and an [August 2026 candidate solution](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411879499_p0/solutions/19.pdf).

The latter claims an explicit degree bound by combining interpolation in the affine quotient with a saturation exponent accounting for components at infinity. It also gives a bound depending only on input degrees. This reported resolution has not been independently checked here.

## Source record

- [Open Problems in OR · W4411879499_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411879499_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0483) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411879499_p0/solutions/19.pdf) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411879499_p0/partial_progress/19.pdf)
