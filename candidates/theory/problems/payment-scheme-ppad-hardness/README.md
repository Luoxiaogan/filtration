# PPAD-hardness of optimal payment schemes

> Research question under review. The scope or open status needs clarification before formalization.

Is $\mathrm{PaymentScheme}_t^\delta$ PPAD-hard for finite extensive-form games with imperfect information?

Nikolaj I. Schwartzbach poses this question in [Conjecture 1, Section 4](https://arxiv.org/pdf/2107.08748#page=14) of [*Payment Schemes from Limited Information with Applications in Distributed Computing*](https://doi.org/10.1145/3490486.3538342) (EC 2022). Theorem 1 establishes P-completeness for perfect information.

## The optimization problem

The input includes a game with terminal utility matrix $U$, a prescribed pure strategy profile $s^*$, and a matrix $\Phi$ whose columns give the distributions of observable signals conditional on each terminal history.

A payment matrix $\Lambda$ specifies each player's loss upon observing each signal. Negative losses are rewards. The resulting expected utilities are

$$E=U-\Lambda\Phi.$$

Require $\sum_i\lambda_{ik}\geq 0$ for every signal $k$, so payments need no external subsidy.

In every subgame $H$, consider every coalition $C$ of at most $t$ players and every terminal history $j$ reachable with positive probability when outsiders follow $s^*$. Writing $h_H^*$ for the prescribed terminal history, require

$$E_{i,h_H^*}\geq E_{ij}+\delta \qquad (i\in C).$$

Minimize $c^\top\operatorname{vec}(\Lambda)$ subject to these constraints, or report infeasibility. Infinite cost coefficients force the corresponding payments to zero.

## Interpretation and progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285091592_p0) describes coalition deviations. [Definition 3](https://arxiv.org/pdf/2107.08748#page=11) also admits prescribed play, making positive margins infeasible for $t\geq1$.

An [August 2026 partial-progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285091592_p0/partial_progress/25.pdf) proposes requiring a realized departure from prescribed play. It reports polynomial-size linear programs for several explicit rational formulations and identifies feasible instances with unbounded objectives. These findings leave the hardness question dependent on the precise search relation and reduction convention.

## Source record

- [Open Problems in OR · W4285091592_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285091592_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3490486.3538342) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285091592_p0/partial_progress/25.pdf)
