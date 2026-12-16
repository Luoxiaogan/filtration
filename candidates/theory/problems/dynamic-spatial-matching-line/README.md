# Optimal fully dynamic spatial matching on the line

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Yash Kanoria asks in [Section 7.2 of *Dynamic Spatial Matching*](https://arxiv.org/pdf/2105.07329#page=30) whether the logarithmic gap between the known cost bounds in one dimension can be closed. The question appears as [problem 22 in the Open Problems in Operations Research database](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285089627_p0).

## Model

Initially, $m\ge 2$ supply units occupy arbitrary locations in $[0,1]$. Each period brings a uniformly distributed demand $D_t$. An online policy must immediately select an available supply unit at location $S_t$, incurring cost $|D_t-S_t|$. The matched pair departs, and a new uniformly distributed supply unit arrives. All arrival locations are mutually independent.

The objective is to minimize the expected average matching distance

$$
\frac{1}{N}\sum_{t=1}^{N}\mathbb E[|D_t-S_t|].
$$

## Question

What is the optimal asymptotic order of this quantity as $m$ grows, for sufficiently long horizons?

[Theorems 3 and 4](https://arxiv.org/pdf/2105.07329#page=8) give a lower bound of $\Omega(\log m/m)$ for $N\ge m^2$ and an upper bound of $O((\log m)^2/m)$ for $N\ge Cm^3$. Kanoria conjectured that the lower bound was tight.

## Reported resolution

An [August 2026 partial-progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285089627_p0/partial_progress/22.pdf) proposes a stationary upper bound of $O((\log m)^{3/2}/m)$ using a directed matching rule on the circle.

On 28 November 2026, Kanoria submitted [*Near-clairvoyant dynamic two-sided matching on the line*](https://arxiv.org/abs/2611.39087). Its [Theorem 1.1](https://arxiv.org/pdf/2611.39087#page=2) reports a deterministic online policy attaining $O(\log m/m)$ for every $N\ge m^2$ from arbitrary initial locations. This would establish the conjectured order $\Theta(\log m/m)$. The reported resolution has not been independently verified here.

## Source record

- [Open Problems in OR · W4285089627_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285089627_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3490486.3538278) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285089627_p0/partial_progress/22.pdf)
