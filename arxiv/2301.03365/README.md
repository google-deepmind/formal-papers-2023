# Localized Bounded Below Approximate Schauder Frames are Finite Unions of Approximate Riesz Sequences

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of K. Mahesh Krishna, *Localized Bounded
Below Approximate Schauder Frames are Finite Unions of Approximate Riesz Sequences*,
`arXiv:2301.03365v1`, from `LOCALIZED.tex`. Note that unrestricted
Conjecture  (`LOCALIZED.tex:150`) and the line 148 Hilbert-space Riesz
equivalence remark (`LOCALIZED.tex:148`) do not hold as stated and are formally refuted below (see
`## Formalization Notes`), whereas Theorem 
(`LOCALIZED.tex:170`) holds unconditionally under intrinsic localization.

## Source & Attribution

- **Title**: Localized Bounded Below Approximate Schauder Frames are Finite Unions of Approximate
  Riesz Sequences
- **Author**: K. Mahesh Krishna (Statistics and Mathematics Unit, Indian Statistical Institute,
  Bangalore Centre)
- **Source**: [https://arxiv.org/abs/2301.03365](https://arxiv.org/abs/2301.03365)
  (`arXiv:2301.03365v1`)
- **Copyright**: Copyright © 2023 K. Mahesh Krishna (retained under the Creative Commons license).
- **License**: Creative Commons Attribution 4.0 International (CC BY 4.0), canonical license at
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) and
  full legal text at
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: The underlying source work and this adapted formalization are
  provided as-is, without warranties of any kind (see Section 5 of CC BY 4.0).
- **Adaptation Notice**: The Lean 4 modules under `Papers/arxiv_2301_03365/`,
  `Papers/arxiv_2301_03365/`, and this `README.md` are an AI-generated formalization adapted
  from the original preprint `LOCALIZED.tex`.
- **Non-Endorsement**: No endorsement by the original author is stated or implied.

## Formalization Notes

All counterexamples and repaired statements below are formalized on the separable Hilbert/Banach
sequence spaces `lp (fun _ : ℕ ↦ 𝕜) 2` (`[RCLike 𝕜]`) in
`Papers/arxiv_2301_03365/WalshHadamard.lean` and `Papers/arxiv_2301_03365/Errata.lean` solely under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with standing-hypothesis
non-vacuity verified in `Papers.arxiv_2301_03365.standing_hypotheses_nonvacuity_witness`.

1. **Line 148 Hilbert-space equivalence remark (`LOCALIZED.tex:148`, `arXiv:2301.03365v1`)**:
   The remark states that in a Hilbert space with Riesz-represented functionals `f_n = ⟪τ_n, ·⟫`,
   Definition  is equivalent to the definition of a Riesz sequence. Neither direction
   holds in general on `H = lp (fun _ : ℕ ↦ 𝕜) 2`:
   - *Forward direction (`⇒`)*: Definition  (`IsApproxRieszSequence`) permits a finite
     partition `Q_1, …, Q_N` (`N ≥ 1`) into diagonally dominant subfamilies, yielding a finite
     union of Riesz sequences rather than a single Riesz sequence. Explicitly, duplicating the
     canonical orthonormal basis (`τ_n = lp.single 2 (n / 2) 1`, `f_n = innerSL 𝕜 (τ_n)`) gives a
     `2`-tight frame and unconditional ASF (`S = 2 • id`) satisfying Definition  via
     the even/odd partition, yet failing `IsRieszSequence` because `τ_0 = τ_1`
     (`Papers.arxiv_2301_03365.erratum_line148_mp_counterexample`). The sharp repaired statement
     (`Papers.arxiv_2301_03365.erratum_line148_repaired_mp`) shows that every symmetric Hilbert
     ARS decomposes into a finite union of Riesz sequences
     (`InnerProductSpace.IsFiniteUnionOfRieszSequences 𝕜 τ`) via Schur–Gershgorin.
   - *Converse direction (`⇐`)*: Perturbing the canonical orthonormal basis of `lp (fun _ : ℕ ↦ 𝕜) 2`
     by `1 / 2` times a blockwise `4^m × 4^m` Walsh–Hadamard involution on the disjoint blocks
     `[4^m, 2 * 4^m)` (`m ≥ 1`) yields a `(1 / 4, 9 / 4)`-Riesz basis
     `Papers.arxiv_2301_03365.whBasis 𝕜` whose Riesz-represented pair is an unconditional ASF.
     By pigeonhole on `[4^m, 2 * 4^m)` with `2^m ≥ 4 N`, every finite cover `ℕ = ⋃_{j=1}^N Q_j`
     contains `j` and `i ∈ Q_j` whose finite off-diagonal inner-product sum strictly exceeds
     `‖whBasis 𝕜 i‖^2` (`Papers.arxiv_2301_03365.whBasis_offDiag_pigeonhole_gt`,
     `Papers.arxiv_2301_03365.erratum_line148_mpr_counterexample`). The sharp repaired statement
     (`Papers.arxiv_2301_03365.erratum_line148_repaired_mpr`) records that every `(A, B)`-Riesz
     basis is an `(A, B)`-Hilbert frame with `0 < ⨅ n, ‖τ n‖` and a finite union of Riesz
     sequences.

