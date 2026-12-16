# Vanishing discount and average optimality in risk-averse Markov decision processes

> Research question under review. The scope or open status needs clarification before formalization.

When does the optimal discounted risk of a controlled process recover its optimal long-run average risk as the discount factor approaches one?

Cheng and Jaimungal raise this question in [Remark 2.12, pp. 13–14](https://arxiv.org/pdf/2203.09612#page=13) of [*Risk-Averse Markov Decision Processes Through a Distributional Lens*](https://doi.org/10.1287/moor.2023.0211).

Their model permits randomized actions, state-dependent risk preferences and costs depending on the next state. At each stage, a law-invariant convex risk measure evaluates the conditional distribution of the current cost plus the discounted continuation risk. The initial state has a prescribed distribution, and the initial cost is zero.

Write $J_\gamma(X,A)$ for the resulting infinite-horizon dynamic risk and $\Psi$ for the admissible controlled processes. The [database formulation](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400732905_p0) asks for conditions and an independently defined average-risk criterion $G$ under which

$$
\lim_{\gamma\uparrow1}(1-\gamma)
\inf_{(X,A)\in\Psi}J_\gamma(X,A)
=
\inf_{(X,A)\in\Psi}G(X,A).
$$

One candidate for $G$ is the upper limit of the undiscounted nested risk over $N$ stages divided by $N$. The original remark leaves the averaging convention and scaling unspecified. It also discusses the separate question of whether a single policy remains optimal for every sufficiently large discount factor.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400732905_p0/partial_progress/127.pdf) reports this equality for stationary finite models with rectangular convex dual representations and a common lower bound on all dual transition probabilities. Its result leaves unresolved how broadly the equivalence extends to the original distributional framework, particularly with randomized actions and time-dependent risk measures.

## Source record

- [Open Problems in OR · W4400732905_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400732905_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0211) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400732905_p0/partial_progress/127.pdf)
