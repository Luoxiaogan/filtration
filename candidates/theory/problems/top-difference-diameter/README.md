# Diameter of preference spaces under the top-difference semimetric

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Let $X$ be a finite set of $n\ge 2$ alternatives. Write $A(X)$ for the reflexive relations on $X$ whose strict parts contain no directed cycles, and $P(X)$ for the reflexive, transitive relations on $X$. Neither class requires completeness.

For a relation $R$, write $y\succ_R x$ when $yRx$ and $\neg xRy$. The maximal alternatives in a menu $S\subseteq X$ are

$$
M(S,R)=\{x\in S:\nexists y\in S,\ y\succ_R x\}.
$$

The top-difference semimetric measures disagreement across all menus:

$$
D(R,Q)=\sum_{S\subseteq X}|M(S,R)\triangle M(S,Q)|.
$$

The diameter of a class is the maximum distance between two of its members.

## Question

In [A Class of Dissimilarity Semimetrics for Preference Relations](https://doi.org/10.1287/moor.2022.0351), Hiroki Nishimura and Efe A. Ok determine the diameter of the total preorders in Theorem 4.1. At the [end of Section 4, after Table 1](https://arxiv.org/pdf/2203.04418#page=25), they ask whether either inequality below is an equality:

$$
\operatorname{diam}_D A(X)
\ge \operatorname{diam}_D P(X)
\ge n2^{n-1}+2-2^{\lfloor n/2\rfloor}-2^{\lceil n/2\rceil}.
$$

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4388047886_p0) asks more generally for exact expressions for either or both diameters.

## Reported progress

A [solution report dated May 29, 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4388047886_p0/solutions/97.pdf) claims that **both inequalities are equalities for every $n\ge2$**. It decomposes disagreement by alternative and uses two topological orderings to bound the total disagreement from above. Its extremal pair consists of two total preorders with complementary top indifference classes of sizes $\lfloor n/2\rfloor$ and $\lceil n/2\rceil$, each ranking the remaining alternatives strictly.

As of December 16, 2026, this is a reported solution whose proof has not been independently verified here.

## Source record

- [Open Problems in OR · W4388047886_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4388047886_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0351) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4388047886_p0/solutions/97.pdf)
