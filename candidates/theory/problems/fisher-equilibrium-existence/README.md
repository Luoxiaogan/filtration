# Equilibrium existence in Fisher markets with two kinds of caps

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

In [Satiation in Fisher Markets and Approximation of Nash Social Welfare](https://doi.org/10.1287/moor.2019.0129), Jugal Garg, Martin Hoefer and Kurt Mehlhorn study markets where buyers have utility caps and sellers have earning caps.

Each divisible good has unit supply. Buyer $i$ has budget $m_i$, nonnegative values $u_{ij}$ and utility
$$
U_i(x_i)=\min\left\{c_i,\sum_j u_{ij}x_{ij}\right\}.
$$
At nonnegative prices, each buyer must maximize utility within budget, consume only goods of maximum utility per dollar, and receive uncapped utility at most $c_i$. A good with positive price $p_j$ must sell exactly $\min\{1,d_j/p_j\}$ units, where $d_j$ is its earning cap. A free good may have unsold supply.

## Question

[Section 5, page 32](https://arxiv.org/pdf/1707.04428#page=32) asks whether deciding existence of such an equilibrium is NP-hard or admits a simple polynomial-time characterization.

Existence is guaranteed when every subset of buyers has total budget at most the combined earning caps of the goods they value. The authors also ask whether exact equilibria can be found efficiently whenever they exist, including under this money-clearing condition.

## Reported progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W2965273013_p0) follows the [arXiv version](https://arxiv.org/pdf/1707.04428#page=6), which permits $m_i=0$. The [authors’ later manuscript](https://www.algo.rwth-aachen.de/team/hoefer/papers/Garg23Satiation.pdf) requires $m_i>0$ in Section 2.

A [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2965273013_p0/partial_progress/57.pdf) reports weak NP-hardness via Subset Sum. An [August 2026 AI-generated solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2965273013_p0/solutions/57.pdf) claims strong NP-completeness via Exact Cover by 3-Sets and polynomial-size rational equilibrium certificates.

Both constructions use zero-budget buyers to exclude certain zero prices. The reported results therefore leave the strictly positive-budget question and the promised exact-search questions unresolved. The claims have not been independently assessed here.

## Source record

- [Open Problems in OR · W2965273013_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W2965273013_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2019.0129) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2965273013_p0/solutions/57.pdf) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2965273013_p0/partial_progress/57.pdf)
