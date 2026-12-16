# Hamiltonian paths in policy improvement

> [Lean draft](Statement.lean) · AI-generated, uncompiled and awaiting mathematical review.

Can policy iteration visit every deterministic stationary policy of a discounted Markov decision process (MDP) with more than two actions?

For each $n\ge 1$ and $k\ge 3$, seek an MDP with $n$ states, $k$ actions available at every state, transition probabilities $T$, real rewards $R$, and discount factor $0\le\gamma<1$. Transitions may be stochastic.

A policy $\pi:S\to A$ has value function determined by

$$
V^\pi(s)=R(s,\pi(s))+\gamma\sum_{t\in S}T(s,\pi(s),t)V^\pi(t).
$$

An improvement step from $\pi$ to a distinct policy $\pi'$ requires, at every state $s$ where the policies differ,

$$
R(s,\pi'(s))+\gamma\sum_{t\in S}T(s,\pi'(s),t)V^\pi(t)>V^\pi(s).
$$

Does there exist an ordering of all $k^n$ policies in which every consecutive pair satisfies this condition? The initial policy is unrestricted. Several states may change simultaneously, and the new actions need not maximize gain.

## Background

Goenka et al. raise the question in [Section 6 of *Upper Bounds for All and Max-Gain Policy Iteration Algorithms on Deterministic MDPs*](https://arxiv.org/pdf/2211.15602#page=31). Their Proposition 2 establishes the two-state case for arbitrary $k$. They suggest constructing a three-state, three-action example visiting all 27 policies as a first step.

The statement follows the [Open Problems in OR entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4409316647_p0) in asking for existence for every parameter pair. The [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4409316647_p0/partial_progress/149.pdf) gives a geometric reformulation and restrictions on possible constructions. It reports no general resolution or 27-policy example.

## Source record

- [Open Problems in OR · W4409316647_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4409316647_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.0317) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4409316647_p0/partial_progress/149.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/hamiltonian-policy-improvement` or `./run.sh --modal problems/hamiltonian-policy-improvement`. The image attempts to build the draft.
