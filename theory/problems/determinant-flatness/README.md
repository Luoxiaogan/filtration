# Lattice width and maximal minors

> [Lean draft](Statement.lean) · AI-generated. Compiled with Lean 4.36.0. Awaiting mathematical review.

Can the largest absolute full-rank minor of an integer constraint matrix control the lattice width of a lattice-free polytope independently of dimension?

## Question

Let $A\in\mathbb Z^{m\times n}$ have full column rank, with $n\ge 2$, and let $b\in\mathbb Z^m$. Suppose that

$$
P=\{x\in\mathbb R^n:Ax\le b\}
$$

is bounded, full-dimensional, and satisfies $P\cap\mathbb Z^n=\varnothing$. In particular, boundary lattice points are excluded. Write $\Delta_n(A)$ for the largest absolute determinant of an $n\times n$ submatrix of $A$.

Does there exist a single function $f:\mathbb Z_{\ge1}\to\mathbb R_{\ge0}$ such that every such polytope satisfies

$$
\min_{a\in\mathbb Z^n\setminus\{0\}}
\left(\max_{x\in P}a^\top x-\min_{y\in P}a^\top y\right)
\le f(\Delta_n(A))?
$$

The direction may depend on the entire instance. The bound must be uniform over dimensions and numbers of inequalities.

## Source and scope

Celaya, Kuhlmann, Paat and Weismantel pose the question in [*Proximity and Flatness Bounds for Linear Integer Optimization*](https://doi.org/10.1287/moor.2022.0335), [Section 1, immediately after Theorem 4](https://arxiv.org/pdf/2211.14941#page=3). Their theorem gives a facet-width bound of $\frac{4n+2}{9}\Delta_n(A)-1$ under a facet-defining assumption.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4389224571_p0) also formulates the question for potentially unbounded polyhedra. Here we retain the original question’s bounded setting and the integral right-hand side and full-dimensionality of Theorem 4.

A [June 2026 draft](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389224571_p0/partial_progress/100.pdf) reports a dimension-independent bound when all but a bounded number of columns form a totally unimodular matrix after an integral unimodular change of variables. Its projection argument leaves the general determinant bound unresolved.

## Source record

- [Open Problems in OR · W4389224571_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4389224571_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0335) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389224571_p0/partial_progress/100.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/determinant-flatness` or `./run.sh --modal problems/determinant-flatness`. The image attempts to build the draft.
