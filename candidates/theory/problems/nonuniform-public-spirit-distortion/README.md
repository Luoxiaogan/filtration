# Nonuniform public spirit and voting distortion

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can increasing individual voters’ concern for social welfare ever increase the worst-case distortion of a deterministic voting rule?

Flanigan, Procaccia and Wang pose this question in [Section 4.2 of *Distortion Under Public-Spirited Voting*](https://arxiv.org/pdf/2305.11736#page=14) ([EC 2023](https://doi.org/10.1145/3580507.3597722)). The [Open Problems in Operations Research entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533465_p0) asks for the universal version of their question.

## Problem

Let $n\ge 1$ voters have utilities $u_i(a)\in[0,1]$ over $m\ge 4$ alternatives. Write $S_a=\sum_i u_i(a)$ for social welfare. Given a public-spirit vector $\gamma\in[0,1]^n$, voter $i$ ranks alternatives in decreasing order of

$$
(1-\gamma_i)u_i(a)+\gamma_i S_a/n.
$$

Equal scores may be ordered arbitrarily. Let $\Pi(U,\gamma)$ contain all compatible strict ranking profiles, and let $f$ select one winner from each profile. Define worst-case distortion by

$$
D(f,\gamma)=
\sup_{U\ne 0}\ \sup_{\pi\in\Pi(U,\gamma)}
\frac{\max_a S_a}{S_{f(\pi)}}.
$$

A zero denominator gives infinite distortion. The all-zero matrix is excluded to avoid $0/0$.

Does every deterministic rule satisfy

$$
\gamma'\ge\gamma\quad\Longrightarrow\quad
D(f,\gamma')\le D(f,\gamma)
$$

for every $n$ and every componentwise ordered pair of public-spirit vectors? The two suprema over utilities may involve different elections.

## Reported progress

The original paper establishes the inequality for all rules with at most three alternatives and for Copeland and Plurality with any number of alternatives.

An [AI-generated solution report dated 24 August 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533465_p0/solutions/9.pdf) claims the full result for every finite number of alternatives. Its argument fixes a ranking profile and winner, studies parameterized linear programs using duality, and treats fully public-spirited voters by a limiting argument. The claimed resolution has not been independently established here.

## Source record

- [Open Problems in OR · W4383533465_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533465_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597722) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533465_p0/solutions/9.pdf)
