# dlr1 · European energy system planning

How low can the objective go when planning power generation and capacity expansion across Europe? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_dlr1.html), submitted by Felix Cebulla, is a mixed-integer minimization problem with 9,142,907 variables and 1,735,470 constraints. The original model has 124,217 integer variables and 9,018,690 continuous variables.

As of 16 December 2026, MIPLIB lists the problem as open. Its v38 primal value is **2,708,064.1369803**. The solution history shows a rounded objective of 2,708,064 for the [submission by Peng Lin and Shaowei Cai](https://miplib.zib.de/downloads/solutions/dlr1/3/dlr1.sol.gz) dated 29 September 2024.

In September 2026, [LLM4MIP](https://llm4mip.github.io/instances/details/dlr1/source.md), a project by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reported a primal value of **2,708,064.1318774545** and a global lower bound of **2,707,908.7433635984**. The reported relative gap is $0.0057380\%$. These are numerical results. The slightly lower primal value has not been established as a substantive improvement. The authors exclude changes confined to continuous variables and numerical polishing from that category.

One direction is to investigate whether the continuous part of the model separates into smaller subproblems once the integer decisions are fixed. If so, Benders decomposition could use those subproblems to derive cuts for the integer decisions. A stronger valid lower bound would help determine how much room remains for improvement.

**Source review pending.** LLM4MIP reports a lower numerical objective than the MIPLIB reference. The two require a common check.

This instance has over a million variables. Plan for high RAM usage before loading the model.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_dlr1.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/dlr1/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/dlr1/3/dlr1.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/dlr1` or `./run.sh --modal problems/dlr1`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
