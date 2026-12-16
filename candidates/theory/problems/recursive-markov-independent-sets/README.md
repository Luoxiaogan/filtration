# Independent sets in recursive Markov random graphs

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

## Question

Fix $p\in(0,1]$ and $r\in(0,1)$. Let $G^r_{n,p}$ be the recursive Markov random graph on ordered vertices $v_1,\ldots,v_n$. Write $\alpha(G)$ for the maximum size of an independent set.

Does there exist a deterministic function $f$ satisfying

$$
f(n)=\Omega(n/\log n),\qquad f(n)=o(n),
$$

such that $\alpha(G^r_{n,p})=\Theta(f(n))$ with probability tending to one as $n\to\infty$?

## Random graph model

For each $i\ge2$, independently generate a Markov chain of edge indicators $X^i_j$ for the edges $\{v_j,v_i\}$, in increasing order of $j<i$. Initialize $X^i_1$ with success probability $p$. Writing $q_j=\Pr(X^i_j=1)$, the transition rule is

$$
\Pr(X^i_j=1\mid X^i_{j-1}=x)=r^x q_{j-1},
\qquad x\in\{0,1\}.
$$

The resulting marginals satisfy $q_j=q_{j-1}(1-(1-r)q_{j-1})$.

## Source and reported resolution

Gupte and Zhu establish an $\Omega(n/\log n)$ lower bound in [Large Independent Sets in Recursive Markov Random Graphs](https://doi.org/10.1287/moor.2022.0215). [Section 2.2, Question 1](https://arxiv.org/pdf/2207.04514#page=7) asks whether a sublinear asymptotic order exists. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400583097_p0) requests an explicit such function.

A [solution report dated June 24, 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400583097_p0/solutions/125.pdf) claims a negative answer. It argues that the last half of the vertices induce only $O(n)$ edges with high probability. Applying Turán’s bound to this induced subgraph reportedly yields $\alpha(G^r_{n,p})=\Theta(n)$ with high probability, excluding every proposed sublinear order. This claim has not been independently verified here.

## Source record

- [Open Problems in OR · W4400583097_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400583097_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0215) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400583097_p0/solutions/125.pdf)
