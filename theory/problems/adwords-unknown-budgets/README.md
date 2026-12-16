# Optimal competitive ratio for Adwords with unknown budgets

> Natural-language research question. A faithful formalization is pending.

What is the largest fraction of offline revenue that a randomized online algorithm can guarantee when advertisers’ budgets are hidden and individual bids are small?

Rajan Udwani poses this question in [Section 6, page 31](https://arxiv.org/pdf/2110.00504#page=31) of [*Adwords with Unknown Budgets and Beyond*](https://doi.org/10.1145/3580507.3597724).

## Model

Each advertiser $i$ has a fixed, initially unknown budget $B_i>0$. Queries arrive sequentially in an adversarially chosen order. Upon observing the nonnegative bids $b_{i,t}$ for query $t$, the algorithm must immediately and irrevocably select at most one advertiser with remaining budget.

The selected advertiser pays the smaller of its bid and its remaining budget. The algorithm learns an advertiser’s budget when it is exhausted. Let $\mathrm{OPT}$ denote the maximum revenue attainable with advance knowledge of all bids and budgets.

## Question

Define the maximum relative bid by

$$
\gamma=\max_{i,t}\frac{b_{i,t}}{B_i}.
$$

Determine the largest $c\in[0,1]$ such that for every $\varepsilon>0$ there exist a threshold $\gamma_0>0$ and a randomized online algorithm $A$ satisfying

$$
\mathbb E[\mathrm{Rev}_A(I)]\ge(c-\varepsilon)\mathrm{OPT}(I)
$$

for every finite instance $I$ with $\gamma\le\gamma_0$. The expectation is over the algorithm’s randomness.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383557903_p0) makes explicit the small-bids convention from [Section 2](https://arxiv.org/pdf/2110.00504#page=7).

## Known bounds

Udwani establishes $0.522\le c\le1-1/e$ and a tight deterministic guarantee of $1/2$. [Further work on perturbation functions](https://arxiv.org/abs/2210.10370) rules out attaining $1-1/e$ within a particular algorithm family. The unrestricted randomized optimum remains undetermined in the literature reviewed through 16 December 2026.

## Source record

- [Open Problems in OR · W4383557903_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383557903_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597724)
