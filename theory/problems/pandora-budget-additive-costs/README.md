# Pandora’s problem with budget-additive inspection costs

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Berger, Ezra, Feldman and Fusco ask in [Section 6, p. 25](https://arxiv.org/pdf/2303.01078#page=25) of [*Pandora’s Problem with Combinatorial Cost*](https://doi.org/10.1287/moor.2023.0248) whether a polynomial-time algorithm can find an optimal or approximately optimal inspection strategy under budget-additive costs.

There are $n$ boxes containing independent nonnegative random values $V_i$ with known distributions and finite expectations. A strategy may inspect an unopened box, observe its value and decide how to proceed, or stop at any time. Inspecting a set $S$ costs

$$
c(S)=\min\left\{B,\sum_{i\in S}w_i\right\},
\qquad B,w_i\geq 0.
$$

The objective is to maximize expected utility

$$
u(\pi)=\mathbb E\left[\max_{i\in S(\pi)}V_i-c(S(\pi))\right],
$$

where $S(\pi)$ is the random set inspected and the empty maximum is zero.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4405512051_p0) specifies explicit value distributions and polynomially many cost-oracle queries. The original question leaves the approximation guarantee unspecified.

## Reported progress

A [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4405512051_p0/partial_progress/141.pdf) gives an exact algorithm for finite-support instances with a fixed number of distinct value distributions. It also describes how to reconstruct the cost function using $n+1$ queries.

An [August 2026 AI-generated solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4405512051_p0/solutions/141.pdf) claims that deciding whether optimal utility is positive is NP-complete even for Bernoulli boxes with explicit rational costs. Assuming $\mathrm P\ne\mathrm{NP}$, it concludes that no polynomial-time algorithm can return an optimal or finite-factor approximate strategy whose expected utility is polynomial-time evaluable.

This claimed resolution has not been independently verified here. Its strategy-output qualification matters for general adaptive policies.

## Source record

- [Open Problems in OR · W4405512051_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4405512051_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0248) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4405512051_p0/solutions/141.pdf) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4405512051_p0/partial_progress/141.pdf)
