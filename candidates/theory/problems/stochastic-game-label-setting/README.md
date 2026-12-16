# Label-setting criteria for stochastic shortest path games

> Research question under review. The scope or open status needs clarification before formalization.

When can a shortest path algorithm permanently assign values to states in a stochastic game between two opposing players?

Gaspard and Vladimirsky pose this question in [Section 6, page 33](https://arxiv.org/pdf/2310.14121#page=33) of [*Monotone Causality in Opportunistically Stochastic Shortest Path Problems*](https://doi.org/10.1287/moor.2023.0362). Their single-player results give conditions under which optimal decisions lead to successors of strictly smaller value. The challenge is to identify comparable conditions when both players influence the transition probabilities.

## Question

The [Open Problems in Operations Research entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411674410_p0) proposes a finite state space $X$ with absorbing target $t$, nonnegative stage costs $C(x,a,b)$ and transition probabilities $p(x,a,b,y)$. Min seeks to minimize the expected accumulated cost until absorption, while Max seeks to maximize it.

For the pure-action formulation in the entry, the value equation is $U(t)=0$ and, for $x\ne t$,

$$
U(x)=\min_{a\in A(x)}\max_{b\in B(x)}
\left(C(x,a,b)+\sum_{y\in X}p(x,a,b,y)U(y)\right).
$$

Find sufficient conditions checkable from the game data before computing $U$ that guarantee a Dijkstra-like or Dial-like algorithm can finalize each state’s value once. Specify the assumptions ensuring that the game has a well-defined value and justify the proposed ordering rule.

The displayed equation allows Max to respond to Min’s action. General simultaneous games may require mixed strategies.

## Progress

A [June 2026 assessment](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411674410_p0/partial_progress/16.pdf) reports a restricted certificate result. Its hypotheses already reveal an acyclic ordering after action pruning. Finding useful criteria that discover causality without requiring such an ordering in advance remains the broader research direction.

## Source record

- [Open Problems in OR · W4411674410_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4411674410_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0362) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4411674410_p0/partial_progress/16.pdf)
