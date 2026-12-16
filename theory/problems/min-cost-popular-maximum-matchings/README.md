# Minimum-cost popular maximum matchings

> Natural-language research question. A faithful formalization is pending.

What is the computational complexity of finding a minimum-cost popular maximum matching in a hospitals/residents instance with strict, possibly incomplete preferences?

## Problem

Let $G=(R\cup H,E)$ be a finite bipartite graph of acceptable resident–hospital pairs. Each resident can join at most one hospital, and each hospital $h$ has a positive integer capacity $q_h$. Every vertex strictly ranks its neighbors. Each edge $e$ has a cost $c_e$.

Compare two feasible matchings $M$ and $N$. A resident contributes $+1$ if it prefers its assignment in $M$, $-1$ if it prefers its assignment in $N$, and zero for identical assignments. Being unmatched ranks last.

At each hospital, remove residents common to both assignments. Pad the smaller remaining set with dummy residents ranked below every real resident. Pair the two sets bijectively and sum the pairwise votes in favor of $M$. The hospital contributes the **minimum** such sum over all bijections.

Let $\Delta(M,N)$ be the total contribution of all residents and hospitals, and let $\mathcal M$ contain all maximum-cardinality matchings. The objective is

$$
\min\left\{\sum_{e\in M}c_e:
M\in\mathcal M,\quad
\Delta(M,N)\ge 0\ \text{for every }N\in\mathcal M
\right\}.
$$

Can this optimization problem be solved in polynomial time, or can NP-hardness be established?

## Source and progress

Kavitha and Makino pose the question in [Section 4, page 20](https://www.tcs.tifr.res.in/~kavitha/MatchUp2024.pdf#page=20) of [*Min-Cost Popular Matchings in a Hospitals/Residents Instance with Complete Preferences*](https://doi.org/10.1287/moor.2024.0634). Their cloning construction can miss popular maximum matchings when preferences are incomplete.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4416664990_p0) includes a [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4416664990_p0/partial_progress/36.pdf) reporting a five-edge obstruction to a proposed matroid-based optimization method. The note explicitly leaves the complexity classification unresolved.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W4416664990_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4416664990_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0634) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4416664990_p0/partial_progress/36.pdf)
