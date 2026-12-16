# Does robust Stackelberg equilibrium admit a PTAS?

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Gan, Han, Wu and Xu ask in [§4.2 of *Robust Stackelberg Equilibria*](https://arxiv.org/pdf/2304.14990#page=16) whether a polynomial-time approximation scheme exists for robust Stackelberg equilibrium, or whether even a constant additive error is computationally hard to achieve.

## Problem

Consider a finite two-player game with leader and follower payoff matrices $u_l,u_f\in[0,1]^{m\times n}$. The leader commits to a probability distribution $x\in\Delta_m$. Write $u_i(x,j)$ for player $i$’s expected payoff against follower action $j$.

For a fixed robustness level $\delta>0$, define

$$
B_\delta(x)=\{j:u_f(x,j)>\max_k u_f(x,k)-\delta\},
\qquad
V_\delta(x)=\min_{j\in B_\delta(x)}u_l(x,j).
$$

The strict inequality matters. A follower action exactly $\delta$ below the best payoff is excluded.

For every fixed $\varepsilon>0$, can an algorithm running in polynomial time in the input size produce a leader strategy $\hat x$ satisfying

$$
V_\delta(\hat x)\geq\max_{x\in\Delta_m}V_\delta(x)-\varepsilon?
$$

The original paper establishes inverse-polynomial additive approximation hardness and gives a quasi-polynomial-time approximation scheme.

## Reported progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533535_p0) has an associated [AI-generated solution report dated 24 August 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533535_p0/solutions/10.pdf). For normalized rational payoffs and every fixed efficiently representable $0<\delta\leq1$, it claims that deterministic PPAD–ETH rules out a deterministic PTAS. Its proposed reduction from approximate bimatrix Nash equilibrium concerns producing a strategy, even on instances with known optimum $1/2$.

For $\delta>1$, the report gives an exact linear-programming formulation because every follower action is admissible. The claimed conditional hardness result has not been independently verified here.

## Source record

- [Open Problems in OR · W4383533535_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533535_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597680) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533535_p0/solutions/10.pdf)
