# Improving simultaneous metric and utilitarian distortion

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can a deterministic voting rule achieve metric distortion below $9$ while retaining $O(m^2)$ utilitarian distortion?

Gkatzelis, Latifian and Shah pose this question in [Best of Both Distortion Worlds](https://doi.org/10.1145/3580507.3597739) (EC 2023), [Section 3, page 8](https://arxiv.org/pdf/2305.19453#page=8). It also appears in the [Open Problems in Operations Research database](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533377_p0).

## Problem

Each of $n$ voters submits a strict ranking of all $m$ alternatives. A deterministic rule selects one winner $w$ using only these rankings. Evaluate the same rule under two interpretations of the preferences.

- **Metric distortion.** For every pseudometric on voters and alternatives consistent with the rankings, require
  $$\sum_i d(i,w)\le C\min_x\sum_i d(i,x).$$
  Higher-ranked alternatives must be weakly closer to the voter.
- **Utilitarian distortion.** For every consistent profile of nonnegative utilities summing to one per voter, require
  $$\max_x\sum_i u_i(x)\le Km^2\sum_i u_i(w).$$
  Higher-ranked alternatives must give weakly greater utility.

The constants must be independent of $m$ and $n$. The original paper obtains $C=9+\varepsilon$ for every fixed $\varepsilon>0$ and rules out $C=3$ under the quadratic utilitarian guarantee. The question is how far the upper bound can be reduced.

## Reported solution

A [model-generated solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533377_p0/solutions/7.pdf) dated 24 August 2026 claims that every fixed $\varepsilon>0$ permits simultaneous guarantees

$$C=3+\varepsilon,\qquad K=1+2/\varepsilon.$$

The proposed rule filters alternatives by first-place support and selects a surviving alternative satisfying a perfect-matching condition. If correct, the result would establish $3$ as the unattainable infimum of achievable metric constants. The reported argument has not been independently verified here.

## Source record

- [Open Problems in OR · W4383533377_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533377_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597739) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533377_p0/solutions/7.pdf)
