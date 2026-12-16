# Smoothed complexity of exact equilibria in congestion games

> Research question under review. The scope or open status needs clarification before formalization.

Can an exact pure Nash equilibrium be computed in smoothed polynomial time for unrestricted congestion games?

In a congestion game, each player $i$ chooses a set of resources $\sigma_i\in\Sigma_i$. If $\ell_r(\sigma)$ players use resource $r$, player $i$ pays

$$
C_i(\sigma)=\sum_{r\in\sigma_i}\kappa_r(\ell_r(\sigma)).
$$

A pure Nash equilibrium is a profile at which no player can strictly reduce their cost by changing strategy alone.

The adversary chooses the combinatorial instance and independent distributions supported on $[0,1]$ with densities bounded by $\phi$. The random parameters are individual latency values, polynomial coefficients, or step heights at prescribed breakpoints. The desired expected running time is polynomial in the input size and $\phi$.

Giannakopoulos, Grosz and Melissourgos raise the computational question in [Section 6, page 33](https://arxiv.org/pdf/2211.07547#page=33) of [On the Smoothed Complexity of Combinatorial Local Search](https://doi.org/10.1287/moor.2024.0610). Their positive results distinguish two settings.

- For explicitly listed strategies, Theorem 4.2 bounds arbitrary improving deviations when each deviation changes few resources.
- For implicitly represented network paths, Theorem 4.6 bounds shortest-path best responses under restrictions on the number and length of possible best responses.

The [database question](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414408152_p0) emphasizes convergence of better-response dynamics. The distinction matters because a player can improve without choosing a cheapest strategy.

A [May 2026 draft](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414408152_p0/partial_progress/28.pdf) reports exponentially long improving paths. A [June correction](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414408152_p0/partial_progress/pipeline_final_28.pdf) reports a polynomial-time pivot rule taking $2^k-1$ moves on succinct networks with growing polynomial degree. On those instances a shortest-path best response suffices in one move. The report therefore leaves the broader exact-equilibrium question unresolved.

## Source record

- [Open Problems in OR · W4414408152_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4414408152_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0610) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414408152_p0/partial_progress/28.pdf) · [Progress note 2](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4414408152_p0/partial_progress/pipeline_final_28.pdf)
