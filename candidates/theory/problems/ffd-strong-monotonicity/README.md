# Strong monotonicity of First Fit Decreasing

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Xin Huang and Erel Segal-Halevi posed [Conjecture 1 in Section 8](https://arxiv.org/pdf/2302.04581#page=24) of [A Reduction from Chores Allocation to Job Scheduling](https://doi.org/10.1145/3580507.3597676).

## Question

Let $M$ be a finite set of chores with additive costs $v$. For $n\ge 2$, let $\mu$ be the minimum possible maximum bundle cost among partitions of $M$ into $n$ bundles. Set $\tau=\alpha\mu$.

First Fit Decreasing (FFD) considers chores in decreasing order of cost, breaking ties consistently, and places each chore in the first of $n$ bins where it fits within capacity $\tau$.

Consider an ordered collection of disjoint bundles $A_1,\ldots,A_n$, possibly leaving chores unassigned. Before bundle $k$, let $B_k$ be a lexicographically maximal subset of the remaining chores with cost at most $\tau$. Compare bundles by their decreasing sequences of costs, padded with zeros. The collection is **First Fit Valid** (FFV) if $A_k\ge_{\mathrm{lex}}B_k$ for every $k$. The bundles $A_k$ may exceed capacity.

For every $n\ge2$ and $\alpha\ge8/7$, does successful packing by FFD imply that every FFV collection at the same threshold covers $M$?

## Reported counterexample

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533394_p0) explicitly permits nonnegative costs. An [August 2026 solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533394_p0/solutions/8.pdf) claims a counterexample for every $\alpha\ge1$. It uses two chores of costs $1$ and $0$. FFD packs both, whereas the proposed FFV collection contains only the unit-cost chore in its first bundle and leaves every subsequent bundle empty. Zero padding makes the omitted chore invisible to lexicographic comparison.

The report does not resolve the strictly positive-cost variant or the weaker question of whether increasing FFD's capacity preserves success.

## Source record

- [Open Problems in OR · W4383533394_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533394_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597676) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533394_p0/solutions/8.pdf)
