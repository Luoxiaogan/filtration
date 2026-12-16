# Does individual strategyproofness characterize Nash budget aggregation?

> [Lean draft](Statement.lean) · AI-generated. Compiled with Lean 4.36.0. Awaiting mathematical review.

Suppose $n$ agents divide a unit budget among $m$ alternatives. Each agent reports an ideal allocation $p_i$ in the probability simplex $\Delta^m$. Under Leontief preferences, the utility of an allocation $q$ is

$$
u_{p_i}(q)=\min_{j:p_{i,j}>0}\frac{q_j}{p_{i,j}}.
$$

A mechanism $f:(\Delta^m)^n\to\Delta^m$ is **strategyproof** if no agent can increase her true utility by changing her report alone.

An allocation satisfies **core fair share** if no nonempty coalition $G$ can choose a distribution $y$ such that every member strictly benefits from

$$
\frac{|G|}{n}y+\left(1-\frac{|G|}{n}\right)z
$$

for every distribution $z$ of the remaining budget.

**Question.** Must every continuous, strategyproof mechanism satisfying core fair share at every profile $P$ select the unique maximizer of

$$
\prod_{i=1}^n u_{p_i}(q)
\qquad\text{over }q\in\Delta^m?
$$

Brandt, Greger, Segal-Halevi and Suksompong establish this characterization under group-strategyproofness in [*Optimal Budget Aggregation with Star-Shaped Preference Domains*, Section 6.2, Theorem 3](https://arxiv.org/pdf/2402.15904#page=16). Their [Section 8](https://arxiv.org/pdf/2402.15904#page=19) separately asks whether continuity is necessary. The [database question](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4417437095_p0) retains continuity and asks whether individual incentives suffice.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4417437095_p0/partial_progress/40.pdf) reports affirmative results for at most two agents and for two alternatives. It leaves the case $n,m\ge3$ unresolved. No general resolution was identified in the literature reviewed through 16 December 2026.

## Source record

- [Open Problems in OR · W4417437095_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4417437095_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0723) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4417437095_p0/partial_progress/40.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/leontief-nash-strategyproofness` or `./run.sh --modal problems/leontief-nash-strategyproofness`. The image attempts to build the draft.
