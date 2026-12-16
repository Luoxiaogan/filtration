# Uniform subdifferential convergence for maxima of smooth functions

> Research question under review. The scope or open status needs clarification before formalization.

In [On the Uniform Convergence of Subdifferentials in Stochastic Optimization and Learning](https://doi.org/10.1287/moor.2024.0533), Feng Ruan asks in [Section 7, p. 24](https://arxiv.org/pdf/2405.10289#page=24) whether Theorem 5 extends to other weakly convex models, particularly maxima of smooth functions.

Let $\xi_1,\ldots,\xi_m$ be independent samples from $P$. Consider a weakly convex loss of the form

$$
f(x,\xi)=\max_{j\in J}g_j(x,\xi),
$$

where the branches are smooth in $x\in\mathbb R^d$. Define

$$
\begin{aligned}
\phi(x)&=\mathbb E_P[f(x,\xi)]+R(x)+\iota_X(x),\\
\phi_m(x)&=\frac1m\sum_{i=1}^m f(x,\xi_i)+R(x)+\iota_X(x).
\end{aligned}
$$

Following Ruan, $R$ is real-valued, closed and convex, and $\iota_X$ is the convex indicator of a nonempty closed convex set $X$.

**Question.** Under what structural and probabilistic assumptions can one obtain an explicit high-probability bound, vanishing with $m$, on

$$
\sup_{x\in X\cap B(x_0,r)}
H\bigl(\partial\phi(x),\partial\phi_m(x)\bigr),
$$

where $\partial$ denotes the Fréchet subdifferential and $H$ the Hausdorff distance?

[Theorem 5](https://arxiv.org/pdf/2405.10289#page=18) treats scalar convex compositions $h(c(x,\xi))$. Its rate depends on the VC dimension of the threshold sets induced by $c$. An analogous complexity measure for regions where individual branches attain the maximum is a natural direction to investigate.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4413635748_p0) focuses on this extension. [Tian and Royset](https://arxiv.org/abs/2511.16568) and the [supplied progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4413635748_p0/partial_progress/25.pdf) report counterexamples showing why smoothness and a fixed number of branches alone are insufficient. Neither settles the proposed extension with suitable complexity control.

## Source record

- [Open Problems in OR · W4413635748_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4413635748_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0533) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4413635748_p0/partial_progress/25.pdf)
