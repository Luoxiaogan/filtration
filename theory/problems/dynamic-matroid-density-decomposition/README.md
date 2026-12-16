# Dynamic density-based matroid decomposition

> Research question under review. The scope or open status needs clarification before formalization.

Can the density-based decomposition of a matroid restriction be maintained more efficiently than by computing it from scratch after every single-element update?

Chien-Chung Huang and François Sellier ask this question in the [introduction, page 6](https://arxiv.org/pdf/2310.16827#page=6) of [*Robust Sparsification for Matroid Intersection with Applications*](https://doi.org/10.1287/moor.2024.0562). It also appears in the [open-problems database](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4416665164_p0).

## Problem

Fix a finite loopless matroid $M=(V,\mathcal I)$ of rank $k$. For a matroid $N$, define the density of a nonempty set $U$ by

$$
\rho_N(U)=\frac{|U|}{r_N(U)},
$$

with density $+\infty$ for nonempty sets of rank zero and density zero for the empty set.

Given an active set $X\subseteq V$, start with the restriction $M|X$. Choose a densest subset of maximum cardinality, record it as the next block, and contract it. Repeat until no elements remain. Pad the ordered decomposition with empty blocks to length $k$, following [Section 2, Algorithm 1](https://arxiv.org/pdf/2310.16827#page=7).

Maintain this exact decomposition as individual elements enter or leave $X$. The authors describe a polynomial-time static procedure using submodular minimization. They leave the desired improvement in update time unspecified.

## Reported progress

A [candidate algorithm](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4416665164_p0/partial_progress/37_W4416665164_p0.pdf) proposes retaining a prefix and rebuilding a suffix. Its accompanying assessment flags issues.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4416665164_p0/partial_progress/pipeline_final_37.pdf) reports that recomputation can be confined to blocks in a unit interval of densities. This interval can contain the entire active set.

Both reports address opportunities to reuse previous work. Neither establishes a uniform worst-case improvement over static recomputation. Whether their conditional savings suffice to answer the original qualitative question requires review.

## Source record

- [Open Problems in OR · W4416665164_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4416665164_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0562) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4416665164_p0/partial_progress/37_W4416665164_p0.pdf) · [Progress note 2](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4416665164_p0/partial_progress/pipeline_final_37.pdf)
