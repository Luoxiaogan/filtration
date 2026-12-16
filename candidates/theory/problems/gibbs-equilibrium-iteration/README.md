# Convergence of Gibbs equilibrium iteration

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Bayraktar, Huang, Wang and Zhou study [Relaxed Equilibria for Time-Inconsistent Markov Decision Processes](https://doi.org/10.1287/moor.2023.0209). In [Section 2.2, Remark 2.6](https://arxiv.org/pdf/2307.04227#page=10), they ask whether repeated application of the entropy-regularized equilibrium operator converges.

## Question

Consider the discrete-time, infinite-horizon model with $d$ states, compact action space $U\subset\mathbb R^\ell$ of positive Lebesgue measure, delay-dependent rewards $f(t,i,u)$ and transition rows $p_i^u$. Fix $\lambda>0$. For a continuation vector $y\in\mathbb R^d$, define the Gibbs policy by its density

$$
\Gamma_\lambda(y,i)(u)=
\frac{\exp((f(0,i,u)+p_i^u\cdot y)/\lambda)}
{\int_U\exp((f(0,i,v)+p_i^v\cdot y)/\lambda)\,dv}.
$$

Let $V_\lambda^\pi(i)$ denote the expected sum of future rewards and discounted entropy bonuses under policy $\pi$, conditional on being in state $i$ one step ahead. The original policy update is $\Phi_\lambda(\pi)=\Gamma_\lambda(V_\lambda^\pi,\cdot)$.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4403683873_p0) asks for conditions ensuring that the associated iteration

$$
y_{n+1}=\Psi_\lambda(y_n)
=V_\lambda^{\Gamma_\lambda(y_n,\cdot)}
$$

converges to a fixed point from arbitrary initial values or a specified set of starting points. Such a fixed point induces a regular relaxed equilibrium.

## Reported progress

A [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4403683873_p0/partial_progress/136.pdf) gives sufficient contraction conditions for geometric convergence.

An [August 2026 AI-generated solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4403683873_p0/solutions/136.pdf) claims a two-state example satisfying the original assumptions with a unique equilibrium and an attracting two-cycle. It also reports explicit sufficient conditions for global convergence and a geometric convergence result under exponential discounting. These claims have not been independently checked here.

## Source record

- [Open Problems in OR · W4403683873_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4403683873_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0209) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4403683873_p0/solutions/136.pdf) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4403683873_p0/partial_progress/136.pdf)
