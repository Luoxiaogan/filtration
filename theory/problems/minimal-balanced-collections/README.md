# Enumerating minimal balanced collections

> Research question under review. The scope or open status needs clarification before formalization.

Let $N=\{1,\ldots,n\}$ be a set of labelled players, with $n\geq 1$. A collection $\mathcal B$ of distinct nonempty subsets of $N$ is **balanced** if there are real weights $\lambda_S>0$ satisfying

$$
\sum_{\substack{S\in\mathcal B\\i\in S}}\lambda_S=1
\qquad\text{for every }i\in N.
$$

It is **minimal** if no proper subcollection is balanced, even when the weights can be chosen afresh. Write $\mathcal B^*(n)$ for all minimal balanced collections except $\{N\}$.

**Question.** How can one enumerate $\mathcal B^*(n)$ for arbitrary $n$? In particular, can one obtain an explicit general formula for $|\mathcal B^*(n)|$?

Every partition is a minimal balanced collection. Overlapping coalitions give further examples, such as the three pairs of a three-player set, each with weight $1/2$. Minimal balanced collections have unique balancing weights and at most $n$ members.

García-Segador, Grabisch and Miranda raise the enumeration problem in the [introduction to *On the Set of Balanced Games*](https://arxiv.org/pdf/2501.14341#page=2). Their [Section 5.5](https://arxiv.org/pdf/2501.14341#page=22) relates the count to the facets of a polytope of balanced games. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4401542271_p0) makes the exact counting objective explicit.

[Earlier work](https://findresearcher.sdu.dk/ws/portalfiles/portal/242014252/mbc22.pdf) describes constructive generation. [Subsequent research](https://arxiv.org/pdf/2601.15318#page=26) gives the asymptotic equivalent $2^{n^2-n+1}/n!$. A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4401542271_p0/partial_progress/131.pdf) reports an exact finite reduction to Boolean templates. It leaves their general enumeration unresolved. The original question specifies no criterion for deciding when such a reduction constitutes a satisfactory answer.

## Source record

- [Open Problems in OR · W4401542271_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4401542271_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0379) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4401542271_p0/partial_progress/131.pdf)
