# Strong duality for distorted optimal transport

> Research question under review. The scope or open status needs clarification before formalization.

In [*Distorted Optimal Transport*](https://doi.org/10.1287/moor.2024.0591), Haiyan Liu, Bin Wang, Ruodu Wang and Sheng Chao Zhuang establish strong duality for convex distortions and affine costs. In [Section 9](https://arxiv.org/pdf/2308.11238#page=33), they ask how far this result extends.

## Question

Let $h:[0,1]\to[0,1]$ be nondecreasing with $h(0)=0$ and $h(1)=1$. For a bounded random variable $Z$, define its distorted expectation by

$$
E_h[Z]=\int_0^\infty h(\Pr(Z>t))\,dt
+\int_{-\infty}^0(h(\Pr(Z>t))-1)\,dt.
$$

Given probability measures $\mu,\nu$ on $\mathbb R$, write $\Pi(\mu,\nu)$ for their couplings. For a cost $c$, let $S_c$ consist of measurable potentials satisfying $\varphi(x)+\psi(y)\le c(x,y)$ everywhere.

Under what conditions on $h$ and $c$ does

$$
\inf_{\pi\in\Pi(\mu,\nu)}E_h^\pi[c]
=
\sup_{(\varphi,\psi)\in S_c}
\bigl(E_h^\mu[\varphi]+E_h^\nu[\psi]\bigr)
$$

hold for every pair of marginals? Superscripts indicate the law used to evaluate each expectation.

## Scope and progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4412630514_p0) frames the authors’ question as a classification problem. A [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4412630514_p0/partial_progress/23.pdf) studies bounded Borel costs and bounded Borel potentials, avoiding integrability ambiguities.

The report claims extensions to separable costs and monotone submodular costs, together with two restricted classifications. Its results would answer the existence question beyond affine costs. A broader question remains in the report: for a fixed strictly increasing convex distortion, which general nonmonotone, nonseparable costs satisfy the identity for all marginals?

## Source record

- [Open Problems in OR · W4412630514_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4412630514_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0591) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4412630514_p0/partial_progress/23.pdf)
