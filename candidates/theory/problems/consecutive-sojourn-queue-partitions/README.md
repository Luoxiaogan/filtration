# Consecutive service rates in optimal queue partitions

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Cao, He, Wang and Feng ask in [Section 5 of *Optimal Partition for a Multi-Type Queueing System*](https://arxiv.org/pdf/2111.14104#page=34) whether minimizing mean sojourn time admits an optimal assignment that groups consecutive service rates.

## Question

Consider $n$ customer types with independent Poisson arrival rates $\lambda_i>0$. Their service requirements $S_i$ have means $m_i=1/\mu_i$ and finite second moments $\nu_i$. Assume $\sum_i\lambda_i m_i<1$ and

$$
\mu_1>\cdots>\mu_n,\qquad
\frac{\nu_1}{m_1}\le\cdots\le\frac{\nu_n}{m_n}.
$$

Divide unit service capacity among $k$ parallel first-come-first-served queues. Choose capacities $\alpha_j\ge0$ summing to one and static routing probabilities $x_{ij}$ summing to one for each type. A customer routed to queue $j$ requires service time $S_i/\alpha_j$. Unused queues may have zero capacity and receive no arrivals.

Write $(A_j,B_j,C_j)=\sum_i\lambda_i x_{ij}(m_i,\nu_i,1)$. Require $A_j<\alpha_j$ for every positive-capacity queue. The mean sojourn time is

$$
\frac{1}{\sum_i\lambda_i}
\sum_{j:\alpha_j>0}
\left(
\frac{C_jB_j}{2\alpha_j(\alpha_j-A_j)}
+\frac{A_j}{\alpha_j}
\right).
$$

Does joint minimization over capacities and routing always admit a deterministic assignment in which, after relabeling queues, each active queue receives one consecutive block of types?

## Reported progress

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4226364838_p0) supplies an [AI-generated solution report dated 21 August 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4226364838_p0/solutions/74.pdf). It claims the stronger conclusion that every optimum has this structure. The argument uses pooling, ordered routing preferences and a perturbation intended to eliminate splitting at block boundaries. The claim has not been independently assessed here.

## Source record

- [Open Problems in OR · W4226364838_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4226364838_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0035) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4226364838_p0/solutions/74.pdf)
