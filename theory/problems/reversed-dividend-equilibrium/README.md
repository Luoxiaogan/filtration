# Reversing the firms’ roles in a dividend game

> Natural-language research question. A faithful formalization is pending.

Two competing firms start with cash reserves $0\le x<y$. Until the first default, their reserves evolve as

$$
X_t=x+\mu_0t+\sigma B_t-L_t,\qquad
Y_t=y+\mu_0t+\sigma B_t-D_t,
$$

where $B$ is a common Brownian motion and $L,D$ are cumulative dividends. Dividend paths are nondecreasing and right-continuous, with jumps bounded by available cash. Default occurs when reserves reach zero or below.

Each firm maximizes expected dividends discounted at rate $r>0$, including payments at the first default. If its competitor defaults strictly earlier, the survivor receives the discounted value of the single-firm dividend problem with increased drift $\hat\mu>\mu_0>0$ and unchanged volatility $\sigma>0$.

**Question.** For every admissible parameter choice and every $0\le x<y$, does there exist a Nash equilibrium in which the poorer firm uses a strategy and the richer firm uses a control?

A strategy may react to the Brownian path and the opponent’s dividend history through the current time. A control ignores the opponent’s dividends. Both firms may randomize independently. The equilibrium must induce unique control paths on every finite horizon and withstand unilateral deviations to arbitrary admissible randomized strategies, following [Section 3](https://arxiv.org/pdf/2312.07703#page=7).

De Angelis, Gensbittel and Villeneuve establish the opposite assignment in [*Nash Equilibria for Dividend Distribution with Competition*](https://doi.org/10.1287/moor.2023.0374). [Remark 4.9](https://arxiv.org/pdf/2312.07703#page=23) asks about reversing those roles, emphasizing the universal existence question stated here.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414449781_p0) includes an [anonymous progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414449781_p0/partial_progress/30.pdf) reporting approximate equilibria for $0<x<y$. Its construction leaves exact existence unresolved.

## Source record

- [Open Problems in OR · W4414449781_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414449781_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0374) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414449781_p0/partial_progress/30.pdf)
