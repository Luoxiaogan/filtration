# Threshold equilibrium under Coxian service times

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

Goldsztajn, Borst and van Leeuwaarden study adaptive load balancing in [Learning and Balancing Unknown Loads in Large-Scale Systems](https://doi.org/10.1287/moor.2021.0212). [Section 4.3](https://arxiv.org/pdf/2012.10142#page=21) identifies a missing extension of Theorem 3 to their refined learning scheme.

## Question

Consider $n$ infinite-server pools receiving Poisson arrivals at constant rate $n\lambda$. Independent Coxian service times have mean $1/\mu$. Write $\rho=\lambda/\mu$, fix an integer $\Delta\ge1$, and assume $\rho\notin\Delta\mathbb N$. Set $j=\Delta\lfloor\rho/\Delta\rfloor$.

The dispatcher prioritizes pools below the threshold $\ell_n$, followed by those below $\ell_n+\Delta$, choosing uniformly within the preferred class. The [refined scheme](https://arxiv.org/pdf/2012.10142#page=11) adjusts the threshold in steps of $\Delta$ using pre-arrival occupancies.

Under the paper’s initial conditions and control-parameter scaling, does there exist a deterministic $\sigma>0$ such that, almost surely, for every finite $T>\sigma$ and all sufficiently large $n$,

$$
\ell_n(t)=j\qquad\text{for every }t\in[\sigma,T]?
$$

The required system size may depend on $T$. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4396625954_p0) formulates a stronger assertion requiring one system-size cutoff for all future times.

## Reported progress

A [June 2026 note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4396625954_p0/partial_progress/118.pdf) reports finite-horizon stabilization under an additional restriction on phase exit rates and rejects the stronger assertion.

An [August 2026 AI-generated solution report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4396625954_p0/solutions/118.pdf) claims the finite-horizon result without that restriction. Its argument tracks vacancies below $j$ and bounds their excursions to prevent downward threshold updates. It also claims infinitely many threshold changes almost surely in every fixed finite system. These claims have not been independently assessed here.

## Source record

- [Open Problems in OR · W4396625954_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4396625954_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2021.0212) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4396625954_p0/solutions/118.pdf) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4396625954_p0/partial_progress/118.pdf)
