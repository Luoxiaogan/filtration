# The sparse-sample limit for matroid secretary problems

> Research question under review. The scope or open status needs clarification before formalization.

Correa, Cristi, Epstein and Soto ask in [Section 5.3](https://arxiv.org/pdf/2011.06516#page=23) of [Sample-Driven Optimal Stopping](https://doi.org/10.1287/moor.2023.1363) whether the connection between single-choice optimal stopping and the i.i.d. prophet inequality extends to matroids.

## Question

Fix a finite matroid $M=(S,\mathcal I)$ and adversarial nonnegative weights $w$. Each element independently enters a history sample with probability $p$. The algorithm observes the sample and its relative weight ordering. The remaining elements $R$ arrive in uniformly random order, revealing their relative ranks among the elements seen so far. The algorithm must irrevocably accept or reject each arrival while maintaining an independent set $A$.

Let $\beta_M(p)$ be the best guarantee $\rho$ achievable by a randomized online algorithm uniformly over all weight assignments, meaning that

$$
\mathbb E[w(A)]\geq
\rho\,\mathbb E\left[\max_{\substack{I\subseteq R\\I\in\mathcal I}}w(I)\right].
$$

For the class $\mathcal M$ of all finite matroids, define

$$
L=\lim_{p\uparrow1}\inf_{M\in\mathcal M}\beta_M(p).
$$

**Is there a natural matroid analogue of the i.i.d. prophet inequality whose optimal competitive ratio equals $L$?**

For rank-one matroids, the corresponding limit equals the classical i.i.d. prophet constant, approximately $0.745$. The authors suggest several possible comparison models, including independent draws from a common known distribution. They leave the choice of analogue open.

## Progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3105682563_p0) includes a [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3105682563_p0/partial_progress/59.pdf) reporting an equivalent formulation using expected ranks of weight prefixes. [Singla’s September 2026 preprint](https://arxiv.org/abs/2609.14555) reports a constant guarantee for ordinary matroid secretary. Neither result identifies the exact limiting ratio with an independently motivated probabilistic model.

## Source record

- [Open Problems in OR · W3105682563_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3105682563_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.1363) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3105682563_p0/partial_progress/59.pdf)
