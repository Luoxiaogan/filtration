# Sequential convergence of Lloyd’s algorithms for smooth densities

> [Lean draft](Statement.lean) · AI-generated, uncompiled and awaiting mathematical review.

Do Lloyd’s algorithms converge to a single configuration for every strictly positive smooth probability density on the unit square?

## Background

[Portales, Cazelles and Pauwels (2025)](https://doi.org/10.1287/moor.2024.0550) discuss the general problem of sequential convergence in semi-discrete quantization in their [introduction, page 3](https://arxiv.org/pdf/2405.20744#page=3). Their Theorems 2.3 and 2.5 establish convergence for compactly supported measures with globally subanalytic densities, with an additional convexity assumption on the support for optimal quantization.

The [Open Problems in Operations Research entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4399151428_p0) asks for sufficient conditions beyond this definability framework. We consider a specific universal assertion within that broader question.

## Question

Let $Q=[0,1]^2$ and let $f$ be smooth on a neighborhood of $Q$, strictly positive on $Q$, with $\int_Q f(x)\,dx=1$. For both update rules we restrict the initial sites to the square, including in the uniform case. Start with $N\geq 1$ distinct labeled sites in $Q$.

For a configuration $Y=(y_1,\ldots,y_N)$ and weights $w\in\mathbb R^N$, define

$$
C_i(Y,w)=\{x\in Q:\|x-y_i\|^2-w_i<
\|x-y_j\|^2-w_j\ \text{for every }j\ne i\}.
$$

Consider the two update rules from [Section 2](https://arxiv.org/pdf/2405.20744#page=5).

- **Optimal quantization** uses $w=0$.
- **Uniform quantization** chooses weights giving each cell probability $1/N$.

Both rules simultaneously replace each site by

$$
y_i'=\frac{\int_{C_i(Y,w)}x f(x)\,dx}
{\int_{C_i(Y,w)}f(x)\,dx}.
$$

For each rule, must an infinite sequence of valid updates exist, and must every such sequence converge in $(\mathbb R^2)^N$? Valid updates require positive cell masses and distinct resulting sites in $Q$.

The target is convergence of the entire labeled sequence. Global optimality is unnecessary.

## Progress

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4399151428_p0/partial_progress/1.pdf) claims convergence for a residual set of positive $C^1$ densities on bounded convex Lipschitz domains. Its genericity result leaves exceptional smooth densities outside its guarantee. The universal square case remains a candidate for investigation.

## Source record

- [Open Problems in OR · W4399151428_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4399151428_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0550) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4399151428_p0/partial_progress/1.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/smooth-lloyd-convergence` or `./run.sh --modal problems/smooth-lloyd-convergence`. The image attempts to build the draft.
