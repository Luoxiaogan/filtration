# Decidability of membership under linear dynamics

> [Lean draft](Statement.lean) · AI-generated. Compiled with Lean 4.36.0. Awaiting mathematical review.

Given a rational matrix $G\in\mathbb Q^{n\times n}$, a rational polyhedron
$P=\{x\in\mathbb R^n:Ax\le b\}$ and a rational initial point $z\in\mathbb Q^n$, consider the trajectory $x_0=z$, $x_{k+1}=Gx_k$.

**Question.** Is there an algorithm that always terminates and decides whether the trajectory stays in $P$ forever? Equivalently, can one decide whether

$$
AG^kz\le b\qquad\text{for every integer }k\ge 0?
$$

The inequalities are componentwise. Both the dimension and the number of inequalities are part of the input. There are no boundedness or stability assumptions.

Ahmadi and Günlük ask this question in [Section 4 of *Robust-to-Dynamics Optimization*](https://arxiv.org/pdf/1805.03682#page=34). Their equation (2.3) defines the feasible set, and Theorem 2.1 establishes NP-hardness of membership. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W2800787305_p0) makes the rational input convention explicit.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2800787305_p0/partial_progress/53.pdf) reports an effective equivalence with the Positivity Problem for rational linear recurrence sequences. Each constraint gives a sequence of slacks $b_i-a_i^\top G^kz$ whose terms must all be nonnegative. Conversely, the note reports that a single homogeneous halfspace suffices to encode an arbitrary recurrence.

The note derives decidability for $n\le4$, extending to $n\le5$ when $b=0$. A [December 2026 preprint](https://arxiv.org/abs/2612.20630) reports decidability for simple recurrences of arbitrary order. The unrestricted question also permits repeated characteristic roots. The sources reviewed through 16 December 2026 do not establish a general decision procedure or undecidability.

## Source record

- [Open Problems in OR · W2800787305_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W2800787305_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0116) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2800787305_p0/partial_progress/53.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/linear-dynamics-membership` or `./run.sh --modal problems/linear-dynamics-membership`. The image attempts to build the draft.
