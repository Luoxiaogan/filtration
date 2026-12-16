# Optimal online matching with reusable resources

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Can a randomized online algorithm achieve a competitive ratio of $1-1/e$ when each reusable resource has unit capacity?

## Model

A finite set $V$ of initially available resources has known nonnegative rewards $r_i$. An oblivious adversary fixes a sequence of requests arriving at integer times $j=1,\ldots,T$. Each request reveals its eligible resources upon arrival. The algorithm must immediately reject the request or assign it to one available eligible resource.

Assigning resource $i$ earns $r_i$ and prevents another assignment of that resource until time $j+d$, where the positive integer duration $d$ is known and common to all resources.

## Question

Does there exist a randomized online algorithm satisfying

$$
\mathbb E[\mathrm{ALG}(I)]\ge (1-1/e)\,\mathrm{OPT}(I)
$$

for every such instance $I$? Here $\mathrm{OPT}$ is the maximum reward of an integral offline schedule obeying the same availability constraints. The expectation is over the algorithm’s randomness.

The guarantee must hold uniformly over durations. Taking $d=T$ recovers ordinary online bipartite matching, which gives the upper bound $1-1/e$.

## Sources and status

Delong et al. pose this question in [Section 5](https://arxiv.org/pdf/2110.07084#page=27) of [Online Bipartite Matching with Reusable Resources](https://doi.org/10.1287/moor.2022.0242). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4387615605_p0) additionally asks for the optimal ratio if the answer is negative.

The [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4387615605_p0/partial_progress/93.pdf) reports restricted results. A [November 2026 preprint by Yilin Cheng](https://arxiv.org/abs/2611.40846) subsequently claims the full guarantee against a stronger fractional benchmark. As of 16 December 2026, this is a reported affirmative resolution awaiting independent assessment here.

## Source record

- [Open Problems in OR · W4387615605_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4387615605_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0242) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4387615605_p0/partial_progress/93.pdf)
