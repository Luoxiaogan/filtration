# Maximizing expected average Nash welfare under interim envy-freeness

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Caragiannis, Kanellopoulos and Kyropoulou ask how to optimize expected average Nash welfare in [Section 7](https://arxiv.org/pdf/2102.07839#page=30) of [On Interim Envy-Free Allocation Lotteries](https://doi.org/10.1287/moor.2023.0203). The [operations research database](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3133568468_p0) presents this as a computational complexity question.

## Question

There are $n$ agents and $n$ indivisible items. Agent $i$ assigns each item $g$ a nonnegative value $v_i(g)$. A lottery $Q$ draws a perfect matching $\mu$ between agents and items.

The lottery is interim envy-free if, for every pair of agents $i,j$ and every item $g$ that $i$ receives with positive probability,

$$
v_i(g)\geq
\mathbb E_{\mu\sim Q}[v_i(\mu(j))\mid\mu(i)=g].
$$

Given an instance admitting such a lottery, how efficiently can one compute a lottery maximizing

$$
\mathbb E_{\mu\sim Q}
\left[\left(\prod_{i=1}^{n}v_i(\mu(i))\right)^{1/n}\right]?
$$

The geometric mean is taken separately in each realized matching. Maximizing expected log-Nash welfare can therefore select a different lottery.

## Reported progress

A [May 2026 draft](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3133568468_p0/partial_progress/61.pdf) proposes an approximation scheme using a matching oracle. A [June note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3133568468_p0/partial_progress/pipeline_final_61.pdf) describes an exponential linear program and a polynomial bound on optimal support size.

An [August 2026 candidate solution](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3133568468_p0/solutions/61.pdf) claims NP-hardness by reduction from Independent Set, even for feasible instances with values in $\{1/4,1,7/4,2,5/2\}$. It also claims hardness for two objectives that the original paper's Theorem 5.1 reports as polynomial-time solvable. This discrepancy warrants independent review. The proposed resolution remains unverified here.

## Source record

- [Open Problems in OR · W3133568468_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3133568468_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0203) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3133568468_p0/solutions/61.pdf) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3133568468_p0/partial_progress/61.pdf) · [Progress note 2](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3133568468_p0/partial_progress/pipeline_final_61.pdf)
