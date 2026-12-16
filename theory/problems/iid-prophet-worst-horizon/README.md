# Is the infinite horizon worst for IID multi-unit prophet inequalities?

> [Lean draft](Statement.lean) · AI-generated. Compiled with Lean 4.36.0. Awaiting mathematical review.

An online decision maker observes $n$ independent rewards drawn from a known common distribution $F$ on $[0,\infty)$. Each reward must be accepted or rejected immediately, with at most $k$ acceptances altogether. A prophet sees the entire sequence before choosing.

Write $V_{k,n}(F)$ for the optimal expected online reward and $P_{k,n}(F)$ for the expected sum of the largest $\min(k,n)$ observations. Define

$$
\gamma_{k,n}=\inf_F\frac{V_{k,n}(F)}{P_{k,n}(F)},
$$

where the infimum ranges over distributions with positive finite prophet value. The distribution may depend on both $k$ and $n$.

**Question.** For every integer $k>1$, does the following equality hold?

$$
\lim_{n\to\infty}\gamma_{k,n}
=\inf_{n\ge1}\gamma_{k,n}.
$$

In particular, can any finite horizon give a strictly worse guarantee than the limiting one? The question does not require monotonicity between consecutive horizons.

Jiang, Ma and Zhang pose this question in [Section 1.2, item 2](https://arxiv.org/pdf/2205.00588#page=6) of [*Tightness Without Counterexamples: A New Approach and New Results for Prophet Inequalities*](https://doi.org/10.1287/moor.2023.0221). Section 4.3 develops a finite-horizon approximation procedure. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4409922425_p0) preserves the original quantifiers.

The [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4409922425_p0/partial_progress/5.pdf) explains why replacing blocks of observations by their maxima can lose information about multiple selections. A [December 2026 candidate solution](https://hexagonmath.org/pdf/2612.00548v1) reports a strict finite-horizon inequality for $k=2$. Its stated result leaves the comparison for $k\ge3$ unresolved. No general resolution was identified in the literature reviewed through 16 December 2026.

## Source records

- [Open Problems in OR · W4409922425_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4409922425_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0221) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4409922425_p0/partial_progress/5.pdf)
- [Open Problems in OR · W4383557893_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383557893_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597734) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383557893_p0/partial_progress/11.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/iid-prophet-worst-horizon` or `./run.sh --modal problems/iid-prophet-worst-horizon`. The image attempts to build the draft.
