# Population-monotone apportionment with exact house size

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can a randomized apportionment method respect quota and population monotonicity while allocating exactly the prescribed number of seats and giving every state its proportional share in expectation?

For $n$ states with positive integer populations $p_1,\ldots,p_n$ and house size $H\geq 1$, write

$$q_i=\frac{Hp_i}{\sum_{j=1}^n p_j}.$$

The method draws an apportionment rule independently of the instance. A realized rule $f$ may return several allocations, with ties resolved randomly. Almost every realized rule must satisfy the following requirements on all instances.

- **Exact house size and quota.** Every $x\in f(p,H)$ has nonnegative integer entries, $\sum_i x_i=H$, and $x_i\in\{\lfloor q_i\rfloor,\lceil q_i\rceil\}$.
- **Population monotonicity.** Compare any $x\in f(p,H)$ and $x'\in f(p',H')$. If $p'_i/p'_j\geq p_i/p_j$, then $x'_i<x_i$ and $x'_j>x_j$ may occur together only when the ratios are equal and $x'\in f(p,H)$.

The final random allocation $X$ must also satisfy $\mathbb E[X_i]=q_i$ for every instance and state.

## Source and status

Cembrano et al., [*New Combinatorial Insights for Monotone Apportionment*](https://doi.org/10.1287/moor.2024.0817), obtain these proportionality and monotonicity guarantees with variable house size in Theorem 2. Their [Section 6](https://arxiv.org/pdf/2410.23869#page=22) asks about comparable guarantees with exact house size. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4415178980_p0) interprets this as retaining all three guarantees.

A [subsequent report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4415178980_p0/partial_progress/33.pdf) claims impossibility already for five states and five seats, using strict population-ratio comparisons. Its editors classified it as partial progress. The claimed resolution awaits independent assessment.

## Source record

- [Open Problems in OR · W4415178980_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4415178980_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0817) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4415178980_p0/partial_progress/33.pdf)
