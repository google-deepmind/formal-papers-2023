# A Characterization of MG Dual Frames Using Infimum Cosine Angle (`arXiv:2301.07448v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sudipta Sarkar and Niraj K. Shukla, *A characterization of MG Dual frames using infimum cosine angle*, [`arXiv:2301.07448v1`](https://arxiv.org/abs/2301.07448) (`main.tex`), verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

> **Notice on Refuted Claims:** The compiled preprint (`arXiv:2301.07448v1`) contains statement discrepancies in the unrestricted converse directions of Theorem 1.1, Theorem 1.2(ii), Theorem 4.1, and Theorem 4.2(ii), as well as a literal self-Gramian typographic norm bound in Proposition 2.4. All sound definitions, global theorems, forward local results, and sharp uniform repairs are formally proved, the unrestricted converse claims and literal typo are formally **disproved** by concrete harmonic-analysis counterexamples on $L^2(\widehat{\mathbb{Z}}; L^2(\mathbb{Z} \backslash \mathbb{R}))$ and $(L^2(\mathbb{R}), \mathbb{Z})$, and all broken unrestricted converse implications are omitted (no conditional wrappers assuming a refuted claim are included). See [Formalization Notes](#formalization-notes).

## Source & Attribution

* **Title:** A characterization of MG Dual frames using infimum cosine angle
* **Authors / Creators:** Sudipta Sarkar, Niraj K. Shukla
* **Copyright Notice:** Copyright © 2023 Sudipta Sarkar, Niraj K. Shukla (retained by the original authors under CC BY 4.0).
* **Source Publication / Preprint:** [`https://arxiv.org/abs/2301.07448`](https://arxiv.org/abs/2301.07448) (`arXiv:2301.07448v1`, math.FA, 2023-01-18); LaTeX source preserved in `main.tex`.
* **Source Paper License:** Creative Commons Attribution 4.0 International (CC BY 4.0) — [human-readable summary](https://creativecommons.org/licenses/by/4.0/) and [legal code](https://creativecommons.org/licenses/by/4.0/legalcode).
* **Disclaimer of Warranties:** The source work and this adapted formalization are provided "as-is" without warranties of any kind, as set out in Section 5 of CC BY 4.0 ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode)).
* **Adaptation & Non-Endorsement Notice:** This directory and its supporting domain modules form an AI-generated Lean 4 formalization and companion documentation adapted from `arXiv:2301.07448v1`, with explicit counterexamples and uniform-bound repairs documented in [Formalization Notes](#formalization-notes). Neither the original authors nor arXiv endorse this adaptation.

## Scope & Coverage

All compiled definitions, constructions, propositions, global theorems, forward local statements, sharp uniform-bound repairs, explicit counterexamples, and non-degenerate witnesses (including `exists_nondegenerate_prop_2_7_witness`, `exists_nondegenerate_obliqueDual_witness`, `exists_nondegenerate_thm_1_4_witness`, and the non-abelian witness `thm_4_2_nonabelian_witness` on `DihedralGroup 3`) are formalized. In Proposition 2.4 (`main.tex:728`), the literal self-Gramian print `G_{A,A}(x)^†` is refuted by `Papers.arxiv_2301_07448.prop_2_6_literal_typo_counterexample` (`ObliqueDualConstruction.lean`) and proved in full in its intended mixed-Gramian form `G_{A,A'}(x)^†` in `Papers.arxiv_2301_07448.prop_2_6_obliqueDecomp_tfae` (`ObliqueDuals.lean`). The genuinely false unrestricted converses in Theorems 1.1, 1.2(ii), 4.1, and 4.2(ii) are refuted rather than asserted. All source material prior to `\end{document}` (`main.tex:1-1112`) is covered; post-`\end{document}` scratch notes (`main.tex:1113-1508`) and commented-out LaTeX fragments (including lines 423-441) lie outside the compiled paper.

## Formalization Notes

All compiled results of `main.tex` (`arXiv:2301.07448v1`) through `\end{document}` (line 1112; the source contains 0 compiled figures) were audited. Under the exact standing hypotheses of the paper, the following statement discrepancies, counterexamples (all formally verified inside `namespace Papers.arxiv_2301_07448`), typographic adjustments, and mild domain generalizations were identified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

### 1. Theorem 1.1: Unrestricted Pointwise Converses `(iv) -> (iii)` and `(iii) -> (ii) / (i)`

* **Compiled source location (`arXiv:2301.07448v1`):** `main.tex:232-255` (statement of Theorem 1.1) and `main.tex:844-856` (proof of `(iv) -> (iii)` and `(ii) -> (iv)`).
* **Mathematical observation:** While `(i) <-> (ii)`, `(i) -> (iii)`, `(ii) -> (iv)`, and `(iii) -> (iv)` hold in full generality, both unrestricted converses `(iv) -> (iii)` and `(iii) -> (ii)` fail as stated under all standing hypotheses (`IsParsevalDetermining`, finite measure `μDual`, separable `L²` and `HCoset`, `(1, 1)`-continuous MG frames):
  * **`(iv) -> (iii)` fails:** The argument at `main.tex:844-854` constructs pointwise reproducing vectors $f'_i(x), g'_i(x)$ fiberwise at each $x$ without controlling their $L^2(X; \mathcal{H})$ norms as $R(J_{\mathscr{A}}(x), J_{\mathscr{B}}(x)) \to 0$. Using `(XDual, μDual) = (PontryaginDual Γℤ, haarProb)`, `HCoset = L²(ℤ \ ℝ)`, `g γ = dualEvalLp γ`, and `A, B : Fin 1 → Lp HCoset 2 μDual` given by `A₀(α) = e₀` and `B₀(α) = dFun(α) e₀ + √(1 - dFun(α)²) e₁` with `dFun(α) = ‖α(γ₁) - 1‖ / 2`, we have `R(J_A(α), J_B(α)) = R(J_B(α), J_A(α)) = dFun(α) > 0` a.e., yet any `f', g' ∈ L²` satisfying the local reproducing formula forces `1 ≤ ‖f'(α)‖ · ‖g'(α)‖ / dFun(α)` a.e., contradicting `(f' · g') ∈ L¹` since `∫ (dFun)⁻¹ = ∞`.
  * **`(iii) -> (ii)` fails:** Replacing `dFun` by `√(dFun)` preserves `R(J_A(α), J_B(α)) = √(dFun(α)) -> 0`, so `(ii)` fails (`R(S_D(A), S_D(B)) = 0`, and `ObliqueMGDualExists` fails), while `dFun(α)^{-1/2} ∈ L²(μDual)` permits `L²` local reproducing frames `f'(α) = dFun(α)^{-1/4} e₀` and `g'(α) = dFun(α)^{-1/4} (e₀ + √(dFun(α)⁻¹ - 1) e₁)` (with pointwise frame bounds varying with `α`).
* **Formal disproofs:** `Papers.arxiv_2301_07448.thm_1_3_iv_not_to_iii`, `Papers.arxiv_2301_07448.not_thm_1_3_iv_to_iii`, `Papers.arxiv_2301_07448.thm_1_3_iii_not_to_ii`, and `Papers.arxiv_2301_07448.not_thm_1_3_iii_to_ii` (`InfimumCharacterization.lean`).
* **Sound results, formal repair & witness:** Sound directions (`thm_1_3_i_iff_ii`, `thm_1_3_i_to_iii`, `thm_1_3_ii_to_iv`, `thm_1_3_iii_to_iv`) and the literal Theorem 1.1(i) characterization `obliqueMGDualExists_iff_continuousFrames_reproducing` are proved. `Papers.arxiv_2301_07448.thm_1_3_repaired_tfae` establishes the sharp uniform four-way equivalence by replacing `(iii)` with `UniformLocalFramesReproducingExists` (uniform global frame bounds `0 < A₀ ≤ B₀` across a.e. `x ∈ X`) and `(iv)` with uniform essential positivity `∃ δ > 0, ∀ᵐ x, δ ≤ R(J_A(x), J_B(x)) ∧ δ ≤ R(J_B(x), J_A(x))`, and `Papers.arxiv_2301_07448.exists_nondegenerate_obliqueDual_witness` provides a concrete non-degenerate oblique MG-dual witness (`R = 2⁻¹`, `mgSpace g A ≠ mgSpace g B`).
* **Omitted downstream results:** The unrestricted implications `(iv) -> (iii)` and `(iii) -> (ii) / (i)` in Theorem 1.1 (and the corresponding unrestricted converses in Theorem 4.1 below) are not formalized.

### 2. Theorem 1.2(ii): Unrestricted Pointwise Local Converse and Index Notation

* **Compiled source location (`arXiv:2301.07448v1`):** `main.tex:281-294` (statement) and `main.tex:895-907` (proof).
* **Mathematical observation:**
  1. **Unrestricted local converse (`main.tex:290-293, 895-907`):** Assuming only a.e. strict positivity `R(J_A(x), J_{A'}(x)) > 0` and `R(J_{A'}(x), J_A(x)) > 0`, the fiberwise inverse $P(x)^{-1}$ need not preserve $L^2$-integrability when the local infimum cosine angle approaches $0$ on sets of positive measure. Constructing `A, B : Fin 1 → Lp HCoset 2 μDual` (`A = A_e₀`, `B = B_rot dFun`) on `(XDual, μDual)` with the orthonormal Parseval determining system `dualEvalLp`, both `mgSpace g A` and `mgSpace g B` have `(1, 1)`-Riesz bases (`mgSystem g A₀` and `mgSystem g B` are `(1, 1)`-Riesz bases) and `R(J_A(α), J_B(α)) > 0` a.e. (both local angles equal `dFun(α) > 0` a.e.), yet no `A' : Fin 1 → Lp HCoset 2 μDual` in `mgSpace g B` can be a.e. fiberwise biorthogonal to `A` since any such `A'` satisfies `‖A'(α)‖ ≥ dFun(α)⁻¹ ∉ L²(μDual)`.
  2. **Index notation (`main.tex:283`):** In the local biorthogonality condition, `i, i' = 1, 2, ..., m` corresponds to `i, i' = 1, 2, ..., r` matching `A = {f_i}_{i=1}^r` and `A' = {f'_i}_{i=1}^r`.
* **Formal disproofs:** `Papers.arxiv_2301_07448.not_thm_1_4_local_converse`, `Papers.arxiv_2301_07448.thm_1_4_local_converse_counterexample` (`RieszBiorthogonal.lean`), `Papers.arxiv_2301_07448.not_thm_1_4_local_converse_all` (`RieszWitnesses.lean`), and `Papers.arxiv_2301_07448.not_exists_local_biorthogonal_dFun` (`CounterexampleModels.lean`).
* **Sound results, formal repair & witness:** The global equivalence (`thm_1_4_global_forward`, `thm_1_4_global`, `thm_1_4_global_iff`, `thm_1_4_global_iterated_reproducing`) and local forward implication (`thm_1_4_local_forward`) are proved. `Papers.arxiv_2301_07448.thm_1_4_local_converse_uniform` (`RieszBiorthogonal.lean`) restores the local converse under the uniform essential positivity assumption `∃ δ > 0, ∀ᵐ x, δ ≤ R(J_A(x), J_B(x)) ∧ δ ≤ R(J_B(x), J_A(x))` with uniform generator index `ι`, and `Papers.arxiv_2301_07448.exists_nondegenerate_thm_1_4_witness` (`RieszWitnesses.lean`) provides a concrete joint non-degenerate biorthogonal Riesz-basis witness.
* **Omitted downstream results:** The unrestricted pointwise local converse of Theorem 1.2(ii) (and Theorem 4.2(ii) below) is not formalized.

### 3. Proposition 2.4: Literal Self-Gramian Notation and Item Label

* **Compiled source location (`arXiv:2301.07448v1`):** `main.tex:722-737`.
* **Mathematical observation:**
  1. **Self-Gramian print (`main.tex:728`):** The display prints `‖(G_A(x))^{1/2} G_{A,A}(x)^\dagger (G_{A'}(x))^{1/2}‖ ≤ C` a.e. `x ∈ σ(S_D(A))` rather than `G_{A,A'}(x)^\dagger` (which line 731 immediately defines as `"where G_{A,A'}(x)^\dagger denotes the pseudo inverse of G_{A,A'}(x)"`). The literal self-Gramian expression is unbounded when `S_D(A) = S_D(A')` (`R(S_D(A), S_D(A')) = 1`) and `A(x) = dFun(x) e₀`, `A'(x) = e₀`.
  2. **Duplicate item label (`main.tex:734`):** The third equivalence item is labeled `(ii)` instead of `(iii)`.
* **Formal disproof & repair:** `Papers.arxiv_2301_07448.prop_2_6_literal_typo_counterexample` (`ObliqueDualConstruction.lean`) refutes the literal self-Gramian print, and `Papers.arxiv_2301_07448.prop_2_6_obliqueDecomp_tfae` (`ObliqueDuals.lean`) proves the equivalence with the intended mixed Gramian `G_{A,A'}(x)^\dagger`.

### 4. Theorem 4.1 (`main.tex:964-991`): Unrestricted Local Converses and Blank Citation

* **Compiled source location (`arXiv:2301.07448v1`):** `main.tex:964-991`.
* **Mathematical observation:** Theorem 4.1 reduces `Γ`-translation-generated systems in `L²(G)` to MG systems in `L²(Γ̂; L²(Γ \ G))` via the unitary Zak transform `𝒵` and therefore inherits both Theorem 1.1 failures `(iv) -> (iii)` and `(iii) -> (ii) / (i)` verbatim on `(Multiplicative ℝ, μℝ, Γℤ)` (lifted via `(groupZakTransform Γℤ μℝ).symm` under all standing topological and Haar-measure group hypotheses). In addition, `main.tex:964` contains an incomplete citation `\cite[Theorem ]{kim2005infimum}` (referring to Theorem 4.10 of that work).
* **Formal disproofs, sound results & repair:** `Papers.arxiv_2301_07448.thm_4_1_iv_not_to_iii`, `Papers.arxiv_2301_07448.not_thm_4_1_iv_to_iii`, `Papers.arxiv_2301_07448.thm_4_1_iii_not_to_ii`, and `Papers.arxiv_2301_07448.not_thm_4_1_iii_to_ii` (`GroupCounterexamples.lean`) refute the unrestricted local-to-global converses. Sound directions (`thm_4_1_i_iff_ii`, `thm_4_1_i_to_iii`, `thm_4_1_ii_to_iv`, `thm_4_1_iii_to_iv`), the literal Theorem 4.1(i) characterization `obliqueTGDualExists_iff_continuousFrames_reproducing`, and the sharp uniform-bound four-way equivalence `Papers.arxiv_2301_07448.thm_4_1_repaired_tfae` (`GroupApplication.lean`) are proved.
* **Omitted downstream results:** The unrestricted implications `(iv) -> (iii)` and `(iii) -> (ii) / (i)` of Theorem 4.1 are not formalized.

### 5. Theorem 4.2 (`main.tex:996-1027`): Unrestricted Local Converse and Translation Index

* **Compiled source location (`arXiv:2301.07448v1`):** `Eq. (4.3)`, `main.tex:1011`, and `main.tex:1013-1026`.
* **Mathematical observation:**
  1. **Unrestricted local converse (`Eq. (4.3)`, `main.tex:1013-1026`):** Part (ii) inherits the Theorem 1.2(ii) failure on `(Multiplicative ℝ, μℝ, Γℤ)` under all standing group hypotheses when the Zak-fiberwise infimum cosine angles are positive a.e. without a uniform positive lower bound `δ > 0`.
  2. **Translation index (`main.tex:1011`):** The global reproducing formula prints `f = ∑_{γ ∈ Γ} ∑_{i=1}^r ⟨f, L_γ f'_i⟩ L_{γ'} f_i` with unbound `γ'`; the intended term is `L_γ f_i`.
* **Formal disproofs, sound results & repair:** `Papers.arxiv_2301_07448.not_thm_4_2_local_converse`, `Papers.arxiv_2301_07448.not_thm_4_2_local_converse_all`, and `Papers.arxiv_2301_07448.thm_4_2_local_converse_counterexample` (`GroupCounterexamples.lean`) refute the unrestricted pointwise Zak-fiberwise local converse. All global results (`thm_4_2_global_forward`, `thm_4_2_global`, `thm_4_2_global_iff`, `thm_4_2_global_to_local`), the local forward implication (`thm_4_2_local_forward`), `Papers.arxiv_2301_07448.thm_4_2_global` (with `L_γ f_i`), and the sharp uniform-bound local converse `Papers.arxiv_2301_07448.thm_4_2_local_converse_uniform` (`GroupRieszApplication.lean`) are proved, alongside the explicit non-abelian group witness `Papers.arxiv_2301_07448.thm_4_2_nonabelian_witness` on `DihedralGroup 3` (`V ≠ W`, `R(V, W) = R(W, V) = 2⁻¹`).
* **Omitted downstream results:** The unrestricted pointwise local Zak-fiberwise converse of Theorem 4.2(ii) is not formalized.

### 6. Mild Domain Generalizations

* **Proposition 2.3 (`main.tex:674-681`) and Theorem 1.1 (`main.tex:234-240`):** Proposition 2.3 assumes equal generator cardinalities (`r`) for `A` and `A'`, whereas Theorem 1.1 starts with `m` and `n` generators and passes to a common cardinality `r`. Our formalization proves `prop_2_5_isObliqueMGDual` for equal finite `ι` and bridges arbitrary finite `ι, κ` via zero-padding (`padFamily`) in `InfimumCharacterization.lean`.
* **Proposition 2.5 (`main.tex:743-757`):** The finite-measure assumption `μ_X(X) < ∞` at `main.tex:744` is unnecessary; `prop_2_7_obliqueDualConstruction` (`ObliqueDualConstruction.lean`) holds for any `σ`-finite measure space `(X, μ_X)`.

## Architecture & Module Map

### Supporting General-Purpose Modules (`PaperLib/`)

* `PaperLib/Analysis/InnerProductSpace/InfimumCosineAngle.lean`: `Submodule.infCosineAngle`, `Submodule.supCosineAngle`, Pythagorean duality, `Submodule.restrictedOrthogonalProjEquiv`, oblique direct-sum 4-way TFAE, symmetry `infCosineAngle_comm_of_pos`, and 2D asymmetry witness `exists_infCosineAngle_ne_comm_euclideanFinTwo`.
* `PaperLib/MeasureTheory/Group/BorelFundamentalDomain.lean`: Mackey's Borel fundamental domain `MeasureTheory.borelFundamentalDomain`, measurable right-coset section `borelRightCosetSection`, coordinate map `borelRightCosetCoord`, quotient measure `rightCosetMeasure`, and measure-preserving Fubini decomposition `borelRightCosetMeasurableEquiv`.
* `PaperLib/Analysis/HarmonicAnalysis/GroupZakTransform.lean`: discrete Pontryagin dual point separation, character Hilbert basis `PontryaginDual.dualEvalHilbertBasis`, `L¹` Parseval determining theorem, vector-valued Plancherel isomorphism, and unitary group Zak transform `MeasureTheory.groupZakTransform` intertwining left translations with multiplication operators.

### Paper Modules (`Papers/arxiv-2301.07448/`)

All declarations reside strictly inside `namespace Papers.arxiv_2301_07448` under `Papers/arxiv_2301_07448/`.

| Module | Paper Coverage (`main.tex`) | Key Declarations |
|---|---|---|
| `Papers/arxiv_2301_07448/` | Umbrella entry | Re-exports all 12 paper modules |
| `Defs.lean` | §1–§2 (`MIOpDefn`, `Parsevaldeter`, `ED`, `framedefn`, `cont.canonical`, `MG-dual`, `ft`, `Pointwise-Inf`) | `IsMultiplicationInvariant`, `IsParsevalDetermining`, `parsevalFourier`, `mgSystem`, `mgSpace`, `rangeFunction`, `mgSupport`, `IsContinuousBessel`, `IsContinuousFrame`, `IsAlternateMGDual`, `IsObliqueMGDual`, `IsMGDualFrame`, `gramOp`, `mixedGramOp`, `rangeProjLp`, `infCosineAngle_mgSpace_eq_essInf` |
| `CounterexampleModels.lean` | Concrete harmonic-analysis models | `isParsevalDetermining_dualEvalLp`, `separableSpace_lp_haarProb`, `separableSpace_HCoset`, `XDual`, `μDual`, `HCoset`, `dFun`, `A_e₀`, `B_rot`, `not_exists_local_reproducing_dFun`, `not_exists_local_biorthogonal_dFun`, `exists_local_frames_reproducing_sqrt_dFun` |
| `ObliqueDuals.lean` | Prop 2.1–2.4 (`BesselCharrecterisation`, `AlternateDual`, `Oblique-Dual`, `ObliqueDecomp`) | `matrix_pinv_eq_hermitianPseudoInverse_mul`, `measurable_matrix_pinv`, `prop_2_3_inner_synthesisCLM_analysisCLM`, `prop_2_4_isAlternateMGDual_tfae`, `prop_2_5_isObliqueMGDual`, `prop_2_6_obliqueDecomp_tfae` |
| `ObliqueDualConstruction.lean` | Prop 2.5 (`Oblique-Dual-Construction`, `dualisation`) & Prop 2.4 typo | `obliqueDualFun`, `memLp_obliqueDualFun`, `obliqueDualFamily`, `prop_2_7_rangeFunction_ae`, `prop_2_7_isContinuousFrame`, `prop_2_7_obliqueDualConstruction`, `prop_2_6_literal_typo_counterexample`, `exists_nondegenerate_prop_2_7_witness` |
| `RieszBiorthogonal.lean` | Thm 1.2 (`Result-II`, global & local) | `lpTopToTwo`, `hilbertBasis_of_isParsevalDetermining`, `thm_1_4_global_forward`, `thm_1_4_global`, `thm_1_4_global_iff`, `thm_1_4_global_iterated_reproducing`, `isRieszSequence_ae_of_isRieszSequence_mgSystem`, `biorthogonal_ae_of_mgSystem`, `thm_1_4_local_forward`, `thm_1_4_local_converse_counterexample`, `not_thm_1_4_local_converse`, `thm_1_4_local_converse_uniform` |
| `RieszWitnesses.lean` | Thm 1.2 universal refutation & non-vacuity witness | `not_thm_1_4_local_converse_all`, `exists_nondegenerate_thm_1_4_witness` |
| `InfimumCharacterization.lean` | Thm 1.1 (`Result-I`) | `padFamily`, `parsevalNormFamily`, `ObliqueMGDualExists`, `obliqueMGDualExists_iff_continuousFrames_reproducing`, `LocalFramesReproducingExists`, `UniformLocalFramesReproducingExists`, `thm_1_3_i_iff_ii`, `thm_1_3_i_to_iii`, `thm_1_3_ii_to_iv`, `thm_1_3_iii_to_iv`, `thm_1_3_iv_not_to_iii`, `not_thm_1_3_iv_to_iii`, `thm_1_3_iii_not_to_ii`, `not_thm_1_3_iii_to_ii`, `thm_1_3_repaired_tfae`, `exists_nondegenerate_obliqueDual_witness` |
| `GroupTranslation.lean` | §4 (`Application`) native setup | `IsTranslationInvariant`, `tgSystem`, `tgSpace`, `IsAlternateTGDual`, `IsObliqueTGDual`, `ObliqueTGDualExists` |
| `GroupZakBridges.lean` | §4 Zak intertwining | `zakRangeFunction`, `groupZakTransform_tgSystem`, `map_tgSpace_groupZakTransform`, `infCosineAngle_tgSpace`, `isAlternateTGDual_iff_isAlternateMGDual`, `isObliqueTGDual_iff_isObliqueMGDual`, `obliqueTGDualExists_iff_obliqueMGDualExists` |
| `GroupApplication.lean` | Thm 4.1 | `ZakLocalFramesReproducingExists`, `ZakUniformLocalFramesReproducingExists`, `obliqueTGDualExists_iff_continuousFrames_reproducing`, `thm_4_1_i_iff_ii`, `thm_4_1_i_to_iii`, `thm_4_1_ii_to_iv`, `thm_4_1_iii_to_iv`, `thm_4_1_repaired_tfae` |
| `GroupRieszApplication.lean` | Thm 4.2 | `thm_4_2_global_forward`, `thm_4_2_global`, `thm_4_2_global_iff`, `thm_4_2_global_to_local`, `thm_4_2_local_forward`, `thm_4_2_local_converse_uniform` |
| `GroupCounterexamples.lean` | Thm 4.1/4.2 counterexamples & non-abelian witness | `thm_4_1_iv_not_to_iii`, `not_thm_4_1_iv_to_iii`, `thm_4_1_iii_not_to_ii`, `not_thm_4_1_iii_to_ii`, `thm_4_2_local_converse_counterexample`, `not_thm_4_2_local_converse`, `not_thm_4_2_local_converse_all`, `thm_4_2_nonabelian_witness` |
