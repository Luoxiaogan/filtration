# When does bundling approximate buy-$k$ revenue?

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Assadi, Kher, Li and Schvartzman ask in [Section 5](https://arxiv.org/pdf/2205.14312#page=21) of [*Fine-Grained Buy-Many Mechanisms Are Not Much Better Than Bundling*](https://doi.org/10.1145/3580507.3597662) how many purchases a buyer must be allowed before bundling guarantees a finite revenue approximation. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533365_p0) focuses on additive valuations.

## Question

A single risk-neutral buyer has nonnegative additive values $x\in\mathbb R_{\ge0}^n$ drawn from an arbitrary joint distribution $D$. A menu option offers allocation probabilities $q\in[0,1]^n$ at price $p\ge0$. Purchasing several options simultaneously costs the sum of their prices and delivers item $j$ with probability

$$
1-\prod_t(1-q_j^{(t)}).
$$

Repeated purchases are allowed. A menu is buy-$k$ incentive compatible if each buyer type can maximize expected utility by choosing a single option, even when permitted up to $k$ purchases. The buyer may decline to participate.

Let $\mathrm{Buy}_k\mathrm{Rev}(D)$ denote the supremum expected revenue of such mechanisms and let

$$
\mathrm{BRev}(D)=\sup_{p\ge0}p\,\Pr_{x\sim D}\left[\sum_i x_i\ge p\right].
$$

For each $n$, what is the smallest positive integer $k$ for which a finite constant $C(n,k)$ satisfies

$$
\mathrm{Buy}_k\mathrm{Rev}(D)\le C(n,k)\,\mathrm{BRev}(D)
$$

for every $D$? More generally, how does the best constant depend on $n$ and $k$?

## Reported progress

The original paper establishes an $O(n^2)$ bound for $k\ge n$. Buy-one revenue can have an unbounded advantage for $n\ge2$.

An [AI-generated solution report dated 24 August 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533365_p0/solutions/6.pdf) claims that the minimum is $1$ for one item and $2$ for every $n\ge2$. It proposes a packing argument for buy-two deviations. The claim has not been independently assessed here. The report does not determine the sharp general revenue tradeoff.

## Source record

- [Open Problems in OR · W4383533365_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533365_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597662) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533365_p0/solutions/6.pdf)
