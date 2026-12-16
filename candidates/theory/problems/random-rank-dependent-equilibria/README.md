# Non-deterministic equilibria under rank-dependent utility

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can a genuinely random portfolio strategy be a strict equilibrium for an investor with rank-dependent preferences?

## Question

Consider the constant-coefficient Brownian market of Wei, Xia and Zhao. There are $n\le d$ risky assets, a risk-free rate $r$, an excess-return vector $\mu$ and a volatility matrix $\sigma$ with $\sigma\sigma^\top$ positive definite. A progressively measurable portfolio process $\pi$ generates wealth according to

$$
\frac{dX_s}{X_s}=(r+\pi_s^\top\mu)\,ds+\pi_s^\top\sigma\,dW_s.
$$

Starting from wealth $x>0$ at time $t$, the investor evaluates terminal wealth by

$$
J(t,x;\pi)=\int_0^1 U(Q_t^{X_T^\pi}(p))\,d\bar w(t,p),
$$

where $U$ is CRRA utility, including logarithmic utility, $Q_t$ denotes a conditional quantile and $\bar w(t,p)=1-w(t,1-p)$ is the dual probability weighting function.

Does there exist an admissible, non-deterministic $\pi$ satisfying [Definition 2.3](https://arxiv.org/pdf/2409.19259#page=6)? For every $t<T$, $x>0$ and nonzero bounded $\mathcal F_t$-measurable direction $\kappa$ admitting sufficiently short admissible spikes, the requirement is

$$
\lim_{\varepsilon\downarrow0}
\operatorname{ess\,sup}_{0<h<\varepsilon}
\frac{J(t,x;\pi+\kappa\mathbf1_{[t,t+h)})-J(t,x;\pi)}{h}
<0\quad\text{a.s.}
$$

## Source and status

The question appears in [Section 5 of the 2024 preprint](https://arxiv.org/pdf/2409.19259#page=29), *Time-Consistent Portfolio Selection for Rank-Dependent Utilities in an Incomplete Market*. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7127637708_p0) cites the [2026 journal article](https://doi.org/10.1287/moor.2024.0720), which introduces closed convex portfolio constraints. The formulation above follows the preprint.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7127637708_p0/partial_progress/46.pdf) reports an obstruction to the printed strictness condition and constructs a random logarithmic equilibrium under a modified condition requiring strictness only where $\kappa\ne0$. These claims warrant independent review.

## Source record

- [Open Problems in OR · W7127637708_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7127637708_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0720) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7127637708_p0/partial_progress/46.pdf)
