# Optimal distortion in ordinal metric matching

> Natural-language research question. A faithful formalization is pending.

How accurately can a mechanism minimize total matching distance when it knows only how each agent ranks the items?

## Question

Let $A$ and $B$ be sets of $n$ agents and $n$ items, respectively, in an unknown metric space. Distinct agents or items may occupy the same point. Each agent supplies a permutation of the items in nondecreasing order of distance, breaking ties arbitrarily. Write $d\sim P$ when distances $d$ are consistent with the ranking profile $P$.

A mechanism receives only $P$ and returns a bijection $M:A\to B$, possibly at random. Define

$$
C_d(M)=\sum_{a\in A}d(a,M(a)),
\qquad
\operatorname{OPT}_d=\min_{M:A\simeq B}C_d(M).
$$

For each $n$, determine the smallest achievable distortion guarantees $D_n$ and $R_n$ for deterministic and randomized mechanisms, respectively. A guarantee $\alpha$ requires

$$
\mathbb E[C_d(M)]\leq\alpha\operatorname{OPT}_d
$$

for every profile $P$ and every $d\sim P$. The expectation is over the mechanism's randomness. This formulation also covers zero optimal cost. No truthfulness requirement is imposed.

## Source and progress

Anari, Charikar and Ramakrishnan pose this question in [*Distortion in metric matching with ordinal preferences*](https://doi.org/10.1145/3580507.3597740), [Section 8, Open Problem 1](https://arxiv.org/pdf/2305.12119#page=17). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4377866503_p0) seeks tight asymptotic bounds for both functions.

The original paper establishes a universal $\Omega(\log n)$ lower bound. The supplied [partial-progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4377866503_p0/partial_progress/1.pdf) discusses small instances and restricted metrics. Subsequent [work on sublinear distortion](https://arxiv.org/abs/2611.05777), together with [thin matching results](https://arxiv.org/abs/2606.01330), substantially improves the general upper bounds. The literature reviewed through 16 December 2026 leaves a gap between these bounds and the logarithmic lower bound.

## Source record

- [Open Problems in OR · W4377866503_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4377866503_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597740) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4377866503_p0/partial_progress/1.pdf)
