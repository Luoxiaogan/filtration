# datt256 · Eternity II

Can all 256 tiles of the Eternity II puzzle be placed on a $16 \times 16$ board so that all 480 interior edges match? Each tile must be used exactly once, with the correct border colors and the prescribed starter tile in place.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_datt256.html), contributed by Jon Dattorro, has 262,144 binary variables and 11,077 constraints. Each variable represents a choice of tile, position and rotation. The minimization model asks for feasibility. Every interior edge must match, so reducing the number of mismatches alone cannot yield a feasible solution.

As of 16 December 2026, MIPLIB lists the instance as open. Version 38 gives no primal value, and the solution history is empty. The [LLM4MIP research notes](https://llm4mip.github.io/instances/details/datt256/source.md) by Yicheng Huang, Wenzhi Gao, Dongdong Ge, Madeleine Udell and Yinyu Ye report neither a feasible point nor a numerical dual bound for the original model.

LLM4MIP mapped Joshua Blackwood’s public board to the model. Its ten mismatched edges violate 20 color constraints. The authors report that no completion exists if the bottom ten rows of that board remain fixed. With only the bottom eight rows fixed, feasibility remains open. They also report that any complete solution would have to change at least 32 placements across the full board. This distance bound concerns changes to Blackwood’s board, and leaves global feasibility unresolved.

A useful next step is to study the top eight rows with the bottom half fixed. The colors exposed along the dividing line constrain which remaining tiles can occupy the adjoining row. Enumerating those choices could split the repair problem into smaller cases.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_datt256.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/datt256/source.md)

From [the MIPLIB directory](../../), run `./run.sh --local problems/datt256` or `./run.sh --modal problems/datt256`. The original instance is available in the sandbox at `/app/model.mps.gz`.
