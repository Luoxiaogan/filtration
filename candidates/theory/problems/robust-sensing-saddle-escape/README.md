# Can subgradient methods escape true strict saddles?

> Research question under review. The scope or open status needs clarification before formalization.

Let $X_\star\in\mathbb R^{d_1\times d_2}$ have rank $r$. Observe $y_i=\langle A_i,X_\star\rangle+\epsilon_i$ for independent standard Gaussian sensing matrices $A_i$, with a fraction of measurements corrupted by outliers. For search rank $k\ge r$, consider the loss

$$
f(U,V)=\frac1m\sum_{i=1}^m
\left|y_i-\langle A_i,UV\rangle\right|,
$$

where $U\in\mathbb R^{d_1\times k}$ and $V\in\mathbb R^{k\times d_2}$. The symmetric positive semidefinite formulation replaces $UV$ by $WW^\top$.

Ma and Fattahi show in [Can Learning Be Explained by Local Optimality in Robust Low-Rank Matrix Recovery?](https://doi.org/10.1287/moor.2023.0371) that, in certain overparameterized regimes, factors representing $X_\star$ are Clarke critical points admitting directions of quadratic decrease.

[Section 8, pp. 39–40](https://arxiv.org/pdf/2302.10963#page=39) proposes two explanations for the apparent convergence of subgradient methods to these saddles.

- Are the true factors **non-active strict saddles**, lacking an active manifold on which the restricted loss has negative curvature?
- Can deterministic subgradient descent with random initialization converge to true strict saddles with positive probability, even when they are active?

The [database question](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4412612512_p0) emphasizes the second explanation. Its interpretation depends on the initialization distribution, stepsize schedule, subgradient selection, and whether convergence concerns a particular factor or the entire solution set.

A [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4412612512_p0/partial_progress/22.pdf) reports an obstruction to exact symmetric recovery under summable nonsingular updates and exceptional convergent trajectories from rank-$r$ initializations. These results leave the geometric classification and broader attraction question unresolved in the literature reviewed.

## Source record

- [Open Problems in OR · W4412612512_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4412612512_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0371) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4412612512_p0/partial_progress/22.pdf)
