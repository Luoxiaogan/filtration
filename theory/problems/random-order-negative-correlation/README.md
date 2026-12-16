# Random-order contention resolution under negative correlation

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Brubach et al. ask in [Section 1.2, page 6](https://arxiv.org/pdf/2106.06892v3#page=6) of [Improved Guarantees for Offline Stochastic Matching via New Ordered Contention Resolution Schemes](https://doi.org/10.1287/moor.2022.0256) whether negative correlation suffices to retain the optimal independent-activation guarantee for random-order selection.

## Question

Let $E$ be a finite set with activation indicators $Z_i\in\{0,1\}$ and marginals $z_i=\Pr(Z_i=1)$ satisfying $\sum_{i\in E}z_i\leq 1$. Assume that for every $S\subseteq E$ and $b\in\{0,1\}$,

$$
\Pr\left(\bigcap_{i\in S}\{Z_i=b\}\right)
\leq \prod_{i\in S}\Pr(Z_i=b).
$$

Elements arrive in an independent uniformly random permutation. Each arrival reveals the element and its activation status. A randomized online algorithm may immediately accept an active element or irrevocably discard it. It may accept at most one element overall.

Can such a scheme guarantee, for every admissible instance and every $i\in E$,

$$
\Pr(i\text{ is accepted})\geq (1-1/e)z_i?
$$

The source paper establishes this guarantee when the scheme can choose the observation order.

## Reported counterexample

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3171990983_p0) links to a [solution report dated June 24, 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3171990983_p0/solutions/64.pdf). It claims a five-element counterexample with total marginal mass one. Using a weighted selection problem and dynamic programming, the report bounds the achievable common selection factor above by $0.630043$, strictly below $1-1/e$, even when the algorithm knows the joint activation law.

The claimed negative answer concerns the displayed inequalities alone. It leaves room for stronger guarantees under additional assumptions on the rounding procedure. The report has not been independently verified here.

## Source record

- [Open Problems in OR · W3171990983_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3171990983_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0256) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3171990983_p0/solutions/64.pdf)
