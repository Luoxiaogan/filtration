# How large can the rainbow cycle number be?

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

For a positive integer $d$, consider a directed graph with $k$ nonempty vertex classes $V_1,\ldots,V_k$, each containing at most $d$ vertices. Every vertex must have an incoming edge from at least one vertex in each other class.

A **rainbow cycle** is a directed cycle visiting at most one vertex from each class. It may use fewer than $k$ classes, and directed cycles of length two count. Let $R(d)$ be the largest $k$ for which such a graph exists without a rainbow cycle.

**Question.** Is there an absolute constant $C$ such that $R(d)\le Cd$ for every positive integer $d$?

Chaudhury, Garg, Mehlhorn, Mehta and Misra introduced this parameter in [*Improving EFX Guarantees through Rainbow Cycle Number*](https://arxiv.org/abs/2103.01628), later published under an [expanded title](https://doi.org/10.1287/moor.2021.0252). They proposed linear growth in the [introduction](https://arxiv.org/pdf/2103.01628#page=5) and established $d\le R(d)\le d^4+d$ in [Section 5](https://arxiv.org/pdf/2103.01628#page=18). Better upper bounds yield approximate envy-free allocations with fewer unallocated goods.

## Reported resolution

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4388912937_p0) asks for the asymptotic order of $R(d)$. In July 2026, Varun Sivashankar's [preprint](https://arxiv.org/abs/2607.27455) claimed $R(d)<ed$, giving $R(d)=\Theta(d)$.

The [supplied solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4388912937_p0/solutions/98.pdf) credits Sivashankar with the counting argument. It associates each ordering of the classes and choice of terminal vertex with a distinct selection of one vertex per class.

This reported result addresses the asymptotic question. It does not establish the stronger equality $R(d)=d$. No independent verification is claimed here.

## Source record

- [Open Problems in OR · W4388912937_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4388912937_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2021.0252) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4388912937_p0/solutions/98.pdf)
