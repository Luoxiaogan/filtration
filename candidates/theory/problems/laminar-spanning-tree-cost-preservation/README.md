# Cost-preserving spanning trees with laminar cut bounds

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Martin Nägele and Rico Zenklusen ask about constant multiplicative violations of laminar cut bounds in the [introduction, p. 2](https://arxiv.org/pdf/2301.09340#page=2) of [A New Dynamic Programming Approach for Spanning Trees with Chain Constraints and Beyond](https://doi.org/10.1287/moor.2023.0012). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4387617469_p0) makes the cost guarantee explicit.

## Question

Let $G=(V,E)$ be a finite connected undirected graph with nonnegative edge costs $c$. Let $\mathcal L$ be a family of nonempty proper subsets of $V$ such that any two members are nested or disjoint. For each $S\in\mathcal L$, let $\delta(S)$ denote the edges with exactly one endpoint in $S$, and prescribe an integer upper bound $b_S\ge 0$.

Assume some spanning tree respects every bound. Write $\mathrm{OPT}$ for the minimum cost of such a tree.

Does there exist a universal constant $\beta\ge 1$ and a polynomial-time algorithm that returns a spanning tree $T$ satisfying

$$
c(T)\le \mathrm{OPT},
\qquad
|T\cap\delta(S)|\le \beta b_S
\quad\text{for every }S\in\mathcal L?
$$

The family may have arbitrary width.

## Reported resolution

The supplied [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4387617469_p0/partial_progress/94.pdf) reports a factor of three under an additional alignment condition on an optimal primal-dual pair.

On 13 November 2026, Jannis Blauth and Rico Zenklusen announced a general result in [A Framework for Cost-Preserving Rounding with Applications to Laminar Thin Trees, Theorem 1.1](https://arxiv.org/pdf/2611.18399#page=3). They report polynomial-time rounding of any spanning-tree polytope point $x$ with cost at most $c^\top x$ and at most $26x(\delta(S))$ crossings per prescribed cut. Applied to an optimal solution of the natural cut-constrained linear relaxation, this would answer the question affirmatively with $\beta=26$. The reported proof has not been independently verified here.

## Source record

- [Open Problems in OR · W4387617469_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4387617469_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0012) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4387617469_p0/partial_progress/94.pdf)
