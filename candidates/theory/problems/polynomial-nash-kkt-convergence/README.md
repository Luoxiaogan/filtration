# Convergence of KKT exclusion for polynomial Nash equilibria

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Jiawang Nie and Xindong Tang ask in [Section 6 of *Nash Equilibrium Problems of Polynomials*](https://arxiv.org/pdf/2006.09490#page=26) whether their algorithm converges to a Nash equilibrium when infinitely many Karush–Kuhn–Tucker (KKT) points fail to be equilibria.

## Question

Consider a game in which each player minimizes a polynomial $f_i(x_i,x_{-i})$ over a set $X_i$ defined by polynomial equalities and weak inequalities in $x_i$. Assume the constraint tuples are nonsingular in the paper’s sense and a pure Nash equilibrium exists. Let $G$ denote the joint KKT set and $G^*$ the equilibrium set.

[Algorithm 3.1](https://arxiv.org/pdf/2006.09490#page=10) starts with empty sets $K_i$ and fixes a generic positive definite matrix $\Theta$. At each iteration it minimizes $(1,x)^\top\Theta(1,x)$ over $G$ subject to

$$
f_i(v,x_{-i})\ge f_i(x_i,x_{-i})
\qquad(v\in K_i).
$$

It checks the candidate using global best responses. If any players can improve, each such player adds one or more best responses to $K_i$.

When $G\setminus G^*$ is infinite, must this procedure find an equilibrium in finitely many iterations or converge to one, assuming the subproblems are solved exactly?

## Reported counterexample

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4384342505_p0) supplies a [June 2026 report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4384342505_p0/solutions/84.pdf) claiming a negative answer. Its two-player game has strategy sets $\mathbb R^2$ and $[0,b]$. The report claims that for an open set of positive definite matrices the iterates are

$$
u^{(k)}=(0,0,b\rho^k),\qquad \rho=\frac{2}{3+\sqrt3}.
$$

Their limit is reportedly a KKT point outside $G^*$, although equilibria exist. The construction has not been independently verified here.

## Source record

- [Open Problems in OR · W4384342505_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4384342505_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0334) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4384342505_p0/solutions/84.pdf)
