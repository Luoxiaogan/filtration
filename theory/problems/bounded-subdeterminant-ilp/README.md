# Integer programming with bounded full-size subdeterminants

> [Lean draft](Statement.lean) · AI-generated. Compiled with Lean 4.36.0. Awaiting mathematical review.

For each fixed positive integer $\Delta$, is there a polynomial-time algorithm for integer linear optimization with a $\Delta$-modular constraint matrix?

Given $A\in\mathbb Z^{k\times n}$, $b\in\mathbb Z^k$ and $c\in\mathbb Z^n$, consider

$$
\min\{c^\top x: Ax\le b,\ x\in\mathbb Z^n\}.
$$

Assume that $A$ has full column rank and every $n\times n$ row submatrix $B$ satisfies $|\det B|\le\Delta$. The algorithm must report infeasibility or unboundedness, or return an optimal integer vector. Its running time must be polynomial in the binary input length, with the polynomial allowed to depend on $\Delta$. Both dimensions may grow.

Nägele, Santiago and Zenklusen pose this question in [Section 1, page 2](https://arxiv.org/pdf/2109.03148#page=2) of [Congruency-Constrained TU Problems Beyond the Bimodular Case](https://doi.org/10.1287/moor.2023.1381). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4386289171_p0) captures the main question, although its background conflates the $\Delta=1$ promise with total unimodularity. The latter bounds minors of every order.

The bimodular case admits a polynomial-time algorithm. The source paper also gives a randomized feasibility algorithm for totally unimodular systems with one congruence modulo three.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4386289171_p0/partial_progress/90.pdf) reports a reduction using a nonsingular row basis $B$. In coordinates $y=Bx$, the matrix $AB^{-1}$ has bounded minors of every order, while $y$ must belong to a sublattice of index at most $\Delta$. The resulting matrix can be rational. The note explicitly leaves optimization over this normalized class unresolved.

[Further work from November 2026](https://arxiv.org/abs/2611.13065) establishes tractability for several specific combinatorial formulations. The sources reviewed through 16 December 2026 provide no general resolution.

## Source record

- [Open Problems in OR · W4386289171_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4386289171_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.1381) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4386289171_p0/partial_progress/90.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/bounded-subdeterminant-ilp` or `./run.sh --modal problems/bounded-subdeterminant-ilp`. The image attempts to build the draft.
