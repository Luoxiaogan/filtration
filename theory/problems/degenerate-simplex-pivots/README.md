# Degenerate simplex pivots on 0/1-polytopes

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Consider the linear program
$$
\max\{c^\top x: Ax=b,\ Dx\le d,\ x\in\mathbb R^n\},
$$
with integral data and a nonempty feasible polytope whose vertices belong to $\{0,1\}^n$. The binary restriction applies to the original coordinates. Slack variables introduced in standard form may take other values.

A degenerate simplex pivot exchanges basis elements while leaving the represented vertex unchanged. Consequently, a short path through the vertices can require many simplex iterations.

**Question.** Does at least one of the True Steepest-Edge, Slim Shadow and Ordered Shadow pivot rules admit a uniform polynomial bound on the total number of degenerate pivots over arbitrary 0/1-LPs?

Black, De Loera, Kafer and Sanità pose this question in [Section 4, Question 2](https://arxiv.org/pdf/2111.14050#page=28) of [On the Simplex Method for 0/1-Polytopes](https://doi.org/10.1287/moor.2021.0345). Their nondegenerate pivot bounds are strongly polynomial for True Steepest-Edge, at most $n$ for Slim Shadow and at most $\dim P$ for Ordered Shadow. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3217714619_p0) interprets the question existentially and allows a polynomial in the input length.

**Reported progress.** A [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3217714619_p0/partial_progress/71.pdf) gives a conditional bound for realizing prescribed shadow edges. In October 2026, Black, Kafer and Sanità [reported an affirmative answer through a modification of True Steepest-Edge](https://arxiv.org/pdf/2610.12130#page=9). Their Shifting Shadow rule returns to a coordinate basis at each vertex and uses a prescribed shadow edge to guide subsequent exchanges. Theorem 15 claims a polynomial total pivot bound from any initial feasible basis. Its scope matters because the modified selection procedure differs from the original rule.

## Source record

- [Open Problems in OR · W3217714619_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3217714619_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2021.0345) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3217714619_p0/partial_progress/71.pdf)
