# Consistency of minimum-roughness regression at the noise variance

> Research question under review. The scope or open status needs clarification before formalization.

Eunji Lim’s [Estimating a Function and Its Derivatives Under a Smoothness Condition](https://doi.org/10.1287/moor.2020.0161) asks in [Section 7.3](https://arxiv.org/pdf/2405.10126#page=15) whether a residual tolerance approaching the noise variance suffices for consistency.

Let $m,d\ge1$ satisfy $2m>d$. Observe independent, identically distributed pairs with
$Y_i=f^*(X_i)+\varepsilon_i$, where $X_i$ has a positive continuous density on $[a,b]^d$. Conditional on $X_i$, the error has mean zero and variance $\sigma^2<\infty$.

Let $\mathcal F_m$ consist of distributions on $\mathbb R^d$ with square-integrable weak derivatives of order $m$, using their continuous representatives. Suppose $f^*\in\mathcal F_m$. For $S_n\ge0$, Problem (B) selects a minimizer $\hat g_n$ of

$$
J(f)=\sum_{|\alpha|=m}\int_{\mathbb R^d}|D^\alpha f(x)|^2\,dx
\quad\text{over }f\in\mathcal F_m
$$

subject to

$$
\frac1n\sum_{i=1}^n(Y_i-f(X_i))^2\le S_n.
$$

**Consistency conjecture.** If $S_n\to\sigma^2$, do the conclusions of [Corollary 2](https://arxiv.org/pdf/2405.10126#page=9) follow without separately assuming an almost-sure bound on $\limsup_n J(\hat g_n)$? These conclusions are almost-sure uniform convergence on the design cube and convergence in $L^2(P_X)$ of the function and its weak derivatives through order $m-1$.

**Rate question.** Which conditions on $S_n$ yield convergence rates? [Remark 4](https://arxiv.org/pdf/2405.10126#page=10) identifies an inequality relevant to attaining the empirical $L^2$ rate $n^{-m/(2m+d)}$.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4396581165_p0) combines these questions. A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4396581165_p0/partial_progress/117.pdf) reports rates for tolerances tied to the unobserved realized noise energy. Its results do not settle the general consistency conjecture.

## Source record

- [Open Problems in OR · W4396581165_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4396581165_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2020.0161) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4396581165_p0/partial_progress/117.pdf)
