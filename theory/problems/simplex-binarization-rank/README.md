# Optimal rank of simplex binarizations

> A solution has been reported for this question or a related formulation. We have not verified the claim. This entry is excluded from the open candidates.

In [Binary Extended Formulations and Sequential Convexification](https://doi.org/10.1287/moor.2021.0129), Manuel Aprile, Michele Conforti and Marco Di Summa ask whether unary binarization minimizes rank among binarizations isomorphic to a $d$-simplex. This is the first question in [Section 5](https://arxiv.org/pdf/2106.00354#page=17).

## Question

Let $d\ge 1$. A simplex binarization of an integer variable ranging from $0$ to $d$ has the form

$$
B=\operatorname{conv}\{(i,b_i):0\le i\le d\},
$$

where the $b_i\in\{0,1\}^d$ are distinct and the lifted points $(i,b_i)$ are affinely independent. The unary binarization $B_U(d)$ assigns to $i$ the vector with its first $i$ entries equal to one and all remaining entries zero.

For a set of gaps $A\subseteq\{0,\ldots,d-1\}$, the rank $\operatorname{rk}_B(A)$ is the minimum number of binary coordinates needed to distinguish every pair $b_i,b_j$ for which $i\le\alpha<j$ for some $\alpha\in A$. This follows from the paper's [set-covering characterization](https://arxiv.org/pdf/2106.00354#page=11).

Does every such $B$ satisfy

$$
\operatorname{rk}_B(A)\ge\operatorname{rk}_{B_U(d)}(A)=|A|?
$$

The [database entry](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3170420696_p0) asks this only for single gaps. The original paper defines rank for multiple gaps and leaves the intended scope of optimality implicit.

## Reported resolution

A [solution note dated 29 May 2026](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3170420696_p0/solutions/63.pdf) claims that for each fixed $A$ the minimum rank is $\lceil\log_2(|A|+1)\rceil$. This gives an affirmative answer for single gaps and a negative answer for three or more gaps. The note also claims that attaining rank one for every single gap characterizes unary encoding up to coordinate permutations and complementations. These claims have not been independently verified here.

## Source record

- [Open Problems in OR · W3170420696_p0](https://ai-in-math-or.github.io/open-problems-in-or/problem.html?id=W3170420696_p0) · [Mathematics of Operations Research](https://doi.org/10.1287/moor.2021.0129) · [Solution report 1](https://ai-in-math-or.github.io/open-problems-in-or/data/llm_math_export/solution_progress/W3170420696_p0/solutions/63.pdf)
