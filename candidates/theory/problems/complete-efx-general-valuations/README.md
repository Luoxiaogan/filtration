# Complete EFX allocations for general valuations

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Let $M$ be a finite set of indivisible goods and $N=\{1,\ldots,n\}$ a set of $n\ge 1$ agents. Each agent $i$ has a valuation $v_i:2^M\to\mathbb R_{\ge 0}$ satisfying $v_i(\varnothing)=0$ and $v_i(S)\le v_i(T)$ whenever $S\subseteq T$.

A complete allocation partitions $M$ into pairwise disjoint bundles $X_1,\ldots,X_n$, possibly empty. It is *envy-free up to any good* (EFX) if

$$
v_i(X_i)\ge v_i(X_j\setminus\{g\})
\qquad\text{for every }i,j\in N\text{ and }g\in X_j.
$$

**Question.** Does every such instance admit a complete EFX allocation?

Ryoga Mahara discusses this question in [Section 1](https://arxiv.org/pdf/2107.09901#page=2) of [Extension of Additive Valuations to General Valuations on the Existence of EFX](https://doi.org/10.1287/moor.2022.0044), highlighting the three-agent case. The paper establishes existence when there are at most two distinct valuations or at most $n+3$ goods. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3186360956_p0) asks about unrestricted normalized monotone valuations.

**Reported resolution.** The supplied [June 2026 verification note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3186360956_p0/solutions/67.pdf) presents a negative answer using a construction credited to Mackenzie and Suzuki. It describes three agents and eight goods, rules out complete EFX allocations using ordinal bundle rankings, and realizes those rankings through weighted coverage valuations.

The November 2026 revision of [EFX Need Not Exist](https://arxiv.org/abs/2604.18216) by Akrami et al. reports the counterexample and establishes eight goods as the minimum for three agents. These claims concern exact EFX with every good allocated. They have not been independently verified here.

## Source record

- [Open Problems in OR · W3186360956_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3186360956_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2022.0044) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3186360956_p0/solutions/67.pdf)
