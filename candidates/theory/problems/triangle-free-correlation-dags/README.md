# Polynomial-size correlation DAGs for triangle-free games

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can the correlation DAG algorithm be extended to run in polynomial time on every triangle-free two-player extensive-form game while retaining its general parameterized guarantee?

Zhang, Farina, Celli and Sandholm pose this question in [Section 4.4](https://arxiv.org/pdf/2203.07181#page=18) of [*Optimal Correlated Equilibria in General-Sum Extensive-Form Games*](https://doi.org/10.1145/3490486.3538330) and restate it in [Section 7](https://arxiv.org/pdf/2203.07181#page=29).

Consider a finite game with perfect recall. Two information sets belonging to different players are connected if a single history visits both. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4221157708_p0) excludes distinct information sets $I,I'$ of player one and $J,J'$ of player two with all three connections
$$
I\sim J,\qquad I'\sim J,\qquad I\sim J'.
$$
[Farina and Sandholm](https://arxiv.org/pdf/2009.04336) impose this exclusion only when each player's two information sets share a parent sequence.

The goal is to construct a polynomial-size correlation DAG and associated linear program for maximizing a linear terminal objective under each of NFCCE, EFCCE and EFCE. Polynomial-time optimization was already known through the von Stengel–Forges polytope. Figure 7 of the source paper illustrates why the original chronological DAG can nevertheless grow exponentially.

An [AI-generated solution report dated 24 August 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4221157708_p0/solutions/18.pdf) claims an affirmative answer under both triangle conditions. It converts a scaled-extension decomposition into a generalized correlation DAG with $O(N^2)$ nodes and $O(N^3)$ arcs for explicit game-tree size $N$. The claim includes non-timeable games and arbitrary chance structure. Its correctness and correspondence to the intended algorithmic extension have not been independently established here.

## Source record

- [Open Problems in OR · W4221157708_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4221157708_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3490486.3538330) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4221157708_p0/solutions/18.pdf)
