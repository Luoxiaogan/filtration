# Accelerating generic proximal bundle methods

> Natural-language research question. A faithful formalization is pending.

Can a generic proximal bundle (GPB) method attain the optimal iteration complexity for hybrid convex composite optimization on a bounded domain?

Jiaming Liang and Renato D. C. Monteiro pose this question in [Section 6, pp. 21–22](https://arxiv.org/pdf/2110.01084#page=21) of [A Unified Analysis of a Class of Proximal Bundle Methods for Solving Hybrid Convex Composite Optimization Problems](https://doi.org/10.1287/moor.2023.1372).

## Problem

Minimize $\phi=f+h$ over $\mathbb R^n$, where $f,h$ are proper lower semicontinuous convex functions and $Q=\operatorname{dom}h\subseteq\operatorname{dom}f$ has finite diameter $D$. Suppose a first-order oracle selects $g(x)\in\partial f(x)$ on $Q$ satisfying

$$
\|g(u)-g(v)\|\le 2M_f+L_f\|u-v\|
\qquad (u,v\in Q)
$$

for nonnegative constants $M_f,L_f$.

Design an accelerated GPB variant that produces $x\in Q$ with $\phi(x)-\min\phi\le\varepsilon$ within

$$
O\left(
D\sqrt{\frac{L_f}{\varepsilon}}
+\frac{M_f^2D^2}{\varepsilon^2}
\right)
$$

iterations. The original analysis achieves the optimal dependence in the purely nonsmooth case $L_f=0$. The challenge is to accelerate the smooth contribution while retaining the nonsmooth guarantee.

## Scope and progress

The [GPB framework](https://arxiv.org/pdf/2110.01084#page=8) updates its proximal center after serious steps and refines its model at the same center during null steps.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4379383737_p0) also discusses a broader bundle-type formulation. A [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4379383737_p0/partial_progress/79.pdf) claims the target rate for an accelerated aggregate-cut method with known parameters and exact subproblem solutions. Its center remains fixed, and it has no serious/null cycles. The report explicitly leaves the GPB-specific question unresolved.

## Source record

- [Open Problems in OR · W4379383737_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4379383737_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.1372) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4379383737_p0/partial_progress/79.pdf)
