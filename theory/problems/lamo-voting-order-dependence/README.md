# Does failure of LAMO force order dependence?

> Natural-language research question. A faithful formalization is pending.

Gershkov, Moldovanu and Shi pose this conjecture in [Section 5, immediately after Proposition 3](https://www.economics.utoronto.ca/xianwenshi/order.pdf#page=23) of [*Order Independence in Sequential, Issue-by-Issue Voting*](https://doi.org/10.1287/moor.2022.0342).

## Question

Fix a norm on $\mathbb R^d$, where $d\ge 2$, an issue basis $B=(x_1,\ldots,x_d)$ and an odd number $n\ge 3$ of voters. Voter $i$ has a private ideal point $t_i$ and prefers outcomes closer to $t_i$ in the given norm.

For each issue, voters simultaneously report real coordinates. The median report determines that coordinate irrevocably. Voters observe previous reports and outcomes before voting on subsequent issues. The paper considers ex-post perfect equilibria surviving iterative elimination of weakly dominated strategies.

Write $X_j=\operatorname{span}\{x_k:k\ne j\}$. The basis satisfies left-additive mutual orthogonality (LAMO) when

$$
\|y+\lambda x_j\|\ge\|y\|
\qquad
\text{for every }j,\ y\in X_j,\ \lambda\in\mathbb R.
$$

**Conjecture.** Whenever LAMO fails, there exist a single profile of ideal points and two permutations of the issues for which the selected equilibrium outcomes differ.

## Progress

Proposition 3 establishes that LAMO suffices for order independence. Proposition 4 relates opposite voting orders to distinct orthogonal bases in a two-dimensional setting.

The [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400583084_p0/partial_progress/124.pdf) reports a characterization of truthful final-stage voting and a reduction for certain coordinate planes. A general LAMO violation may involve several coordinates whose separate votes cannot automatically be combined into one issue. The note leaves that difficulty unresolved.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400583084_p0) records the general conjecture. No complete resolution was identified in the sources reviewed through 16 December 2026.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W4400583084_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4400583084_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0342) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4400583084_p0/partial_progress/124.pdf)
