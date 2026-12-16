# genus-sym-g62-2 · Minimum graph genus

Can the undirected graph `g.62.2` from Stephen C. North’s AT&T collection be embedded on an orientable surface with 40 faces? For a fixed connected graph, Euler’s formula $2-2g=|V|-|E|+F$ makes minimizing the genus $g$ equivalent to maximizing the number of faces $F$. The model minimizes $-F$.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_genus-sym-g62-2.html) includes symmetry-breaking constraints. It has 12,912 variables, of which 12,910 are binary, one is general integer and one is continuous, and 78,472 constraints. MIPLIB cites [A Practical Method for the Minimum Genus of a Graph](https://doi.org/10.1007/978-3-319-38851-9_6) for the formulation.

As of 16 December 2026, MIPLIB lists the instance as open. Its v38 primal value is **$-38.0$**. The submission history displays **$-38$** for the [solution](https://miplib.zib.de/downloads/solutions/genus-sym-g62-2/5/genus-sym-g62-2.sol.gz) submitted by Peng Lin, Mengchuan Zou and Shaowei Cai on 23 January 2024.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/genus-sym-g62-2/source.md) from Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal of $-38$ at feasibility tolerance $10^{-6}$ and a dual lower bound of $-40$. Their argument uses 54,952 admissible facial walks of length at most 12 and a rational dual to bound the face count below 41. Parity then limits it to 40. The bound has not been independently verified here.

The reported search for a 40-face embedding leaves nine subtrees unresolved. Completing those branches could yield an improving embedding or, together with validation of the bound and search coverage, establish optimality of the 38-face solution.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_genus-sym-g62-2.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/genus-sym-g62-2/source.md) · [Historical solution 5](https://miplib.zib.de/downloads/solutions/genus-sym-g62-2/5/genus-sym-g62-2.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/genus-sym-g62-2` or `./run.sh --modal problems/genus-sym-g62-2`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
