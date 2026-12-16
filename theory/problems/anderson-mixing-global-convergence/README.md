# Global convergence of Anderson mixing

> Research question under review. The scope or open status needs clarification before formalization.

Under what verifiable assumptions does ordinary Anderson mixing converge to a fixed point from every initial point in $\mathbb R^n$?

## Question

Let $g:\mathbb R^n\to\mathbb R^n$ and $r(x)=g(x)-x$. Fix a positive memory depth $m$ and write $m_k=\min(m,k)$. Form matrices $X_k$ and $R_k$ from the latest $m_k$ consecutive differences of iterates and residuals, respectively. Choose

$$
\gamma_k\in\arg\min_\gamma\|r(x_k)-R_k\gamma\|_2
$$

and update

$$
x_{k+1}=x_k-X_k\gamma_k+
\beta_k\bigl(r(x_k)-R_k\gamma_k\bigr).
$$

With empty history, the first step is $x_1=x_0+\beta_0r(x_0)$.

Identify classes of maps, memory depths and positive damping parameters that guarantee convergence from arbitrary $x_0$. A weaker objective is convergence of a subsequence to a fixed point. Any proposed guarantee should specify how nonunique least-squares minimizers are handled.

## Source and progress

Li and Bao raise the general issue in [Section 4](https://arxiv.org/pdf/2309.04091#page=10) of [*Riemannian Anderson Mixing Methods for Minimizing $C^2$ Functions on Riemannian Manifolds*](https://doi.org/10.1287/moor.2023.0284). Their global theorem concerns a regularized algorithm. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4409800077_p0) expands their observation into a Euclidean research programme.

The [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4409800077_p0/partial_progress/4.pdf) gives restricted convergence results and a scalar four-cycle. A [December 2026 preprint](https://arxiv.org/abs/2612.02735) by Quartz, Liu and De Sterck reports a sharp contraction threshold for undamped depth one and divergence examples for every larger memory depth. These results substantially narrow the question for contractions. The broader programme leaves the admissible structural assumptions and damping rules unspecified.

## Source record

- [Open Problems in OR · W4409800077_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4409800077_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0284) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4409800077_p0/partial_progress/4.pdf)
