# Faster residual decay for cocoercive inertial dynamics

> Research question under review. The scope or open status needs clarification before formalization.

Let $H$ be a real Hilbert space and $M:H\to H$ have a nonempty zero set. Assume that for some $\rho>0$ and all $x,y\in H$,

$$
\langle M(x)-M(y),x-y\rangle
\geq \rho\|M(x)-M(y)\|^2.
$$

For $\alpha>1$ and $s_0>0$, consider trajectories satisfying

$$
y''(s)+\frac{\alpha}{s}y'(s)
+c(s)\frac{d}{ds}M(y(s))+M(y(s))=0,
\qquad s\geq s_0.
$$

In [Fast Convex Optimization via Time Scale and Averaging of the Steepest Descent](https://doi.org/10.1287/moor.2023.0186), Attouch, Boţ and Nguyen establish $\|M(y(s))\|=o(s^{-1})$ for $c(s)=s/(\alpha+1)$.

[Section 5.1, Remark 8 of the preprint](https://arxiv.org/pdf/2208.08260#page=26) contrasts this with the doubled coefficient $c(s)=2s/(\alpha+1)$. The [Fast OGDA analysis](https://arxiv.org/abs/2203.10947) gives stronger estimates under its growth and regularity assumptions, with $\alpha>3$ for this linear scaling.

**Question.** Can time scaling and perturbation of a first-order monotone flow recover the sharper estimates

$$
\|M(y(s))\|=o(s^{-2}),
\qquad
\int_{s_0}^{\infty}s^3\|M(y(s))\|^2\,ds<\infty?
$$

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4403453300_p0) interprets the question as allowing either the original coefficient or a suitable modification. The source remark emphasizes the method of obtaining the rate.

A [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4403453300_p0/partial_progress/135.pdf) claims a counterexample for the original coefficient. Its bounded linear cocoercive operator on $L^2((0,\pi);\mathbb R^2)$ reportedly admits a classical trajectory with residual asymptotic to a positive multiple of $s^{-3/2}$. This would invalidate both stronger estimates for that equation. The report leaves the broader methodological question unresolved.

## Source record

- [Open Problems in OR · W4403453300_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4403453300_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0186) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4403453300_p0/partial_progress/135.pdf)
