# Robustness of optimal control for degenerate diffusion limits

> Research question under review. The scope or open status needs clarification before formalization.

Consider a controlled diffusion on $\mathbb R^d$ with initial state $x$, compact action space $U$, and dynamics

$$
dX_t=b(X_t,U_t)\,dt+\sigma(X_t)\,dW_t,\qquad X_0=x.
$$

Suppose approximate models with coefficients and running costs $(b_n,\sigma_n,c_n)$ converge to $(b,\sigma,c)$. Allow the limiting diffusion matrix $a(x)=\tfrac12\sigma(x)\sigma(x)^\top$ to be singular.

## Question

Under what conditions does model approximation preserve both optimal values and the performance of policies designed for the approximate models?

For example, fix a discount rate $\alpha>0$ and write

$$
J_\alpha(x,\pi)=
\mathbb E_x^\pi\!\left[\int_0^\infty e^{-\alpha t}
c(X_t,U_t)\,dt\right],
\qquad V_\alpha(x)=\inf_\pi J_\alpha(x,\pi).
$$

With superscript $n$ denoting the approximate model, seek conditions ensuring that an optimal policy $\pi_n$ for that model satisfies

$$
V_\alpha^n(x)\to V_\alpha(x),
\qquad J_\alpha(x,\pi_n)-V_\alpha(x)\to0
$$

for every initial state $x$. The second limit evaluates the policy on the actual dynamics. For feedback policies, the action is determined by the actual state.

The corresponding questions concern long-run average, finite-horizon and exit-time costs, each with its own admissibility and stability requirements.

## Source and progress

Pradhan and Yüksel raise this direction in [Section 8, p. 31](https://arxiv.org/pdf/2205.05894#page=31) of [Robustness of Stochastic Optimal Control to Approximate Diffusion Models Under Several Cost Evaluation Criteria](https://doi.org/10.1287/moor.2022.0134). Their analysis uses ellipticity on every bounded ball. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4387578519_p0) expands the question into a search for sufficient conditions.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4387578519_p0/partial_progress/92.pdf) reports results for open-loop controls and uniformly Lipschitz feedback classes. Extending these conclusions to merely measurable optimal feedbacks remains a central difficulty identified by the note.

## Source record

- [Open Problems in OR · W4387578519_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4387578519_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0134) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4387578519_p0/partial_progress/92.pdf)
