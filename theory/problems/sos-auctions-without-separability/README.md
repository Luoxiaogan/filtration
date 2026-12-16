# Welfare approximation without separability

> [Lean draft](Statement.lean) · AI-generated, uncompiled and awaiting mathematical review.

Can combinatorial auctions with interdependent valuations achieve a constant welfare approximation under submodularity over signals alone?

## Question

There are $n$ agents and $m$ items. Each agent $i$ privately observes a nonnegative real signal $s_{iT}$ for every bundle $T\subseteq[m]$. The publicly known value of bundle $T$ to agent $i$ is $v_{iT}(s_T)$, where $s_T=(s_{1T},\ldots,s_{nT})$.

Every valuation is nonnegative, weakly increasing in every coordinate and strictly increasing in the agent’s own coordinate. It is **submodular over signals (SOS)** if increasing one coordinate by a fixed amount yields a weakly smaller gain when the other coordinates are larger.

Each agent may receive at most one bundle. Allocated bundles must be disjoint, and items may remain unallocated.

Does there exist an absolute constant $c\geq1$ such that every such instance admits a randomized mechanism satisfying both conditions below?

- Every deterministic mechanism in its support is ex post incentive compatible and individually rational.
- At every signal profile $s$, expected welfare is at least $\mathrm{OPT}(s)/c$, where $\mathrm{OPT}(s)$ is the maximum feasible welfare.

No decomposition $v_{iT}(s_T)=g_{iT}(s_{-i,T})+h_{iT}(s_{iT})$ is assumed.

## Background

Eden, Feldman, Fiat, Goldner and Karlin pose this question in [Section 7](https://arxiv.org/pdf/1903.08384#page=23) of [Combinatorial Auctions with Interdependent Valuations: SOS to the Rescue](https://doi.org/10.1287/moor.2023.1371). Their Section 5 gives a factor of four under separability.

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W2922533999_p0) describes allocations as partitions. The formulation here follows Definition 2.11, which permits unallocated items. A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2922533999_p0/partial_progress/54.pdf) reports a lower bound approaching two under this convention. Whether any universal constant suffices remains unresolved in the sources reviewed.

## Source record

- [Open Problems in OR · W2922533999_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W2922533999_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2023.1371) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W2922533999_p0/partial_progress/54.pdf)

From [the Theory directory](../../), run `./run.sh --local problems/sos-auctions-without-separability` or `./run.sh --modal problems/sos-auctions-without-separability`. The image attempts to build the draft.
