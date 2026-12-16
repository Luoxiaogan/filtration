# Optimal domination by self-maximizing fair shares

> Natural-language research question. A faithful formalization is pending.

What is the largest fraction of the maximin share that a feasible, self-maximizing, polynomial-time computable share can guarantee uniformly over all numbers of agents?

Let $M$ be a finite set of indivisible goods and $n\ge 2$ the number of equally entitled agents. Each valuation is additive, with nonnegative item values. Write $\Pi_n(M)$ for the ordered partitions of $M$ into $n$ possibly empty bundles. Define

$$
\operatorname{MMS}_n(v)=
\max_{(B_1,\ldots,B_n)\in\Pi_n(M)}
\min_{1\le j\le n}v(B_j).
$$

A share $s(v,n)\in[0,v(M)]$ must be invariant under renaming goods. For a true valuation $v$ and an additive report $w$, define the worst guaranteed value by

$$
G_s(v,w,n)=\min_{S\subseteq M:\,w(S)\ge s(w,n)}v(S).
$$

Determine the supremum of $\rho\in[0,1]$ for which one share satisfies all four requirements.

- **Feasibility.** Every valuation profile admits a partition $(A_1,\ldots,A_n)$ with $v_i(A_i)\ge s(v_i,n)$ for every agent.
- **Self-maximization.** Every pair of valuations satisfies $G_s(v,v,n)\ge G_s(v,w,n)$.
- **Computability.** The share value can be computed in polynomial time given $v$ and $n$.
- **Domination.** For every valuation, $s(v,n)\ge\rho\operatorname{MMS}_n(v)$.

Is the supremum attained?

Babaioff and Feige pose the question in [*Fair Shares: Feasibility, Domination and Incentives*, §1.2](https://arxiv.org/pdf/2205.07519#page=7) and [§7](https://arxiv.org/pdf/2205.07519#page=26). Proposition 6 justifies the MMS formulation for additive valuations.

Their Theorem 3 gives a uniform factor of $2/3$. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4401117667_p0) includes a [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4401117667_p0/partial_progress/128.pdf). A subsequent [impossibility result by Ezra and Garbuz](https://arxiv.org/abs/2609.15085) gives the upper bound $20/21$.

## Source record

- [Open Problems in OR · W4401117667_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4401117667_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0257) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4401117667_p0/partial_progress/128.pdf)
