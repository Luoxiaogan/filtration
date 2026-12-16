# When does averaging improve gradient descent?

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Alan Luner and Benjamin Grimmer ask this question in [On Averaging and Extrapolation for Gradient Descent](https://doi.org/10.1287/moor.2024.0449), [Section 3.2.1, Conjecture 3.3](https://arxiv.org/pdf/2402.12493#page=12).

Let $L,D>0$. Consider convex differentiable functions $f:\mathbb R^m\to\mathbb R$ with $L$-Lipschitz gradient and a minimizer $x^\star$ satisfying $\|x_0-x^\star\|\le D$. For predetermined positive stepsizes $h_0,\ldots,h_{N-1}$, run

$$
x_{k+1}=x_k-\frac{h_k}{L}\nabla f(x_k).
$$

Write $H=\sum_{k=0}^{N-1}h_k$. For simplex weights $\sigma$, report $x_\sigma=\sum_{j=0}^N\sigma_jx_j$. Let $F(\sigma)$ and $G(\sigma)$ denote the respective worst cases of $f(x_\sigma)-f(x^\star)$ and $\|\nabla f(x_\sigma)\|$ over admissible instances. Write $e_N$ for the last-iterate weights.

The paper proves that equality with the corresponding bound below makes $e_N$ uniquely optimal. Its displayed conjecture asks whether both implications hold:

$$
F(e_N)\ne\frac{LD^2}{4H+2}
\implies
\exists\sigma\ne e_N,\quad F(\sigma)<\frac{LD^2}{4H+2},
$$

$$
G(e_N)\ne\frac{LD}{H+1}
\implies
\exists\sigma\ne e_N,\quad G(\sigma)<\frac{LD}{H+1}.
$$

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4413077228_p0) also describes improvement relative to the actual last-iterate worst case. These comparisons differ whenever that worst case exceeds the displayed bound.

A [subsequent report](https://ericfithian.com/papers/Solving_Open_Problems_in_Operations_Research_using_AI.pdf#page=33) claims a counterexample to both displayed implications with $N=1$ and $h_0=7/4$. The [supplied write-up](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4413077228_p0/partial_progress/24.pdf) was reclassified as partial progress in August 2026. It explicitly leaves the comparison with actual last-iterate performance unaddressed.

## Source record

- [Open Problems in OR · W4413077228_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4413077228_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0449) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4413077228_p0/partial_progress/24.pdf)
