# Pure Nash equilibrium existence in edge-ranking flow games

> Natural-language research question. A faithful formalization is pending.

What is the computational complexity of deciding whether an edge-ranking flow allocation game admits a pure Nash equilibrium? In particular, does the problem belong to $\mathrm{NP}$, or is it $\Sigma_2^p$-complete?

## Model

The input is a directed graph $G=(V,E)$ with nonnegative integer vertex supplies $b_v$ and edge capacities $c_e$, encoded in binary. Every vertex is a player who chooses a strict ordering of its outgoing edges.

Given a ranking profile $\pi$ and an edge flow $f$, the supply available at vertex $v$ is

$$
F_v=b_v+\sum_{e\in E^-(v)}f_e.
$$

If $v$ ranks its edges $e_1,\ldots,e_k$, feasibility requires

$$
f_{e_i}=\min\left\{c_{e_i},\max\left\{0,F_v-\sum_{j<i}c_{e_j}\right\}\right\}.
$$

These equations can have multiple solutions. The clearing state $\hat f(\pi)$ is their coordinatewise greatest solution. Player $v$ receives utility $u_v(\pi)=\sum_{e\in E^+(v)}\hat f_e(\pi)$.

An equilibrium is a profile in which no player can increase its utility by changing its own ranking, with the clearing state recomputed after the change.

## Source and progress

Bertschinger, Hoefer and Schmand pose the question in [*Flow Allocation Games*](https://doi.org/10.1287/moor.2022.0355), [Section 5.1, Remark 21](https://arxiv.org/pdf/1908.01714#page=38). Theorem 20 establishes strong NP-hardness, and Remark 21 gives the $\Sigma_2^p$ upper bound.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4391111008_p0) includes a [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4391111008_p0/partial_progress/107.pdf) reporting $\Sigma_2^p$-completeness when some vertices have prescribed rankings. The note explicitly identifies a gap in extending its reduction to the original game, where every vertex chooses its ranking. I found no subsequent resolution of that classification.

## Source record

- [Open Problems in OR · W4391111008_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4391111008_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0355) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4391111008_p0/partial_progress/107.pdf)
