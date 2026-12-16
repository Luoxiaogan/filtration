# Dynamic item prices in repeated combinatorial auctions

> Research question under review. The scope or open status needs clarification before formalization.

Can dynamic posted prices approach optimal expected welfare doubly exponentially fast as the number of independent buyer populations increases?

Brustle, Correa, Dütting, Ezra, Feldman and Verdugo raise this question in [Section 1.5 of *The Competition Complexity of Prophet Inequalities*](https://arxiv.org/pdf/2402.11084#page=5). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4408830023_p0) isolates the dynamic pricing question from a separate question about static prices.

## Model

A seller has a finite set $M$ of indivisible items. Each block contains $n$ buyers arriving in a fixed order. Buyer $i$ independently draws a valuation from a known distribution $F_i$. Valuations are XOS, meaning that each is the maximum of finitely many nonnegative additive valuations.

Repeat the block independently $k$ times, keeping a single inventory throughout. Before each arrival, the seller may update nonnegative item prices using previous purchases. The buyer chooses an available bundle maximizing its value minus its total price. Purchased items leave the inventory permanently.

Let $\mathrm{SW}_k$ denote the total value of purchased bundles and $\mathrm{OPT}_1$ the maximum welfare obtainable by allocating the items offline among one block of buyers.

## Question

Is the minimum number of blocks sufficient to guarantee

$$
\mathbb E[\mathrm{SW}_k]\geq(1-\varepsilon)\mathbb E[\mathrm{OPT}_1]
$$

uniformly over all such instances of order $\Theta(\log\log(1/\varepsilon))$ as $\varepsilon\downarrow0$?

[Section 5.2, Theorem 3](https://arxiv.org/pdf/2402.11084#page=21) establishes a welfare fraction of $1-2^{-k}$ using prices fixed within each block. Single-item instances supply the doubly logarithmic lower bound.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4408830023_p0/partial_progress/147.pdf) reports the desired rate for additive valuations. General XOS demand can couple purchases across items, preventing the same itemwise reduction. The reviewed sources do not establish the desired upper bound for general XOS or even submodular valuations.

**Modeling questions.** Before formalizing the rate, specify whether the expected offline optimum must be finite, what information is available to a pricing policy and how buyers break ties. Worst-case tie-breaking can strengthen the claim.

## Source record

- [Open Problems in OR · W4408830023_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4408830023_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0684) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4408830023_p0/partial_progress/147.pdf)
