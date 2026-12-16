# Solvability of an asymmetric indefinite Riccati equation

> Research question under review. The scope or open status needs clarification before formalization.

In [*Indefinite Linear-Quadratic Partially Observed Mean-Field Game*](https://doi.org/10.1287/moor.2024.0748), Tian Chen, Tianyang Nie and Zhen Wu derive decentralized feedback strategies for a mean-field game with common noise. Their [Section 4.3, Theorem 4.12 and Remark 4.13(ii)](https://arxiv.org/pdf/2508.01568#page=13) identify a separate Riccati solvability assumption needed for this representation.

**Question.** What verifiable conditions on the model coefficients guarantee global existence and uniqueness for equation (35), including its uniform positivity requirement?

Write $\widehat X=X+\bar X$ for $X\in\{A,B,D,F\}$. For an $n\times n$ real matrix $P$, define

$$
\begin{aligned}
M(P)&=(1-\beta_1)R+F^\top P\widehat F,\\
U(P)&=P\widehat B+D^\top P\widehat F+(1-\beta_2)S,\\
V(P)&=PB+\widehat D^\top PF+(1-\alpha_2)S.
\end{aligned}
$$

Time arguments are suppressed. The unknown $\Sigma$ need not be symmetric. It must satisfy

$$
\begin{aligned}
0={}&\dot\Sigma+\Sigma\widehat A+A^\top\Sigma
+D^\top\Sigma\widehat D+(1-\alpha_1)Q\\
&-U(\Sigma)M(\Sigma)^{-1}V(\Sigma)^\top,\\
\Sigma_T={}&(1-\alpha_3)L_T.
\end{aligned}
$$

The source requires $M(\Sigma)+M(\Sigma)^\top$ to be uniformly positive definite. This is stronger than the uniform invertibility requested in the [database formulation](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4417166251_p0). The distinction matters because the effective control matrix depends on the unknown solution.

The authors describe a symmetric reduction when $\bar A=\delta I$, $\bar B=\bar D=\bar F=0$ and $\alpha_2=\beta_2$. The general asymmetric case lacks this reduction.

A [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4417166251_p0/partial_progress/38.pdf) reports sufficient conditions using bounds around a reference path or around zero. These criteria cover particular coefficient regimes. The broader research question concerns solvability beyond those regimes, especially when the nominal control weight is indefinite.

## Source record

- [Open Problems in OR · W4417166251_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4417166251_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0748) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4417166251_p0/partial_progress/38.pdf)