2. **Conjecture 2.5 (, `LOCALIZED.tex:150`, `arXiv:2301.03365v1`)**:
   Reading the printed `"ARBs"` at line 151 as `"ARSs"` (Definition ) and noting that
   any finite union of finite partitions into diagonally dominant subfamilies refines to a single
   such partition
   (`Papers.arxiv_2301_03365.isFiniteUnionOfApproxRieszSequences_iff_isFiniteUnionOfDiagDominantPairs`),
   the unrestricted conjecture does not hold even on separable Hilbert spaces
   `lp (fun _ : ℕ ↦ 𝕜) 2`: `(whBasis 𝕜, fun n ↦ innerSL 𝕜 (whBasis 𝕜 n))` is an unconditional ASF
   with `‖f_n(τ_n)‖ ≥ 1 / 4 > 0` (`Papers.arxiv_2301_03365.whBasis_isBoundedBelowPair`), yet
   fails `IsFiniteUnionOfDiagDominantPairs`, `IsFiniteUnionOfApproxRieszSequences`, and
   `IsApproxRieszSequence`. This refutes both `ℕ`- and `ℕ+`-indexed formulations as well as
   `BanachFeichtingerConjectureUniv` and `BanachFeichtingerConjecture`
   (`Papers.arxiv_2301_03365.erratum_conjecture_refutation_for`,
   `Papers.arxiv_2301_03365.erratum_conjecture_refutation_finiteUnion`,
   `Papers.arxiv_2301_03365.erratum_conjecture_refutation_pnat`,
   `Papers.arxiv_2301_03365.erratum_conjecture_refutation_finiteUnion_pnat`,
   `Papers.arxiv_2301_03365.erratum_conjecture_refutation_univ`,
   `Papers.arxiv_2301_03365.erratum_conjecture_refutation`). No downstream theorems depend on
   unrestricted Conjecture 2.5: adding intrinsic localization restores the conclusion
   unconditionally in Theorem 2.7 (`LOCALIZED.tex:170`,
   `Papers.arxiv_2301_03365.localized_boundedBelow_asf_isApproxRieszSequence*`).

3. **Line 201 `inf (a_n - b_n) = inf a_n - sup b_n` step in Theorem 2.7 (`LOCALIZED.tex:201`, `arXiv:2301.03365v1`)**:
   In the proof of Theorem , line 201 writes `=` where only `≥` holds in general, even
   for an intrinsically `(2, 2)`-localized bounded-below unconditional ASF on `lp (fun _ : ℕ ↦ 𝕜) 2`:
   taking `τ_0 = 2 e_0`, `τ_1 = e_1 + (1 / 2) e_0`, `τ_n = e_n` (`n ≥ 2`), and `f_n = evalCLM n`
   on `Q = Set.univ` gives LHS `= 1` and RHS `= 1 / 2`
   (`Papers.arxiv_2301_03365.erratum_line201_counterexample`). The sharp inequality
   `(⨅ n, a n) - (⨆ n, b n) ≤ ⨅ n, (a n - b n)` (`Papers.arxiv_2301_03365.erratum_line201_repaired_iInf_sub`)
   repairs the step directly and yields the intended `≥ C - C / 2 = C / 2 > 0` bound.

4. **Editorial and notation notes**:
   - Line 151 prints `"ARBs"` where `"ARSs"` (Definition ) is
     intended.
   - Lines 160–167 ((ii)) state the separated-sum bound with index domain `\mathbb{N}`
     and apply it at line 195 to each separated partition part `Q_j ⊆ \mathbb{N}`. Both the literal
     `ℕ+` statement and the subset `Q ⊆ ℕ+` / `Q ⊆ ℕ` forms are formalized in
     `Papers/arxiv_2301_03365/LocalizedASF.lean`.

## Mathematical Scope

