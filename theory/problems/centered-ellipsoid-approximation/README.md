# Approximating symmetric convex bodies by intersections of ellipsoids

> Research question under review. The scope or open status needs clarification before formalization.

How many ellipsoids with a common center are needed to approximate every symmetric convex body in dimension $n$ to a prescribed relative accuracy?

## Question

For $n\ge 1$ and $\varepsilon>0$, let $m(n,\varepsilon)$ be the smallest positive integer $m$ such that every compact convex set $C\subset\mathbb R^n$ with nonempty interior and $C=-C$ admits real symmetric positive definite matrices $Q_1,\ldots,Q_m$ satisfying

$$
K=\bigcap_{i=1}^m\{x\in\mathbb R^n:x^\top Q_i x\le 1\},
\qquad
K\subseteq C\subseteq(1+\varepsilon)K.
$$

Determine $m(n,\varepsilon)$ or obtain sharp bounds describing its joint dependence on dimension and accuracy. The matrices may depend on $C$, while the number of ellipsoids must suffice for every such body.

## Background and progress

Ahmadi, Chaudhry and Dibek ask the approximation question in [Section 7 of *Generalized Ellipsoids*](https://arxiv.org/pdf/2407.20362#page=31). Their Theorem 5.1 and Corollary 5.6 give an exact representation of an intersection of $m\ge2$ co-centered ellipsoids as a generalized ellipsoid of degree at most $2m-3$. Improved approximation bounds could therefore sharpen the degree estimates in Theorem 5.7.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7126221168_p0) expresses the question through the minimum count above. A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7126221168_p0/partial_progress/45.pdf) reports that for every fixed $n\ge2$,

$$
m(n,\varepsilon)=\Theta_n\!\left(\varepsilon^{-(n-1)/2}\right)
\quad\text{as }\varepsilon\downarrow0.
$$

The constants and accuracy threshold may depend on $n$. The report explicitly leaves the joint dependence unresolved.

## Source record

- [Open Problems in OR · W7126221168_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7126221168_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0643) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7126221168_p0/partial_progress/45.pdf)
