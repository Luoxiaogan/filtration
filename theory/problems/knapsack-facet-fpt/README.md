# Fixed-parameter tractability of knapsack facet recognition

> Natural-language research question. A faithful formalization is pending.

Let $a\in\mathbb Z_{>0}^n$ and $b\in\mathbb Z_{>0}$ satisfy $\max_i a_i\le b$. Consider the full-dimensional knapsack polytope

$$
P=\operatorname{conv}\{x\in\{0,1\}^n:a^\top x\le b\}.
$$

Given a candidate inequality $\alpha^\top x\le\beta$ with nonnegative integer coefficients and right-hand side, define

$$
K=\bigl|\{\alpha_i:1\le i\le n,\ \alpha_i>0\}\bigr|.
$$

**Question.** Is there an algorithm that decides in time $f(K)n^{O(1)}$ whether the inequality defines a facet of $P$, where $f$ is computable and the polynomial exponent is independent of $K$?

The algorithm must determine both validity and whether the equality face has affine dimension $n-1$. Zero coefficients are permitted and do not contribute to $K$. The parameter counts distinct values in the candidate inequality, regardless of how many distinct knapsack weights occur.

Rui Chen and Haoran Zhu pose this question in [Section 5, page 16](https://arxiv.org/pdf/2211.03311#page=16) of [*The Complexity of Recognizing Facets for the Knapsack Polytope*](https://doi.org/10.1287/moor.2024.0481). They establish $\mathrm{D}^p$-completeness in general and an $n^{K+O(1)}$ algorithm under unit-cost arithmetic. The question asks whether the dependence on $K$ can be removed from the exponent.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4416295153_p0) includes a [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4416295153_p0/partial_progress/34.pdf). For strictly positive candidate coefficients, it reports a reduction to lattice-point counting in dimension $2K$ and identifies a counterexample to an earlier proposed algorithm. The required uniform counting bound remains conditional. No resolution was identified in the literature reviewed through 16 December 2026.

## Source record

- [Open Problems in OR · W4416295153_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4416295153_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0481) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4416295153_p0/partial_progress/34.pdf)
