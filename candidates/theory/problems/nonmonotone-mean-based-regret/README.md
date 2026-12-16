# Last-iterate convergence without monotonicity

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can two players learn a mixed Nash equilibrium almost surely while both guaranteeing optimal worst-case regret using only empirical action frequencies?

## Question

Consider an infinitely repeated competitive $2\times2$ game with actions $\{0,1\}$ and payoff matrices $G,H$. One player strictly prefers matching the opponent’s action and the other strictly prefers mismatching it. The game has a unique Nash equilibrium $(p^*,q^*)$, which is completely mixed.

At round $t$, the players independently sample actions $I_t,J_t$ from their respective mixed strategies $P_t,Q_t$. After arbitrary fixed initial declarations, their probabilities of playing action $1$ satisfy

$$
P_t=f_t\left(\frac{\sum_{s<t}J_s}{t-1}\right),
\qquad
Q_t=g_t\left(\frac{\sum_{s<t}I_s}{t-1}\right).
$$

The response functions may vary with time and need not be monotone. Each player must guarantee $O(\sqrt T)$ external regret against every opposing action sequence, evaluated using the expected payoffs of the declared mixtures.

Does every such pair satisfy

$$
\Pr\bigl((P_t,Q_t)\text{ converges}\bigr)<1?
$$

## Source and status

Muthukumar, Phade and Sahai pose this question in [*On the Impossibility of Convergence of Mixed Strategies with Optimal No-Regret Learning*](https://doi.org/10.1287/moor.2022.0016), [§3.5, Conjecture 3.12 of the preprint](https://arxiv.org/pdf/2012.02125#page=25). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4404109711_p0) strengthens the conclusion to probability zero. The supplied [conditional reduction](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4404109711_p0/partial_progress/137.pdf) explains the distinction.

On 14 December 2026, Cheng, Sun and Feng [reported a counterexample](https://arxiv.org/abs/2612.22793). Their Theorem 1 claims almost-sure convergence with optimal regret using deterministic responses indexed by time and opposing action count. Matching pennies alone would refute both formulations. This reported resolution has not been independently verified here.

## Source record

- [Open Problems in OR · W4404109711_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4404109711_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0016) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4404109711_p0/partial_progress/137.pdf)
