# Gradient-consistent smoothing with moving constraints

> Research question under review. The scope or open status needs clarification before formalization.

## Question

Consider a lower-level optimization problem whose feasible set depends on the upper-level variable $x$. Its optimal value is

$$
v(x)=\min_{y\in Y(x)}g(x,y).
$$

Under what conditions does combining quadratic regularization with penalization of the lower-level constraints yield a gradient-consistent smoothing family for $v$?

On an open domain $\Omega$ where $v$ is locally Lipschitz, the desired approximations $v_\mu$ must belong to $C^1(\Omega)$ for every $\mu>0$. At every $\bar x\in\Omega$, they must satisfy

$$
\lim_{(x,\mu)\to(\bar x,0^+)}v_\mu(x)=v(\bar x)
$$

and

$$
\varnothing\ne
\limsup_{x\to\bar x,\ \mu\downarrow0}\nabla v_\mu(x)
\subseteq\partial_C v(\bar x).
$$

The outer limit collects all finite gradient limits along sequences $x_k\to\bar x$ and $\mu_k\downarrow0$. The right-hand side is the Clarke subdifferential.

## Source and scope

Alcantara and Takeda raise this question in [Section 5, page 30](https://arxiv.org/pdf/2401.17852#page=30) of [Theoretical Smoothing Frameworks for Nonsmooth Simple Bilevel Problems](https://doi.org/10.1287/moor.2024.0405). Definitions 2.5 and 2.6 specify the two requirements. The authors single out the approach of [Liu et al.](https://arxiv.org/abs/2110.04974). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7140189588_p0) broadens the question to allow other constructions.

## Partial progress

A [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7140189588_p0/partial_progress/49.pdf) reports both properties for jointly convex objectives and smooth jointly convex inequalities over a compact convex set, assuming local uniform strict feasibility. Its construction combines Moreau smoothing, squared constraint violations and quadratic regularization.

The note explicitly limits its conclusion to this subclass. The broader question requires specifying which assumptions can be relaxed while retaining both properties, particularly for nonconvex lower-level problems.

## Source record

- [Open Problems in OR · W7140189588_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7140189588_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0405) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7140189588_p0/partial_progress/49.pdf)
