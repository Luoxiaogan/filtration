# Golden parachutes with an impatient agent

> Research question under review. The scope or open status needs clarification before formalization.

In [Is There a Golden Parachute in Sannikov’s Principal–Agent Problem?](https://doi.org/10.1287/moor.2022.0305), Dylan Possamaï and Nizar Touzi study continuous-time contracting with hidden effort and endogenous retirement. The agent controls the drift of a Brownian output process. The principal chooses compensation and when to retire the agent.

Consider the second-best problem under the paper’s standing hypotheses and Assumption 3.3. Let $r$ and $\rho$ denote the agent’s and principal’s discount rates, respectively, and suppose $\delta=r/\rho>1$.

Write $V(y)$ for the principal’s value at promised continuation utility $y$, and $\bar F(y)$ for the retirement reward after optimizing the timing of payments without further effort. [Theorem 3.4](https://arxiv.org/pdf/2007.05529#page=8) establishes that the stopping region has the form

$$
\{y\geq 0:V(y)=\bar F(y)\}
=\{0\}\cup[y_{\mathrm{gp}},\infty),
$$

where $y_{\mathrm{gp}}\in[0,\infty]$, with the upper interval empty when $y_{\mathrm{gp}}=\infty$.

**Question.** Under what conditions is $y_{\mathrm{gp}}$ finite when $\delta>1$? In particular, can $0<y_{\mathrm{gp}}<\infty$ occur?

The distinction matters. A zero threshold means immediate retirement at every state. An infinite threshold means continued employment at every positive state. Only a strictly positive finite threshold permits retirement upon reaching an upper boundary from below.

[Remark 3.5(iii) and Section 3.2](https://arxiv.org/pdf/2007.05529#page=9) distinguish these cases. The [database question](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4226226337_p0) associates finiteness with a golden parachute, overlooking the zero-threshold exception.

A [May 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4226226337_p0/partial_progress/73.pdf) claims that only zero and infinity are possible under its classical regularity assumptions. The database editors subsequently classified the report as partial progress. Its proposed dichotomy remains to be assessed against the full source problem.

## Source record

- [Open Problems in OR · W4226226337_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4226226337_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0305) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4226226337_p0/partial_progress/73.pdf)
