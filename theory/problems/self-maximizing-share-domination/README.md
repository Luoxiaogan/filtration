# Optimal domination by self-maximizing fair shares

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Moshe Babaioff and Uriel Feige ask in [*Fair Shares: Feasibility, Domination and Incentives*](https://doi.org/10.1145/3490486.3538286), [Section 1.2](https://arxiv.org/pdf/2205.07519#page=7) and [Section 7](https://arxiv.org/pdf/2205.07519#page=26), how large a domination factor a feasible, self-maximizing, polynomial-time computable share can achieve for additive valuations.

## Question

Consider $n$ equally entitled agents with nonnegative additive valuations over a finite set $M$ of indivisible goods. Define the maximin share by

$$
\operatorname{MMS}_n(v)=
\max_{(B_1,\ldots,B_n)}\min_{1\le j\le n}v(B_j),
$$

where the maximum ranges over partitions of $M$.

A share $s(v,n)$ must be invariant under renaming goods. It is feasible if every valuation profile admits an allocation giving each agent at least her share. It is self-maximizing if reporting $w=v$ maximizes the guaranteed true value

$$
\min_{S\subseteq M:\,w(S)\ge s(w,n)}v(S).
$$

What is the largest $\rho$ for which such a polynomial-time computable share satisfies $s(v,n)\ge\rho\operatorname{MMS}_n(v)$ for every additive valuation?

## Reported progress

The [database formulation](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285090266_p0) fixes $n\ge3$, asks for a supremum, and additionally requires polynomial-time allocation.

An [AI-generated solution report dated 24 August 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285090266_p0/solutions/23.pdf) claims that this supremum equals $\alpha_n$, the largest fraction of MMS simultaneously guaranteed by feasibility alone. It proposes a family of bundle menus achieving every $\rho<\alpha_n$ and a finite rational optimization characterizing $\alpha_n$.

The report explicitly leaves attainment by an admissible share at $\alpha_n$ unresolved. Its claims have not been independently established here. The distinction between a supremum and a largest achievable factor matters for the original question.

## Source record

- [Open Problems in OR · W4285090266_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285090266_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3490486.3538286) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285090266_p0/solutions/23.pdf)
