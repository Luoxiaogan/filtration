# Exchangeable joint mixes under subset uncertainty

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Koike, Lin and Wang ask in [Section 6, Question 4](https://arxiv.org/pdf/2204.11438#page=19) of [Joint Mixability and Notions of Negative Dependence](https://doi.org/10.1287/moor.2022.0121) whether their quadratic optimality result extends to general convex costs.

## Question

Let $n\ge 2$ and let $F$ be a probability distribution on $\mathbb R$ with finite variance. Assume $F$ is $n$-completely mixable, meaning that some coupling of $n$ copies of $F$ has an almost surely constant sum. Such a coupling is called a joint mix.

Let $\mathcal M$ be a nonempty family of probability measures on subsets of $[n]$, closed under coordinate permutations. For a convex function $f:\mathbb R\to\mathbb R$ with finite relevant expectations, consider

$$
\inf_{X_1,\ldots,X_n\sim F}
\sup_{\mu\in\mathcal M}
\sum_{K\subseteq[n]}\mu(K)
\mathbb E\left[f\left(\sum_{i\in K}X_i\right)\right],
$$

where the infimum ranges over all couplings with the prescribed marginals.

Must some exchangeable joint mix attain this infimum? Exchangeability means that permuting coordinates preserves the joint law.

## Reported counterexample

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4391315199_p0) supplies a [solution report dated 23 June 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4391315199_p0/solutions/108.pdf) claiming a negative answer.

The report takes $n=3$, uniform marginals on $\{0,1,2\}$, and all probability measures supported on two-element subsets. For

$$
f_\varepsilon(x)=(x-2)_++\varepsilon x^2,
\qquad 0\le\varepsilon<1/2,
$$

it claims an optimal value of $(2+44\varepsilon)/9$, strictly below the exchangeable joint mix's value of $(1+14\varepsilon)/3$. The proposed optimizer is exchangeable and has a nonconstant sum. Positive $\varepsilon$ gives strictly convex examples.

This counterexample is reported here without independent verification.

## Source record

- [Open Problems in OR · W4391315199_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4391315199_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0121) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4391315199_p0/solutions/108.pdf)
