# genus-g61-25 · Minimum graph genus

Can the undirected graph `g.61.25` from Stephen C. North’s AT&T collection be embedded without crossings on an orientable surface of genus 9, or does it require genus 10?

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_genus-g61-25.html) has 14,380 variables, including 14,378 binary variables, and 94,735 constraints. The [formulation of Beyer et al.](https://doi.org/10.1007/978-3-319-38851-9_6) minimizes the negative of the face count $F$. By Euler’s formula, increasing $F$ by two reduces the genus by one.

As of 16 December 2026, MIPLIB lists the instance as open. Its v38 primal value is **−40.0**. The solution history displays objectives of −26, −34 and −40, with the [latest solution](https://miplib.zib.de/downloads/solutions/genus-g61-25/3/genus-g61-25.sol.gz) submitted by Peng Lin, Mengchuan Zou and Shaowei Cai in January 2024.

[LLM4MIP](https://llm4mip.github.io/instances/details/genus-g61-25/source.md), by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye, reports a primal of **−40** and a dual bound of **−42**. Its [research notes](https://llm4mip.github.io/instances/details/genus-g61-25/EVIDENCE.md) describe a 40-face embedding and an exhaustive exclusion of embeddings with at least 44 faces, improving the genus lower bound of 8 associated with [Chimani and Wiedera’s 2019 work](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ESA.2019.30) to 9. The reported bounds have not been independently verified here.

The remaining target is **42 faces**. One direction is to extend the exclusion search to this target, branching on cyclic orders of incident edges at vertices. A compatible rotation system with 42 faces would give a genus-9 embedding. Excluding all such systems, together with the reported 44-face exclusion and face parity, would establish genus 10.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_genus-g61-25.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/genus-g61-25/source.md) · [Historical solution 3](https://miplib.zib.de/downloads/solutions/genus-g61-25/3/genus-g61-25.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/genus-g61-25` or `./run.sh --modal problems/genus-g61-25`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
