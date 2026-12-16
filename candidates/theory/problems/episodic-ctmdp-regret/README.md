# Sharper regret bounds for continuous-time episodic MDPs

> Natural-language research question. A faithful formalization is pending.

Can the gap between upper and lower regret bounds for episodic continuous-time Markov decision processes be narrowed in its dependence on the number of states $S$, horizon $H$, and maximum holding-time rate $\lambda_{\max}$?

## Model

Consider $K$ episodes of length $H$, each starting from the same state $x_0$, with $S$ states and $A$ actions. Choosing action $a$ in state $x$ yields a known reward rate $r(x,a)\in[0,1]$ until the next jump or the horizon. Holding times are exponential with unknown rates in $[\lambda_{\min},\lambda_{\max}]$, where $\lambda_{\min}>0$. The upper endpoint is known. The time-homogeneous jump probabilities are unknown.

Before episode $k$, the learner uses previous episodes to select a deterministic Markov policy $\pi_k$ mapping states and remaining times to actions. Write $V_M^\pi$ for expected accumulated reward and $V_M^*$ for its supremum over such policies. Worst-case expected regret is

$$
\sup_{M\in\mathcal C}\mathbb E_M
\sum_{k=1}^K
\left[V_M^*(x_0,H)-V_M^{\pi_k}(x_0,H)\right].
$$

## Question and progress

Gao and Zhou’s [Square-Root Regret Bounds for Continuous-Time Episodic Markov Decision Processes](https://doi.org/10.1287/moor.2022.0283) asks this question in [Section 4, following Theorem 2](https://arxiv.org/pdf/2210.00832#page=14). Their upper bound scales linearly in $S$ up to logarithms, while their lower bound reaches $\Omega(H\sqrt{SAK})$ under additional restrictions on state counts, horizon and episode count.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4407408247_p0) emphasizes improving the upper bound while retaining square-root dependence on $K$. Matching the lower bound would be a stronger achievement.

A [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4407408247_p0/partial_progress/144.pdf) develops Bernstein-type estimates but explicitly leaves the proposed sharp regret guarantee unresolved.

## Source record

- [Open Problems in OR · W4407408247_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4407408247_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0283) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4407408247_p0/partial_progress/144.pdf)
