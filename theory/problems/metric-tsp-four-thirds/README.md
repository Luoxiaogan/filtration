# The 4/3 conjecture for metric TSP

> [Lean draft](Statement.lean) · AI-generated. Compiled with Lean 4.36.0. Awaiting mathematical review.

How large can the gap between a shortest Hamiltonian tour and the subtour elimination relaxation be?

## Question

Let $K_n=(V,E)$ be a complete undirected graph with $n\ge 3$. Assign each edge a nonnegative real cost $c_{ij}=c_{ji}$ satisfying the triangle inequality. Let $T(c)$ denote the minimum cost of a Hamiltonian cycle.

For $S\subseteq V$, write $\delta(S)$ for the edges with exactly one endpoint in $S$. Write $x(F)=\sum_{e\in F}x_e$. The Held–Karp relaxation has optimal value

$$
L(c)=\min_{x\in[0,1]^E}\sum_{e\in E}c_ex_e
$$

subject to

$$
\begin{aligned}
x(\delta(\{v\}))&=2 &&(v\in V),\\
x(\delta(S))&\ge 2 &&(\varnothing\ne S\subsetneq V).
\end{aligned}
$$

**Prove or disprove that every such instance satisfies**

$$
3T(c)\le 4L(c).
$$

Equivalently, for every feasible fractional point $x$, there must exist a Hamiltonian cycle costing at most $\frac43\sum_e c_ex_e$. This formulation also covers instances with zero optimal cost.

## Background and progress

[Cook, Hougardy and Petrich, §1](https://arxiv.org/pdf/2603.12995v5#page=1) describe the conjecture and the known constructions showing that the factor $4/3$ would be sharp. Their [§3, Table 4](https://arxiv.org/pdf/2603.12995v5#page=5) reports exact results through 16 vertices in general and 18 vertices for half-integral extreme points. Their [extreme-point database](https://doi.org/10.60507/FK2/JK95PC) accompanies the paper.

[Villa et al., §6, Theorem 5](https://arxiv.org/pdf/2507.07003v3#page=11) establish the bound for instances admitting an optimal fractional solution with at most $n+6$ positive edges.

The question here retains arbitrary size and support. The literature reviewed through 16 December 2026 does not establish the unrestricted inequality or provide a counterexample.

From [the Theory directory](../../), run `./run.sh --local problems/metric-tsp-four-thirds` or `./run.sh --modal problems/metric-tsp-four-thirds`. The image attempts to build the draft.
