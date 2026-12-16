# Constant-factor justified envy-freeness in two-sided matching

> Natural-language research question. A faithful formalization is pending.

Can a polynomial-time algorithm always find a Pareto-optimal lottery that bounds justified envy by a universal constant?

Tröbst and Vazirani pose this question in [Section 4](https://arxiv.org/pdf/2402.08851#page=23) of [*Cardinal-Utility Matching Markets: The Quest for Envy-Freeness, Pareto-Optimality, and Efficient Computability*](https://doi.org/10.1287/moor.2024.0770). We follow the [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414541699_p0) in interpreting the question as asking for some fixed $\alpha\ge1$ independent of market size.

Two sets $A,B$ each contain $n$ agents. Each pair $(i,j)$ has nonnegative rational utilities $u_{ij}$ for $i$ and $w_{ji}$ for $j$. A lottery over perfect matchings is represented by a doubly stochastic matrix $x$. Expected utilities are

$$
U_i(x)=\sum_j u_{ij}x_{ij},\qquad
W_j(x)=\sum_i w_{ji}x_{ij}.
$$

For justified envy, an agent evaluates only the portion of another agent’s lottery involving partners who weakly prefer the evaluating agent. Following the [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414541699_p0/partial_progress/31.pdf), require

$$
\sum_{j:w_{ji}\ge w_{ji'}}u_{ij}x_{i'j}\le\alpha U_i(x),
\qquad
\sum_{i:u_{ij}\ge u_{ij'}}w_{ji}x_{ij'}\le\alpha W_j(x)
$$

for every pair on each respective side.

Pareto optimality is exact. No feasible lottery may improve one agent’s expected utility without reducing another’s.

The progress report claims that rational allocations satisfying both requirements exist even for $\alpha=1$. Its polynomial-time algorithm guarantees a factor at most $n$. The remaining question is whether a constant factor can be achieved in time polynomial in the binary input length.

## Source record

- [Open Problems in OR · W4414541699_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414541699_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0770) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414541699_p0/partial_progress/31.pdf)
