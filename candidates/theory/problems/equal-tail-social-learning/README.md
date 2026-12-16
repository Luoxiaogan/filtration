# Efficient social learning with equal tail exponents

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

In [The Hazards and Benefits of Condescension in Social Learning](https://arxiv.org/pdf/2301.11237), Arieli, Babichenko, Müller, Pourbabaee and Tamuz study sequential decisions about a binary state $\theta\in\{\ell,h\}$. Agents observe previous actions and conditionally independent, identically distributed private signals. They interpret their own signals correctly but may misjudge the distribution of their predecessors’ signals.

Let $F_\ell,F_h$ denote the conditional distribution functions of private beliefs and $\widetilde F_\ell,\widetilde F_h$ their perceived counterparts. Assume continuity and symmetry under exchange of states. Write

$$
G=\frac{F_\ell+F_h}{2},\qquad
\widetilde G=\frac{\widetilde F_\ell+\widetilde F_h}{2}.
$$

Suppose $G(x)=\Theta(x^\alpha)$ and $\widetilde G(x)=\Theta(x^{\widetilde\alpha})$ as $x\downarrow0$, with positive exponents. Learning is efficient if the expected total number of mistakes is finite.

**Question.** When $\widetilde\alpha=\alpha$, which finer properties of the distributions determine whether
$$
\mathbb E\left[\sum_{n\ge1}\mathbf 1_{\{a_n\ne\theta\}}\right]<\infty?
$$

In [Section 3, following Theorem 1](https://arxiv.org/pdf/2301.11237#page=7), the authors conjecture that both outcomes are possible. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533356_p0) requests a necessary and sufficient characterization.

**Reported solution.** An [AI-generated report dated 24 August 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533356_p0/solutions/5.pdf) claims an exact renewal-series criterion for Bayes-coherent models. When $G(x)\sim cx^\alpha$ and $\widetilde G(x)\sim\widetilde c x^\alpha$, it reports efficiency for $c>\alpha\widetilde c$ and inefficiency for $c<\alpha\widetilde c$. At equality, it gives examples where logarithmic corrections determine the outcome. These claims have not been independently assessed here.

## Source record

- [Open Problems in OR · W4383533356_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4383533356_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3580507.3597752) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4383533356_p0/solutions/5.pdf)
