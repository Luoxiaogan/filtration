# Weak uniqueness for multidimensional controlled diffusions

> Research question under review. The scope or open status needs clarification before formalization.

When do discontinuous diffusion coefficients determine a unique probability law for the state process?

The motivating question comes from [*Large Ranking Games with Diffusion Control*](https://doi.org/10.1287/moor.2023.1373) by Stefan Ankirchner, Nabil Kazi-Tani, Julian Wendt and Chao Zhou. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3217525437_p0) locates it in Section 1, footnote 1, concerning equation (2).

## Question

For $d>2$, consider the driftless Itô equation

$$
dX_t=D(t,X_t)\,dW_t,
$$

where $W$ is a standard $d$-dimensional Brownian motion and $D$ is a Borel diagonal matrix satisfying

$$
0<\sigma_1\le D_{ii}(t,x)\le \sigma_2<\infty.
$$

Each player's diffusion intensity may depend on the entire state vector. In particular, feedback rules can produce discontinuities.

Find necessary and sufficient conditions on the coefficients for uniqueness in law of weak solutions. For a common prescribed initial state, any two weak solutions must induce the same probability measure on $C([0,T],\mathbb R^d)$, even when constructed on different probability spaces.

The database extraction broadens the question to general Itô equations with drift and matrix-valued diffusion. The diagonal formulation above retains the motivating game structure.

## Partial results

The [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3217525437_p0/partial_progress/70.pdf) reports uniqueness for time-independent isotropic and coordinate-separable covariances. It also describes a conditional equivalence with uniqueness for the Fokker–Planck equation.

[Bass and Pardoux](https://link.springer.com/content/pdf/10.1007/BF00960074.pdf) already establish uniqueness for nonsingular diffusion matrices constant on a finite polyhedral partition. This covers important fixed rank-based rules. A general coefficient characterization extending beyond these classes was not identified in the literature reviewed through 16 December 2026.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W3217525437_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3217525437_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.1373) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3217525437_p0/partial_progress/70.pdf)
