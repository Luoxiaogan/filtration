# rmine11 · Open-pit mine scheduling

How low can the objective of this open-pit mining model go? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_rmine11.html) represents an $11 \times 11 \times 11$ cube of mine blocks over 11 periods. It has 12,292 binary variables, 97,389 constraints and 241,240 nonzero coefficients.

Each variable $x_{b,t}$ indicates whether block $b$ has been extracted by the end of period $t$. A feasible schedule must respect spatial precedence and two resource limits per period. The difference $x_{b,t}-x_{b,t-1}$ determines which blocks consume resources in period $t$.

As of 16 December 2026, MIPLIB lists this minimization problem as open. Its v38 primal value is **$-2508.404144$**. The solution history displays $-2508.404$ for the [public solution](https://miplib.zib.de/downloads/solutions/rmine11/1/rmine11.sol.gz) dated 12 October 2018.

In their [LLM4MIP research notes](https://llm4mip.github.io/instances/details/rmine11/source.md), Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a recomputed primal value of $-2508.404143999999991662$ for that same solution and a lower bound of $-2521.353274311517894$. They describe a maximum-flow/minimum-cut certificate for the latter. Their stronger numerical COPT lower bound of $-2509.7041$ lacks a portable proof trace. Neither bound has been independently verified here.

One promising direction is to extend the five triple-cover inequalities LLM4MIP found for period 4. Look for triples in other periods whose combined extraction prerequisites exceed cumulative capacity even though every pair fits. Such inequalities could strengthen the lower bound while retaining the maximum-closure approach.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_rmine11.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/rmine11/source.md) · [Historical solution 1](https://miplib.zib.de/downloads/solutions/rmine11/1/rmine11.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/rmine11` or `./run.sh --modal problems/rmine11`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
