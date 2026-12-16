# Approximate Nash equilibria in stochastic games with Borel payoffs

> [Lean draft](Statement.lean) · AI-generated. Compiled with Lean 4.36.0. Awaiting mathematical review.

Does every multiplayer stochastic game with bounded Borel payoffs admit an $\varepsilon$-Nash equilibrium for every $\varepsilon>0$?

János Flesch and Eilon Solan pose this question in [*Stochastic Games with General Payoff Functions*](https://doi.org/10.1287/moor.2023.1385), in the introduction and again following [Theorem 4.9](https://arxiv.org/pdf/2208.12096#page=16). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4385873460_p0) records the same question.

## The game

There are finitely many players, each with a finite nonempty action set, and a nonempty finite or countably infinite state space $S$. At each stage, players choose actions simultaneously. Everyone observes the action profile $a$ and the next state, drawn from $p(\cdot\mid s,a)$.

Each player $i$ receives a bounded Borel payoff $f_i$ on infinite plays consistent with the transition probabilities. The Borel structure comes from the product of discrete spaces. A behavior strategy assigns a distribution over actions to each finite public history ending in the current state.

## The question

For every such game and every $\varepsilon>0$, does there exist one behavior strategy profile $\sigma$ such that, for every initial state $s$, player $i$, and alternative behavior strategy $\tau_i$,

$$
\mathbb E_{s,\sigma}[f_i]
\geq
\mathbb E_{s,(\tau_i,\sigma_{-i})}[f_i]-\varepsilon?
$$

The initial state remains visible in every history, so profiles chosen separately for each starting state can be combined. The question imposes no equilibrium requirement after arbitrary intervening histories.

Flesch and Solan establish existence in at least one subgame and obtain a correlated equilibrium with a mediator. The [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4385873460_p0/partial_progress/86.pdf) reports ordinary approximate equilibria for uniformly finite-prefix approximable payoffs. The general Borel case remains unresolved in the sources reviewed.

## Source record

- [Open Problems in OR · W4385873460_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4385873460_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.1385) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4385873460_p0/partial_progress/86.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/borel-stochastic-game-equilibria` or `./run.sh --modal problems/borel-stochastic-game-equilibria`. The image attempts to build the draft.
