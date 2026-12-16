# Envy-free multilayered cake division with long knives

> Research question under review. The scope or open status needs clarification before formalization.

Can natural valuation functions prevent every envy-free division of a multilayered cake using $q-1$ long knives when $q$ is not a prime power?

Ayumi Igarashi and Frédéric Meunier ask this question in [Section 6](https://arxiv.org/pdf/2106.02262#page=25) of [*Envy-Free Division of Multilayered Cakes*](https://doi.org/10.1287/moor.2022.0350).

Consider $m$ copies of $[0,1]$, $n$ agents and $m\le q\le n$. Each long knife cuts every layer at the same position. The resulting intervals are assembled into $q$ bundles covering the cake without duplication of positive-length portions. Each bundle must be contiguous within each layer, and its portions from different layers must have disjoint interiors in the common time coordinate.

Each agent $i$ assigns a real value $v_i(L)$ to every layered piece $L$. A division $(A_1,\ldots,A_q)$ is envy-free if there is a surjection $\pi:[n]\to[q]$ satisfying

$$
v_i(A_{\pi(i)})\ge v_i(A_j)
\qquad\text{for every }i\in[n],\ j\in[q].
$$

The authors establish existence for prime-power $q$ under closed preferences. Their concluding question leaves the meaning of natural valuations unspecified.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4402128674_p0) adopts a restriction requiring each bundle to receive exactly one cut interval from each layer. A [June 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4402128674_p0/partial_progress/133.pdf) claims a counterexample under this restriction for every non-prime-power $q\ge2$, including $m=n=q=6$, using identical bounded monotone Lipschitz valuations.

The report explicitly leaves unresolved the broader interpretation allowing adjacent intervals to be combined within a layer and other layers to be omitted. Its construction also leaves the additive density model unsettled.

## Source record

- [Open Problems in OR · W4402128674_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4402128674_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0350) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4402128674_p0/partial_progress/133.pdf)
