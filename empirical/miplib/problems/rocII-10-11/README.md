# rocII-10-11 · Opinion control

How small can the objective of this bounded-confidence opinion control model be? The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_rocII-10-11.html), submitted by Joerg Rambau, has 22,968 variables, including 22,616 binary and 352 continuous variables, and 52,692 constraints.

In the [underlying campaign problem](https://epub.uni-bayreuth.de/id/eprint/1779/1/PS.pdf), voters update their opinions by averaging opinions within a confidence threshold. A controller chooses an opinion at each round to persuade voters to reach a target interval. The advanced formulation also uses distances to the target interval to distinguish outcomes with the same number of persuaded voters.

As of 16 December 2026, MIPLIB lists the minimization problem as open, with a v38 primal value of $-11.80052120833255$. Its submission history displays $-11.800521$ for both Ed Rothberg on 10 November and [Caihua Chen](https://miplib.zib.de/downloads/solutions/rocII-10-11/7/rocII-10-11.sol.gz) on 6 December. The displayed precision does not distinguish their objectives.

The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/rocII-10-11/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report a primal value of $-11.794324502134275$ and a numerical lower bound of $-11.84939220836703$ on 27 September. The notes leave the problem open. The lower bound has not been independently verified here.

One direction is to derive tighter bounds on each voter's reachable opinions at successive rounds. These could rule out impossible confidence relationships and strengthen the relaxation while preserving the model's treatment of threshold cases.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_rocII-10-11.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/rocII-10-11/source.md) · [Historical solution 7](https://miplib.zib.de/downloads/solutions/rocII-10-11/7/rocII-10-11.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/rocII-10-11` or `./run.sh --modal problems/rocII-10-11`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
