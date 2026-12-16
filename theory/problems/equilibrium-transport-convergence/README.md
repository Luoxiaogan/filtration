# Convergence of algorithms for equilibrium transport

> Research question under review. The scope or open status needs clarification before formalization.

Erhan Bayraktar and Bingyan Han raise this question in [*Equilibrium Transport with Time-Inconsistent Costs*](https://doi.org/10.1287/moor.2023.0323), [§2.1.1, Remark 2.1](https://arxiv.org/pdf/2302.01498#page=7).

## Question

Given probability laws $\mu$ and $\nu$ on paths of length $T$, a bicausal transport plan couples their successive observations without anticipating either process. At each joint history $h_t$, its next-step kernel couples the two conditional marginal laws.

With time-inconsistent costs, a continuation chosen initially may cease to be optimal when evaluated at a later history. Examples include nonlinear functions of expected costs, state-dependent preferences and regularization by general $f$-divergences.

An equilibrium plan $\pi^*$ satisfies the following condition for every $t=0,\ldots,T-1$ and $\pi^*$-almost every history $h_t$:

$$
J(h_t;\pi^{t,*})
=
\inf_{\gamma\in K_t(h_t)}
J(h_t;\pi^{t,\gamma}).
$$

Here $K_t(h_t)$ contains all admissible next-step couplings. The continuation $\pi^{t,\gamma}$ replaces the current kernel by $\gamma$ while retaining all subsequent equilibrium kernels, as in [Definition 2.2](https://arxiv.org/pdf/2302.01498#page=8).

**Can one design numerical algorithms whose iterates converge to an equilibrium transport plan under verifiable assumptions on the marginal laws and costs?** A convergence theorem should specify the algorithm, its initialization and the topology of convergence.

## Scope and progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411449955_p0) expands the original remark into this algorithm-design question. Neither specifies a particular iteration or convergence metric.

A [June 2026 technical note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411449955_p0/partial_progress/15.pdf) reports convergence results for finite models with continuous objectives and unique local minimizers. It distinguishes optimality at every marginally feasible history from the paper’s almost-sure condition. Its results leave convergence under discretization and in general continuous models untreated.

## Source record

- [Open Problems in OR · W4411449955_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411449955_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0323) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411449955_p0/partial_progress/15.pdf)
