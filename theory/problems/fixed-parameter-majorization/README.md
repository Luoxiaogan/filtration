# Least majorized elements for prescribed scalings and shifts

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Let $C\subseteq\mathbb R^n$ be nonempty. Fix a positive scaling vector $a\in\mathbb R^n_{>0}$ and a shift vector $b\in\mathbb R^n$. For each continuous convex function $\phi:\mathbb R\to\mathbb R$, define

$$
F_\phi(x)=\sum_{i=1}^n a_i\phi\left(\frac{x_i+b_i}{a_i}\right).
$$

**Question.** What structural or combinatorial conditions on $C$ characterize the existence of a single $x^*\in C$ minimizing $F_\phi$ over $C$ for every such $\phi$?

Such a point is called a least $(a,b)$-majorized element. All points of $C$ must have the same coordinate sum. The case $b=0$ is of particular interest.

## Source and scope

Martijn H. H. Schoot Uiterkamp’s [A Characterization of Simultaneous Optimization, Majorization, and (Bi-)Submodular Polyhedra](https://doi.org/10.1287/moor.2023.0054) establishes that, among compact convex sets, existence for every pair $(a,b)$ characterizes submodular base polyhedra.

[Section 7, item 1](https://arxiv.org/pdf/2201.06596#page=25) asks about prescribed parameter values or families of values. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4391954556_p0) focuses on one fixed pair.

## Reported progress

A [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4391954556_p0/partial_progress/110.pdf) claims a complete finite criterion for the fixed-pair question. Write $z_i(x)=(x_i+b_i)/a_i$ and define

$$
U_r(x)=\max\left\{\sum_i u_i z_i(x):
0\le u_i\le a_i,\ \sum_i u_i=r\right\}.
$$

The reported criterion requires a constant coordinate sum and a common minimizer of $U_r$ over $C$ for every distinct nonempty proper subset sum $r$ of the weights $a_i$.

The claim includes fixed scaling with zero shift. It leaves a separate structural question about families of parameters, including existence for every positive scaling with zero shift. The reported criterion has not been independently verified here.

## Source record

- [Open Problems in OR · W4391954556_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4391954556_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0054) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4391954556_p0/partial_progress/110.pdf)
