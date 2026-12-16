# Ex-post anyprice guarantees for chore allocation

> [Lean draft](Statement.lean) · AI-generated, uncompiled and awaiting mathematical review.

Can a randomized allocation of indivisible chores guarantee proportional costs in expectation while keeping every realized cost strictly below twice the agent’s anyprice share by a uniform factor?

Let $M$ be a finite set of chores and let each agent $i$ have a nonnegative additive cost function $c_i$. Responsibilities $b_i\ge 0$ may differ and satisfy $\sum_i b_i=1$. For nonempty $M$, define the anyprice share by

$$
a_i=\max_{\substack{p\ge 0\\ \sum_{e\in M}p_e=1}}
\min_{\substack{S\subseteq M\\ \sum_{e\in S}p_e\ge b_i}}c_i(S).
$$

Set $a_i=0$ when $M$ is empty.

**Question.** Does there exist a universal constant $1\le\rho<2$ such that every instance admits a probability distribution over partitions $A=(A_1,\ldots,A_n)$ satisfying, for every agent $i$,

$$
\mathbb E[c_i(A_i)]\le b_i c_i(M)
$$

and, for every partition in the distribution’s support,

$$
c_i(A_i)\le\rho a_i?
$$

Feige and Huang pose this question in [Section 1.6, page 14](https://arxiv.org/pdf/2211.13951#page=14) of [*On picking sequences for chores*](https://doi.org/10.1145/3580507.3597783). They describe a factor of $2$ achievable through randomized picking sequences. Their stronger simultaneous guarantee for equal responsibilities does not cover arbitrary responsibilities.

Following the [database formulation](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533279_p0), the question permits arbitrary randomized allocations. It imposes no computational or strategic requirements.

An [August 2026 partial-progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533279_p0/partial_progress/2.pdf) reports a lower bound of $3/2$ even for identical costs. It leaves the interval $[3/2,2)$ unresolved.

## Source record

- [Open Problems in OR · W4383533279_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533279_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597783) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533279_p0/partial_progress/2.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/chores-ex-post-anyprice` or `./run.sh --modal problems/chores-ex-post-anyprice`. The image attempts to build the draft.
