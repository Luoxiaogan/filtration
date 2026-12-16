# The exact ratio for i.i.d. multiple-selection prophet inequalities

> Research question under review. The scope or open status needs clarification before formalization.

Fix integers $n\ge k\ge 2$. A decision-maker observes $n$ independent draws from a known continuous distribution $F$ on $[0,\infty)$. Each observation must be accepted or rejected immediately and irrevocably. At most $k$ observations may be accepted, and their sum is the reward.

Let $V_{n,k}(F)$ denote the maximum expected reward achievable by an online policy. A prophet who sees all observations in advance obtains expected reward

$$
P_{n,k}(F)=\mathbb E_F\left[\sum_{j=n-k+1}^{n}X_{(j)}\right],
$$

where the order statistics are increasing. Define

$$
\gamma_{n,k}=\inf_{F:\,0<P_{n,k}(F)<\infty}
\frac{V_{n,k}(F)}{P_{n,k}(F)}.
$$

**Question.** Find an analytical characterization of $\gamma_{n,k}$ for general $n$ and $k$.

Brustle, Perez-Salazar and Verdugo give an exact infinite-dimensional linear program in [Splitting Guarantees for Prophet Inequalities via Nonlinear Systems](https://doi.org/10.1287/moor.2024.0413). Their [Section 6](https://arxiv.org/pdf/2406.17767#page=28) also asks whether the constants $\theta_1^\star,\ldots,\theta_k^\star$ determined by their nonlinear differential system satisfy

$$
\inf_{n\ge k}\gamma_{n,k}
=\sum_{\ell=1}^{k}\theta_\ell^\star.
$$

This specific tightness question complements the broader request for an analytical formula.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4409528654_p0) includes a [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4409528654_p0/partial_progress/3.pdf) claiming an exact variational characterization of the fixed-$k$ limit and algebraicity at every finite horizon. The report explicitly leaves both the proposed tightness equality and the identification of the horizon infimum with the limit unresolved.

## Source record

- [Open Problems in OR · W4409528654_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4409528654_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0413) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4409528654_p0/partial_progress/3.pdf)
