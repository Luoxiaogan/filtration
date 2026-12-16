# Removing the logarithmic loss in Bayesian online assortment

> Natural-language research question. A faithful formalization is pending.

A platform rents out $n$ products over $T$ periods. Product $i$ starts with $c_i$ units, and $c_{\min}=\min_i c_i$. Each period brings one customer whose type is drawn independently from a known, possibly time-dependent distribution.

After observing the type, the platform offers an assortment of available products. Feasible assortments are downward closed, and adding products cannot increase the probability of choosing an existing product. A rental earns a type-dependent fee and occupies one unit for an independently sampled positive integer duration whose distribution depends on the product and customer type.

The Bayesian expected linear program (Expected-LP) optimizes randomized offers for each period and type. It constrains expected occupancy of each product at every period. An online policy must respect inventory limits on every realization.

**Question.** Does there exist a polynomial-time online algorithm and a universal constant $K$ such that, for every instance with sufficiently large $c_{\min}$,

$$
\mathbb E[\mathrm{Revenue}]
\geq
\left(1-\frac{K}{\sqrt{c_{\min}}}\right)
\mathrm{Expected\text{-}LP}?
$$

The algorithm may use the paper's offline oracle for maximizing expected one-customer revenue under arbitrary nonnegative product weights.

Feng, Niazadeh and Saberi ask about the optimal competitive ratio in [Section 4, page 21](https://arxiv.org/pdf/2512.06997#page=21) of [Near-Optimal Bayesian Online Assortment of Reusable Resources](https://doi.org/10.1145/3490486.3538320). Their general guarantee loses $O(\sqrt{\log(c_{\min})/c_{\min}})$. The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285091035_p0) specifies the Expected-LP benchmark for the proposed improvement.

The supplied [partial-progress report](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285091035_p0/partial_progress/24.pdf) reports the desired rate for a restricted renewal model. It leaves the arbitrary-duration case unresolved.

## Source record

- [Open Problems in OR · W4285091035_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W4285091035_p0) · [Economics and Computation (EC)](https://doi.org/10.1145/3490486.3538320) · [Progress note 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W4285091035_p0/partial_progress/24.pdf)
