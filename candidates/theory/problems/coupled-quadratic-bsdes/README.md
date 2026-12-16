# Well-posedness of coupled quadratic BSDEs

> Research question under review. The scope or open status needs clarification before formalization.

## Question

Consider a multidimensional backward stochastic differential equation driven by a Brownian motion $W$,

$$
Y_t=\xi+\int_t^T f(s,Y_s,Z_s)\,ds-\int_t^T Z_s\,dW_s,
$$

where $Y$ takes values in $\mathbb R^m$ and $Z$ takes values in $\mathbb R^{m\times d}$. The generator may contain quadratic interactions between different rows of $Z$.

Under what additional hypotheses can one establish existence and uniqueness for genuinely coupled systems beyond diagonally quadratic and triangular generators? A natural solution class requires bounded $Y$ and

$$
\sup_{\tau\le T}
\left\|\mathbb E_\tau\int_\tau^T |Z_s|^2\,ds\right\|_\infty<\infty,
$$

where the supremum ranges over stopping times.

## Source and scope

Liang, Xia and Yuan’s [Dynamic Portfolio Selection for Nonlinear Law-Dependent Preferences](https://doi.org/10.1287/moor.2023.0345) derives a two-dimensional system with zero terminal value in [Section 6, equation (6.4) and Remark 6.2](https://arxiv.org/pdf/2311.06745#page=15). Writing $\kappa$ for the market price of risk and $\Theta=\int_0^T|\kappa_s|^2\,ds$, Lemma 6.3 establishes uniqueness within a small BMO ball when

$$
V(\Theta)=\sup_\tau\|\Theta-\mathbb E_\tau\Theta\|_\infty
$$

is sufficiently small.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411801764_p0) expands this observation into a general research programme. It leaves the admissible generator class unspecified.

## Reported progress

A [June 2026 technical note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411801764_p0/partial_progress/18.pdf) claims global well-posedness for the concrete nondegenerate portfolio system with bounded predictable $\kappa$ and Brownian predictable representation. Its proposed transformation reduces the system to two linear equations.

The claim awaits independent assessment. The note explicitly distinguishes its result from both general multidimensional well-posedness and full portfolio-equilibrium verification.

## Source record

- [Open Problems in OR · W4411801764_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411801764_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0345) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411801764_p0/partial_progress/18.pdf)
