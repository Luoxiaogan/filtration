# The price of strategyproofness with three resources

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

What is the best worst-case social welfare guarantee attainable by a fair, Pareto-optimal, strategyproof mechanism for three divisible resources?

Bei, Li and Luo posed this question in [Section 5, following Theorem 7](https://arxiv.org/pdf/2210.05237#page=30) of [*Fair and Efficient Multi-resource Allocation for Cloud Computing: Beyond Dominant Resource Fairness*](https://doi.org/10.1287/moor.2024.0714). They established bounds of $2$ and $3$.

## Problem

Each resource has unit supply. Each of $n$ agents has a demand vector $d_i\in(0,1]^3$ with $\max_r d_{ir}=1$ and values a bundle $x$ by

$$u_i(x)=\min_{1\le r\le3}\frac{x_r}{d_{ir}}.$$

An allocation is feasible if its nonnegative bundles respect each resource's supply. Its social welfare is the sum of agents' utilities. A fair allocation gives everyone utility at least $1/n$ and leaves no agent preferring another's bundle.

Let $\mathrm{OPT}_{\mathrm{fair}}(I)$ denote the maximum welfare of a feasible fair allocation on instance $I$. Determine

$$
\mathrm{PoSP}_{\mathrm{SW}}(3)
=\inf_f\sup_I
\frac{\mathrm{OPT}_{\mathrm{fair}}(I)}
{\mathrm{SW}(f(I))}.
$$

The mechanisms are deterministic, fair and Pareto optimal. They allocate bundles proportional to reported demands, and no agent can improve their true utility by misreporting. Instances range over arbitrary finite populations.

## Reported progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7128591806_p0) supplies a [draft dated 29 May 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7128591806_p0/solutions/47.pdf) claiming the exact value **$3$**. It describes instances where fair welfare approaches $3$ while mechanism welfare approaches $1$. The claimed lower bound requires only share incentive and strategyproofness. A [subsequent research report, Section 4](https://ericfithian.com/papers/Solving_Open_Problems_in_Operations_Research_using_AI.pdf#page=12) also presents this result. The claim has not been independently verified here.

## Source record

- [Open Problems in OR · W7128591806_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7128591806_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0714) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7128591806_p0/solutions/47.pdf)
