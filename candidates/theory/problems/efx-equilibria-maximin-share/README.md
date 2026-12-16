# Maximin shares at EFX equilibria for two agents

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

In [*Allocating Indivisible Goods to Strategic Agents: Pure Nash Equilibria and Fairness*](https://doi.org/10.1287/moor.2022.0058), Amanatidis et al. ask in [Section 5](https://arxiv.org/pdf/2109.08644#page=22) how much of each agent’s maximin share is guaranteed at equilibria of mechanisms that always admit pure Nash equilibria and whose equilibria are always EFX.

## Question

Two agents have nonnegative additive valuations over a finite set $M$ of indivisible goods. A deterministic mechanism without payments takes two reported valuation vectors and allocates every good. A pure Nash equilibrium is a report profile at which neither agent can improve her true utility by changing her report alone.

An allocation $A$ is EFX if, for each $i\ne j$ and every $g\in A_j$ with $v_i(g)>0$,

$$v_i(A_i)\ge v_i(A_j\setminus\{g\}).$$

Agent $i$’s maximin share is

$$\mu_i=\max_{S\subseteq M}\min\{v_i(S),v_i(M\setminus S)\}.$$

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4389193896_p0) asks for the largest universal $\alpha\in[0,1]$ such that every equilibrium of every mechanism satisfying the two requirements above guarantees $v_i(A_i)\ge\alpha\mu_i$ for both agents. In particular, must $\alpha=1$?

## Reported progress

The original paper establishes exact MMS for four goods and a strict improvement over $2/3$ for positive maximin shares in general. A [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389193896_p0/partial_progress/99.pdf) gives additional necessary conditions.

An [August 2026 AI-generated solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389193896_p0/solutions/99.pdf) claims the sharp constant is **$5/6$**. It derives a lower bound from the bundles attainable against a fixed opposing report and proposes a five-good mechanism attaining equality. This claim has not been independently assessed here.

## Source record

- [Open Problems in OR · W4389193896_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4389193896_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0058) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389193896_p0/solutions/99.pdf) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4389193896_p0/partial_progress/99.pdf)
