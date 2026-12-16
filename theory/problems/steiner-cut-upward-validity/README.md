# Upward validity of irreducible Steiner cut facets

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Let $G=(V,E)$ be a connected undirected graph with a terminal set $T\subseteq V$, where $|T|\ge 2$. A cut $\delta(S)$ is a Steiner cut if both $S$ and $V\setminus S$ contain terminals. The Steiner cut dominant is

$$
\mathrm{CUT}^+(G,T)=
\operatorname{conv}\{\chi^{\delta(S)}:\delta(S)\text{ is a Steiner cut}\}
+\mathbb R_{\ge 0}^E.
$$

The global cut dominant is $\mathrm{CUT}^+(G,V)$.

Consider a facet-defining inequality $c^\top x\ge\gamma$ for $\mathrm{CUT}^+(G,T)$ with strictly positive edge weights and $\gamma>0$. The corresponding facet-inducing Steiner graph is **irreducible** if $G$ has no cut vertex and no nonterminal has degree two.

**Question.** Must every such inequality on an irreducible Steiner graph remain valid for $\mathrm{CUT}^+(G,V)$? Equivalently, must every nonempty proper vertex subset define a cut of weight at least $\gamma$?

Michele Conforti and Volker Kaibel ask this question in [Section 9, “Upwards validity”](https://arxiv.org/pdf/2209.14802#page=22) of [Steiner Cut Dominants](https://doi.org/10.1287/moor.2022.0280). Their Theorem 6 implies an affirmative answer for at most five terminals. The question also appears in the [Open Problems in Operations Research database](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4393233856_p0).

**Reported counterexample.** A [May 2026 solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4393233856_p0/solutions/115.pdf) claims a negative answer. Its graph has ten vertices, fifteen edges and nine terminals. The sole nonterminal has degree three. The report gives an inequality with right-hand side $6$, identifies fifteen linearly independent tight Steiner cuts and argues that the graph is irreducible. It reports that the cut isolating the nonterminal has weight $4$, violating the inequality when all vertices become terminals. This claim has not been independently verified here.

## Source record

- [Open Problems in OR · W4393233856_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4393233856_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0280) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4393233856_p0/solutions/115.pdf)
