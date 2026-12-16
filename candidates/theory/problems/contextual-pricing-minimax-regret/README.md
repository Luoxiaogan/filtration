# Minimax regret in distribution-free contextual dynamic pricing

> Research question under review. The scope or open status needs clarification before formalization.

What is the optimal regret rate when both the linear component of customer valuations and the distribution of valuation noise are unknown?

At each period $t$, a seller observes a context $x_t\in\mathbb R^d$ with $\|x_t\|_\infty\le 1$ and selects a price $p_t$. The customer has valuation

$$
v_t=x_t^\top\theta_0+z_t,
$$

where $\theta_0$ is unknown and the noises are independent draws from an unknown distribution with CDF $F$. The seller observes only whether $v_t\ge p_t$.

Write $f_q(p)=p(1-F(p-q))$ and let $p^*(x)$ maximize expected revenue for $q=x^\top\theta_0$. The objective is to minimize worst-case expected cumulative regret

$$
\mathbb E\sum_{t=1}^T
\left[f_{x_t^\top\theta_0}(p^*(x_t))
-f_{x_t^\top\theta_0}(p_t)\right].
$$

## Question

Determine the minimax exponent in $T$ under the regularity conditions of Luo, Sun and Liu’s [Distribution-Free Contextual Dynamic Pricing](https://doi.org/10.1287/moor.2023.1369). In particular, is a lower bound of order $T^{2/3}$ necessary, up to logarithmic factors?

Their [Section 3, Theorem 1 and Remark 2](https://arxiv.org/pdf/2109.07340#page=18) discuss this conjecture. The theorem includes an additional parameter-estimation error term. Its assumptions require Lipschitz continuity of $F$ and a uniform quadratic bound

$$
f_q(p^*(x))-f_q(p)\le C(p^*(x)-p)^2
$$

for every feasible context and $p\in[0,p_{\max}]$.

## Progress and scope

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4376149422_p0) allows a broader interpretation of the distribution class. [Subsequent research](https://arxiv.org/abs/2406.17184) reports minimax guarantees under Lipschitz noise. The [supplied progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4376149422_p0/partial_progress/77.pdf) reports a $T^{3/5}$ lower bound under the quadratic condition and a matching non-contextual upper bound up to logarithms. Whether the full contextual model requires a larger exponent under precisely these conditions merits further review.

## Source record

- [Open Problems in OR · W4376149422_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4376149422_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.1369) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4376149422_p0/partial_progress/77.pdf)
