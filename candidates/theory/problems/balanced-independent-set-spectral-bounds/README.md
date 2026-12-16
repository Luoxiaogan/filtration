# Spectral bounds for balanced independent sets

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Let $G=(V_1\sqcup V_2,E)$ be an $r$-regular bipartite graph with $n$ vertices on each side. A balanced independent set consists of subsets $A\subseteq V_1$ and $B\subseteq V_2$ of equal cardinality with no edge between them. Write $\alpha_{\mathrm{bal}}(G)$ for the maximum total cardinality $|A|+|B|$.

For $r>0$ and $n\ge 2$, let $\sigma_2$ be the second largest singular value of the bipartite adjacency matrix. The standard spectral bound is

$$
\alpha_{\mathrm{bal}}(G)\le 4\widehat h(G)
=\frac{2n\sigma_2}{r+\sigma_2}.
$$

**Question.** Find a stronger closed-form spectral upper bound that exploits the equal cardinalities of the two subsets. The [database formulation](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4392748341_p0) asks for universal validity and strict improvement on some regular bipartite graphs.

Laurent, Polak and Vargas pose the question in [Section 7, page 34](https://arxiv.org/pdf/2302.08886#page=34) of [Semidefinite Approximations for Bicliques and Bi-Independent Pairs](https://doi.org/10.1287/moor.2023.0046). Their symmetric specializations of several semidefinite relaxations yield equivalent spectral bounds.

**Reported progress.** An [integer refinement](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4392748341_p0/partial_progress/114.pdf) uses integral neighborhood counts and reports a strict improvement even after parity rounding.

A [fourth-moment report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4392748341_p0/partial_progress/pipeline_final_114.pdf) claims a solution to the database formulation. It expresses the number $C$ of four-cycles in the bipartite complement through the adjacency spectrum and proposes the additional upper bound

$$
\alpha_{\mathrm{bal}}(G)\le 1+\sqrt{1+8\sqrt C}.
$$

Taking the minimum with the standard bound reportedly gives strict improvements on complements of projective-plane incidence graphs. This claim has not been independently verified here. Requiring a formula using only $n,r,\sigma_2$ would narrow the question.

## Source record

- [Open Problems in OR · W4392748341_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4392748341_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0046) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4392748341_p0/partial_progress/114.pdf) · [Progress note 2](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4392748341_p0/partial_progress/pipeline_final_114.pdf)
