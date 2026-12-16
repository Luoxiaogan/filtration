# neos-1420790 · Mixed binary optimization

What is the minimum objective value of this [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-1420790.html)? The model has 4,926 variables, including 540 binary and 4,386 continuous variables, and 2,310 constraints. It originated as a NEOS Server submission and was imported from the MIPLIB 2010 submissions. MIPLIB gives no application description.

As of 16 December 2026, MIPLIB lists the problem as open, with a v38 primal objective of **3119.805057682128**. The [January 2025 submission](https://miplib.zib.de/downloads/solutions/neos-1420790/7/neos-1420790.sol.gz) by Alex Fender, Alice Boucher, Akif Coerduek, Piotr Sielski, Burcin Bozkaya and Preethi Maulik appears in the solution history with objective 3119.805, an “Exact” entry of 3119.806 and a constraint violation of $9.4\times10^{-6}$.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-1420790/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a strictly feasible primal of **3119.806001594**. They repaired the continuous variables while retaining the published integer pattern and report no primal improvement.

LLM4MIP reports a numerical lower bound of **3067.0672910699532** and a separate rational lower bound of **3066.7434033326062** that the authors report independently replaying. Neither bound has been independently checked here.

One direction is to exploit the 90 set-partitioning constraints. For each equation $\sum_{j\in S}x_j=1$, derive lower bounds conditional on each possible choice $x_j=1$. If every choice yields a stronger bound, the smallest of those bounds improves the global lower bound.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-1420790.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-1420790/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/neos-1420790/7/neos-1420790.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-1420790` or `./run.sh --modal problems/neos-1420790`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
