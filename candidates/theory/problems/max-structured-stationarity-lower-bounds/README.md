# Lower bounds for near-stationarity in max-structured optimization

> Research question under review. The scope or open status needs clarification before formalization.

Renbo Zhao asks in [Section 8](https://arxiv.org/pdf/2003.04375#page=35) of [A Primal-Dual Smoothing Framework for Max-Structured Non-Convex Optimization](https://doi.org/10.1287/moor.2023.1387) how the complexity of finding a near-stationary point depends on accuracy and the problem parameters.

Consider the objective
$$
q(x)=r(x)+\max_{y\in\mathcal Y}\{\Phi(x,y)-g(y)\},
\qquad x\in\mathcal X=\operatorname{dom}r.
$$

The feasible sets are nonempty, closed and convex in finite-dimensional normed spaces, with $\mathcal Y$ bounded. The convex functions $r,g$ admit simple Bregman proximal projections. The smooth coupling $\Phi$ is $\gamma$-weakly convex in $x$ and concave in $y$. Its partial gradients have Lipschitz bounds $L_{xx},L_{xy},L_{yy}$, with $L_{xy}$ controlling both cross derivatives.

For a 1-strongly convex distance generator $\omega_X$ with $\beta_X$-Lipschitz gradient, define
$$
P_\lambda(x)=\arg\min_{u\in\mathcal X}
\left\{q(u)+\lambda^{-1}D_{\omega_X}(u,x)\right\},
$$
where $D_{\omega_X}$ is its Bregman divergence. By [Section 2.4](https://arxiv.org/pdf/2003.04375#page=10), an acceptable output satisfies
$$
\frac{\|x-P_\lambda(x)\|_X}{\lambda}
\leq\frac{\varepsilon}{\beta_X}
\quad\text{for some }0<\lambda<1/\gamma.
$$

**Question.** What worst-case lower bounds on primal and dual gradient evaluations capture the dependence on $\varepsilon,L_{xx},L_{xy},L_{yy}$ and $\gamma$?

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4386547517_p0) interprets this as a first-order oracle question. Its [progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4386547517_p0/partial_progress/91.pdf) reports a deterministic primal lower bound of $\Omega(\gamma\Delta/\varepsilon^2)$ for initial gap at most $\Delta$. [Subsequent research](https://arxiv.org/abs/2609.14235) reports optimal deterministic accuracy dependence in a smooth minimax setting. The full parameter dependence under Zhao’s criterion requires separate assessment.

## Source record

- [Open Problems in OR · W4386547517_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4386547517_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.1387) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4386547517_p0/partial_progress/91.pdf)
