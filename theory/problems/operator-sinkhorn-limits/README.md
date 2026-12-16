# Limits of operator Sinkhorn iteration

> Research question under review. The scope or open status needs clarification before formalization.

Can the ordinary operator Sinkhorn algorithm reveal a certificate of nonscalability through its limiting behavior?

Let $A=(A_1,\ldots,A_k)$ be complex $n\times n$ matrices representing the completely positive map $\Phi(X)=\sum_i A_iXA_i^*$. Write
$$
P(A)=\sum_i A_iA_i^*,\qquad Q(A)=\sum_i A_i^*A_i.
$$
Assume both marginals are positive definite. Starting from $A^{(0)}=A$, alternate the following normalizations, beginning on the right:
$$
R(A)_i=A_iQ(A)^{-1/2}/\sqrt n,\qquad
L(A)_i=P(A)^{-1/2}A_i/\sqrt n.
$$

Suppose no invertible left and right scalings can bring both marginals arbitrarily close to $I_n/n$. Characterize the accumulation points of the resulting sequence and determine how to compute them. Can the iteration identify a subspace $W\subseteq\mathbb C^n$ satisfying
$$
\dim\left(\sum_i A_iW\right)<\dim W?
$$

## Source and scope

Hayashi, Hirai and Sakabe ask the certificate question in the [introduction, page 3](https://arxiv.org/pdf/2204.07425#page=3) of [Finding Hall Blockers by Matrix Scaling](https://doi.org/10.1287/moor.2022.0198). They suggest studying the limits as a possible approach, citing [Garg and Oliveira, Section 6](https://arxiv.org/pdf/1808.09669#page=28). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4387738269_p0) makes limit characterization and computation the central question. The formulation above specifies the full-support case.

## Progress

[Hirai and Sakabe](https://arxiv.org/pdf/2404.09746#page=31) describe a conjectural two-cycle for alternating normalization. The [June 2026 corrected note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4387738269_p0/partial_progress/95.pdf) reports this behavior for block-diagonal tuples with exactly scalable blocks. It identifies a gap in an attempted general proof. The reviewed sources leave the general limiting behavior unresolved.

## Source record

- [Open Problems in OR · W4387738269_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4387738269_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0198) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4387738269_p0/partial_progress/95.pdf)
