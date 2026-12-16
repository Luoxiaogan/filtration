# Low-dimensional adaptation of DDPM in total variation and Wasserstein distance

> Research question under review. The scope or open status needs clarification before formalization.

How does the sampling complexity of a denoising diffusion probabilistic model (DDPM) depend on the unknown intrinsic dimension of the data when error is measured in total variation or Wasserstein distance?

Huang, Wei and Chen raise this question in [Section 6, page 16](https://arxiv.org/pdf/2410.18784#page=16) of [Denoising Diffusion Probabilistic Models Are Optimally Adaptive to Unknown Low Dimensionality](https://doi.org/10.1287/moor.2024.0769). The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7135205807_p0) specializes the Wasserstein question to $W_2$.

Let $p_{\mathrm{data}}$ have bounded support $S\subseteq\mathbb R^d$ satisfying

$$
\log N(S,\|\cdot\|_2,\varepsilon_0)
\le Ck\log(1/\varepsilon_0),
\qquad \varepsilon_0=k^{-C_0}.
$$

Write $q_\delta$ for the Ornstein–Uhlenbeck forward marginal at time $\delta>0$ and $p_{\mathrm{out}}$ for the output of the Gaussian-initialized DDPM. The original paper obtains nearly linear dependence on $k$ for KL divergence under its support, discretization and score-error assumptions.

**Progress as of 16 December 2026.** [Liang, Huang and Chen](https://arxiv.org/abs/2501.12982) report total variation complexity $\widetilde O(k/\varepsilon)$ with exact scores. The [June 2026 progress note](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7135205807_p0/partial_progress/48.pdf) derives a conditional Wasserstein guarantee and an affine-subspace reduction. [Hiro’s December preprint](https://arxiv.org/abs/2612.08948) reports a direct $W_2(q_\delta,p_{\mathrm{out}})$ bound under an additional Lipschitz condition on the learned posterior mean.

A remaining research question is whether comparable Wasserstein guarantees can avoid exponential dependence on the support radius and inverse stopping time under the original assumptions. Comparing directly with $p_{\mathrm{data}}$ also requires controlling the ambient-dimensional cost of forward noising.

## Source record

- [Open Problems in OR · W7135205807_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W7135205807_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2024.0769) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W7135205807_p0/partial_progress/48.pdf)
