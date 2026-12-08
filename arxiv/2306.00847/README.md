# Formalization of `arXiv:2306.00847`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization of Taehyeong Kim, *On a Kurzweil type theorem via ubiquity* (`arXiv:2306.00847v2`, updated 2024-01-27; `arXiv:2306.00847v1` submitted 2023-06-01; *Acta Arithmetica* 2024, DOI: `https://doi.org/10.4064/aa230609-27-1`), isolated inside `namespace Papers.arxiv_2306_00847` and proved purely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *On a Kurzweil type theorem via ubiquity*
- **Author(s)**: Taehyeong Kim
- **Copyright**: Copyright © 2023 Taehyeong Kim (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.00847 (`arXiv:2306.00847v2`, updated 2024-01-27; `arXiv:2306.00847v2` submitted 2023-06-01); DOI: https://doi.org/10.4064/aa230609-27-1; *Acta Arithmetica*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source article. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

Two intermediate proof-step assertions in `main.tex` require care as stated; the formalization includes explicit standard-Lean-axioms counterexamples alongside unconditional proofs of all main theorems:

1. **Scale shift from $2^{\ell_i}$ to $u_i$ in the proof of Theorem 1.3 (`main.tex:693, 738–740`, Section 4)**:
   In the proof of Theorem 1.3, the paper defines $u_i = \frac{1}{2}(\varepsilon^{-m} + 1) 2^{\ell_i}$ along the $\varepsilon$-return sequence $L(\varepsilon) = \{\ell_i\}$ and asserts without further hypothesis that $\sum_{i=1}^\infty \psi(u_i)^s / \rho(u_i)^m$ and $\sum_{i=1}^\infty \psi(2^{\ell_i})^s / \rho(2^{\ell_i})^m$ converge or diverge together. Whenever $0 < \varepsilon < 1$, we have $\frac{1}{2}(\varepsilon^{-m}+1) > 1$, so for sparse $\varepsilon$-return sequences and non-doubling decreasing weights $\psi$, $\sum_{i=1}^\infty 2^{\ell_i n}\psi(2^{\ell_i})^s = \infty$ can hold while $\sum_{i=1}^\infty \psi(u_i)^s / \rho(u_i)^m < \infty$ (`Papers.arxiv_2306_00847.sparse_scale_shift_counterexample` and `Papers.arxiv_2306_00847.actual_matrix_scale_shift_counterexample` in `ScaleShiftCounterexamples.lean`). Nevertheless, **Theorem 1.3 itself holds unconditionally as stated**: working directly at the exact dyadic scale $u_i = 2^{\ell_i}$, $l_i = \lfloor \frac{1}{36} 2^{\ell_i} \rfloor$, and $\rho(r) = \frac{\varepsilon}{2} r^{-n/m}$ yields local ubiquity (`Papers.arxiv_2306_00847.localUbiquity_exact_dyadic_of_returnSet_infinite`) and proves Theorem 1.3 unconditionally (`Papers.arxiv_2306_00847.kurzweil_nonSingular_hausdorffMeasure_eq` and `Papers.arxiv_2306_00847.exists_returnSet_kurzweil_hausdorffMeasure_eq_of_isNonSingularMatrix` in `ExactMain.lean`). In addition, `ReturnUbiquity.lean` formalizes Section 4's exact $\rho(r) = c_2 r^{-n/m}$ local ubiquity (`Papers.arxiv_2306_00847.localUbiquity_of_returnSet_infinite`, using the fact that closed-ball boundaries have zero Haar measure on `(ℝ ⧸ ℤ)ᵐ`), and `MainTheorems.lean` also proves Theorem 1.3 under upper-scale divergence, scale-doubling weights, and dense return sets (`L(\varepsilon) = \mathbb{Z}_{\ge 1}`).

2. **Annulus overlap in $W_A(\psi) = \limsup_{i\to\infty} \Delta_l^u(\psi, i)$ (`main.tex:583–594`, Subsection 3.1)**:
   Subsection 3.1 assumes only that $l = \{l_i\}$ and $u = \{u_i\}$ are positive increasing sequences with $l_i < u_i$ and $\lim_{i\to\infty} l_i = \infty$, and writes $W_A(\psi) = \limsup_{i\to\infty} \Delta_l^u(\psi, i)$. When $u_i < l_{i+1}$ infinitely often (e.g., for sparse $\varepsilon$-return sequences with $\ell_{i+1} \ge \ell_i + 2$), integer vectors $\mathbf{q} \in \mathbb{Z}^n$ with $\|\mathbf{q}\| \in (u_i, l_{i+1}]$ lie in no annulus $(l_j, u_j]$, so $W_A(\psi)$ can strictly contain $\limsup_{i\to\infty} \Delta_l^u(\psi, i)$ (`Papers.arxiv_2306_00847.limsup_dyadicAnnulusBallUnion_ne_torusPsiApproximableSet_counterexample` in `ExactMain.lean`). The unconditional inclusion $\limsup_{i\to\infty} \Delta_l^u(\psi, i) \subseteq W_A(\psi)$ (`Papers.arxiv_2306_00847.limsup_dyadicAnnulusBallUnion_subset_torusPsiApproximableSet` in `UbiquityCore.lean`) holds for all such sequences and suffices for Theorem 3.2, while equality holds whenever consecutive annuli eventually overlap ($l_{i+1} \le u_i$ eventually; `Papers.arxiv_2306_00847.torusPsiApproximableSet_eq_limsup_dyadicAnnulusBallUnion`).

## Module Architecture

- `Papers/arxiv_2306_00847/`: Umbrella entrypoint re-exporting all 13 submodules.
- `Papers/arxiv_2306_00847/Basic.lean`: Torus projection `torusProj`, integer distance `distIntVec`, normalized Haar measure `torusMeasure` and small-ball volumes, `ψ`-approximable sets `psiApproximableSet` / `torusPsiApproximableSet`, cube–torus Hausdorff measure comparison, matrix Diophantine classes (`IsBadlyApproximableMatrix`, `IsSingularMatrix`, `IsNonSingularMatrix`), `ε`-return sets/sequences (`returnSet`, `returnSeq`, Remark 1.2(1)), and inhomogeneous badly approximable target sets (`badApproxSetDelta`, `badApproxSet`).
- `Papers/arxiv_2306_00847/HausdorffCantelli.lean`: Hausdorff–Cantelli lemma (`hausdorffMeasure_limsup_eq_zero_of_summable_diam`, Lemma 2.1) and the convergent Hausdorff measure bound (`hausdorffMeasure_torusPsiApproximableSet_eq_zero`, `hausdorffMeasure_psiApproximableSet_eq_zero`, Section 2).
- `Papers/arxiv_2306_00847/TransferenceAndWeyl.lean`: Maximal transpose rank (`HasMaximalTransposeRank`) for non-singular matrices and Weyl-type uniform distribution on `(ℝ ⧸ ℤ)ᵐ` (`weyl_exp_sum_tendsto_zero`, `weyl_uniform_distribution_ball`, `weyl_uniform_distribution_ball'`, Proposition 3.5).
- `Papers/arxiv_2306_00847/TransferencePrinciple.lean`: Cassels' inhomogeneous transference principle (`cassels_transference`, Theorem 3.3) and its specialization at `ε`-return scales (`return_scale_transference`, Corollary 3.4).
- `Papers/arxiv_2306_00847/UbiquityCore.lean`: Dyadic annulus ball unions (`dyadicAnnulusBallUnion`, `dyadicAnnulusUbiquityUnion`), local ubiquity (`IsLocallyUbiquitous`), `u`-regularity (`IsURegular`), Ahlfors regularity of `torusMeasure`, and the positive `lim sup` full-torus-measure theorem (`torusMeasure_torusPsiApproximableSet_eq_one_of_limSup_pos`).
- `Papers/arxiv_2306_00847/UbiquityAndMain.lean`: Mass Transference Principle reduction (`hausdorffMeasure_psiApproximableSet_eq_of_torusMeasure_rpow_eq_one`) and the `lim sup > 0` BDV06 Hausdorff measure criterion (`bdv_local_ubiquity_full_measure`, Subsection 3.1).
- `Papers/arxiv_2306_00847/LocalUbiquityDivergence.lean`: Chung–Erdős second-moment density lower bound and the full series-divergence local ubiquity theorem (`torusMeasure_torusPsiApproximableSet_eq_one_of_not_summable`, `bdv_local_ubiquity_full_measure_of_not_summable`, `bdv_local_ubiquity_torus_full_measure_of_not_summable`, Theorem 3.2).
- `Papers/arxiv_2306_00847/ExactMain.lean`: Exact-dyadic local ubiquity (`localUbiquity_exact_dyadic_of_returnSet_infinite`), unconditional Theorem 1.3 (`kurzweil_nonSingular_hausdorffMeasure_eq`, `exists_returnSet_kurzweil_hausdorffMeasure_eq_of_isNonSingularMatrix`), `lim inf` characterization of `IsBadlyApproximableMatrix` (`isBadlyApproximableMatrix_iff_liminf_pos`), Subsection 3.1 annulus-overlap counterexample (`limsup_dyadicAnnulusBallUnion_ne_torusPsiApproximableSet_counterexample`), and a `2 × 2` badly approximable witness (`witness_badlyApproximable_2x2`).
- `Papers/arxiv_2306_00847/ReturnUbiquity.lean`: Section 4 local ubiquity setup (`returnUbiquityConst`, `returnUbiquityFn`, `returnUpperSeq`, `returnLowerSeq`) and exact-constant local ubiquity along `L(ε)` (`localUbiquity_of_returnSet_infinite`, Theorem 4.1).
- `Papers/arxiv_2306_00847/ScaleShiftCounterexamples.lean`: Formal counterexamples to the unguarded `2^{ℓ_i} ↦ u_i` scale-shift proof step at `main.tex:738–740` (`sparse_scale_shift_counterexample`, `actual_matrix_scale_shift_counterexample`).
- `Papers/arxiv_2306_00847/Counterparts.lean`: Inhomogeneous and uniform homogeneous Diophantine exponents (`inhomogExponent`, `uniformHomogExponent`), best approximation sequences (`IsBestApproxSeq`, `exists_isBestApproxSeq`), the sequence `γ_k` (`counterGamma`), avoidance inclusion (`avoidanceSet_subset_badApproxSetDelta`, Proposition 5.1), counterpart full-measure theorem (`volume_badApproxSetDelta_eq_one_of_summable_counterGamma`, Theorem 1.7), and Remark 1.8(1)–(2).
- `Papers/arxiv_2306_00847/MainTheorems.lean`: Upper-scale/doubling/dense-return corollaries of Theorem 1.3, zero-measure of `Bad_A(δ)` and `Bad_A` (`volume_badApproxSetDelta_eq_zero_of_isNonSingularMatrix`, `volume_badApproxSet_eq_zero_of_isNonSingularMatrix`, Corollary 1.4), Cauchy condensation (`summable_dyadic_iff_summable_nat`), Kurzweil's Hausdorff and Lebesgue zero–one laws (`kurzweil_badlyApproximable_hausdorff_zero_one_law`, `kurzweil_convergent_hausdorffMeasure_eq_zero`, Corollary 1.6; `kurzweil_lebesgue_zero_one_law`, Theorem 1.1), and Theorem 1.7 headline re-exports (`counterpart_badApproxSetDelta_full_volume`, `counterpart_badApproxSet_full_volume`, `exists_bestApproxSeq_counterpart_full_volume`).
- `Papers/arxiv_2306_00847/Witnesses.lean`: Unconditional non-degenerate joint-hypothesis witnesses for Theorem 1.7 and Remark 1.8 (`witness_counterpart_summable_counterGamma`), Theorem 1.1, Theorem 1.3, Corollary 1.4, Corollary 1.6, Theorem 3.2, Proposition 3.5, and Theorem 4.1 (`witness_joint_kurzweil_theorems`), and Theorem 3.3 / Corollary 3.4 (`witness_cassels_and_return_transference`).

## Source-to-Lean Theorem Correspondence

| Source Reference (`main.tex`) | Lean Declaration | Module |
| --- | --- | --- |
| Theorem 1.1 (Section 1, lines 434–443) | `kurzweil_lebesgue_zero_one_law` | `MainTheorems.lean` |
| Remark 1.2(1) (Section 1, line 466) | `isBadlyApproximableMatrix_iff_exists_returnSet_eq_Ici` | `Basic.lean` |
| Theorem 1.3 (Section 1, lines 472–477) | `kurzweil_nonSingular_hausdorffMeasure_eq`, `exists_returnSet_kurzweil_hausdorffMeasure_eq_of_isNonSingularMatrix` | `ExactMain.lean` |
| Theorem 1.3 variants (Sections 1 & 4, lines 472–477, 731–741) | `kurzweil_nonSingular_hausdorffMeasure_eq_of_not_summable_upperScale`, `..._realUpperScale`, `..._of_doubling`, `..._of_dense_returnSet` | `MainTheorems.lean` |
| Corollary 1.4 (Section 1, lines 481–483) | `volume_badApproxSetDelta_eq_zero_of_isNonSingularMatrix`, `volume_badApproxSet_eq_zero_of_isNonSingularMatrix` | `MainTheorems.lean` |
| Corollary 1.6 (Section 1, lines 493–508) | `kurzweil_badlyApproximable_hausdorff_zero_one_law`, `kurzweil_convergent_hausdorffMeasure_eq_zero` | `MainTheorems.lean` |
| Theorem 1.7 (Sections 1 & 5, lines 526–532, 787–789) | `volume_badApproxSetDelta_eq_one_of_summable_counterGamma`, `counterpart_badApproxSetDelta_full_volume`, `counterpart_badApproxSet_full_volume` | `Counterparts.lean`, `MainTheorems.lean` |
| Remark 1.8 (Section 1, lines 534–543) | `isSingularMatrix_transpose_of_summable_counterGamma`, `summable_counterGamma_of_uniformHomogExponent_gt` | `Counterparts.lean` |
| Lemma 2.1 (Section 2, lines 554–559) | `hausdorffMeasure_limsup_eq_zero_of_summable_diam` | `HausdorffCantelli.lean` |
| Section 2 convergent bound (lines 561–582) | `hausdorffMeasure_torusPsiApproximableSet_eq_zero`, `hausdorffMeasure_psiApproximableSet_eq_zero` | `HausdorffCantelli.lean` |
| Theorem 3.2 (Subsection 3.1, lines 617–623) | `bdv_local_ubiquity_full_measure`, `bdv_local_ubiquity_full_measure_of_not_summable`, `bdv_local_ubiquity_torus_full_measure_of_not_summable` | `UbiquityAndMain.lean`, `LocalUbiquityDivergence.lean` |
| Theorem 3.3 (Subsection 3.2, lines 629–641) | `cassels_transference` | `TransferencePrinciple.lean` |
| Corollary 3.4 (Subsection 3.2, lines 643–648) | `return_scale_transference` | `TransferencePrinciple.lean` |
| Proposition 3.5 (Subsection 3.3, lines 661–666) | `weyl_uniform_distribution_ball`, `weyl_uniform_distribution_ball'` | `TransferenceAndWeyl.lean` |
| Theorem 4.1 (Section 4, lines 698–729) | `localUbiquity_of_returnSet_infinite` | `ReturnUbiquity.lean` |
| Proposition 5.1 (Section 5, lines 755–785) | `avoidanceSet_subset_badApproxSetDelta` | `Counterparts.lean` |

## Verification

All modules build cleanly with zero `sorry`s, zero linter warnings, and strictly standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

```bash
lake build
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2306_00847
```
