# Minimum-sum hypergraph partitioning

> Natural-language research question. A faithful formalization is pending.

For each fixed integer $k\ge 5$, determine the computational complexity of minimizing the sum of the boundary sizes of the parts of a hypergraph partition.

Let $G=(V,E)$ be a finite, explicitly represented, unweighted hypergraph, allowing repeated hyperedges, with $|V|\ge k$. For $U\subseteq V$, define

$$
\delta(U)=\{e\in E:e\cap U\ne\varnothing,\ e\cap(V\setminus U)\ne\varnothing\}.
$$

Find a partition of $V$ into $k$ nonempty, pairwise disjoint sets minimizing

$$
\sum_{i=1}^k |\delta(V_i)|.
$$

Does an exact polynomial-time algorithm exist for every fixed $k$? Alternatively, can NP-hardness be established for some fixed $k$?

A hyperedge meeting $r\ge2$ parts contributes $r$ to this objective. The ordinary hypergraph $k$-cut objective counts that hyperedge once. This distinction prevents a direct application of known minimum-cut enumeration results.

## Source and progress

Beideman, Chandrasekaran and Wang pose the question in [Section 7 of their preprint](https://arxiv.org/pdf/2204.09178#page=23), [Counting and Enumerating Optimum Cut Sets for Hypergraph $k$-Partitioning Problems for Fixed $k$](https://doi.org/10.1287/moor.2022.0259). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4389673940_p0) retains the preprint’s threshold of $k\ge5$.

The [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389673940_p0/partial_progress/103.pdf) explains polynomial-time solvability for $k=5$ and reports that the journal version already incorporates this result.

A [November 2026 preprint by Liu, Shi and Xu](https://arxiv.org/abs/2611.21187) reports a polynomial-time algorithm for general submodular five-partition and explicitly derives the hypergraph case $k=6$. As of 16 December 2026, the remaining range identified by this review is **fixed $k\ge7$**, subject to the reported result.

## Source record

- [Open Problems in OR · W4389673940_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4389673940_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0259) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389673940_p0/partial_progress/103.pdf)
