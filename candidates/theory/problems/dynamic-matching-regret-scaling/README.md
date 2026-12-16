# How does optimal dynamic matching regret depend on network size?

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

In [On the Optimality of Greedy Policies in Dynamic Matching](https://doi.org/10.1145/3490486.3538323), Süleyman Kerimov, Itai Ashlagi and Itai Gurvich ask in [Section 6, Remark 6.2](https://kerimovsuleyman.github.io/greedyKAG.pdf#page=35) when increasing the number of agent types necessarily increases the best achievable regret.

## Question

Consider a compatibility graph $G$ on $n$ types with positive edge rewards. One agent arrives each period, independently according to a fixed type distribution $\lambda$. Agents can wait indefinitely. A nonanticipative policy may irrevocably match available compatible pairs.

Let $\operatorname{OPT}(t)$ be the maximum total reward obtainable by matching the agents who arrived through time $t$, with hindsight. Write $W_D(t)$ for the reward earned by policy $D$ through that time. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285396203_p0) expresses the optimal all-time regret as

$$
\mathcal R^*(G)=\inf_D\sup_{t\ge1}
\mathbb E[\operatorname{OPT}(t)-W_D(t)].
$$

Under what conditions must $\mathcal R^*(G)$ grow with $n$? The original paper gives a greedy policy with regret at most $r_{\max}n/\epsilon$, where $\epsilon$ is the general position gap.

## Reported progress

An [AI-generated solution report dated 27 August 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285396203_p0/solutions/27.pdf) claims that unit-reward stars admit zero regret for every $n\ge2$, while a connected family with $n=3k$, bounded rewards and arrival probabilities of order $1/n$ has optimal regret $\Theta(n)$.

These claims distinguish universal growth from worst-case growth. The constructed family has $\epsilon=3/(5n)$, so its claimed lower bound also scales as $\Theta(1/\epsilon)$. The report explicitly leaves the necessity of a separate multiplicative factor $n$ unresolved. Its solution claims have not been independently assessed here.

**Source scope.** Our snapshot contains the extracted question without a matched full paper PDF. Check the original definitions at the linked publication before using this formulation.

## Source record

- [Open Problems in OR · W4285396203_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285396203_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3490486.3538323) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285396203_p0/solutions/27.pdf)
