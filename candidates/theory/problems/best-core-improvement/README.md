# Respecting improvement for best core allotments

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can an agent’s best attainable outcome in a housing market become worse when other agents value that agent’s house more highly?

Bíró, Klijn, Klimentova and Viana posed this question in [Section 6 of *Shapley–Scarf Housing Markets: Respecting Improvement, Integer Programming, and Kidney Exchange*](https://arxiv.org/pdf/2102.00167#page=34). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3126339575_p0) concerns part (a), with unrestricted trading cycles. Part (b) concerns a separate roommates problem.

## Question

Let $N=\{1,\ldots,n\}$, where $n\ge 2$. Agent $i$ owns house $i$ and has complete, transitive preferences $R_i$, allowing ties. Write $P_i$ for strict preference.

An allocation is a permutation $x$ of $N$. It belongs to the core $C(R)$ if no nonempty coalition can redistribute its members’ original houses so that every member strictly prefers the resulting assignment to $x$.

Fix an agent $p$. An improvement leaves $R_p$ unchanged and allows other agents to rank house $p$ higher. The [original definition in Section 3](https://arxiv.org/pdf/2102.00167#page=13) specifies comparison requirements using houses initially ranked at least as highly as each agent’s own house.

Let $B_p(R)$ contain every house that $p$ ranks best among those attainable in $C(R)$. For every improvement $R'$ for $p$, must

$$
b' R_p b
\qquad
\text{for all } b\in B_p(R),\ b'\in B_p(R')?
$$

## Reported resolution

[Schlotter, Bíró and Fleiner](https://arxiv.org/pdf/2110.06875#page=10) report an affirmative answer in Theorem 2 and Corollary 1. Their improvement definition preserves all comparisons between houses other than $p$. The [supplied June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3126339575_p0/partial_progress/60.pdf) presents a weak-order argument under that restriction. The precise relationship to the original acceptability-based definition warrants review.

## Source record

- [Open Problems in OR · W3126339575_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3126339575_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0092) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3126339575_p0/partial_progress/60.pdf)
