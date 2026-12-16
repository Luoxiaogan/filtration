# neos-5221106-oparau · Vehicle routing

How small can the routing objective be? [MIPLIB 2017](https://miplib.zib.de/instance_details_neos-5221106-oparau.html) describes this instance as an apparent vehicle routing problem. The minimization model has 25,445 variables, including 25,120 binary and 325 continuous variables, and 13,897 constraints.

As of 16 December 2026, MIPLIB lists the problem as **open**. Its v38 primal value is **50.47999999999979**. The solution history displays **50.48** for three submissions, from Barry Zhang, Tianyi Peng and Elle Najt on 9 November, Ed Rothberg on 10 November, and [Caihua Chen](https://miplib.zib.de/downloads/solutions/neos-5221106-oparau/7/neos-5221106-oparau.sol.gz) on 6 December.

Earlier, the LLM4MIP team of Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye submitted a solution of **52.07**. Their [research comparison](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) reports a lower bound of **42.54** alongside that primal value. The [published evidence](https://llm4mip.github.io/instances/details/neos-5221106-oparau/EVIDENCE.md) does not establish that lower bound independently. The comparison also records a separate numerical lower bound of approximately **24.72** from a strengthened formulation.

## Research direction

LLM4MIP explored route exchanges, customer reassignment and constraints excluding subtours of two to four customers. One direction is to search for larger customer subsets whose fractional connections to the rest of the network are insufficient to serve their demand. Adding valid inequalities for these subsets could strengthen the relaxation. A useful goal is to derive a reproducible lower bound that explains how close the published solutions are to optimality.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_neos-5221106-oparau.html) · [LLM4MIP notes](https://llm4mip.github.io/data/research-evidence/per_instance_comparison.csv) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/neos-5221106-oparau/7/neos-5221106-oparau.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/neos-5221106-oparau` or `./run.sh --modal problems/neos-5221106-oparau`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
