# Does random arrival order improve online matching with independent demands?

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Ali Aouad and Will Ma ask in [Section 7, page 30](https://arxiv.org/pdf/2208.02229#page=30) of [A Nonparametric Framework for Online Stochastic Matching with Correlated Arrivals](https://doi.org/10.1145/3580507.3597773) whether random arrival order permits a competitive ratio strictly greater than $1/2$ when demands are independent across types.

## Model

There are $n$ resources with integer inventories $k_i\geq 0$ and $m$ query types. Matching a type-$j$ query to resource $i$ consumes one unit and earns reward $r_{ij}\geq 0$.

The total demands $D_1,\ldots,D_m$ are independent nonnegative integer-valued random variables with known, arbitrary distributions. Conditional on these counts, the queries arrive in uniformly random order. The online policy knows the instance but learns neither the realized counts nor the total sequence length in advance. Each arrival requires an irrevocable decision to reject it or assign it to an available resource.

## Question

Let $\mathrm{OFF}(I)$ be the expected maximum reward attainable with advance knowledge of all demands. Let $A(I)$ denote the expected reward of a randomized online policy, including randomness in demands, order and policy decisions.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383558673_p0) asks for the exact value

$$
\sup_A\ \inf_{\substack{I\in\mathrm{Indep}\cap\mathrm{Rand}\\
\mathrm{OFF}(I)>0}}
\frac{A(I)}{\mathrm{OFF}(I)}.
$$

The original paper establishes a $1/2$ guarantee even under adversarial ordering. Can random ordering improve this guarantee uniformly?

## Reported resolution

An [AI-generated report dated 24 August 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383558673_p0/solutions/16.pdf) claims the exact ratio is $1/2$. Its proposed upper bound uses one unit of inventory, a rare high-reward query and a random number of low-reward queries with probabilities proportional to the reciprocal of their count. The report claims that even adaptive randomized policies approach a worst-case ceiling of $1/2$. This claim has not been independently assessed here.

## Source record

- [Open Problems in OR · W4383558673_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383558673_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597773) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383558673_p0/solutions/16.pdf)
