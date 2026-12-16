# Square-root gaps in degenerate restless bandits

> Research question under review. The scope or open status needs clarification before formalization.

Consider $N$ identical, conditionally independent Markov arms with finitely many states, active and passive actions, and a fixed horizon $T$. Fix the initial empirical distribution $m(0)$ and activation fraction $\alpha\in(0,1)$. At each step, activate $\alpha N$ arms, using unbiased randomized rounding when necessary.

The linear programming relaxation optimizes expected cumulative reward per arm over state-action fractions satisfying the initial condition, transition equations and activation budget. Write its value as $V_{\mathrm{rel}}$ and the expected reward per arm under policy $\pi$ as $V_\pi^{(N)}$.

A policy is **LP-compatible** if it reproduces some optimal LP allocation along that allocation’s deterministic state trajectory. An instance is **degenerate** if every optimal allocation has a time when no state assigns positive mass to both actions.

## Question

For essentially all degenerate instances, does every LP-compatible policy satisfy

$$
\frac{c}{\sqrt N}\le V_{\mathrm{rel}}-V_\pi^{(N)}
\le\frac{C}{\sqrt N}
$$

for positive constants independent of $N$ and all sufficiently large admissible population sizes?

Gast, Gaujal and Yan pose this conjecture in [Section 4.3.2](https://arxiv.org/pdf/2106.10067#page=16) of their [paper on LP-based restless-bandit policies](https://doi.org/10.1287/moor.2022.0101). They acknowledge exceptions but leave “essentially all” undefined. The [database formulation](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4389224581_p0) also asks for constants uniform over policies.

## Reported progress

A [May 2026 draft](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389224581_p0/partial_progress/101.pdf) and a [June 2026 report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389224581_p0/partial_progress/pipeline_final_101.pdf) describe counterexamples to the unrestricted lower bound. The latter reports zero gap for even $N$ and $1/(4N)$ for odd $N$. In both constructions, fluctuations across the activation boundary arise only from rounding. The reports leave the generic conjecture unresolved.

## Source record

- [Open Problems in OR · W4389224581_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4389224581_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0101) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389224581_p0/partial_progress/101.pdf) · [Progress note 2](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389224581_p0/partial_progress/pipeline_final_101.pdf)
