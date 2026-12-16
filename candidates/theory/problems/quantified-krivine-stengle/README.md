# Krivine–Stengle certificates with universal quantifiers

> Research question under review. The scope or open status needs clarification before formalization.

Let $Q\subseteq\mathbb R^m$ be closed and let $g_1,\ldots,g_s\in\mathbb R[x,y]$. Consider the feasible set

$$
K=\{x\in\mathbb R^n:g_j(x,y)\geq 0
\text{ for every }y\in Q,\ j=1,\ldots,s\}.
$$

Neither $Q$ nor $K$ need be semialgebraic.

## Question

Can one give a Krivine–Stengle-type algebraic certificate characterizing $f\geq 0$ on $K$ without an Archimedean assumption? In particular, can one characterize $K=\varnothing$ by a finite algebraic certificate derived from the quantified constraints?

Hu, Klep and Nie ask this question in [Section 7](https://arxiv.org/pdf/2401.12359#page=26) of [*Positivstellensätze and Moment Problems with Universal Quantifiers*](https://doi.org/10.1287/moor.2024.0402). They also ask about preorderings and algebraic criteria for compactness. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4410155359_p0) emphasizes nonnegativity and infeasibility.

## Known results and scope

The authors introduce a finite nonnegative Borel measure $\nu$ with support $Q$ satisfying the multivariate Carleman condition. Setting $g_0=1$, their quadratic module consists of expressions

$$
\sum_{j=0}^s\int_Q\tau_j(x,y)g_j(x,y)\,d\nu(y),
$$

where each $\tau_j$ is a sum of polynomial squares. Theorem 3.4 establishes membership for strictly positive polynomials when the module is Archimedean. Corollary 3.7 gives a perturbative characterization without that assumption.

A [subsequent progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4410155359_p0/partial_progress/7.pdf) reports exact closure criteria and counterexamples to several natural finite certificates. In particular, it reports that even allowing arbitrary polynomials $p,q$ nonnegative on $K$ cannot guarantee $pf=1+q$ for every strictly positive $f$.

The broader question allows different certificate constructions. The source leaves their permitted algebraic form unspecified.

## Source record

- [Open Problems in OR · W4410155359_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4410155359_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0402) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4410155359_p0/partial_progress/7.pdf)
