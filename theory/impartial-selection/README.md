# Impartial selection with one nomination

Each of *n* people nominates exactly one other person. A randomized rule picks a single winner. The rule is **impartial** if changing only your own nomination cannot change your chance of winning.

Write Δ for the largest number of nominations received by anyone, and D for the number received by the winner. Can we get arbitrarily close to three quarters of Δ in expectation as the population grows?

More precisely, for every ε > 0, does there exist an N ≥ 2 such that for every n ≥ N there is an impartial rule satisfying

$$
\mathbb E[D] \ge (3/4 - \varepsilon)\,\Delta
$$

for every valid nomination profile on n people? The rule may depend on ε and n. It must work across **all** profiles of that size.

This is our asymptotic reading of the question in Section 5 of Cembrano, Fischer and Klimm, [Improved Bounds for Single-Nomination Impartial Selection](https://arxiv.org/pdf/2305.09998#page=14). See Section 2 for the model. A counterexample for a single small population would leave the asymptotic question open.

## Formal statement

[Statement.lean](Statement.lean) defines `FiltrationOR.ImpartialSelection.AsymptoticThreeQuarters` as a proposition. This AI-generated draft awaits compilation and independent mathematical review. In particular, check the order of the quantifiers and the definition of impartiality.

## Explore

From this directory, choose a [launch mode](../../README.md).

```sh
./run.sh --local
# or
./run.sh --modal --cpu 4 --memory 16GiB --timeout 2h
```

The image builds the statement with Lean and mathlib v4.36.0. In the shell, work from `/app` and keep your own proof in `/work/Proof.lean`. Start the file with

```lean
import Statement
open FiltrationOR.ImpartialSelection
#check AsymptoticThreeQuarters
```

Try proving the proposition or its negation. Run `lake env lean /work/Proof.lean` for diagnostics with file and line numbers. A successful build only checks the declarations present. The example above contains no proof.

## Review a proposed proof

Keep the statement in the image unchanged. In your own file, give the theorem the type `FiltrationOR.ImpartialSelection.AsymptoticThreeQuarters` or its negation. Inspect `#print axioms` on your theorem and review the Lean diagnostics. A proof depending on `sorryAx` or an extra assumption leaves the question open.

For a statement review, check three details against the paper.

- `Profile.noSelf` excludes self-nominations. Other people may nominate the same person.
- `Rule.total` and `Rule.nonneg` define a distribution. `Impartial` fixes only the probability of the voter whose nomination changes.
- The existential choice of the rule precedes the universal quantifier over profiles. The approximation guarantee is a goal, never a field required of a rule.
