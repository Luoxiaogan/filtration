# neos-5266653-tugela · Vehicle routing

How small can the objective of this mixed-integer minimization problem be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_neos-5266653-tugela.html) has 23,310 variables, including 22,662 binary and 648 continuous variables, and 23,458 constraints.

MIPLIB tentatively identifies the problem as vehicle routing. The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/neos-5266653-tugela/source.md) describe 18 identical vehicle blocks with constraints governing path flow, customer assignment, capacity and precedence.

As of 16 December 2026, MIPLIB lists the instance as open. Its v38 primal objective is **65,144.08930912699**, displayed with an asterisk on the instance page. The submission history shows several objectives rounded to **65,144.09**, including [Caihua Chen’s submission](https://miplib.zib.de/downloads/solutions/neos-5266653-tugela/10/neos-5266653-tugela.sol.gz) of 6 December. The rounded entries do not establish which submissions attain the full published value.

In September, LLM4MIP researchers Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye reported a [solution](https://llm4mip.github.io/instances/details/neos-5266653-tugela/neos-5266653-tugela.sol.gz) of **65,257.573990387**. They jointly reoptimized three vehicle blocks and reported exact feasibility checks after reconstructing the continuous potentials. Their solution improved the September reference. MIPLIB now lists a lower objective.

LLM4MIP reports no new global dual bound. Its final full-model solver run returned a numerical lower bound of $33{,}589.17979976425$ without a proof of validity.

One direction is to reoptimize several occupied vehicle blocks together with an unused block. This would allow customers to move onto an additional route while keeping most binary decisions fixed. Can such a redistribution yield a feasible objective below $65{,}144.08930912699$?

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-5266653-tugela.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/neos-5266653-tugela/source.md) · [Historical solution 10](https://miplib.zib.de/downloads/solutions/neos-5266653-tugela/10/neos-5266653-tugela.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-5266653-tugela` or `./run.sh --modal problems/neos-5266653-tugela`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
