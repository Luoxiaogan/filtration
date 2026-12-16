# Polynomial-time secretary matching with edge arrivals

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can an online algorithm achieve a competitive ratio of $1/4$ in polynomial time for weighted matching in general graphs?

## Problem

Let $G=(V,E)$ be an undirected graph with $m$ edges and arbitrary fixed nonnegative edge weights. The algorithm knows $m$ in advance. Edges arrive in uniformly random order, revealing their endpoints and weights upon arrival. Starting with the empty matching, the algorithm must immediately and irrevocably accept or reject each edge. Accepted edges must have disjoint endpoints.

Find a polynomial-time online algorithm whose output matching $M$ satisfies

$$
\mathbb E[w(M)]\geq \frac14\max_{N\text{ matching in }G}w(N)
$$

for every instance. The expectation includes both the arrival order and any internal randomness.

## Origin

Ezra, Feldman, Gravin and Tang established the competitive guarantee in [Tight Bounds for Secretary Matching in General Graphs](https://doi.org/10.1287/moor.2022.0206). Their algorithm uses conditional probabilities of endpoint availability whose efficient computation was unclear. The [remark following Theorem 5.2](https://arxiv.org/pdf/2011.01559#page=23) asks whether any polynomial-time algorithm can attain the same guarantee. See also [Open Problems in Operations Research, problem 139](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4404717018_p0).

## Reported solution

An [anonymous June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4404717018_p0/solutions/139.pdf) claims an affirmative answer. It rejects the first $\lfloor m/2\rfloor$ edges, then accepts each feasible arriving edge belonging to a maximum-weight matching of all edges observed so far. Ties are resolved independently of arrival order.

The note uses reverse exposure of earlier arrivals to bound endpoint availability. It claims a competitive ratio of at least

$$
\frac{\lfloor m/2\rfloor\lceil m/2\rceil}{m(m-1)}
\geq \frac14
$$

for $m\geq2$, with optimal performance for $m=1$. The database editors classified the note as a solution on 25 August 2026. This account records that claim without independent verification.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W4404717018_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4404717018_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0206) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4404717018_p0/solutions/139.pdf)
