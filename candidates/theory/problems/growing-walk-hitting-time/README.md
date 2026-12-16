# Is hitting-time growth necessary for bounded expected misses?

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Kijima, Shimizu and Shiraga ask this question in [How Many Vertices Does a Random Walk Miss in a Network with a Moderately Increasing Number of Vertices?](https://doi.org/10.1287/moor.2023.0060), [Section 7](https://pubsonline.informs.org/doi/pdf/10.1287/moor.2023.0060#page=21). It also appears in [Section 1.2 of the preprint](https://arxiv.org/pdf/2008.10837#page=5) and the [Open Problems in Operations Research database](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3080982993_p0).

## Question

Start a random walk at the sole vertex $v_1$. At stage $i$, the walk takes $d(i)$ steps on a connected simple undirected graph with vertices $v_1,\ldots,v_i$, using a fixed transition matrix $P^{(i)}$. Then add one vertex with at least one edge to the existing graph, retaining the walk's position.

Let $U(n)$ count vertices unvisited through the final step of stage $n$, including the initial position among visited vertices. Let

$$
t_{\mathrm{hit}}(i)=\max_{u,v}\mathbb E_u^{(i)}[\tau_v]
$$

be the worst expected time to hit a target when the stage-$i$ transition matrix is held fixed indefinitely.

For every such growing walk, does

$$
\sup_n\mathbb E[U(n)]<\infty
\quad\Longrightarrow\quad
d(i)=\Omega(t_{\mathrm{hit}}(i))
$$

hold?

## Reported counterexample

A [solution note dated June 24, 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3080982993_p0/solutions/58.pdf) claims a negative answer using growing complete graphs with lazy reversible transitions. It reports $d(i)=8i$, $t_{\mathrm{hit}}(i)\ge 2i^3$ for $i\ge3$, and uniformly bounded expected misses.

The construction makes $v_1$ exceptionally difficult to reach from other vertices. Since the walk starts there, this difficulty never contributes to the missed-vertex count. The note does not address restrictions to simple random walks, symmetric transitions or uniform stationary distributions. Its claim has not been independently verified here.

## Source record

- [Open Problems in OR · W3080982993_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3080982993_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0060) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3080982993_p0/solutions/58.pdf)
