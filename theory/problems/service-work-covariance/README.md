# Covariance of occupancy and residual work in multiserver queues

> [Lean draft](Statement.lean) · AI-generated, uncompiled and awaiting mathematical review.

Consider a first-come, first-served $M/GI/n$ queue with $n\ge 1$ identical servers, an unlimited waiting room and Poisson arrivals of rate $\lambda>0$. Service requirements are independent of arrivals and are independent copies of a nonnegative random variable $S$ with $0<\mathbb E[S]<\infty$ and $\mathbb E[S^2]<\infty$. Assume $\rho=\lambda\mathbb E[S]/n<1$ and that the relevant steady-state distributions exist.

At a stationary time, let $R_i$ be the remaining service time on server $i$, with zero assigned to idle servers. Define

$$
B=\sum_{i=1}^n\mathbf 1_{\{R_i>0\}},
\qquad W_s=\sum_{i=1}^n R_i.
$$

**Question.** Does every such queue satisfy

$$
\mathbb E[BW_s]\ge \mathbb E[B]\,\mathbb E[W_s]?
$$

This is Conjecture 1 in [Section 3, page 22](https://arxiv.org/pdf/1706.04628#page=22) of [Li and Goldberg’s paper](https://doi.org/10.1287/moor.2022.0131). The authors connect it to the following bound on the stationary number $L$ of customers waiting for service:

$$
\mathbb E[L]\le
\frac{\mathbb E[S^2]}{2\mathbb E[S]^2}
\frac{\rho}{1-\rho}.
$$

Their preceding Theorem 9 assumes an absolutely continuous service distribution. The conjecture itself allows general service distributions.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4393423947_p0) focuses on the covariance inequality. A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4393423947_p0/partial_progress/116.pdf) establishes the low-load case $\lambda\mathbb E[S]\le1$ and discusses exponential service. The general case remains unresolved in the sources reviewed.

The formal statement models stationarity through the queue observed immediately before Poisson arrivals. It tracks scheduled completion times so that waiting customers influence future service starts while contributing nothing to current residual work.

The draft uses an invariant distribution at arrival epochs. The state lists each server’s scheduled completion offsets from latest to earliest, padded with zeros. Equivalence to a limiting stationary law needs review.

## Source record

- [Open Problems in OR · W4393423947_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4393423947_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0131) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4393423947_p0/partial_progress/116.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/service-work-covariance` or `./run.sh --modal problems/service-work-covariance`. The image attempts to build the draft.
