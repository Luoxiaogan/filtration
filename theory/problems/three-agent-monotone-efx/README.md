# Complete EFX allocations for three agents

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can three agents always divide a finite set of indivisible goods so that removing any single good from another agent’s bundle eliminates envy?

## Question

Let $M$ be a finite set of goods. Each agent $i\in\{1,2,3\}$ has a valuation $v_i:2^M\to\mathbb R_{\ge 0}$ satisfying $v_i(\varnothing)=0$ and $v_i(S)\le v_i(T)$ whenever $S\subseteq T$. No additivity assumption is imposed.

Does every such instance admit a partition $(X_1,X_2,X_3)$ of $M$ satisfying

$$
v_i(X_i)\ge v_i(X_j\setminus\{g\})
\qquad
\text{for every }i,j\in\{1,2,3\}
\text{ and every }g\in X_j?
$$

This condition is called envy-freeness up to any good (EFX). It includes goods whose removal leaves the observing agent’s valuation unchanged.

## Source and reported resolution

Akrami et al. posed this question in [*EFX: A Simpler Approach and an (Almost) Optimal Guarantee via Rainbow Cycle Number*](https://doi.org/10.1145/3580507.3597799). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383558054_p0) identifies Section 5, page 25, and separates this question from the four-agent additive case.

An [April 2026 paper](https://arxiv.org/abs/2604.18216) reports a negative answer with eight goods and an existence guarantee with seven. [Mackenzie and Suzuki](https://arxiv.org/abs/2605.06451) subsequently reported counterexamples even for weighted coverage valuations.

The database’s [August 2026 model-generated report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383558054_p0/solutions/14.pdf) also proposes an eight-good counterexample. It reports that all $6{,}561$ complete allocations violate EFX and that the obstruction survives a perturbation making valuations strictly increasing. These claims have not been independently checked here.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W4383558054_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383558054_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597799) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383558054_p0/solutions/14.pdf)
