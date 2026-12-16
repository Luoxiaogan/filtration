# Computing one competitive utility profile for divisible chores

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can a single exact competitive utility profile be computed in time polynomial in $n+m$ when both the number of agents $n$ and the number of chores $m$ vary?

## Mathematical formulation

There is one unit of each divisible chore. Agent $i$ has a strictly negative budget $b_i$ and additive utility

$$
u_i(x)=\sum_{j=1}^{m}v_{ij}x_j,\qquad v_{ij}<0.
$$

An allocation $z\in\mathbb R_{\geq 0}^{n\times m}$ must satisfy $\sum_i z_{ij}=1$ for every chore $j$. It is competitive if there are prices $p\in\mathbb R_{<0}^m$ such that every agent receives an optimal bundle,

$$
z_i\in\operatorname*{argmax}_{x\in\mathbb R_{\geq0}^m,\ p\cdot x\leq b_i}u_i(x).
$$

The requested output is any one vector $(u_i(z_i))_{i=1}^n$ arising from a competitive allocation. Budgets may differ across agents.

## Source and progress

Brânzei and Sandomirskiy pose this question in [Algorithms for Competitive Division of Chores](https://doi.org/10.1287/moor.2023.1361), [Section 3, page 19](https://arxiv.org/pdf/1907.01766#page=19). Their Theorem 17 gives strongly polynomial enumeration when either dimension is fixed. With both dimensions variable, the number of profiles can be exponential.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W2953466159_p0) includes a [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2953466159_p0/partial_progress/56.pdf) reporting exact recovery by linear programming given a suitable graph of agent–chore pairs.

Two November 2026 preprints, [Liu et al.](https://arxiv.org/abs/2611.06589) and [The Complexity of Computing a Competitive Equilibrium in Fisher Markets with Chores](https://arxiv.org/abs/2611.11556), report CLS-completeness for exact equilibrium computation. The latter explicitly covers strictly positive rational disutilities and earning requirements, corresponding to the sign convention above after negation. These claims give a conditional complexity barrier for rational inputs. They do not establish an unconditional impossibility result for the original question.

## Source record

- [Open Problems in OR · W2953466159_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W2953466159_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.1361) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2953466159_p0/partial_progress/56.pdf)
