# Risk sharing with multiple Lambda value-at-risk plus measures

> Natural-language research question. A faithful formalization is pending.

## Question

On an atomless probability space, let $\mathcal X$ be a linear space of losses satisfying $L^\infty\subseteq\mathcal X\subseteq L^1$. For each of $n\ge 2$ agents, take a right-continuous function $\Lambda_i:\mathbb R\to[0,1]$ that is not identically one. Define

$$
\rho_i(Y)=\Lambda_i\mathrm{VaR}^+(Y)
=\sup\{t\in\mathbb R:\mathbb P(Y>t)>\Lambda_i(t)\},
$$

with $\sup\varnothing=-\infty$.

Given an aggregate loss $X\in\mathcal X$, find an explicit or tractable characterization of

$$
V(X)=\inf_{\substack{X_i\in\mathcal X\\
\sum_{i=1}^n X_i=X\ \mathrm{a.s.}}}
\sum_{i=1}^n\rho_i(X_i).
$$

Determine when an optimal allocation exists and describe its structure. A complete characterization should specify how infinite risk values are handled.

## Source and scope

Peng Liu’s [Risk Sharing with Lambda Value at Risk](https://doi.org/10.1287/moor.2023.0246) identifies the difficulty already for two agents in [Section 1](https://repository.essex.ac.uk/37616/1/Risk%20sharing%20with%20Lambda-VaR-revision.pdf#page=3) and raises the general problem in [Section 6](https://repository.essex.ac.uk/37616/1/Risk%20sharing%20with%20Lambda-VaR-revision.pdf#page=17). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4391994328_p0) makes the allocation question and loss-space assumptions explicit.

The distinction between $\Lambda\mathrm{VaR}$ and $\Lambda\mathrm{VaR}^+$ matters because their defining thresholds can differ for nonmonotone functions.

## Progress

A [corrected June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4391994328_p0/partial_progress/111.pdf) reports an exact reduction on solid loss spaces. For proposed finite capital levels $m_i$, feasibility amounts to splitting $(X-\sum_i m_i)^+$ into nonnegative pieces $Z_i$ satisfying

$$
\mathbb P(Z_i>r)\le\Lambda_i(m_i+r)
\qquad(r>0).
$$

The note also reports that a randomized relaxation can admit solutions unavailable on the original atomless space. A generally tractable characterization of actual splits remains the gap identified in the reviewed material.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W4391994328_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4391994328_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0246) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4391994328_p0/partial_progress/111.pdf)
