# Robust revenue maximization with three or more bidders

> Research question under review. The scope or open status needs clarification before formalization.

A seller has one indivisible item and $n\ge 3$ bidders. Their private values are independent draws from a common distribution $F$. The seller knows an upper bound $\bar v>0$ and the mean $\mu$, so the admissible distributions are

$$
\mathcal F(\mu,\bar v)
=\left\{F\in\mathcal P([0,\bar v]):\int v\,dF(v)=\mu\right\}.
$$

The seller may choose any randomized, dominant-strategy incentive-compatible, individually rational auction. Bidders have quasilinear utilities, with expectations taken over the auction's internal randomness. Write $\operatorname{Rev}_F(M)$ for expected total payments under $F^{\otimes n}$.

**Question.** Characterize an optimal auction and its guaranteed revenue

$$
V_n(\mu,\bar v)=
\sup_M\inf_{F\in\mathcal F(\mu,\bar v)}
\operatorname{Rev}_F(M).
$$

Identify a worst-case distribution for the optimal auction when the infimum is attained.

Bachrach and Talgam-Cohen pose this question in [Section 5, Open Question 1](https://arxiv.org/pdf/2205.09008#page=29) of [Distributional Robustness: From Pricing to Auctions](https://arxiv.org/abs/2205.09008). Their Theorem 4.1 solves the restricted problem of choosing a randomized reserve in a second-price auction. Example 4.11 illustrates the difficulty of extending that equilibrium to unrestricted mechanisms.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4280639630_p0) additionally requests an equilibrium characterization. This requires care because choosing the distribution before the auction gives a potentially different value.

An [August 2026 partial-progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4280639630_p0/partial_progress/20.pdf) proposes an exact formula for that adversary-first value and bounds on the seller's guarantee. It explicitly leaves the unrestricted optimization unresolved. The available literature warrants further review of the precise assumptions behind subsequent revenue-equivalence results.

## Source record

- [Open Problems in OR · W4280639630_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4280639630_p0) · [Economics and Computation (EC)](https://doi.org/10.48550/arxiv.2205.09008) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4280639630_p0/partial_progress/20.pdf)
