# Convex coordinate projections of rotation matrices

> [Lean draft](Statement.lean) · AI-generated. Compiled with Lean 4.36.0. Awaiting mathematical review.

For $n\ge 3$, let
$$
\mathrm{SO}(n)=\{X\in\mathbb R^{n\times n}:X^\top X=I,\ \det X=1\}.
$$
Given a coordinate pattern $S\subseteq[n]\times[n]$, define
$$
P_S(n)=\{(X_{ij})_{(i,j)\in S}:X\in\mathrm{SO}(n)\}
\subseteq\mathbb R^S.
$$

**Conjecture.** Deciding whether $P_S(n)$ is convex is NP-hard.

The input specifies which entries are retained. No numerical values for those entries are supplied. Convexity means that for every pair of rotations $X,Y$ and every $\lambda\in[0,1]$, some rotation $Z$ satisfies
$$
Z_{ij}=\lambda X_{ij}+(1-\lambda)Y_{ij}
\qquad ((i,j)\in S).
$$

Ramachandran, Shu and Wang pose this conjecture in [Section 8, Conjecture 1](https://arxiv.org/pdf/2304.08596#page=29) of [*Hidden Convexity, Optimization, and Algorithms on Rotation Matrices*](https://doi.org/10.1287/moor.2023.0114). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400196985_p0) also asks for the broader complexity classification.

The authors establish convexity whenever independent row and column permutations place all selected entries strictly above the diagonal. Conversely, a selected rectangle with more rows and columns combined than $n$ forces nonconvexity.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400196985_p0/partial_progress/122.pdf) reports that recognizing the sufficient triangular condition is NP-complete. The diagonal pattern illustrates the obstacle to a direct reduction. Its projection is convex even though the pattern cannot be permuted strictly above the diagonal.

The formulation here uses a dense Boolean incidence matrix and polynomial-time many-one reductions, with convex projections as yes-instances. The progress note explicitly leaves the conjecture unresolved.

## Source record

- [Open Problems in OR · W4400196985_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400196985_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0114) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400196985_p0/partial_progress/122.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/rotation-projection-convexity` or `./run.sh --modal problems/rotation-projection-convexity`. The image attempts to build the draft.
