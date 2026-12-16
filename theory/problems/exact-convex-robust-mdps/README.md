# Exact convex formulations for robust Markov decision processes

> Research question under review. The scope or open status needs clarification before formalization.

Consider a discounted Markov decision process with finite state and action sets $S,A$, nonnegative rewards $r_{sa}$, discount factor $\gamma\in(0,1)$ and initial distribution $\alpha$. The transition kernel belongs to a compact convex uncertainty set $\mathcal U$. The objective is to find a stationary randomized policy maximizing

$$
\max_{\pi\in(\Delta(A))^S}\min_{P\in\mathcal U}
\mathbb E_{\alpha,\pi,P}\left[\sum_{t=0}^{\infty}\gamma^t r_{S_t A_t}\right].
$$

Under state-action rectangularity, transition distributions can vary independently across state-action pairs. The optimal value vector satisfies

$$
v_s^\star=\max_{a\in A}\left(r_{sa}+\gamma
\min_{p\in\mathcal U_{sa}}p^\top v^\star\right).
$$

State rectangularity also permits dependence between the transition distributions of different actions at a given state.

**Question.** Under what conditions on rectangular uncertainty sets can one construct a polynomial-size convex program from whose optimizers one can recover the exact robust value vector and an optimal stationary policy, without taking a limit of regularized problems?

Grand-Clément and Petrik introduce the broader research direction in [Section 1](https://arxiv.org/pdf/2209.10187#page=2) of [On the Convex Formulations of Robust Markov Decision Processes](https://doi.org/10.1287/moor.2022.0284). Their [Section 7](https://arxiv.org/pdf/2209.10187#page=22) specifically suggests investigating $\ell_p$ and $\phi$-divergence balls around nominal transitions. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400685310_p0) expands this proposal into the formulation question above.

A [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400685310_p0/partial_progress/126.pdf) claims exact recovery by rational reconstruction for rational state-action rectangular instances with explicitly listed vertices. Its polynomial-size claim depends on a succinct representation of a very large constant. The report leaves general ambiguity balls and coupled actions outside its scope.

## Source record

- [Open Problems in OR · W4400685310_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400685310_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0284) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400685310_p0/partial_progress/126.pdf)
