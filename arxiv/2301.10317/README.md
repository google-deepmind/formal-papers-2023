# A Direct Reduction from the Polynomial to the Adversary Method

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Aleksandrs Belovs, *"A Direct Reduction from the Polynomial to the Adversary Method"* (`arXiv:2301.10317`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *A Direct Reduction from the Polynomial to the Adversary Method*
- **Author(s)**: Aleksandrs Belovs
- **Copyright**: Copyright © 2023 Aleksandrs Belovs (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.10317 (`arXiv:2301.10317v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Module Structure

All declarations live in `namespace Papers.arxiv_2301_10317` under [`Papers/arxiv_2301_10317/`](Papers/arxiv_2301_10317/):

- [`Preliminaries.lean`](Papers/arxiv_2301_10317/Preliminaries.lean): Section 2 (`sec:prelim`) partial assignments, finite measures and probability distributions, amplitude vectors `δ_μ`, Gram-preserving isometry (`lem:isometry`), coordinate-masking norm bound (`prp:trick`), fidelity inequality (`eqn:tau`), and unconditional proofs of the worst-case negative-weight adversary bound (`thm:adv`) and distributional adversary bound (`thm:advDistrib`) for `Cslib.Quantum.runValue` and `Cslib.Quantum.run`.
- [`DualPolynomials.lean`](Papers/arxiv_2301_10317/DualPolynomials.lean): Section 2 (`sec:prelim`) and Appendix A (`app:LP`) dual polynomials, equivalence of Fourier and assignment orthogonality (`eqn:dual2`), LP duality for total functions (`thm:dualTotal`) and partial Boolean functions (`thm:dualPartial`), Beals et al.'s polynomial method (`defn:approx`, `thm:approx`), and Proof 1 of Theorem 1 (`thm:identically`).
- [`DeltaDecomposition.lean`](Papers/arxiv_2301_10317/DeltaDecomposition.lean): Section 3 (`sec:delta`) `Δ`-decomposition of `ℝ^X`, assignment vectors `v_α`, subspaces `Π_{≤ k}` and `Π'_{≤ k}`, Claims 10–12 (`clm:Pi`, `clm:PiPrim`, `clm:standard`), uniform Kronecker-product example (`main.tex:506-514`), and the standard adversary operator (`eqn:standard`, `eqn:standardGamma'`).
- [`AdversaryConstruction.lean`](Papers/arxiv_2301_10317/AdversaryConstruction.lean): Section 4 (`sec:2sets`) Gram-preserving binding operator `W`, Claim 13 (`clm:WPrim`), adversary matrix `Γ = ∑_{k < m} W_{≤ k}` (`eqn:identicalGamma`), Proposition 14 (`prp:nuGammamu`), and Proof 2 of Theorem 1 (`thm:identically`).
- [`PolynomialReduction.lean`](Papers/arxiv_2301_10317/PolynomialReduction.lean): Section 5 (`sec:polynomial`) direct reduction from dual polynomials to distributional adversary bounds for total (`sec:total`) and partial (`sec:partial`) functions, restriction to the usual worst-case adversary matrix `Γ = Γ̃[X, Y]` (`sec:usual`), direct bridges to `Cslib.Quantum.generalAdversary` (`ADV±`) and `Cslib.QueryComplexity.approxDegree` (`adeg_{1/3}(f) ≤ 8 · ADV±(f)`), and an intended-domain non-vacuity witness on 3-bit parity.

## Source Mapping

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2301_10317` |
| :--- | :--- |
| Theorem 1 (`thm:identically`, L231–240; Proof 1 L442–461; Proof 2 L590–658) | `identically_query_lower_bound_via_dual_poly`, `identically_query_lower_bound_via_adversary`, `identically_query_lower_bound_via_adversary_bool` |
| Lemma 2 (`lem:isometry`, L294–299) | `exists_linearIsometryEquiv_span_of_inner_eq` |
| Theorem 3 (`thm:adv`, L318–321) | `general_adversary_bound` |
| Proposition 4 (`prp:trick`, L335–339) | `norm_deltaMaskBy_le_two_mul`, `norm_deltaMaskBy_le_of_bool` |
| Theorem 5 (`thm:advDistrib`, `eqn:tau`, L346–369) | `distributional_adversary_bound`, `distributional_adversary_bound_run`, `tau_le_one_sub_sq_div_eight` |
| Equation (`eqn:dual2`, L387–390) | `isOrthogonalLowDegree_iff_sum_agrees_eq_zero` |
| Theorem 6 (`thm:dualTotal`, L393–401; App. A.1 L873–904) | `dualTotal_exists_opt`, `dualTotal_sInf_eq_sSup` |
| Definition 7 (`defn:approx`, L405–412) | `ApproxPartial` |
| Theorem 8 (`thm:approx`, L415–418) | `approxPartial_of_quantum_algorithm` |
| Theorem 9 (`thm:dualPartial`, L421–435; App. A.2 L906–962) | `dualPartial_exists_opt`, `dualPartial_sInf_eq_max_sSup`, `dualPartial_max_zero_necessary` |
| Claim 10 (`clm:Pi`, L486–489) | `piLeSubmodule_mono`, `piLeSubmodule_n_eq_span_pos`, `piLeSubmodule_n_eq_top`, `piLeSubmodule_n_counterexample` |
| Uniform Kronecker example (L506–514) | `uniform_piLeMat_eq_sum_kron`, `uniform_piLayerMat_eq_sum_kron` |
| Claim 11 (`clm:PiPrim`, L529–537) | `piLePrimSubmodule_mono`, `piLeSubmodule_le_piLePrimSubmodule`, `piLePrimSubmodule_le_piLeSubmodule`, `deltaMaskBy_piLePrimMat_eq_zero` |
| Standard adversary & Claim 12 (`eqn:standard`, `eqn:standardGamma'`, `clm:standard`, L564–577) | `standardAdvOp_eq_sum_layers`, `norm_standardAdvMat`, `standardAdvMat_agreesOnDelta`, `norm_standardDiffOp_le_one`, `norm_standardDiffMat_eq_one` |
| Claim 13 (`clm:WPrim`, L635–638) | `deltaMaskBy_bindingLePrimMat_eq_zero` |
| Proposition 14 (`prp:nuGammamu`, L664–671) | `adversaryMatOf_mulVec_deltaVec`, `inner_deltaVec_adversaryMatOf`, `norm_adversaryMatOf`, `adversaryMatOf_norm_and_singular_vectors` |
| Section 5.1 (`sec:total`, L690–758) | `totalMu_totalNu_isProbDist`, `totalMu_totalNu_indistinguishable`, `total_dualPoly_distributional_lower_bound`, `total_inapprox_distributional_lower_bound` |
| Section 5.2 (`sec:partial`, L759–813) | `partialMass_bounds`, `partialMu_partialNu_isProbDist`, `partialMu_sub_partialNu_ge_half`, `partial_dualPoly_distributional_lower_bound` |
| Section 5.3 (`sec:usual`, L814–855) | `norm_submatrix_ge_quarter_of_singular_vec`, `partial_dualPoly_to_usual_adversary_matrix`, `partial_dualPoly_le_generalAdversary`, `approxDegree_le_eight_mul_generalAdversary` |

## Upstream Declarations Reused

- **Quantum query complexity (`CslibFrontier`)**: `Cslib.Quantum.ValueState`, `Cslib.Quantum.valueOracle`, `Cslib.Quantum.runValue`, `Cslib.Quantum.phaseStep`, `Cslib.Quantum.runValue_phaseStep`, `Cslib.Quantum.State`, `Cslib.Quantum.run`, `Cslib.Quantum.measureProb`, `Cslib.Quantum.querySlice`, `Cslib.Quantum.projOutcomes`, `Cslib.Quantum.measureProb_run_mem_lowDegree`, `Cslib.Quantum.diffMatrix`, `Cslib.Quantum.maxDiffNorm`, `Cslib.Quantum.IsAdversaryMatrix`, `Cslib.Quantum.generalAdversary`, `Cslib.Quantum.le_generalAdversary`.
- **Boolean analysis & approximate degree (`CslibFrontier`)**: `Cslib.BitString`, `Cslib.BooleanFunction`, `Cslib.BitString.chi`, `Cslib.BitString.lowDegree`, `Cslib.BitString.signSpan`, `Cslib.BitString.lowDegree_eq_signSpan`, `Cslib.BitString.sum_powerset_chi_mul_chi`, `Cslib.BitString.fourierCoeff`, `Cslib.BitString.PartialAssignment`, `Cslib.QueryComplexity.approxDegree`.
- **Linear programming & matrix norms (`CslibFrontier`, `Mathlib`)**: `Matrix.exists_isGreatest_isLeast_dotProduct`, `Matrix.exists_isGreatest_of_bddAbove`, `Matrix.dotProduct_eq_dotProduct_iff_of_mulVec_le`, `Matrix.abs_sum_mul_le_l2_opNorm`, `Matrix.Norms.L2Operator`, `Submodule.starProjection`.

## Formalization Notes

1. **Support hypothesis in Claim 10 (`clm:Pi`, `main.tex:486–489`, `arXiv:2301.10317`)**: Claim 10 states `Π_{≤ n} = ℝ^X` for an arbitrary nonnegative measure `μ` on `X`. When `μ_x = 0` at some `x ∈ X`, the vector `v_α = √(μ_x) |x⟩` vanishes for the full assignment `α` corresponding to `x`, so `|x⟩ ∉ Π_{≤ n}` (indeed `Π_{≤ n} = span { |x⟩ | μ_x > 0 }`, proved in `piLeSubmodule_n_eq_span_pos`). A compiling counterexample with a probability distribution on `X = {0, 1}^1` is given in `Papers.arxiv_2301_10317.piLeSubmodule_n_counterexample`, and the full-support statement (`∀ x, 0 < μ x`) is proved in `piLeSubmodule_n_eq_top`. No downstream result in Sections 3–5 depends on `Π_{≤ n} = ℝ^X`.
2. **Upper summation limit in Section 4 (`main.tex:653–654`, `arXiv:2301.10317`)**: In the inline display following (`eqn:identicalGamma`), the paper writes `Γ ↦^{Δ_1} ∑_{k = 0}^m (W_{≤ k} - W'_{≤ k})` with upper index `m` rather than `m - 1`, whereas `Γ = ∑_{k = 0}^{m - 1} W_{≤ k}` (`eqn:identicalGamma`) and (`eqn:standardGamma'`) sum over `0 ≤ k ≤ m - 1`. Including the `k = m` term leaves `-Δ_1 ∘ W_{≤ m}`, which is nonzero in general; `Papers.arxiv_2301_10317.adversaryMat_agreesOnDelta_succ_counterexample` exhibits a compiling counterexample on disjoint even/odd parity sets in `{0, 1}^3` with `m = 1` and uniform distributions. Replacing the upper limit by `m - 1` (`adversaryMatOf_agreesOnDelta`) makes the argument exact and completes Proof 2 of Theorem 1.