All sound definitions, theorems, and proof arguments—as well as formal refutations and sharp
repairs for the divergences documented in `## Formalization Notes`—in the compiled source
`LOCALIZED.tex` (`arXiv:2301.03365v1`) are formalized inside
`namespace Papers.arxiv_2301_03365` solely under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`):

1. **Section 1 (`Feichtinger`)**:
   The Hilbert-space Feichtinger / Marcus–Spielman–Srivastava theorem (,
   `feichtinger_pnat`, `feichtinger_nat`, `feichtinger_nonempty_parts_pnat`,
   `feichtinger_nonempty_parts_nat`, `feichtinger_uniform_parts`) is proved via
   `InnerProductSpace.marcusSpielmanSrivastava_feichtinger` (which is itself fully proved in
   `PaperLib.Analysis.FeichtingerPartition.MarcusSpielmanSrivastava` under standard Lean
   axioms), together with concrete Hilbert-basis and `lp (fun _ : ℕ ↦ 𝕜) 2` duplicated-frame
   witnesses and hypothesis-sharpness counterexamples.
2. **Section 2 (`LocalizedASF`)**:
   Definitions 2.1–2.4 (`IsApproxSchauderFramePNat`, `IsBoundedBelowPairPNat`,
   `IsLocalizedPairPNat`, `IsApproxRieszSequencePNat`, `IsDiagDominantPairOnPNat`,
   `IsFiniteUnionOfApproxRieszSequences`, `IsFiniteUnionOfApproxRieszSequencesPNat`, and
   `0`/`1`-indexed equivalences with `PaperLib`'s `NormedSpace` carriers), Conjecture 2.5
   (`banachFeichtingerConjectureFor_iff_pnat`), Gröchenig's localized kernel decay theorem
   (, `grochenig_uniform_bound_pnat`, `grochenig_separated_bound_*`,
   `grochenig_theorem`), the main localization-to-partition theorem (, including
   both `IsApproxRieszSequence` and `IsFiniteUnionOfApproxRieszSequences` forms and explicit
   modulo-`M` `C / 2` margins on both `ℕ` and `ℕ+`),
   the Hilbert-space Schur–Gershgorin bridge to finite unions of Riesz sequences, and concrete
   standing-hypothesis and joint non-vacuity witnesses on `lp (fun _ : ℕ ↦ 𝕜) 2`.
3. **Walsh–Hadamard Riesz Basis & Formalization Notes (`WalshHadamard`, `Errata`)**:
   Explicit `lp (fun _ : ℕ ↦ 𝕜) 2` counterexamples and sharp repaired theorems for the line 148
   Hilbert-space equivalence remark, the refutation of Conjecture  under
   Definition  via `Papers.arxiv_2301_03365.whBasis` (while Theorem 
   holds under intrinsic localization), and the line 201 `inf (a - b) = inf a - sup b` proof step.

## Section-to-Module Map

All declarations below live in `namespace Papers.arxiv_2301_03365`:

| Source section / label (`LOCALIZED.tex`) | Lean module | Main declarations |
| :--- | :--- | :--- |
| Section 1, Conjecture / Theorem  | `Papers/arxiv_2301_03365/Feichtinger.lean` | `feichtinger_pnat`, `feichtinger_nat`, `feichtinger_nonempty_parts_pnat`, `feichtinger_nonempty_parts_nat`, `feichtinger_uniform_parts`, `hilbertBasis_nat_feichtinger_witness`, `double_lp_two_feichtinger_witness`, sharpness witnesses |
| Section 2, Definitions 2.1–2.4 | `Papers/arxiv_2301_03365/LocalizedASF.lean` | `IsApproxSchauderFramePNat`, `IsBoundedBelowPairPNat`, `IsLocalizedPairPNat`, `IsApproxRieszSequencePNat`, `IsFiniteUnionOfApproxRieszSequences*`, `0`/`1`-indexed equivalences |
| Section 2, Conjecture  | `Papers/arxiv_2301_03365/LocalizedASF.lean`, `Errata.lean` | `banachFeichtingerConjectureFor_iff_pnat`, `erratum_conjecture_refutation_for`, `erratum_conjecture_refutation_finiteUnion`, `erratum_conjecture_refutation_pnat`, `erratum_conjecture_refutation_finiteUnion_pnat`, `erratum_conjecture_refutation_univ`, `erratum_conjecture_refutation` |
| Section 2, Theorem  | `Papers/arxiv_2301_03365/LocalizedASF.lean` | `grochenig_uniform_bound_pnat`, `grochenig_separated_bound_pnat_univ`, `grochenig_separated_bound_pnat_subset`, `grochenig_separated_bound_pnat_subset_pointwise`, `grochenig_separated_bound_nat_subset`, `grochenig_theorem` |
| Section 2, Theorem  & Hilbert bridge | `Papers/arxiv_2301_03365/LocalizedASF.lean` | `localized_boundedBelow_asf_isApproxRieszSequence*`, `localized_boundedBelow_asf_*mod_margin`, `localized_boundedBelow_asf_*both`, `localized_hilbert_asf_isFiniteUnionOfRieszSequences`, `standing_hypotheses_nonvacuity_witness`, `lpTwoDup*_joint_localized_asf_witness` |
| Blockwise Walsh–Hadamard Riesz basis | `Papers/arxiv_2301_03365/WalshHadamard.lean` | `bitDot`, `walshEntry`, `whBasis`, `whBasis_isRieszBasis`, `whBasis_isUnconditionalApproxSchauderFrame`, `whBasis_isBoundedBelowPair`, `whBasis_offDiag_pigeonhole_gt`, `whBasis_not_isFiniteUnionOfDiagDominantPairs` |
| Line 148 remark,  refutation, & Line 201 step | `Papers/arxiv_2301_03365/Errata.lean` | `erratum_line148_mp_counterexample`, `erratum_line148_repaired_mp`, `erratum_line148_mpr_counterexample`, `erratum_line148_repaired_mpr`, `erratum_conjecture_refutation*`, `erratum_line201_counterexample`, `erratum_line201_repaired_iInf_sub` |
| Umbrella module | `Papers/arxiv_2301_03365/` | Re-exports `Feichtinger`, `LocalizedASF`, `WalshHadamard`, and `Errata` |
