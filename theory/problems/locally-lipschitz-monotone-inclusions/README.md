# Removing the logarithmic factor for locally Lipschitz monotone inclusions

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Zhaosong Lu and Sanyou Mei ask in [Section 7, page 23](https://arxiv.org/pdf/2206.00973#page=23) of [Primal-Dual Extrapolation Methods for Monotone Inclusions Under Local Lipschitz Continuity](https://doi.org/10.1287/moor.2024.0407) whether local Lipschitz continuity suffices to attain the optimal residual complexity known under global Lipschitz continuity.

## Question

Let $B:\mathbb R^n\rightrightarrows\mathbb R^n$ be maximal monotone with nonempty domain. Let $F:\overline{\operatorname{dom}B}\to\mathbb R^n$ be monotone and Lipschitz on every compact subset of its domain. Suppose that $0\in(F+B)(x)$ has a solution. No strong monotonicity or boundedness of the domain is assumed.

Can an algorithm, given $\varepsilon>0$, find $x\in\operatorname{dom}B$ satisfying

$$
\inf_{b\in B(x)}\|F(x)+b\|\leq\varepsilon
$$

using $O(\varepsilon^{-1})$ evaluations of $F$ and exact resolvents $(I+\gamma B)^{-1}$ for $\gamma>0$?

Lu and Mei obtain $O(\varepsilon^{-1}\log(1/\varepsilon))$ operations. Their separate question about inexact resolvents lies outside this problem.

## Reported progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4403279582_p0) includes a [June 2026 partial result](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4403279582_p0/partial_progress/134.pdf) that reduces the desired bound to a stronger guarantee for solving regularized inclusions.

An [August 2026 ChatGPT-generated solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4403279582_p0/solutions/134.pdf) proposes a different anchored splitting method. It claims a computable residual bound of $O(1/k)$ after $k$ accepted iterations and at most $k+O(\log k)$ trials including rejected steps. Each trial uses two evaluations of each oracle. Together these claims would give the requested complexity. As of 16 December 2026, this is a reported solution without independent mathematical confirmation here.

## Source record

- [Open Problems in OR · W4403279582_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4403279582_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0407) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4403279582_p0/solutions/134.pdf) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4403279582_p0/partial_progress/134.pdf)
