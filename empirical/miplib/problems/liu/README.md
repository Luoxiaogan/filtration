# liu · Circuit layout

Can 33 rectangular circuit modules fit inside a square of side **1,074** without overlapping? Each module may rotate by 90°. The objective is to minimize the side length of the enclosing square.

The [MIPLIB 2017 instance](https://miplib.zib.de/instance_details_liu.html) has 1,156 variables, including 1,089 binary variables, and 2,178 constraints. The binary variables encode rotations and relative positions. The continuous variables describe the module coordinates and the square’s side length.

As of 16 December 2026, the problem remains open. MIPLIB v38 publishes a best primal value of **1,076**, attained by the [layout submitted by Barry Zhang, Tianyi Peng and Elle Najt](https://miplib.zib.de/downloads/solutions/liu/10/liu.sol.gz). A separate submission by Ed Rothberg also displays 1,076.000 in the solution history, with its exact objective column left blank.

Earlier, [LLM4MIP](https://llm4mip.github.io/instances/details/liu/source.md) found a layout of side **1,082** using a [sequence-pair representation](https://doi.org/10.1109/43.552084). The authors report a lower bound of **1,074**. The rectangles have total area 1,149,192, and their dimensions are all even. The authors use the geometry of compacted layouts to argue that an optimal side length can be chosen even, raising the area bound from 1,073 to 1,074. This lower bound has not been independently verified here.

## Research direction

Under the evenness argument, 1,074 is the only remaining candidate for an improved optimum. One approach is to identify the horizontal and vertical chains of modules that determine the dimensions of the 1,076 layout, then vary their rotations and relative orders together. Ruling out a restricted set of rearrangements would still leave global feasibility unresolved.

## Research files

[MIPLIB record](https://miplib.zib.de/instance_details_liu.html) · [LLM4MIP notes](https://llm4mip.github.io/instances/details/liu/source.md) · [Historical solution 10](https://miplib.zib.de/downloads/solutions/liu/10/liu.sol.gz)

From [the MIPLIB directory](../../), run `./run.sh --local problems/liu` or `./run.sh --modal problems/liu`. The original instance is available in the sandbox at `/app/model.mps.gz`. The historical vector is in `/app/reference.sol`.
