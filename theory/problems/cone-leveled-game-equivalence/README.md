# Equilibrium equivalence and cone-leveled games

> Research question under review. The scope or open status needs clarification before formalization.

Which two-player zero-sum games admit an equilibrium-equivalent representation with cone-leveled strategy sets?

Let $G=(S,T,u)$ be a game in which player I maximizes $u$ and player II minimizes it. A saddle point $(s^*,t^*)$ satisfies

$$
u(s,t^*)\le u(s^*,t^*)\le u(s^*,t)
\qquad\text{for all }s\in S,\ t\in T.
$$

A cone-leveled strategy set has the form

$$
S'=\{x\in C:\langle\alpha,x\rangle\in H\},
$$

where $C$ is a convex cone, $\alpha$ is a nonzero functional, and $\{p,q\}\subseteq H\subseteq[p,q]$ for some $0<p\le q$. Both endpoint slices must be nonempty. The other player’s strategy set has an analogous representation.

In [On the Equivalence of Zero-Sum Games and Conic Programs](https://doi.org/10.1287/moor.2025.0926), Nikos Dimou relates games of this form with bilinear payoffs to conic optimization. [Section 7, page 34](https://arxiv.org/pdf/2302.03066#page=34) asks when more general games admit such a representation. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7143448186_p0) seeks necessary and sufficient conditions with target payoff $\langle y,Ax\rangle$.

The central ambiguity concerns what an equivalence must preserve. Bijections between individual strategy sets could preserve exactly the saddle pairs, or they could preserve every player's preferences against each fixed opponent strategy. The latter requirement is stronger. Allowing mixed strategies also changes the question because new equilibria may appear.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7143448186_p0/partial_progress/50.pdf) reports characterizations for several interpretations. Under bijective preservation of pure saddle pairs, it reports that a finite nonempty game is representable exactly when it has a unique saddle point or every pair is a saddle point. The broader research question requires a precise choice of equivalence.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W7143448186_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7143448186_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2025.0926) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7143448186_p0/partial_progress/50.pdf)
