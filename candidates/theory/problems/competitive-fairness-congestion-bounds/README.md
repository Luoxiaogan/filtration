# Competitive fairness under lower congestion bounds

> Research question under review. The scope or open status needs clarification before formalization.

How should competitive fairness account for compulsory assignments to posts that everyone dislikes?

Anna Bogomolnaia and Hervé Moulin raise this question in [Section 7, question 1](https://arxiv.org/pdf/2301.12163#page=28) of the preprint *Fair Congested Assignment Problem*, published as [*Fair Congested Assignment*](https://doi.org/10.1287/moor.2024.0581). The [Open Problems in Operations Research entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4410154284_p0) develops the question for deterministic assignments with anonymous congestion.

## Setting

Partition $n$ agents among finitely many posts $a\in A$. Write $S_a$ for the agents assigned to $a$ and $s_a=|S_a|$ for its congestion. Each agent ranks pairs $(a,k)$ and strictly prefers fewer occupants at any fixed post. Feasible assignments satisfy integer bounds $\ell_a\le s_a\le u_a$.

Under [Definition 3](https://arxiv.org/pdf/2301.12163#page=15), an unconstrained assignment is competitive when every $i\in S_a$ satisfies

$$
(a,s_a)\succeq_i(x,\max\{s_x,1\})
\qquad\text{for every }x\in A.
$$

The comparison holds congestion fixed at occupied posts and treats an empty post as available to a sole occupant.

## Question

Define and justify an extension of competitiveness that accounts for compulsory occupancy. Which comparisons should agents be entitled to make, and how should fairness accommodate agents whose assignments conflict with their preferences because of the bounds?

## Partial progress

A [June 2026 technical note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4410154284_p0/partial_progress/6.pdf) proposes retaining the comparison among posts with positive capacity and minimizing the number of agents who fail it. With two posts, if everyone demands only $b$ at every feasible congestion profile, the note reports a minimum deficit of $\max\{\ell_a,n-u_b\}$.

This proposal illustrates how capacities elsewhere can force additional occupancy. The note also identifies Pareto-dominated minimizers. The choice of which fairness losses to count and how to distribute them remains a substantive part of the question.

## Source record

- [Open Problems in OR · W4410154284_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4410154284_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0581) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4410154284_p0/partial_progress/6.pdf)
