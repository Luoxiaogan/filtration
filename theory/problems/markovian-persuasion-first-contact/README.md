# Can Markovian persuasion values first coincide at an interior discount factor?

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Dimitry Shaiderman asks this question in [Section 3.2.1, p. 12](https://arxiv.org/pdf/2512.06794#page=12) of [*On the Monotonicity and Rate of Convergence of the Markovian Persuasion Value*](https://doi.org/10.1287/moor.2023.0296). See also the [Open Problems in Operations Research entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7150839694_p0).

## Question

Consider a finite state space $K$ and an irreducible Markov transition matrix $M$ with invariant distribution $\pi_M$. A sender observes the current state and commits in advance to a signaling policy. The receiver chooses a best response to each posterior, breaking ties in the sender’s favor. The signal alphabet permits full revelation.

Let $v_\delta(q)$ be the sender’s optimal expected discounted payoff from prior $q$, with stage weights $(1-\delta)\delta^{n-1}$ for $n\geq1$. Write $e_i$ for the point mass at state $i$ and define

$$
\Phi(\delta)=v_\delta(\pi_M),\qquad
\Psi(\delta)=\sum_{i\in K}\pi_M(i)v_\delta(e_i).
$$

Can a single such game admit a threshold $\delta_0\in(0,1)$ satisfying

$$
\begin{aligned}
\Phi(\delta)&>\Psi(\delta) &&(0\leq\delta<\delta_0),\\
\Phi(\delta)&=\Psi(\delta) &&(\delta_0\leq\delta<1)?
\end{aligned}
$$

Shaiderman establishes that $\Phi$ is nonincreasing, $\Psi$ is nondecreasing and $\Phi\geq\Psi$. Corollary 1 implies that once the trajectories meet, both remain constant. Appendix A gives examples of perpetual strict inequality and equality from zero.

## Reported resolution

A [solution note dated 29 May 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7150839694_p0/solutions/52.pdf) claims a negative answer. Its Theorem 1 states that equality at any discount factor in $[0,1)$ implies equality throughout that interval. The note attributes this dichotomy to affinity of the value function and optimality of full revelation. This reported resolution has not been independently verified here.

## Source record

- [Open Problems in OR · W7150839694_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7150839694_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0296) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7150839694_p0/solutions/52.pdf)
