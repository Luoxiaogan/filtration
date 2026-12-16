# Tight approximation times for load balancing with intermediate machine counts

> Natural-language research question. A faithful formalization is pending.

Given $n$ jobs with positive processing times $p_j$, assign each job to one of $m$ identical machines. For a fixed constant $q>1$, minimize

$$
\sum_{i=1}^{m} C_i^q,
\qquad C_i=\sum_{j\text{ assigned to }i}p_j.
$$

**Question.** For each fixed $\theta\in(1/2,1]$, determine the optimal running time of a polynomial-time approximation scheme (PTAS) when $m=\Theta((1/\varepsilon)^\theta)$. The scheme must return a schedule whose power sum is at most $1+\varepsilon$ times optimal.

Chen, Tao and Verschae pose this question in the [introduction](https://arxiv.org/pdf/2107.06261#page=2) of [*Tight Running Times for Minimum $\ell_q$-Norm Load Balancing: Beyond Exponential Dependencies on $1/\varepsilon$*](https://doi.org/10.1287/moor.2023.0231). Their [Section H](https://arxiv.org/pdf/2107.06261#page=46) specifically asks for a subexponential lower bound or a fully polynomial-time approximation scheme (FPTAS).

Their general PTAS runs in $2^{\widetilde O(\sqrt{1/\varepsilon})}+n^{O(1)}$ time. Their nearly matching lower bound under the Exponential Time Hypothesis (ETH) concerns machine counts near the square-root scale. A polynomial dependence on $1/\varepsilon$ is available when $m=\Omega((1/\varepsilon)\log^2(1/\varepsilon))$.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4413848299_p0) supplies a [padding argument](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4413848299_p0/partial_progress/26.pdf) and a [June 2026 report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4413848299_p0/partial_progress/pipeline_final_26.pdf). They claim an ETH lower bound excluding running times of

$$
2^{O((1/\varepsilon)^{1-\theta-\delta})}+|I|^{O(1)}
$$

for fixed $1/2<\theta<1$ and $0<\delta<1-\theta$, where $|I|$ is the input encoding length. This reported result would exclude an FPTAS throughout the interior. It leaves a gap between exponents $1-\theta$ and $1/2$ and does not address $\theta=1$. Neither report claims a complete characterization.

## Source record

- [Open Problems in OR · W4413848299_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4413848299_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0231) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4413848299_p0/partial_progress/26.pdf) · [Progress note 2](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4413848299_p0/partial_progress/pipeline_final_26.pdf)
