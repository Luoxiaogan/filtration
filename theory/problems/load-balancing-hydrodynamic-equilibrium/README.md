# Convergence to equilibrium for randomized load balancing

> Research question under review. The scope or open status needs clarification before formalization.

Consider $N$ first-come, first-served queues with arrival rate $\lambda N$, where $0<\lambda<1$. Each arrival samples $d\ge 2$ queues uniformly with replacement and joins a shortest sampled queue, breaking ties uniformly. Independent service times have distribution $G$ with a density and mean one.

In the hydrodynamic limit, the measure $\nu_\ell(t)$ records the service ages at queues containing at least $\ell$ jobs. Its mass $s_\ell(t)$ is the fraction of such queues. The evolution follows the coupled transport and balance equations in [Definition 2.1](https://arxiv.org/pdf/2008.08510#page=5).

An invariant state $\nu^*$ is a constant solution. It is **physical** if

$$
\lim_{\ell\to\infty}s_\ell^*=0.
$$

This condition is weaker than finite mean queue length, which requires $\sum_{\ell\ge1}s_\ell^*<\infty$.

## Question

Assume the hydrodynamic equations are well posed and have a unique physical invariant state. Identify a broad class of initial states for which

$$
\nu(t)\longrightarrow\nu^*
\qquad\text{as }t\to\infty,
$$

and establish convergence in a suitable topology. Coordinatewise weak convergence of the age measures is one natural formulation.

## Source and progress

Agarwal and Ramanan’s [*Invariant States of Hydrodynamic Limits of Randomized Load-Balancing Networks*](https://doi.org/10.1287/moor.2020.0282) describes this convergence in [Section 1.1](https://arxiv.org/pdf/2008.08510#page=3) as a route to identifying the limiting stationary distribution of finite networks. The authors leave the initial-state class unspecified. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411787576_p0) extracts this intermediate question.

A [supplied progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411787576_p0/partial_progress/17.pdf) claims convergence at sufficiently low load under exponential-moment assumptions. Its result does not cover the full subcritical load range or general finite-mean service laws.

## Source record

- [Open Problems in OR · W4411787576_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411787576_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2020.0282) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411787576_p0/partial_progress/17.pdf)
