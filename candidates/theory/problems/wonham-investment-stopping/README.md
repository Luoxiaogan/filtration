# Investment stopping with a hidden Markov drift

> Research question under review. The scope or open status needs clarification before formalization.

Can the free boundary of a finite-horizon investment stopping problem be computed by an integral equation when the unobserved asset drift switches between two states?

## Model

An investor observes the risky asset price but cannot observe its drift. The drift takes values $\mu_h>\mu_l>r$, where $r$ is the risk-free rate. The transition rates out of the high and low states are respectively $\lambda_h,\lambda_l>0$. With volatility $\sigma>0$, write $\Theta=(\mu_h-\mu_l)/\sigma$.

The posterior probability $P_t$ of the high state satisfies the Wonham filter
$$
dP_t=[\lambda_l(1-P_t)-\lambda_hP_t]\,dt
+\Theta P_t(1-P_t)\,d\widetilde B_t,
$$
where $\widetilde B$ is the innovation Brownian motion. The dual stopping problem has state variables $P_t$ and the dual wealth variable $Y_t$.

## Question

Develop a numerically tractable characterization of the dual stopping boundary that avoids requiring the unknown joint transition density of $(Y_t,P_t)$. The motivating case is the utility class and single-boundary parameter regime of Section 3 of the original paper.

For a fixed unknown drift, the posterior odds $\Phi_t=P_t/(1-P_t)$ permit a change of measure whose density depends only on the endpoint through $(1+\Phi_t)/(1+\Phi_0)$. Switching invalidates this identity.

## Sources and progress

Xing, Ma and Zheng identify this obstruction in [Section 6 of their preprint](https://www.ma.ic.ac.uk/~hz/mor25.pdf#page=18), published as [A Simple Integral Equation Approach for Optimal Investment Stopping Problems with Partial Information](https://doi.org/10.1287/moor.2023.0268). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4408054337_p0) formulates the broader computational objective.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4408054337_p0/partial_progress/145.pdf) reports a path-dependent likelihood correction and a conditional boundary equation. Establishing the boundary structure, verifying the characterization and justifying its numerical implementation remain outstanding in that account.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W4408054337_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4408054337_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0268) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4408054337_p0/partial_progress/145.pdf)
