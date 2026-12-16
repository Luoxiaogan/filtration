# A central limit theorem for stochastic mirror descent in risk budgeting

> Research question under review. The scope or open status needs clarification before formalization.

In [Mirror Descent Algorithms for Risk Budgeting Portfolios](https://doi.org/10.1287/moor.2024.0847), Martin Arnaiz Iglesias, Adil Rengim Cetingoz and Noufel Frikha ask in their [conclusion](https://arxiv.org/pdf/2411.12323#page=25) for a central limit theorem describing the asymptotic error of their stochastic algorithm.

## Question

Let $X$ be a random vector of asset returns and $b$ a positive budget vector with $\sum_i b_i=1$. For a convex loss $L$ representing the transformed portfolio risk, define

$$
H((\xi,y),X)=L(\xi,-\langle y,X\rangle)-\sum_i b_i\log y_i.
$$

Let $z^\star=(\xi^\star,y^\star)$ minimize $h(z)=\mathbb E[H(z,X)]$ over $\mathbb R\times(0,\infty)^d$.

The [algorithm in Section 3.3.2](https://arxiv.org/pdf/2411.12323#page=11) uses independent samples of $X$. It takes an ordinary stochastic gradient step in $\xi$ and a multiplicative update in $y$, scaling the latter gradient by $\kappa(y)=\min(1,\min_i y_i)$. The updated vector is rescaled whenever its $\ell_1$ norm exceeds $m\geq\|y^\star\|_1$.

Under what regularity, moment and step-size assumptions does the estimation error have a Gaussian limit? Determine the normalization $a_n\to\infty$ and covariance $\Sigma$ such that

$$
a_n(Z_n-z^\star)\Rightarrow\mathcal N(0,\Sigma).
$$

The [database formulation](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4404530034_p0) allows either $Z_n=z_n$ or the paper’s weighted average $Z_n=\sum_{k=1}^n\gamma_k z_{k-1}/\sum_{k=1}^n\gamma_k$.

## Reported progress

A [partial solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4404530034_p0/partial_progress/2.pdf) claims Gaussian limits for raw iterates and ordinary arithmetic averages under stronger local assumptions and a strictly inactive limiting radial constraint. Its arithmetic average differs from the paper’s weighted estimator. The report leaves the boundary case and step sizes proportional to $1/n$ untreated. Its claims have not been independently verified here.

## Source record

- [Open Problems in OR · W4404530034_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4404530034_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0847) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4404530034_p0/partial_progress/2.pdf)
