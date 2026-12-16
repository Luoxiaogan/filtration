# Exponential deviations for the stake-volume chain

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Wenpin Tang and David D. Yao ask in [Appendix §5.1](https://arxiv.org/pdf/2206.10105#page=20) of [Polynomial Voting Rules](https://doi.org/10.1287/moor.2023.0080) whether exponential concentration extends arbitrarily close to the predicted growth threshold.

Fix $\alpha>0$ and a positive integer $N$. Consider the discrete-time Markov chain starting at $N_0=N$. From state $n$, it advances to $n+1$ with probability $n^{-\alpha}$ and otherwise stays at $n$. Write
$$
\beta=\frac{1}{1+\alpha},\qquad \kappa=(1+\alpha)^\beta.
$$

[Theorem 3](https://arxiv.org/pdf/2206.10105#page=7) establishes exponential tail bounds outside the interval between the two positive roots $\lambda_-<\lambda_+$ of
$$
f_\alpha(\lambda)=(1+\alpha)\lambda\log\lambda
-(1+\alpha)\lambda+\lambda^{-\alpha}.
$$

## Question

For each fixed $\lambda$ in the indicated range, does there exist $c>0$ such that, for all sufficiently large integers $t$,
$$
\begin{aligned}
\Pr(N_t\le\lambda t^\beta)&\le e^{-ct^\beta}
&&(\lambda_-<\lambda<\kappa),\\
\Pr(N_t\ge\lambda t^\beta)&\le e^{-ct^\beta}
&&(\kappa<\lambda<\lambda_+)?
\end{aligned}
$$

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4391601457_p0) gives a formulation suggesting both bounds throughout the interval. The paper’s threshold conjecture calls for the respective rare tail on each side of $\kappa$.

## Reported solution

A June 2026 [solution note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4391601457_p0/solutions/109.pdf) claims these bounds for every $0<\lambda<\kappa$ and every $\lambda>\kappa$, respectively. It represents hitting times as sums of independent geometric waiting times and gives explicit variational bounds. It also reports almost sure convergence of $N_t/t^\beta$ to $\kappa$. The claim has not been independently verified here.

## Source record

- [Open Problems in OR · W4391601457_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4391601457_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0080) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4391601457_p0/solutions/109.pdf)
