# Theory

Start with [impartial selection](problems/impartial-selection/) for a question with a Lean draft, or browse the sections below. Each directory gives the question, the original source and links to available progress reports.

The [Open Problems in Operations Research](https://ai-in-math-or.github.io/open-problems-in-or/) collection by Eric Fithian, Rad Niazadeh and Pranav Nuti supplied 159 records on 16 December 2026. Two questions appeared in both *Mathematics of Operations Research* (MOR) and *Economics and Computation* (EC). We kept both citations for each pair, leaving 157 questions. Filtration adds the [metric TSP 4/3 conjecture](problems/metric-tsp-four-thirds/).

- **Lean drafts** include a sandbox entry point. The drafts are AI-generated and uncompiled. Check their assumptions against the paper before starting a proof.
- **Natural-language questions** give a research goal without a Lean statement.
- **Scope review** collects questions whose formulation or current status needs clarification.
- **Reported solutions** collects claims that may settle a question. We have not verified them and exclude these entries from the open candidates.

The descriptions are AI-assisted. A linked attempt may be incomplete or superseded. Entries without a matched full paper in our source snapshot carry a source note.

[Lean drafts (16)](#lean-drafts) · [Natural-language questions (21)](#natural-language-questions) · [Scope review (57)](#scope-review) · [Reported solutions (64)](#reported-solutions)

## Start a session

From `theory/`, choose one command. See the [setup instructions](../README.md) for dependencies and Modal costs.

```sh
./run.sh --local problems/impartial-selection
./run.sh --modal problems/impartial-selection --timeout 24h
```

The build checks the selected statement. The shell opens in `/app`, with `README.md`, `Statement.lean` and `verify.sh`. Save your proof under `/work`. Locally this maps to `theory/work/impartial-selection/`. On Modal it maps to the volume `filtration-impartial-selection`.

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

The script builds the statement, compiles your file in a fresh temporary directory and checks the theorem in a second Lean process. It prints compiler diagnostics and exits with a nonzero status on failure. It requires the declared type above and allows only `propext`, `Classical.choice` and `Quot.sound` in the theorem's axiom dependencies. A proof that relies on `sorry` fails this check.

This is a research check for your own files. Lean code can execute commands in your session. Independent review of the statement and a clean verification environment are necessary before accepting an external submission.

## Add a problem

Create `problems/<slug>/README.md` with the question, source and modeling choices. In `Statement.lean`, put supporting definitions in a problem-specific namespace, then define a top-level `def Conjecture : Prop`. Keep proof attempts out of the problem directory.

## Lean drafts

| Source | Question |
| --- | --- |
| MOR 1 | [Sequential convergence of Lloyd’s algorithms for smooth densities](problems/smooth-lloyd-convergence/) |
| MOR 5 / EC 11 | [Is the infinite horizon worst for IID multi-unit prophet inequalities?](problems/iid-prophet-worst-horizon/) |
| MOR 13 / EC 15 | [Impartial selection with one nomination](problems/impartial-selection/) |
| MOR 40 | [Does individual strategyproofness characterize Nash budget aggregation?](problems/leontief-nash-strategyproofness/) |
| MOR 53 | [Decidability of membership under linear dynamics](problems/linear-dynamics-membership/) |
| MOR 54 | [Welfare approximation without separability](problems/sos-auctions-without-separability/) |
| MOR 85 | [The asymptotic constant for traveling repairman latency](problems/repairman-latency-constant/) |
| MOR 86 | [Approximate Nash equilibria in stochastic games with Borel payoffs](problems/borel-stochastic-game-equilibria/) |
| MOR 90 | [Integer programming with bounded full-size subdeterminants](problems/bounded-subdeterminant-ilp/) |
| MOR 100 | [Lattice width and maximal minors](problems/determinant-flatness/) |
| MOR 116 | [Covariance of occupancy and residual work in multiserver queues](problems/service-work-covariance/) |
| MOR 122 | [Convex coordinate projections of rotation matrices](problems/rotation-projection-convexity/) |
| MOR 149 | [Hamiltonian paths in policy improvement](problems/hamiltonian-policy-improvement/) |
| EC 2 | [Ex-post anyprice guarantees for chore allocation](problems/chores-ex-post-anyprice/) |
| EC 4 | [The untruncated hyperbola law for stable matchings](problems/stable-matching-hyperbola/) |
| Local | [The 4/3 conjecture for metric TSP](problems/metric-tsp-four-thirds/) |

## Natural-language questions

| Source | Question |
| --- | --- |
| MOR 26 | [Tight approximation times for load balancing with intermediate machine counts](problems/intermediate-machine-load-balancing/) |
| MOR 29 | [Deterministic exact matching in bipartite graphs](problems/deterministic-bipartite-exact-matching/) |
| MOR 30 | [Reversing the firms’ roles in a dividend game](problems/reversed-dividend-equilibrium/) |
| MOR 31 | [Constant-factor justified envy-freeness in two-sided matching](problems/two-sided-justified-envy/) |
| MOR 34 | [Fixed-parameter tractability of knapsack facet recognition](problems/knapsack-facet-fpt/) |
| MOR 36 | [Minimum-cost popular maximum matchings](problems/min-cost-popular-maximum-matchings/) |
| MOR 41 | [Fully polynomial approximation for stochastic probing and stopping](problems/stochastic-probing-stopping-fptas/) |
| MOR 62 | [Optimal approximation of the AnyPrice share](problems/optimal-anyprice-share/) |
| MOR 65 | [Constraint stationarity with unbounded stochastic gradient errors](problems/vanishing-merit-unbounded-gradients/) |
| MOR 79 | [Accelerating generic proximal bundle methods](problems/accelerated-proximal-bundle/) |
| MOR 103 | [Minimum-sum hypergraph partitioning](problems/minimum-sum-hypergraph-partition/) |
| MOR 107 | [Pure Nash equilibrium existence in edge-ranking flow games](problems/edge-ranking-nash-existence/) |
| MOR 111 | [Risk sharing with multiple Lambda value-at-risk plus measures](problems/lambda-var-plus-risk-sharing/) |
| MOR 119 | [Linear-time Micali–Vazirani phases on pointer machines](problems/linear-time-mv-phases/) |
| MOR 124 | [Does failure of LAMO force order dependence?](problems/lamo-voting-order-dependence/) |
| MOR 128 | [Optimal domination by self-maximizing fair shares](problems/self-maximizing-fair-shares/) |
| MOR 144 | [Sharper regret bounds for continuous-time episodic MDPs](problems/episodic-ctmdp-regret/) |
| EC 1 | [Optimal distortion in ordinal metric matching](problems/ordinal-matching-distortion/) |
| EC 12 | [Optimal competitive ratio for Adwords with unknown budgets](problems/adwords-unknown-budgets/) |
| EC 21 | [Optimal additive loss for impartial selection](problems/impartial-selection-additive-loss/) |
| EC 24 | [Removing the logarithmic loss in Bayesian online assortment](problems/reusable-assortment-logarithmic-loss/) |

## Scope review

| Source | Question |
| --- | --- |
| MOR 2 | [A central limit theorem for stochastic mirror descent in risk budgeting](problems/risk-budgeting-mirror-descent-clt/) |
| MOR 3 | [The exact ratio for i.i.d. multiple-selection prophet inequalities](problems/iid-multiple-selection-prophet-ratio/) |
| MOR 4 | [Global convergence of Anderson mixing](problems/anderson-mixing-global-convergence/) |
| MOR 6 | [Competitive fairness under lower congestion bounds](problems/competitive-fairness-congestion-bounds/) |
| MOR 7 | [Krivine–Stengle certificates with universal quantifiers](problems/quantified-krivine-stengle/) |
| MOR 9 | [Exact Nash equilibria in finite-state ergodic mean field games](problems/ergodic-nash-mean-field-limit/) |
| MOR 14 | [Tight complexity for composite proximal methods under affine constraints](problems/composite-proximal-span-complexity/) |
| MOR 15 | [Convergence of algorithms for equilibrium transport](problems/equilibrium-transport-convergence/) |
| MOR 16 | [Label-setting criteria for stochastic shortest path games](problems/stochastic-game-label-setting/) |
| MOR 17 | [Convergence to equilibrium for randomized load balancing](problems/load-balancing-hydrodynamic-equilibrium/) |
| MOR 18 | [Well-posedness of coupled quadratic BSDEs](problems/coupled-quadratic-bsdes/) |
| MOR 22 | [Can subgradient methods escape true strict saddles?](problems/robust-sensing-saddle-escape/) |
| MOR 23 | [Strong duality for distorted optimal transport](problems/distorted-transport-duality/) |
| MOR 25 | [Uniform subdifferential convergence for maxima of smooth functions](problems/max-smooth-subdifferential-convergence/) |
| MOR 28 | [Smoothed complexity of exact equilibria in congestion games](problems/smoothed-exact-congestion-equilibria/) |
| MOR 32 | [Removing logarithmic losses in the multivariate martingale CLT](problems/martingale-wasserstein-log-loss/) |
| MOR 37 | [Dynamic density-based matroid decomposition](problems/dynamic-matroid-density-decomposition/) |
| MOR 38 | [Solvability of an asymmetric indefinite Riccati equation](problems/asymmetric-indefinite-riccati/) |
| MOR 39 | [Optimal equilibrium stopping under diverse discount rates](problems/diverse-discount-equilibrium-stopping/) |
| MOR 42 | [Exact Lipschitz modulus for regularized least squares](problems/regularized-least-squares-lipschitz-modulus/) |
| MOR 43 | [Scaling limits for dynamic risk measures with Wasserstein penalties](problems/wasserstein-risk-scaling/) |
| MOR 44 | [Dynamic regret of stochastic MPC under distributional uncertainty](problems/stochastic-mpc-distributional-regret/) |
| MOR 45 | [Approximating symmetric convex bodies by intersections of ellipsoids](problems/centered-ellipsoid-approximation/) |
| MOR 48 | [Low-dimensional adaptation of DDPM in total variation and Wasserstein distance](problems/ddpm-low-dimensional-adaptation/) |
| MOR 49 | [Gradient-consistent smoothing with moving constraints](problems/moving-constraint-value-smoothing/) |
| MOR 50 | [Equilibrium equivalence and cone-leveled games](problems/cone-leveled-game-equivalence/) |
| MOR 59 | [The sparse-sample limit for matroid secretary problems](problems/matroid-secretary-sparse-limit/) |
| MOR 68 | [Finite-sample bounds for multivariate shortfall risk estimation](problems/multivariate-shortfall-risk/) |
| MOR 69 | [Acceptance probability and the optimal robust secretary ratio](problems/robust-secretary-acceptance/) |
| MOR 70 | [Weak uniqueness for multidimensional controlled diffusions](problems/weak-uniqueness-controlled-diffusions/) |
| MOR 73 | [Golden parachutes with an impatient agent](problems/golden-parachute-impatient-agent/) |
| MOR 77 | [Minimax regret in distribution-free contextual dynamic pricing](problems/contextual-pricing-minimax-regret/) |
| MOR 80 | [Exact competitive ratios for sequential fractional procurement](problems/fractional-procurement-ratio/) |
| MOR 91 | [Lower bounds for near-stationarity in max-structured optimization](problems/max-structured-stationarity-lower-bounds/) |
| MOR 92 | [Robustness of optimal control for degenerate diffusion limits](problems/degenerate-diffusion-robustness/) |
| MOR 95 | [Limits of operator Sinkhorn iteration](problems/operator-sinkhorn-limits/) |
| MOR 101 | [Square-root gaps in degenerate restless bandits](problems/degenerate-restless-bandit-gap/) |
| MOR 102 | [Sharp noise thresholds for stochastic acceleration](problems/stochastic-acceleration-noise-thresholds/) |
| MOR 104 | [Certifying polynomial unboundedness beyond the moment-ray test](problems/polynomial-unboundedness-certificates/) |
| MOR 106 | [Mitigating privacy externalities in data markets](problems/privacy-externalities-data-markets/) |
| MOR 117 | [Consistency of minimum-roughness regression at the noise variance](problems/minimum-roughness-regression/) |
| MOR 120 | [Stronger learning guarantees for liquid welfare](problems/stronger-learning-liquid-welfare/) |
| MOR 123 | [Recovery guarantees for the complete LP in Boolean tensor factorization](problems/complete-lp-boolean-tensor-recovery/) |
| MOR 126 | [Exact convex formulations for robust Markov decision processes](problems/exact-convex-robust-mdps/) |
| MOR 127 | [Vanishing discount and average optimality in risk-averse Markov decision processes](problems/risk-averse-mdp-vanishing-discount/) |
| MOR 131 | [Enumerating minimal balanced collections](problems/minimal-balanced-collections/) |
| MOR 133 | [Envy-free multilayered cake division with long knives](problems/multilayered-cake-long-knives/) |
| MOR 135 | [Faster residual decay for cocoercive inertial dynamics](problems/cocoercive-inertial-residual-decay/) |
| MOR 138 | [The exact master route ratio for the a priori TSP](problems/master-route-ratio/) |
| MOR 143 | [Critical forcing and decay of a nonlinear comparison equation](problems/critical-forcing-ode-decay/) |
| MOR 145 | [Investment stopping with a hidden Markov drift](problems/wonham-investment-stopping/) |
| MOR 147 | [Dynamic item prices in repeated combinatorial auctions](problems/dynamic-item-pricing/) |
| MOR 148 | [Nonzero residuals in relative Bregman proximal gradient methods](problems/bregman-relative-nonzero-residuals/) |
| EC 3 | [Opportunity hunting with private inspections](problems/private-opportunity-inspections/) |
| EC 17 | [Optimal disclosure with quality-dependent completion rates](problems/nonstationary-effort-disclosure/) |
| EC 20 | [Robust revenue maximization with three or more bidders](problems/robust-auctions-three-bidders/) |
| EC 25 | [PPAD-hardness of optimal payment schemes](problems/payment-scheme-ppad-hardness/) |

## Reported solutions

| Source | Question |
| --- | --- |
| MOR 10 | [Scarf’s algorithm with arbitrary ordinal matrices](problems/scarf-arbitrary-ordinal-matrices/) |
| MOR 19 | [Degree bounds for Lasserre relaxation under a regular sequence hypothesis](problems/lasserre-regular-sequence-degree-bound/) |
| MOR 20 | [Tangential convergence of the nonlinear semidefinite central path](problems/nsdp-central-path-tangent/) |
| MOR 21 | [Is the I-property necessary for isolated calmness?](problems/nash-kkt-i-property/) |
| MOR 24 | [When does averaging improve gradient descent?](problems/gradient-descent-averaging-converse/) |
| MOR 27 | [A simpler proof of simultaneous approximation in correlation clustering](problems/simpler-simultaneous-correlation-clustering/) |
| MOR 33 | [Population-monotone apportionment with exact house size](problems/population-monotone-apportionment/) |
| MOR 46 | [Non-deterministic equilibria under rank-dependent utility](problems/random-rank-dependent-equilibria/) |
| MOR 47 | [The price of strategyproofness with three resources](problems/three-resource-strategyproofness/) |
| MOR 52 | [Can Markovian persuasion values first coincide at an interior discount factor?](problems/markovian-persuasion-first-contact/) |
| MOR 55 | [Vector contraction for arbitrary norms](problems/arbitrary-norm-vector-contraction/) |
| MOR 56 | [Computing one competitive utility profile for divisible chores](problems/competitive-divisible-chores/) |
| MOR 57 | [Equilibrium existence in Fisher markets with two kinds of caps](problems/fisher-equilibrium-existence/) |
| MOR 58 | [Is hitting-time growth necessary for bounded expected misses?](problems/growing-walk-hitting-time/) |
| MOR 60 | [Respecting improvement for best core allotments](problems/best-core-improvement/) |
| MOR 61 | [Maximizing expected average Nash welfare under interim envy-freeness](problems/interim-envy-free-nash-welfare/) |
| MOR 63 | [Optimal rank of simplex binarizations](problems/simplex-binarization-rank/) |
| MOR 64 | [Random-order contention resolution under negative correlation](problems/random-order-negative-correlation/) |
| MOR 67 | [Complete EFX allocations for general valuations](problems/complete-efx-general-valuations/) |
| MOR 71 | [Degenerate simplex pivots on 0/1-polytopes](problems/degenerate-simplex-pivots/) |
| MOR 72 | [Uniqueness for a variational inequality with obstacle and gradient constraints](problems/obstacle-gradient-uniqueness/) |
| MOR 74 | [Consecutive service rates in optimal queue partitions](problems/consecutive-sojourn-queue-partitions/) |
| MOR 75 | [Generic stochastic subgradient convergence beyond weak convexity](problems/generic-stochastic-subgradient-convergence/) |
| MOR 78 | [Integrality gap of the time-indexed LP for AND/OR scheduling](problems/and-or-scheduling-integrality-gap/) |
| MOR 84 | [Convergence of KKT exclusion for polynomial Nash equilibria](problems/polynomial-nash-kkt-convergence/) |
| MOR 87 | [Sharp growth in max-linear regression](problems/max-linear-sharp-growth/) |
| MOR 88 | [Online contention resolution for the exact matching polytope](problems/exact-matching-contention-resolution/) |
| MOR 93 | [Optimal online matching with reusable resources](problems/reusable-resource-online-matching/) |
| MOR 94 | [Cost-preserving spanning trees with laminar cut bounds](problems/laminar-spanning-tree-cost-preservation/) |
| MOR 97 | [Diameter of preference spaces under the top-difference semimetric](problems/top-difference-diameter/) |
| MOR 98 | [How large can the rainbow cycle number be?](problems/rainbow-cycle-number/) |
| MOR 99 | [Maximin shares at EFX equilibria for two agents](problems/efx-equilibria-maximin-share/) |
| MOR 108 | [Exchangeable joint mixes under subset uncertainty](problems/exchangeable-joint-mix-convex-costs/) |
| MOR 109 | [Exponential deviations for the stake-volume chain](problems/stake-volume-deviations/) |
| MOR 110 | [Least majorized elements for prescribed scalings and shifts](problems/fixed-parameter-majorization/) |
| MOR 112 | [Direct truncation schedules for risk-sensitive policy gradients](problems/risk-sensitive-truncation-summability/) |
| MOR 114 | [Spectral bounds for balanced independent sets](problems/balanced-independent-set-spectral-bounds/) |
| MOR 115 | [Upward validity of irreducible Steiner cut facets](problems/steiner-cut-upward-validity/) |
| MOR 118 | [Threshold equilibrium under Coxian service times](problems/coxian-refined-threshold-equilibrium/) |
| MOR 121 | [Uniqueness of stable serial knockout competitions](problems/stable-knockout-uniqueness/) |
| MOR 125 | [Independent sets in recursive Markov random graphs](problems/recursive-markov-independent-sets/) |
| MOR 130 | [Ordered simultaneous diagonalization in spectral critical cones](problems/ordered-spectral-decomposition/) |
| MOR 134 | [Removing the logarithmic factor for locally Lipschitz monotone inclusions](problems/locally-lipschitz-monotone-inclusions/) |
| MOR 136 | [Convergence of Gibbs equilibrium iteration](problems/gibbs-equilibrium-iteration/) |
| MOR 137 | [Last-iterate convergence without monotonicity](problems/nonmonotone-mean-based-regret/) |
| MOR 139 | [Polynomial-time secretary matching with edge arrivals](problems/edge-arrival-secretary-matching/) |
| MOR 141 | [Pandora’s problem with budget-additive inspection costs](problems/pandora-budget-additive-costs/) |
| MOR 142 | [Riemannian ADMM without smoothing](problems/unsmoothed-riemannian-admm/) |
| MOR 146 | [Semi-strict graphical derivatives of decomposable convex functions](problems/semi-strict-subgradient-derivative/) |
| EC 5 | [Efficient social learning with equal tail exponents](problems/equal-tail-social-learning/) |
| EC 6 | [When does bundling approximate buy-$k$ revenue?](problems/buy-k-bundling-threshold/) |
| EC 7 | [Improving simultaneous metric and utilitarian distortion](problems/simultaneous-voting-distortion/) |
| EC 8 | [Strong monotonicity of First Fit Decreasing](problems/ffd-strong-monotonicity/) |
| EC 9 | [Nonuniform public spirit and voting distortion](problems/nonuniform-public-spirit-distortion/) |
| EC 10 | [Does robust Stackelberg equilibrium admit a PTAS?](problems/robust-stackelberg-ptas/) |
| EC 13 | [Improving the regret bound for the offset algorithm](problems/offset-regret-bound/) |
| EC 14 | [Complete EFX allocations for three agents](problems/three-agent-monotone-efx/) |
| EC 16 | [Does random arrival order improve online matching with independent demands?](problems/independent-demand-random-order-matching/) |
| EC 18 | [Polynomial-size correlation DAGs for triangle-free games](problems/triangle-free-correlation-dags/) |
| EC 19 | [Optimal menu size for selling information in two states](problems/binary-information-menu-size/) |
| EC 22 | [Optimal fully dynamic spatial matching on the line](problems/dynamic-spatial-matching-line/) |
| EC 23 | [Optimal domination by self-maximizing fair shares](problems/self-maximizing-share-domination/) |
| EC 26 | [One-sided quota in randomized apportionment](problems/one-sided-apportionment-quota/) |
| EC 27 | [How does optimal dynamic matching regret depend on network size?](problems/dynamic-matching-regret-scaling/) |
