# Exact Nash equilibria in finite-state ergodic mean field games

> Research question under review. The scope or open status needs clarification before formalization.

## Question

Under what conditions do exact Markovian Nash equilibria of finite-player ergodic games converge to a mean field equilibrium as the number of players tends to infinity?

Consider $n\geq 2$ players whose states evolve as continuous-time jump processes on $[d]$. Each player chooses transition rates in a fixed compact interval, using the current configuration and potentially the time. Write

$$
\mu_t^{-i}=\frac{1}{n-1}\sum_{j\ne i}\delta_{X_t^j}.
$$

Player $i$ minimizes the long-run average cost

$$
\limsup_{T\to\infty}\frac1T
\mathbb E\int_0^T
\left[f(X_t^i,\alpha^i(t,X_t))+F(X_t^i,\mu_t^{-i})\right]dt.
$$

At an exact Nash equilibrium, no unilateral Markovian deviation lowers this cost.

Given a sequence of such equilibria, seek conditions ensuring convergence of empirical distributions or equilibrium costs to their mean field counterparts. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4410233669_p0) suggests several possible conclusions, including convergence of invariant empirical laws to a point mass at a stationary equilibrium measure.

## Source and progress

Cohen and Zell raise the question in [Section 4.1, Remark 4.6](https://arxiv.org/pdf/2404.11695#page=13) of [*Asymptotic Nash Equilibria of Finite-State Ergodic Markovian Mean Field Games*](https://doi.org/10.1287/moor.2024.0478). They construct approximate Nash equilibria with error $O(n^{-1/2})$ from mean field solutions. The question concerns the reverse direction.

A [supplied progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4410233669_p0/partial_progress/9.pdf) reports convergence for symmetric stationary anonymous equilibria with uniformly Lipschitz feedbacks and uniformly contractive population dynamics, assuming uniqueness of the stationary equilibrium measure. Deriving comparable control from the finite-player Nash equations remains a central issue. The original remark leaves the precise convergence criterion unspecified.

## Source record

- [Open Problems in OR · W4410233669_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4410233669_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0478) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4410233669_p0/partial_progress/9.pdf)
