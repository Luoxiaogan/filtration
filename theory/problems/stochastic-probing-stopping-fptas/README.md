# Fully polynomial approximation for stochastic probing and stopping

> Natural-language research question. A faithful formalization is pending.

Does at least one of the following four problems admit a fully polynomial-time approximation scheme (FPTAS)?

Let $X_1,\ldots,X_n$ be independent nonnegative random variables with known distributions.

- **Non-adaptive ProbeMax.** Choose a set $S$ of at most $k$ indices before observing any outcomes to maximize $\mathbb E[\max_{i\in S}X_i]$.
- **Adaptive ProbeMax.** Maximize the same objective while allowing each successive probe to depend on previously observed outcomes, subject to the same budget on every execution.
- **Free-Order Prophets.** Choose an observation order $\sigma$ in advance and a stopping time $\tau$ to maximize $\mathbb E[X_{\sigma(\tau)}]$. Rejected observations cannot be recalled.
- **Pandora’s Box with Commitment.** Use the same stopping model with inspection costs $c_i$, maximizing $\mathbb E[X_{\sigma(\tau)}-\sum_{j=1}^{\tau}c_{\sigma(j)}]$.

For every $0<\epsilon<1$, the desired algorithm should return a feasible solution with expected value at least $(1-\epsilon)\mathrm{OPT}$ in time polynomial in the input length and $1/\epsilon$. The optimum is specific to each model.

## Source and progress

Segev and Singla pose this question in [Section 7, page 34](https://arxiv.org/pdf/2007.13121#page=34) of [Efficient Approximation Schemes for Stochastic Probing and Selection-Stopping Problems](https://doi.org/10.1287/moor.2023.0242). Their schemes have running time $t(\epsilon)\operatorname{poly}(|I|)$. The challenge is to obtain polynomial dependence on $1/\epsilon$.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7114802374_p0) includes a [June 2026 research note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7114802374_p0/partial_progress/41.pdf) reporting an FPTAS for non-adaptive ProbeMax when the union of all positive support values has constant size. Its running time depends exponentially on that size, leaving the unrestricted question unresolved by this result.

## Source record

- [Open Problems in OR · W7114802374_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7114802374_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0242) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7114802374_p0/partial_progress/41.pdf)
