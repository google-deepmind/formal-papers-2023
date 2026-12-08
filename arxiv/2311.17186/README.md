# Higher order interactions lead to "reluctant" synchrony breaking

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Sören von der Gracht, Eddie Nijholt, and Bob Rink,
*Higher order interactions lead to "reluctant" synchrony breaking* (`arXiv:2311.17186v3`, DOI
`10.1098/rspa.2023.0945`).

> **Scope & Formalization Note Disclosure:** Every declaration in this formalization lives inside
> `namespace Papers.arxiv_2311_17186` and is proved under **standard Lean axioms** (`propext`,
> `Classical.choice`, `Quot.sound`) with zero custom axioms and zero `sorry`s. One subsidiary
> conclusion of **Theorem 4.2** (Section 4) claiming
> $y_0(\lambda), y_1(\lambda) \sim \lambda^{\hat{p}}$ for $\hat{p} = \min(s_1, \dots, s_n, 1)$
> is unconditionally refuted along the pitchfork branch of **Example 5.1** and repaired using the
> sharp leading invariant $\tilde{p} = \min(s_\Sigma, \min(2 \min_i s_i, 1))$
> (`genericComponentOrder`); see [`## Formalization Notes`](#formalization-notes).

## Formalization Notes

### 1. Theorem 4.2 Leading Auxiliary Order Exponent $\hat{p}$

- **Compiled location**: `main.tex` (Section 4, Theorem 4.2 at `main.tex:508-511` and its proof at
  `main.tex:660-662`), contrasted with Section 5, Example 5.1 and Eq. (5.1) (`main.tex:784-830`), in
  Sören von der Gracht, Eddie Nijholt, and Bob Rink, *Higher order interactions lead to "reluctant"
  synchrony breaking* (`arXiv:2311.17186v3`).

- **Note**: On a fully synchrony-breaking core branch $x(\lambda) = (x_0(\lambda), \dots,
  x_k(\lambda))$ with component orders $x_i(\lambda) \sim \lambda^{s_i}$ ($s_i = \infty$ if
  $x_i(\lambda) = 0$), the paper defines
  $$\hat{p} = \min(s_1, \dots, s_n, 1)$$
  (Eq. (4.5); formalized as `Hypernetwork.paperHatOrder`) and states in Theorem 4.2 that for a
  generic $\lambda$-dependent admissible auxiliary response function $F = F(\cdot; \lambda)$, the
  auxiliary components satisfy
  $$y_0(\lambda), y_1(\lambda) \sim \lambda^{\hat{p}}.$$
  In the proof (lines 660–661), the authors assert that the lowest exponent appearing with a
  nonzero coefficient in $y_s(\lambda)$ is generically $\min_i s_i$ whenever $\min_i s_i \le 1$,
  tacitly assuming that the linear $\mathbf{X}$-terms of $F$ do not cancel at order
  $\lambda^{\min_i s_i}$.

  However, invariance of $F(Y, \mathbf{X}; \lambda)$ under all permutations of its $(k + 1)! / 2$
  input blocks $\mathbf{X}_\sigma \in \mathbb{R}^k$ forces its linear part in $\mathbf{X}$ (when
  $k \ge 2$) to depend solely on the coordinate sum $\sum_{i=0}^k x_i(\lambda)$
  (`AlternatingPolynomials.exists_const_mul_sum_of_isHomogeneous_one`). Consequently, if
  $\sum_{i=0}^k x_i(\lambda)$ vanishes to strictly higher order than $\min_i s_i < 1$, the
  $\lambda^{\hat{p}}$ term in the Taylor expansion of $F(y_s, x_{S^s}(\lambda); \lambda)$ vanishes
  identically for **every** smooth admissible response $F$, rather than merely on a codimension-1
  jet locus.

- **Formalized counterexample**: In Section 5, Example 5.1 (system Eq. (5.1), lines 802–805), the
  disconnected three-node pitchfork core supports the stable, fully synchrony-breaking branch
  $x^+(\lambda) = (\sqrt{\lambda}, -\sqrt{\lambda}, 0)$ for $\lambda > 0$
  (`Hypernetwork.ex2BranchPos`), for which
  $$s_0 = \tfrac{1}{2}, \quad s_1 = \tfrac{1}{2}, \quad s_2 = \infty, \quad
  \hat{p} = \min(\tfrac{1}{2}, \tfrac{1}{2}, \infty, 1) = \tfrac{1}{2}, \quad
  x_0(\lambda) + x_1(\lambda) + x_2(\lambda) = 0.$$
  - `Papers.arxiv_2311_17186.Hypernetwork.ex2Core_exists_open_dense_reluctantBifurcation`
    (`ReluctantBifurcation.lean:1429–1471`) verifies that `ex2Core`, `ex2CoreG`, and `ex2BranchPos`
    jointly satisfy all standing and Theorem 4.2 hypotheses (including local asymptotic stability of
    the core equilibrium).
  - `Papers.arxiv_2311_17186.Hypernetwork.not_hasAsymptoticPower_paperHatOrder_ex2BranchPos`
    (`PitchforkCore.lean:917–956`) proves under standard Lean axioms (for every smooth
    half-permutation-invariant $F$ with $F(0, 0, 0) = 0$ and $\partial_Y F(0, 0, 0) \ne 0$) that
    `paperHatOrder ex2BranchPos = 1 / 2`, yet for **every** $C^\infty$ half-permutation-invariant
    $F$ with $F(0, 0, 0) = 0$ and $\partial_Y F(0, 0, 0) \ne 0$, every branch $y(\lambda) \to 0$
    solving either auxiliary slice equation along `ex2BranchPos` satisfies
    $y(\lambda) = O(\lambda^1)$ and therefore $\neg \mathrm{HasAsymptoticPower}(y, \hat{p})$.
  - `Papers.arxiv_2311_17186.Hypernetwork.ex2AugBranchPos_stability_and_asymptotics` and
    `ex2AugBranchNeg_stability_and_asymptotics` (`PitchforkCore.lean:630–684`) prove for the
    paper's concrete response functions (Eqs. (5.2)–(5.4)) that $y_0(\lambda), y_1(\lambda) \sim
    \lambda^1$ (not $\lambda^{1/2}$) while the reluctant difference asymptotics
    $y_0(\lambda) - y_1(\lambda) \sim \lambda^{3/2} = \lambda^{\bar{p}}$ holds as claimed.

- **Formalization**: Define the sharp generic component order
  $$\tilde{p} = \min(s_\Sigma, \min(2 \min_i s_i, 1))$$
  (`Hypernetwork.genericComponentOrder` in `PuiseuxAsymptotics.lean`), where $s_\Sigma$ denotes
  the leading order of the core coordinate sum $\sum_{i=0}^k x_i(\lambda)$ ($s_\Sigma = \infty$
  when $\sum_i x_i$ vanishes to higher/infinite order). One always has
  $\hat{p} \le \tilde{p} < \bar{p}$, because quadratic symmetric terms
  $\sum_{i=0}^k x_i^2$ cannot vanish when $\min_i s_i < \infty$, giving an open-dense generic
  witness at exponent $\min(2 \min_i s_i, 1)$ whenever $s_\Sigma$ exceeds it.
  - `Hypernetwork.exists_open_dense_reluctantBifurcation_augmented` and
    `Hypernetwork.exists_open_dense_reluctantBifurcation_partialAugmented`
    (`ReluctantBifurcation.lean:931–1028`) prove Theorem 4.2 and Remark 5 with
    `y_0(\lambda), y_1(\lambda) \sim \lambda^{\tilde{p}}` (`genericComponentOrder x`), keeping
    `y_0(\lambda) - y_1(\lambda) \sim \lambda^{\bar{p}}` and the exact asymptotic stability
    equivalence intact.
  - `Hypernetwork.exists_open_dense_reluctantBifurcation_augmented_paperHatOrder`
    (`ReluctantBifurcation.lean:1035–1062`) recovers the original exponent `paperHatOrder x`
    whenever `genericComponentOrder x = paperHatOrder x` (in particular whenever $1 \le \min_i s_i$
    or $\sum_{i=0}^k x_i(\lambda) \sim \lambda^{\min_i s_i}$, covering Examples 4.3, 5.2, and 5.3,
    and Remark 6).
- **Downstream results not formalized**: None (every downstream claim is formalized and holds under
  the adjusted formulation).

## Source & Attribution

- **Title**: *Higher order interactions lead to "reluctant" synchrony breaking*
- **Author(s)**: Sören von der Gracht, Eddie Nijholt, Bob Rink
- **Copyright**: Copyright © 2023 Sören von der Gracht, Eddie Nijholt, Bob Rink (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.17186 (`arXiv:2311.17186`, staged `arXiv:2311.17186v3`); DOI: https://doi.org/10.1098/rspa.2023.0945; *Proceedings of the Royal Society A*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Truthful Formalization Scope

- **Axioms**: Zero custom axioms, zero external `megatheorem`s, and zero `sorry`s; every theorem
  and counterexample depends solely on the standard Lean axioms `propext`, `Classical.choice`, and
  `Quot.sound`.
- **Canonical shared carriers**: Uses `Mathlib` smooth calculus, Taylor, Vandermonde, polynomial,
  and asymptotics libraries; `TauCeti.Analysis.Calculus.Taylor.Basic` (`taylor_isLittleO`); and
  `PaperLib.Analysis.ODE.CompactExit` (`ODE.IsForwardODESolIco`, `ODE.IsGlobalForwardODESol`)
  for local asymptotic stability with genuine global/forward ODE existence.
- **Literature citations & numerical plots**:
  - Section 3 summarizes from `[vonderGracht.2023]` the general characterization equating robust
    polysynchrony, balanced partitions, and degree-$\frac{k(k+1)}{2}$ polynomial invariance
    (`main.tex:387`). This formalization proves the balanced-input invariance theorem
    (`Hypernetwork.isRobustSynchrony_of_incoming_equiv`), the complete four-subspace robust
    synchrony classification of the five-node running example (`isRobustSynchrony_firstExNet_iff`),
    and the relevant robust partial-synchrony subspaces of the Section 4 and Section 5 networks
    (`ex3Core`/`ex3ExtendedCore`, `counterexCore`/`counterexNet`, `ex4Core`).
  - Forward-Euler numerical plots (`branches_*.pdf`, `diff_*.pdf`, `log_*.pdf`) are empirical
    illustrations rather than mathematical theorems; for every example system in Sections 2 and 5
    (`firstExPlotField`, `ex2Field`, `ex3Field`, `ex4Field`), the exact steady-state branches,
    local asymptotic stability, and leading-order asymptotics are proved analytically instead.
  - External bifurcation citations used heuristically in prose (`[Golubitsky.1988]` in Example 4.6,
    `[nijholt2019center]` in Example 5.2, and `[vondergracht2022, rink2013amplified]` in Example 5.3)
    are not imported as axioms; instead, Section 4's open-dense partial-synchrony obstruction is
    proved in full generality along with an explicit $S_3$-equivariant axial realization on
    `counterexNet`, and each Section 5 example is proved both on general branch asymptotics and on
    the concrete smooth polynomial-trigonometric admissible ODE family constructed in the paper.

## Module Map & Result Coverage

Package modules: [`Papers/arxiv_2311_17186/`](Papers/arxiv_2311_17186/). All declarations lie in
`namespace Papers.arxiv_2311_17186` (`Hypernetwork` and `ODE` sub-namespaces).

| Module | Paper Section / References | Key Declarations |
|:--- |:--- |:--- |
| `Defs.lean` | Sec. 3 (Preliminaries, Eq. (3.2)) | `Hypernetwork`, `IsTypeConsistent`, `IsSymmetricResponseFamily`, `admissibleField`, `IsAdmissibleScalarField`, `IsAdmissibleParamScalarField`, `IsRobustSynchrony`, `isRobustSynchrony_of_incoming_equiv` |
| `AlternatingPolynomials.lean` | Sec. 3 & 4 (Eq. (4.7), Lemma 4.4, Remark 3, Lemma 4.5) | `EvenPerm`, `OddPerm`, `oddPermEquiv`, `IsHalfPermInvariant`, `evalOdd`, `evenSlice_eq_evalOdd_of_eq`, `vandermondePoly`, `exists_poly_factorization_of_isHalfPermInvariant`, `staircasePoly`, `staircaseFun_evenSlice_sub_oddSlice`, `sum_evenSlice_apply`, `isOpen_mvPoly_eval_ne_zero`, `dense_mvPoly_eval_ne_zero` |
| `Hypernetwork.lean` | Sec. 3 (Definition 3.2, Remark 1) | `partialAugmented`, `augmented`, `isTypeConsistent_partialAugmented`, `isTypeConsistent_augmented`, `augParamScalarField`, `exists_eq_augScalarField_of_isAdmissibleScalarField`, `exists_eq_augParamScalarField_of_isAdmissibleParamScalarField` |
| `PuiseuxExpansion.lean` | Sec. 4 (Eqs. (4.1), (4.3), (4.12)) | `HasAsymptoticPower`, `IsClosedExponentGrid`, `exists_closedExponentGrid_superset`, `HasGridExpansion`, `gridCoeff`, `truncLe`, `truncLt`, `nextGridExp` |
| `PuiseuxAsymptotics.lean` | Sec. 4 (Definition 4.1, Eq. (4.6)) | `IsSteadyStateBranch`, `IsFullySyncBreaking`, `pairOrder`, `asynchronyOrder`, `HasPuiseuxAnsatz`, `compOrder`, `paperHatOrder`, `genericComponentOrder`, `genericComponentOrder_lt_asynchronyOrder` |
| `CascadeStability.lean` | Sec. 2, 4, 5 stability | `ODE.IsAsympStableEquilibrium`, `ODE.isAsympStableEquilibrium_of_lowerTriangular_neg`, `ODE.isAsympStableEquilibrium_decoupledCascade_iff`, `ODE.isAsympStableEquilibrium_decoupledCascade_or_neg` |
| `FirstExampleNet.lean` | Sec. 2 (Eqs. (2.1)–(2.3)), Example 3.1, Example 3.3 | `firstExCore`, `firstExNet`, `isRobustSynchrony_firstExNet_iff`, `firstExJacobian`, `toMatrix_fderiv_firstExVecField5`, `charpoly_firstExJacobian`, `finrank_eigenspace_firstExJacobian_aux` |
| `FirstExample.lean` | Sec. 2 (Eqs. (2.6)–(2.10)), Example 3.3 | `exists_auxSyncBranch_of_a_ne_zero`, `exists_auxReluctantBranch_of_a_ne_zero`, `firstExWitnessField`, `firstExSyncBranch`, `firstExReluctantBranch_asymptotics`, `exists_reluctantSynchronyBreaking_firstExNet` |
| `TrigRealizations.lean` | Sec. 2 (Eq. (2.11) trig realization) & Sec. 5 (Eqs. (5.3)–(5.4)) | `slotDyadicNet`, `trigKernel`, `trigSliceAuxResponse`, `isAsympStableEquilibrium_augParamScalarField_trigSliceAuxResponse_iff`, `firstExPlotField`, `isAsympStableEquilibrium_firstExPlotSyncBranch`, `isAsympStableEquilibrium_firstExPlotReluctantBranch`, `firstExPlotReluctantBranch_asymptotics` |
| `PitchforkCore.lean` | Sec. 5, Example 5.1 (Eqs. (5.1)–(5.2), Figure 4(a)) | `ex2Core`, `ex2Net`, `isAsympStableEquilibrium_ex2SyncBranch`, `ex2AugBranchPos_stability_and_asymptotics`, `ex2AugBranchNeg_stability_and_asymptotics`, `not_hasAsymptoticPower_paperHatOrder_ex2BranchPos` |
| `ReluctantDyadicCore.lean` | Sec. 5, Example 5.2 (Eqs. (5.5)–(5.6) and core/augmented branches) | `ex3Core`, `ex3ExtendedCore`, `isRobustSynchrony_ex3Core`, `ex3ReluctantCore_invariants`, `isAsympStableEquilibrium_ex3SyncBranch`, `ex3AugBranch_asymptotics`, `eventually_isAsympStableEquilibrium_ex3AugBranch` |
| `SymmetricJetGenericity.lean` | Sec. 4 (Eq. (4.14)) | `mvTaylorPoly`, `eq_mvTaylorPoly_of_isLittleO`, `IsAdmissibleAuxResponse`, `AuxJetSpace`, `auxJetExtract`, `auxJetRealize`, `auxResponse_taylor_expansion` |
| `AuxImplicitBranch.lean` | Sec. 4 (Eqs. (4.15)–(4.17)) | `auxImplicitBranch`, `hasGridExpansion_auxImplicitBranch`, `truncLe_auxImplicitBranch_eq_of_lt`, `auxImplicitBranch_sub_isBigO_asynchronyOrder`, `gridCoeff_auxImplicitBranch_eq_zero_of_lt_genericComponentOrder` |
| `ReluctantBifurcation.lean` | Sec. 4 (Theorem 4.2, Remark 2, Example 4.3, Remark 5) | `exists_open_dense_reluctantBifurcation_partialAugmented`, `exists_open_dense_reluctantBifurcation_augmented`, `exists_open_dense_reluctantBifurcation_augmented_paperHatOrder`, `eventually_isAsympStable_augParamScalarField_or_neg`, `exists_open_dense_cubic_reluctantBifurcation`, `firstExCore_exists_open_dense_cubic_reluctantBifurcation`, `ex2Core_exists_open_dense_reluctantBifurcation` |
| `SymmetricCounterexample.lean` | Sec. 4, Remark 4 & Example 4.6 (Figure 3) | `auxImplicitBranch_zero_eq_one_of_partiallySync`, `eventually_aux_eq_of_partiallySync_augmented`, `counterexCore`, `counterexNet`, `isRobustSynchrony_counterexNet_augPairSyncRel`, `counterexNet_open_dense_aux_sync_of_partiallySync`, `counterexAxialBranch_nonReluctant` |
| `FeedforwardAmplification.lean` | Sec. 5, Example 5.3 (feedforward amplification system and branches) | `ex4Core`, `ex4Net`, `isRobustSynchrony_ex4Sync23Rel`, `isRobustSynchrony_ex4Sync123Rel`, `ex4Amplified_invariants`, `isAsympStableEquilibrium_ex4SyncBranch`, `ex4AugBranch_stability_and_asymptotics` |
| `TriAugmentedStep.lean` | Sec. 5, Remark 6 (tri-augmented step equations) | `triAugmented`, `isTypeConsistent_triAugmented`, `triAugParamScalarField`, `exists_triAuxBranch_of_a_ne_zero`, `asynchronyOrder_eq_add_two_of_reluctantTriple`, `exists_nextTriAuxBranch_step` |
| `IteratedReluctance.lean` | Sec. 5, Remark 6 (arbitrarily high reluctance order) | `iteratedReluctantNet`, `isTypeConsistent_iteratedReluctantNet`, `iteratedParamField`, `iteratedBranch`, `exists_stable_reluctantBranch_oddOrder`, `exists_hypernetwork_reluctantOrder_gt` |
