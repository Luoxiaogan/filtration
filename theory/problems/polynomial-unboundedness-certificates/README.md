# Certifying polynomial unboundedness beyond the moment-ray test

> Research question under review. The scope or open status needs clarification before formalization.

Let $g$ be a real polynomial of degree $d$ and let
$$
K=\{x\in\mathbb R^n:c_i(x)=0\ (i\in E),\ c_j(x)\ge0\ (j\in I)\},
$$
where the constraints are polynomial and both index sets are finite. Write $p^{\mathrm{hom}}$ for the highest-degree homogeneous part of $p$. Define the horizon set $K^\circ$ by replacing every constraint polynomial with its highest-degree homogeneous part and imposing $\|x\|_2=1$.

**Question.** Find a computationally convenient certificate that $\inf_{x\in K}g(x)=-\infty$ when the moment system
$$
\langle g^{\mathrm{hom}},z\rangle=-1,\qquad z\in R_d(K^\circ)
$$
is infeasible. Here $R_d(K^\circ)$ consists of moments through degree $d$ of finite nonnegative measures supported on $K^\circ$.

Infeasibility means that $g^{\mathrm{hom}}$ is nonnegative throughout $K^\circ$. Lower-degree terms can nevertheless drive the objective to $-\infty$. In the paper’s Motzkin example, the degree-six part vanishes along the feasible ray $(t,t,-t)$, leaving $g(t,t,-t)=-t^3$.

Jiawang Nie and Zi Yang pose this question in [Section 7, Question 7.1](https://arxiv.org/pdf/2108.04336#page=24) of [The Multi-Objective Polynomial Optimization](https://doi.org/10.1287/moor.2023.0200). [Appendix A](https://arxiv.org/pdf/2108.04336#page=25) develops the moment test and its geometric assumptions. See also the [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4390588799_p0).

A [June 2026 draft](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4390588799_p0/partial_progress/104.pdf) proposes an exact certificate using projective Puiseux arcs. It reports a characterization of unboundedness while leaving the computational efficiency of finding such certificates unresolved.

## Source record

- [Open Problems in OR · W4390588799_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4390588799_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0200) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4390588799_p0/partial_progress/104.pdf)
