# Deterministic exact matching in bipartite graphs

> Natural-language research question. A faithful formalization is pending.

## Question

Let $G=(A,B;E)$ be a bipartite graph with $|A|=|B|=n$, and let $R\subseteq E$ be the red edges. All other edges are blue. Given an integer $k$, can a deterministic polynomial-time algorithm decide whether there is a perfect matching $M$ satisfying

$$|M\cap R|=k,$$

and return such a matching whenever one exists?

The running-time bound must hold uniformly over all input graphs, colorings and targets. The requirement of equality is essential. Even when perfect matchings exist with red counts below and above $k$, the target itself may be unattainable.

## Source

Csáji, Király, Takazawa and Yokoi discuss this classical problem in [*Popular Maximum-Utility Matchings with Matroid Constraints*](https://doi.org/10.1287/moor.2024.0633). Their [Section 5.1, Theorem 21](https://arxiv.org/pdf/2407.09798#page=22) reduces exact matching to a one-sided popular near-maximum-weight matching problem. The paper states the decision problem. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414427837_p0) additionally requests witness recovery.

## Research status

The [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414427837_p0/partial_progress/29.pdf) develops a sum-of-squares determinant identity and identifies a sufficient isolation condition. It also reports defects in version 3 of Yuefeng Du’s proposed polynomial-time algorithm. [Du withdrew the preprint](https://arxiv.org/abs/2604.01571) on 7 December 2026, citing a proof flaw.

[Goel’s December 2026 preprint](https://arxiv.org/abs/2612.04427) reports a deterministic subexponential-time algorithm with witness recovery for general graphs. Its running-time guarantee falls short of polynomial time. As of 16 December 2026, the sources reviewed here support retaining the question as an open candidate.

## Source record

- [Open Problems in OR · W4414427837_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414427837_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0633) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414427837_p0/partial_progress/29.pdf)
