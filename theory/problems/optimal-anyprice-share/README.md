# Optimal approximation of the AnyPrice share

> Natural-language research question. A faithful formalization is pending.

What fraction of their AnyPrice shares can all agents receive simultaneously when their entitlements may differ?

## Setting

Let $N$ be a finite set of agents and $M$ a finite nonempty set of indivisible goods. Each agent $i$ has a positive entitlement $b_i$, with $\sum_{i\in N}b_i=1$, and a nonnegative additive valuation $v_i$.

The AnyPrice share measures what an agent can afford under the least favorable pricing of the goods. Define

$$
\operatorname{APS}_i =
\min_{\substack{p\in\mathbb R_{\ge 0}^{M}\\\sum_{j\in M}p_j=1}}
\ \max_{\substack{S\subseteq M\\\sum_{j\in S}p_j\le b_i}}
v_i(S).
$$

## Question

Determine the largest universal constant $\alpha^\star$ such that every instance admits a partition $(A_i)_{i\in N}$ of $M$ satisfying

$$
v_i(A_i)\ge \alpha^\star\operatorname{APS}_i
\qquad\text{for every }i\in N.
$$

The goal is to establish matching existence and impossibility bounds. A polynomial-time algorithm attaining the optimal guarantee would also be desirable.

## Background and progress

Babaioff, Ezra and Feige introduced this benchmark in [Fair-Share Allocations for Agents with Arbitrary Entitlements](https://doi.org/10.1287/moor.2021.0199). [Section 6.3, question 3](https://arxiv.org/pdf/2103.04304#page=24) asks for the arbitrary-entitlement guarantee. Question 2 separately considers equal entitlements.

The authors establish a polynomial-time guarantee of $3/5$. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3135365769_p0) includes a [progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3135365769_p0/partial_progress/62.pdf) reporting a direct $39/40$ obstruction.

A subsequent [four-agent construction by Ezra and Garbuz](https://arxiv.org/abs/2609.15085) strengthens the upper bound to $20/21$, since the AnyPrice share dominates the maximin share under equal entitlements. The literature reviewed through 16 December 2026 leaves a gap between $3/5$ and $20/21$.

## Source record

- [Open Problems in OR · W3135365769_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3135365769_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2021.0199) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3135365769_p0/partial_progress/62.pdf)
