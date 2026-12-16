# Online contention resolution for the exact matching polytope

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Does restricting fractional inputs to the exact matching polytope improve the achievable guarantees for online contention resolution?

## Setting

Let $G=(V,E)$ be a finite undirected graph. A fractional matching $x\in[0,1]^E$ satisfies $\sum_{e\ni v}x_e\leq 1$ at every vertex. The exact matching polytope $\mathrm{MP}(G)$ additionally requires

$$
\sum_{e\in E(S)}x_e\leq\frac{|S|-1}{2}
$$

for every odd-cardinality vertex set $S$, where $E(S)$ contains the edges internal to $S$.

Given $G$ and $x$, a random-order online contention resolution scheme encounters edges in a uniformly random permutation. Each edge independently becomes active with probability $x_e$. The scheme learns its activation upon arrival and must immediately decide whether to accept it. Only active edges may be accepted, and the accepted set $M$ must remain a matching.

A scheme is $c$-balanced if every edge satisfies $\Pr[e\in M]\geq cx_e$.

## Question and progress

Pollner, Roghani, Saberi and Wajc ask in [Section 5, page 20](https://arxiv.org/pdf/2205.08667#page=20) of [Improved Online Contention Resolution for Matchings and Applications to the Gig Economy](https://doi.org/10.1287/moor.2023.1388) whether the odd-set constraints permit better guarantees in either random or adversarial arrival order.

The [database extraction](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4385980778_p0) specializes this question to polynomial-time random-order schemes with $c>0.456$ and asks for the optimal factor.

[MacRury, Ma and Grammel](https://arxiv.org/pdf/2209.07520) report a $0.474$ guarantee for general graphs under degree constraints alone. This exceeds the extracted threshold and applies to every exact-polytope input. Whether the additional constraints themselves improve the optimal guarantee remains a distinct question.

## Source record

- [Open Problems in OR · W4385980778_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4385980778_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.1388)
