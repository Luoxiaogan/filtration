# Is the I-property necessary for isolated calmness?

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

In [*Stability for Nash Equilibrium Problems*](https://doi.org/10.1287/moor.2024.0609), Ruoyu Diao, Yu-Hong Dai and Liwei Zhang ask in [Section 7](https://arxiv.org/pdf/2405.11266#page=27) whether isolated calmness of the KKT solution mapping necessarily implies the I-property.

Consider a smooth $N$-player Nash equilibrium problem with canonical perturbations $p=(u,v,w)$ of constraint bounds, objective tilts and problem data. Write $S_{\mathrm{KKT}}(p)$ for the set of primal–multiplier pairs satisfying the KKT system. Fix $\bar z=(\bar x,\bar\lambda)\in S_{\mathrm{KKT}}(\bar p)$.

Isolated calmness means that some $\kappa\geq0$ satisfies

$$
\|z-\bar z\|\leq\kappa\|p-\bar p\|
$$

for all sufficiently nearby $p$ and all $z\in S_{\mathrm{KKT}}(p)$ sufficiently close to $\bar z$.

Let $K$ consist of directions satisfying the linearized equalities and active inequalities, with equality required for inequalities having positive multipliers. Write $L_k$ for player $k$'s Lagrangian, with derivatives evaluated at the reference point.

**Question.** Does isolated calmness imply that every $y\in K$ satisfying

$$
\sum_{i=1}^{N}y_k^\top\nabla^2_{x_kx_i}L_k\,y_i=0
\qquad(k=1,\ldots,N)
$$

must be zero?

[Definition 5.1 and Theorem 5.1](https://arxiv.org/pdf/2405.11266#page=16) establish the I-property's sufficiency under a strict Mangasarian–Fromovitz constraint qualification for each player.

## Reported counterexample

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411959281_p0) includes a [solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411959281_p0/solutions/21_W4411959281_p0.pdf) claiming a negative answer. It describes an unconstrained two-player quadratic game with strongly convex individual objectives, an invertible stationarity matrix and a nonzero direction satisfying both scalar identities. The report claims that the KKT mapping is single-valued and affine despite failure of the I-property. This account has not been independently verified.

## Source record

- [Open Problems in OR · W4411959281_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411959281_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0609) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411959281_p0/solutions/21_W4411959281_p0.pdf)
