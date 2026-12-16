# One-sided quota in randomized apportionment

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can a randomized allocation of seats respect population monotonicity, give every state its exact proportional share in expectation, and guarantee either lower or upper quota?

Paul Gölz, Dominik Peters and Ariel D. Procaccia ask this question at the end of [Section 3.2](https://arxiv.org/pdf/2202.11061#page=12) of [*In This Apportionment Lottery, the House Always Wins*](https://doi.org/10.1145/3490486.3538299). Their Theorem 2 establishes the first two properties.

## Question

Fix $n\ge 2$ states. For positive integer populations $p_1,\ldots,p_n$ and house size $h\ge 1$, define

$$q_i(p,h)=\frac{hp_i}{\sum_{j=1}^n p_j}.$$

A randomized method draws a deterministic rule $f$ assigning nonnegative integer seat counts totaling exactly $h$ at every input. Require $\mathbb E[f_i(p,h)]=q_i(p,h)$ for every state and input.

Every realization must be population monotone. Across any two inputs $(p,h)$ and $(p',h')$, if $p'_i\ge p_i$ and $p'_j\le p_j$ for distinct states $i,j$, then $i$ cannot lose seats while $j$ gains seats. The house sizes may differ.

Can such a method additionally guarantee either of the following bounds almost surely for every state and input?

- **Lower quota:** $f_i(p,h)\ge\lfloor q_i(p,h)\rfloor$.
- **Upper quota:** $f_i(p,h)\le\lceil q_i(p,h)\rceil$.

## Reported progress

[Database problem 26](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285092914_p0) links to an [AI-generated solution report dated 24 August 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285092914_p0/solutions/26.pdf). It claims that a shared uniform random rounding offset achieves both bounds for two states. For every $n\ge3$, it claims separate impossibility results for lower and upper quota. These claims have not been independently verified here.

## Source record

- [Open Problems in OR · W4285092914_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285092914_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3490486.3538299) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285092914_p0/solutions/26.pdf)
