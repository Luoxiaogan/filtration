# The untruncated hyperbola law for stable matchings

> [Lean draft](Statement.lean) · AI-generated. Compiled with Lean 4.36.0. Awaiting mathematical review.

In a random matching market, does the total latent value on one side determine the total on the other, simultaneously for every stable matching?

Consider a sequence of markets with $n$ men and $n$ women. Use the balanced normalization of [Ashlagi, Braverman and Zhao, *Welfare Distribution in Two-sided Random Matching Markets*](https://doi.org/10.1145/3580507.3597730). The positive rates $a_{ij},b_{ji}$ satisfy

$$
M_{ij}=\frac{a_{ij}b_{ji}}{n},
$$

where $M$ is doubly stochastic. For some constant $C\geq 1$ independent of $n$, all $a_{ij},b_{ji},nM_{ij}$ belong to $[1/C,C]$ for sufficiently large $n$.

Draw mutually independent $X_{ij}\sim\mathrm{Exp}(a_{ij})$ and $Y_{ji}\sim\mathrm{Exp}(b_{ji})$, using rate parameters. Each agent prefers smaller values. A bijection $\mu$ is stable if no pair strictly prefers each other to their assigned partners. Write $S_n$ for the set of stable bijections and define

$$
A_\mu=\sum_i X_{i,\mu(i)},\qquad
B_\mu=\sum_j Y_{j,\mu^{-1}(j)}.
$$

**Conjecture.** For every such sequence of markets,

$$
\sup_{\mu\in S_n}\left|\frac{A_\mu B_\mu}{n}-1\right|
\xrightarrow{\mathbb P}0.
$$

The authors propose this limit in [Section 3.1](https://arxiv.org/pdf/2302.08599#page=7) and revisit it after [Proposition 7.3](https://arxiv.org/pdf/2302.08599#page=18). Their stated concentration result uses truncated sums. A small fraction of agents can contribute substantially to the full sums, so controlling empirical distributions alone does not settle the question.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533309_p0) records the same conjecture. An [August 2026 partial-progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533309_p0/partial_progress/4.pdf) claims the homogeneous case and a conditional heterogeneous result. The general conclusion remains unresolved in the sources reviewed.

## Source record

- [Open Problems in OR · W4383533309_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533309_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597730) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533309_p0/partial_progress/4.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/stable-matching-hyperbola` or `./run.sh --modal problems/stable-matching-hyperbola`. The image attempts to build the draft.
