# Vector contraction for arbitrary norms

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

## Question

Fix a norm $\|\cdot\|$ on $\mathbb R^d$, a sample $x_1,\ldots,x_n$ and a class $\mathcal H$ of maps from $\mathcal X$ to $\mathbb R^d$. Let $\phi_i:\mathbb R^d\to\mathbb R$ be $L$-Lipschitz with respect to this norm.

How can Maurer’s Euclidean vector-contraction inequality be extended to arbitrary norms, including $\ell_q$ norms? For the standard coordinate Rademacher complexity, seek an explicit constant $C(\|\cdot\|)$ such that

$$
\mathbb E_\epsilon\sup_{f\in\mathcal H}
\frac1n\sum_{i=1}^n\epsilon_i\phi_i(f(x_i))
\le
C(\|\cdot\|)L\,
\mathbb E_\sigma\sup_{f\in\mathcal H}
\frac1n\sum_{i=1}^n\langle\sigma_i,f(x_i)\rangle.
$$

Here the $\epsilon_i$ and all coordinates of the $\sigma_i\in\{-1,1\}^d$ are independent uniform signs. The constant should work uniformly over samples and hypothesis classes. Its dependence on dimension matters for applications to prediction followed by optimization.

## Source and scope

El Balghiti, Elmachtoub, Grigas and Tewari raised this question in [Section 4.2 of their NeurIPS 2019 paper](https://proceedings.neurips.cc/paper/2019/file/a70145bf8b173e4496b554ce57969e24-Paper.pdf#page=8). The expanded [Generalization Bounds in the Predict-then-Optimize Framework](https://doi.org/10.1287/moor.2022.1330) discusses the comparison in [equation (7) and Remark 3](https://arxiv.org/pdf/1905.11488#page=19). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W2947637889_p0) also allows alternative multivariate complexities.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2947637889_p0/partial_progress/55.pdf) claims the sharp constant for the displayed comparison is

$$
C(\|\cdot\|)=
\left(\inf_{\|v\|=1}\mathbb E_\sigma
|\langle\sigma,v\rangle|\right)^{-1}.
$$

This is a reported solution of the contraction question, pending independent review. Its application to the broader predict-then-optimize framework requires separate assumptions on the loss and feasible region.

## Source record

- [Open Problems in OR · W2947637889_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W2947637889_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.1330) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2947637889_p0/partial_progress/55.pdf)
