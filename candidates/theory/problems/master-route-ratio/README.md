# The exact master route ratio for the a priori TSP

> Research question under review. The scope or open status needs clarification before formalization.

How much can restricting a tour to a master route solution increase its expected cost?

Let $V$ be a finite set of customers with symmetric, nonnegative distances $c$ satisfying the triangle inequality and $c(v,v)=0$. Distinct customers may have zero distance. Each customer activates independently with probability $p(v)\in(0,1]$, and a depot $d$ satisfies $p(d)=1$.

An a priori tour fixes a cyclic ordering of $V$ before the active set $A$ is revealed. Its realized cost is the length of the cycle obtained by skipping inactive customers. Let $\mathrm{OPT}$ be the minimum expected cost over all such orderings.

For each nonempty $S\subseteq V$, let $L(S)$ be the shortest tour length on $S$ and $c(v,S)=\min_{s\in S}c(v,s)$. The master route cost bound is

$$
\mathrm{MR}(S)=
\mathbb E\left[
\mathbf 1_{\{|A|\ge 2\}}
\left(L(S)+2\sum_{v\in A}c(v,S)\right)
\right].
$$

**Conjecture.** Over all instances with a depot, is

$$
\sup_{(V,c,p,d)}
\frac{\min_{\varnothing\ne S\subseteq V}\mathrm{MR}(S)}
{\mathrm{OPT}}
=\frac{1}{1-e^{-1/2}},
$$

with $0/0=1$?

Blauth, Neuwohner, Puhlmann and Vygen pose this conjecture in [Improved Guarantees for the A Priori TSP, §1.2](https://arxiv.org/pdf/2309.10663#page=5). Their Theorem 6 establishes the proposed value as a lower bound and gives an upper bound strictly below $2.6$.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4404566852_p0) supplies a [draft claiming equality](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4404566852_p0/partial_progress/138.pdf). Its August 2026 editorial note classifies the argument as partial progress. The claimed matching upper bound therefore warrants further review.

## Source record

- [Open Problems in OR · W4404566852_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4404566852_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0322) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4404566852_p0/partial_progress/138.pdf)
