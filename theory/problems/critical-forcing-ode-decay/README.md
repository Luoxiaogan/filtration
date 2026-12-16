# Critical forcing and decay of a nonlinear comparison equation

> Research question under review. The scope or open status needs clarification before formalization.

In [*An SDE perspective on stochastic convex optimization*](https://arxiv.org/abs/2207.02750), Rodrigo Maulen S., Jalal Fadili and Hedy Attouch study convergence rates for stochastic gradient flows. Their local Łojasiewicz analysis leads to a deterministic comparison problem in [Section 4.2, Remark 4.10 and Conjecture 4.11](https://arxiv.org/pdf/2207.02750#page=19).

## Question

Fix $a>0$ and $b>1$. For each $\delta>0$, let $\hat t_\delta>0$ be a localization time and let $p_\delta$ be nonnegative and integrable on $[\hat t_\delta,\infty)$. Consider the scalar initial-value problem

$$
y_\delta'(t)=-a y_\delta(t)^b+p_\delta(t),
\qquad
y_\delta(\hat t_\delta)=y_0(\hat t_\delta,\delta)>0.
$$

Here $\sigma_\infty(t)$ denotes the supremum over spatial positions of the diffusion coefficient's Frobenius norm. Assume

$$
p_\delta(t)=O(\sigma_\infty(t)^2),
\qquad
\sigma_\infty(t)^2=O((1+t)^{-b/(b-1)})
$$

with multiplicative constants independent of $\delta$ and $\hat t_\delta$. Does it follow that

$$
y_\delta(t)=O((1+t)^{-1/(b-1)})?
$$

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4405639491_p0) explicitly requests uniformity in the localization parameters. A common decay constant and a common time after which the estimate holds are distinct requirements. The original conjecture leaves the latter unspecified.

## Reported progress

A [June 2026 solution note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4405639491_p0/partial_progress/143.pdf) claims the scalar implication with a common multiplicative constant and parameter-dependent onset times. It also reports that a bound valid from every localization time requires additional control of the initial values. The editors reclassified the note as partial progress in August 2026. The scope of the claimed resolution merits review.

## Source record

- [Open Problems in OR · W4405639491_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4405639491_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0162) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4405639491_p0/partial_progress/143.pdf)
