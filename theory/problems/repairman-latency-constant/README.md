# The asymptotic constant for traveling repairman latency

> [Lean draft](Statement.lean) · AI-generated, uncompiled and awaiting mathematical review.

Let $X_1,\ldots,X_n$ be independent samples from a probability measure $\mu$ supported on a compact set $K\subset\mathbb R^2$. Write $f$ for the density of its absolutely continuous part.

A repairman chooses an ordering $x_1,\ldots,x_n$ of the sampled customers, starts at $x_1$ at time zero and travels at unit speed. The minimum total waiting time is

$$
L_n=\min_{(x_1,\ldots,x_n)}
\sum_{i=1}^{n-1}(n-i)\|x_{i+1}-x_i\|_2.
$$

Define

$$
\Gamma(f)=\iint_{K\times K}
\sqrt{f(x)}f(y)
\left(
\mathbf 1_{\{f(y)<f(x)\}}
+\tfrac12\mathbf 1_{\{f(y)=f(x)\}}
\right)\,dx\,dy.
$$

The functional reflects a strategy that serves regions of higher density first, with equal-density pairs receiving half weight.

**Question.** Does every such sampling law satisfy

$$
\lim_{n\to\infty}\frac{\mathbb E[L_n]}{n\sqrt n}
=\beta_{\mathrm{TSP}}\Gamma(f),
$$

where $\beta_{\mathrm{TSP}}$ is the Beardwood–Halton–Hammersley constant for Euclidean traveling salesman tours? For uniform sampling on the unit square, the proposed limit is $\beta_{\mathrm{TSP}}/2$.

Blanchard, Jacquillat and Jaillet establish constant-factor bounds in Theorem 3 of [Probabilistic Bounds on the $k$-Traveling Salesman Problem and the Traveling Repairman Problem](https://doi.org/10.1287/moor.2021.0286). Their [Section 6](https://arxiv.org/pdf/2211.11063#page=29) asks whether using optimal local salesman tours gives the exact constant.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4385350470_p0) includes sampling laws with singular components. The normalized limit above accommodates purely singular laws as well. A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4385350470_p0/partial_progress/85.pdf) reports the proposed upper bound and a conditional reduction for the lower bound. It explicitly leaves the matching estimate unresolved.

## Source record

- [Open Problems in OR · W4385350470_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4385350470_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2021.0286) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4385350470_p0/partial_progress/85.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/repairman-latency-constant` or `./run.sh --modal problems/repairman-latency-constant`. The image attempts to build the draft.
