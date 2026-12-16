# Theory

We selected 12 questions in operations research. Each entry links to the paper and available progress reports. All 10 AI-assisted statements compile with Lean 4.36.0. Mathematical review is still pending. Check the hypotheses against the source before attempting a proof. The other two questions have natural-language statements only.

Source numbers follow [Open Problems in Operations Research](https://ai-in-math-or.github.io/open-problems-in-or/) by Eric Fithian, Rad Niazadeh and Pranav Nuti. MOR denotes *Mathematics of Operations Research* and EC denotes *Economics and Computation*. Filtration added the metric TSP conjecture.

| Source | Question | Statement |
| --- | --- | --- |
| MOR 5 / EC 11 | [Is the infinite horizon worst for IID multi-unit prophet inequalities?](problems/iid-prophet-worst-horizon/) | [Lean draft](problems/iid-prophet-worst-horizon/Statement.lean) |
| MOR 13 / EC 15 | [Impartial selection with one nomination](problems/impartial-selection/) | [Lean draft](problems/impartial-selection/Statement.lean) |
| MOR 40 | [Does individual strategyproofness characterize Nash budget aggregation?](problems/leontief-nash-strategyproofness/) | [Lean draft](problems/leontief-nash-strategyproofness/Statement.lean) |
| MOR 53 | [Decidability of membership under linear dynamics](problems/linear-dynamics-membership/) | [Lean draft](problems/linear-dynamics-membership/Statement.lean) |
| MOR 86 | [Approximate Nash equilibria in stochastic games with Borel payoffs](problems/borel-stochastic-game-equilibria/) | [Lean draft](problems/borel-stochastic-game-equilibria/Statement.lean) |
| MOR 90 | [Integer programming with bounded full-size subdeterminants](problems/bounded-subdeterminant-ilp/) | [Lean draft](problems/bounded-subdeterminant-ilp/Statement.lean) |
| MOR 100 | [Lattice width and maximal minors](problems/determinant-flatness/) | [Lean draft](problems/determinant-flatness/Statement.lean) |
| MOR 122 | [Convex coordinate projections of rotation matrices](problems/rotation-projection-convexity/) | [Lean draft](problems/rotation-projection-convexity/Statement.lean) |
| EC 4 | [The untruncated hyperbola law for stable matchings](problems/stable-matching-hyperbola/) | [Lean draft](problems/stable-matching-hyperbola/Statement.lean) |
| Filtration | [The 4/3 conjecture for metric TSP](problems/metric-tsp-four-thirds/) | [Lean draft](problems/metric-tsp-four-thirds/Statement.lean) |
| MOR 29 | [Deterministic exact matching in bipartite graphs](problems/deterministic-bipartite-exact-matching/) | Natural language |
| MOR 34 | [Fixed-parameter tractability of knapsack facet recognition](problems/knapsack-facet-fpt/) | Natural language |

Only entries with a Lean draft have a sandbox entry point. See [Theory candidates](../candidates/theory/) for questions outside this selection.

## Start a session

From `theory/`, choose one command. See the [setup instructions](../README.md) for dependencies and Modal costs.

```sh
./run.sh --local problems/impartial-selection --cpu 2 --memory 5GiB --timeout 2h --keep
./run.sh --modal problems/impartial-selection --timeout 24h
```

The build checks the selected statement and reuses the Mathlib cache across problems. The research shell opens in `/app`. Give the agent [the research instructions](INSTRUCTIONS.md) together with the question and available budget. The image includes Lean, Python, uv, ripgrep, wget and PDF text extraction tools. Save your proof under `/work`. Locally this maps to `theory/work/impartial-selection/`. On Modal it maps to the volume `filtration-impartial-selection`.

Local Lean containers default to 2 CPUs and 5 GiB of memory with no time limit. The optional local timeout starts after the build. `--keep` prints the container name and preserves its filesystem on exit. Use `docker start -ai NAME` to reopen the research shell. Without `--keep`, only the mounted work directory persists. These runtime limits do not constrain Docker builds.

## Check a proof or disproof

Write a file called `/work/Proof.lean`. Start with `import Statement`, then declare a top-level theorem named `solution`. Use exactly one of these signatures and supply the proof after `by`.

```lean
import Statement

theorem solution : Conjecture := by
  -- Your proof here.
```

For a disproof, use `theorem solution : ¬ Conjecture := by` instead. In the sandbox, run

```sh
./verify.sh /work/Proof.lean
```

For an independent check, exit the research shell and run this from the host's `theory/` directory.

```sh
./run.sh --local problems/impartial-selection --check work/impartial-selection/Proof.lean --timeout 10m
```

This command builds the `verification` target from the original statement. It starts a fresh container with no network, a read-only root filesystem and temporary scratch space. Only the single Lean source file enters through standard input. Changes to the research container and additional packages installed there are excluded.

Both checks use the statement precompiled into the image. The script compiles your file in a fresh temporary directory and checks the theorem in a second Lean process. It prints compiler diagnostics and exits with a nonzero status on failure. It requires the declared type above and allows only `propext`, `Classical.choice` and `Quot.sound` in the theorem's axiom dependencies. A proof that relies on `sorry` fails this check.

This is a research check for your own files. Lean code can execute commands in your session. Independent review of the statement and a clean verification environment are necessary before accepting an external submission.
