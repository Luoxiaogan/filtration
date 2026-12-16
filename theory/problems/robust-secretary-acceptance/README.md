# Acceptance probability and the optimal robust secretary ratio

> Research question under review. The scope or open status needs clarification before formalization.

In [Robust Online Selection with Uncertain Offer Acceptance](https://doi.org/10.1287/moor.2023.0210), Sebastian Perez-Salazar, Mohit Singh and Alejandro Toriello study online selection when candidates can decline offers.

Suppose $n\ge 1$ candidates with distinct ranks arrive in uniformly random order. The decision maker knows $n$ and the common acceptance probability $p\in(0,1]$. At each arrival, the decision maker observes the candidate's rank among those seen so far and may make an offer. Acceptance is independent across candidates and ends the process. After rejection, selection continues.

For a randomized policy $P$, define its robust ratio by

$$
\gamma_P(p)=\min_{1\le k\le n}
\frac{\Pr_P(\text{an accepting candidate of absolute rank at most }k\text{ is selected})}
{1-(1-p)^k}.
$$

The denominator is the probability that at least one of the best $k$ candidates would accept. Define

$$
\gamma_n^*(p)=\sup_P\gamma_P(p),
\qquad
\gamma_\infty^*(p)=\lim_{n\to\infty}\gamma_n^*(p).
$$

The limit exists by the paper's Lemma 1.

## Question

For every fixed $n$, is $\gamma_n^*$ convex and nonincreasing on $(0,1]$? Does each property hold for $\gamma_\infty^*$?

[Section 9, page 24](https://arxiv.org/pdf/2112.00842#page=24) describes an empirical observation for finite horizons and an expectation for the limit. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3216294154_p0) asks for both assertions to be established or refuted.

## Reported progress

A [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3216294154_p0/partial_progress/69.pdf) reports that $\gamma_3^*$ violates convexity at the midpoint of $1/6$ and $1/5$. The database editors classify this as partial progress. The report leaves finite-horizon monotonicity and both limiting properties unresolved.

## Source record

- [Open Problems in OR · W3216294154_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3216294154_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0210) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3216294154_p0/partial_progress/69.pdf)
