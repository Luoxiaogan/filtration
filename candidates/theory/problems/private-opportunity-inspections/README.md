# Opportunity hunting with private inspections

> Research question under review. The scope or open status needs clarification before formalization.

Two players compete to discover a hidden opportunity that arrives at time $T\sim\operatorname{Exp}(\lambda)$, with $\lambda>0$. Either player can inspect repeatedly at cost $c$, where $0<c<v_1$. Discovery ends the game publicly. The discoverer receives $v_1$ and the other player receives $v_2\geq 0$. Both discount at rate $r>0$. Simultaneous inspections assign the two roles randomly, with only the leader paying the inspection cost.

Suppose each player observes her own inspections and their outcomes, while unsuccessful inspections remain hidden from her opponent.

**Question.** Characterize the Markov perfect equilibria of this game when the follower prize satisfies

$$
v_2>\widetilde v_2
=v_1-\frac{c}{1-e^{-\lambda\tau^*}},
$$

where $\tau^*$ is the optimal recurrent inspection interval for a single player. Determine when equilibria exist and describe their strategies, expected discounted payoffs and inspection frequencies.

In [Opportunity Hunters: A Model of Competitive Sequential Inspections](https://doi.org/10.1145/3580507.3597760), Ran Eilat, Zvika Neeman and Eilon Solan characterize the unique symmetric equilibrium with observable inspections. In the regime above, players randomize continuously over inspection times. A public failure gives both players a common starting point for their next decision. A private failure gives only the inspector certain knowledge that the opportunity has yet to arrive.

The authors raise the private-information question in [§6.2.1, Observable vs. Unobservable Actions](https://eilatr.github.io/OpportunityHunters/OppHunters.pdf#page=29). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533306_p0) makes the requested quantitative outcomes explicit. An [August 2026 progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533306_p0/partial_progress/3.pdf) proposes asymmetric equilibria for some parameters under a different simultaneous-inspection cost rule. It leaves the mixed-equilibrium characterization unresolved.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W4383533306_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533306_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597760) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533306_p0/partial_progress/3.pdf)
