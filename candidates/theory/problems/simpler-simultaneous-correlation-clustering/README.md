# A simpler proof of simultaneous approximation in correlation clustering

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can one give a simpler existence proof that a single clustering approximates every $\ell_p$ disagreement objective within a universal constant?

## Problem

Let $G=(V,E)$ be a finite unweighted complete graph whose edges are labeled positive or negative. A clustering $\mathcal C$ is a partition of $V$. A disagreement is a positive edge crossing between clusters or a negative edge within a cluster. Write $y_{\mathcal C}(u)$ for the number of disagreements incident to $u$, and let

$$
\mathrm{OPT}_p(G)=\min_{\mathcal P}\|y_{\mathcal P}\|_p,
$$

where the minimum ranges over all partitions of $V$.

Seek a simpler proof that there is an absolute constant $\alpha>0$ such that every $G$ admits a partition $\mathcal C$ satisfying

$$
\|y_{\mathcal C}\|_p\leq\alpha\,\mathrm{OPT}_p(G)
\qquad\text{for every }p\in[1,\infty].
$$

The comparison partition may depend on $p$. The chosen partition must work for every $p$, including the maximum disagreement objective at $p=\infty$.

## Source and progress

Davies, Moseley and Newman established existence in [Fast Combinatorial Algorithms for Simultaneously Approximating All $\ell_p$-Norms in Correlation Clustering](https://doi.org/10.1287/moor.2024.0567). Their [preprint, Section 5](https://arxiv.org/pdf/2308.01534#page=17), asks for a simpler argument, allowing a nonalgorithmic proof.

[Cao, Li and Ye](https://arxiv.org/abs/2410.09321) subsequently obtained a simultaneous factor of $63.3$ for all monotone symmetric norms and described their analysis as simpler.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414091988_p0) includes a [June 2026 report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414091988_p0/partial_progress/27.pdf) claiming a self-contained proof with factor $35+20\sqrt2$. It credits the later construction. Whether this presentation meets the original request for simplicity requires qualitative assessment.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W4414091988_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414091988_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0567) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414091988_p0/partial_progress/27.pdf)
