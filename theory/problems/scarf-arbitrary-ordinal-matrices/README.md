# Scarf’s algorithm with arbitrary ordinal matrices

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

In [*Scarf’s Algorithm and Stable Marriages*](https://doi.org/10.1287/moor.2023.0055), Yuri Faenza, Chengyue He and Jay Sethuraman establish polynomial convergence for a particular encoding of marriage preferences. In [Section 8, page 35](https://arxiv.org/pdf/2303.00791#page=35), they ask whether polynomial convergence extends to every ordinal matrix on the bipartite matching polytope.

## Question

Let $G=(V,E)$ be bipartite, with $n=|V|$, $m=|E|$ and vertex–edge incidence matrix $M$. Consider
$$
P=\{x\geq 0:(I_n\mid M)x=\mathbf 1\}.
$$
An ordinal matrix $C$ gives a strict ranking of the columns in each row $i$, with $c_{ii}<c_{ie}<c_{ij}$ for every edge $e$ and every other identity column $j$.

Scarf’s algorithm starts with the identity basis $B$. Its initial ordinal basis $D$ replaces the first identity column by the edge maximizing the first row of $C$. Each iteration performs a cardinal pivot followed, if necessary, by the uniquely determined ordinal pivot. The algorithm stops when $B=D$.

Does there exist a polynomial $p$ such that every instance admits a terminating execution of at most $p(n+m)$ iterations, allowing suitable choices at degenerate cardinal pivots? This is the interpretation adopted by the [problem database](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4410395976_p0).

## Reported negative answer

A [May 2026 report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4410395976_p0/partial_progress/10.pdf), subsequently classified as partial progress, proposes a construction using disjoint edges and an isolated vertex.

An [August 2026 candidate solution](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4410395976_p0/solutions/10.pdf) claims that on $K_{k,k}$, suitable ordinal matrices force the shortest terminating execution to take exactly $2^{k-1}-1$ iterations. The proposed construction encodes a reflected Gray-code path and limits progress to one position per iteration.

This would give a superpolynomial lower bound in the $k^2+2k$ columns, even with favorable tie-breaking. The claim has not been independently checked here.

## Source record

- [Open Problems in OR · W4410395976_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4410395976_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0055) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4410395976_p0/solutions/10.pdf) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4410395976_p0/partial_progress/10.pdf)
