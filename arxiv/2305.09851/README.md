# Convergence of Commutator of Linear Integral Operators with Separable Kernel (`arXiv:2305.09851`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Domingos Djinja, Sergei Silvestrov, and Alex Behakanira
Tumwesigye, *Convergence of commutator of linear integral operators with separable kernel
representing monomial covariance type commutation relations in $L_p$* (`arXiv:2305.09851v1`).

## Formalization Notes

Four statement discrepancies in `arXiv:2305.09851v1` are documented with compiling `L²(ℝ)`
counterexamples and amended theorems in `## Formalization Notes`.

# Statement Discrepancies & Formalization Notes for arXiv:2305.09851v1

All references below are to the compiled LaTeX source `main.tex`
(`arXiv:2305.09851v1`, strictly before `\end{document}`, excluding `%`-commented lines). Each
item is accompanied by a compiling Lean counterexample on genuine `L^2(ℝ, volume)` separable-kernel
operators satisfying every standing and local hypothesis of the paper, together with the repaired
statement proved in Lean.

---

## Source & Attribution

- **Title**: *Convergence of commutator of linear integral operators with separable kernel
  representing monomial covariance type commutation relations in $L_p$*
- **Author(s)**: Domingos Djinja, Sergei Silvestrov, and Alex Behakanira Tumwesigye
- **Copyright**: Copyright © 2023 Domingos Djinja, Sergei Silvestrov, and Alex Behakanira
  Tumwesigye (retained under the Creative Commons license below).
- **Source**: [https://arxiv.org/abs/2305.09851](https://arxiv.org/abs/2305.09851)
  (`arXiv:2305.09851v1`, `main.tex`).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: The original source work is provided under `CC BY 4.0` without
  warranties of any kind (see Section 5 of the
  [CC BY 4.0 legal code](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules under `Papers/arxiv-2305.09851/`,
  `Papers/arxiv_2305_09851/`, `Papers/arxiv-2305.09851/README.md`, and
  `## Formalization Notes` are an AI-generated formalization adapted from the source
  preprint, translating its mathematical definitions, theorem statements, and proofs into Lean 4
  (with statement repairs documented in `## Formalization Notes`). No endorsement by or affiliation
  with the original authors or copyright holders is implied.

## Coverage

All compiled lemmas, propositions, theorems, corollaries, and formalizable remarks from
`main.tex` (`arXiv:2305.09851v1`, Sections 2–4) are formalized on
canonical `MeasureTheory.Lp ℝ p μ` Banach spaces (`1 ≤ p ≤ ∞`) over general `σ`-finite measure
spaces `(X, μ)` and `(ℝ, volume)`, with zero `sorry`s and no open-conjecture hypotheses. Four
statement discrepancies in the source are documented in `## Formalization Notes` with compiling
`L²(ℝ)` counterexamples and sharp amended theorems.

## Mathematical Overview

1. **Preliminaries and Separable-Kernel Operators (`Preliminaries.lean`)**:
   - Defines the restricted integral pairing `Papers.arxiv_2305_09851.integralPairing`
     (`Q_Λ(u, v)`) and proves Lemma 1 (`Papers.arxiv_2305_09851.integralPairing_eq_iff` /
     `Papers.arxiv_2305_09851.integralPairing_eq_iff_restrict`) via injectivity of the `L^p`–`L^q`
     duality embedding `MeasureTheory.Lp.toDual`.
   - Builds finite-rank separable-kernel operators `Papers.arxiv_2305_09851.separableKernelCLM`
     on `Lp ℝ p μ` (`1 ≤ p ≤ ∞`) from `MeasureTheory.rankOneKernelCLM`, proves their a.e. integral
     action, Hölder operator-norm bound, composition formula, and exact product-measure a.e. kernel
     characterizations (`separableKernelCLM_eq_zero_iff_ae_prod` and
     `separableKernelCLM_eq_separableKernelCLM_iff_ae_prod`).
2. **Operator-Sequence Commutator Convergence (`OperatorConvergence.lean`)**:
   - Proves Lemmas 2 and 3 on commutator convergence of norm-convergent bounded linear operator
     sequences (`Papers.arxiv_2305_09851.tendsto_commutator_left_zero_iff_commute`,
     `Papers.arxiv_2305_09851.tendsto_commutator_right_zero_iff_commute`,
     `Papers.arxiv_2305_09851.tendsto_commutator_zero_iff_commute`) and the
     `EuclideanSpace ℝ (Fin 2)` counterexample of Remark 3.
3. **Iterated Powers and Polynomial Evaluation (`PolynomialPowers.lean`)**:
   - Defines the path weights `Papers.arxiv_2305_09851.kernelPathWeight`, proves the
     iterated-power formula `Papers.arxiv_2305_09851.separableKernelCLM_pow_succ_apply`, its a.e.
     kernel representation `coeFn_separableKernelCLM_pow_succ`, and the polynomial functional
     calculus `Papers.arxiv_2305_09851.aeval_separableKernelCLM_apply` for `Polynomial.aeval A F`.
4. **Two-Sided Polynomial Covariance Relations (`PolynomialCovariance.lean`)**:
   - Proves Theorem 1 (`Papers.arxiv_2305_09851.aeval_mul_eq_mul_aeval_separableKernelCLM_iff`)
     characterizing `H(A) B = B F(A)` across `X × (G_A ∩ G_B)`, `X × (G_A \ G)`, and
     `X × (G_B \ G)`, together with Remark 1 (equal domains) and Corollaries 1–3 (`AB = B F(A)`,
     `BA = H(A) B`, and `AB = δ B A^{d+1}`).
5. **Adjoint Duality, Commutator Formulas, and Witnesses (`PolynomialExamples.lean`)**:
   - Formalizes Remark 2 (`Papers.arxiv_2305_09851.mul_eq_mul_aeval_iff_dualMap`,
     `Papers.arxiv_2305_09851.integralPairing_separableKernelCLM_left`, and
     `Papers.arxiv_2305_09851.mul_eq_mul_aeval_iff_transposedKernel`), Proposition 1
     (`coeFn_mul_separableKernelCLM`, `coeFn_commutator_separableKernelCLM`, and
     `Papers.arxiv_2305_09851.prop1_literal_counterexample` for the `G_A ≠ G_B` pairing domain
     discrepancy), and concrete non-commuting `L²(ℝ)` witnesses.
6. **Interval Trigonometric Integrals and Operators (`TrigonometricIntegrals.lean`)**:
   - Computes `Papers.arxiv_2305_09851.trigSigma1` and `Papers.arxiv_2305_09851.trigSigma2` in
     closed form on `[α₁, β₁]`, proves the period orthogonality criterion
     `Papers.arxiv_2305_09851.integral_sin_mul_cos_eq_zero`, and builds
     `Papers.arxiv_2305_09851.trigKernelCLM` on `Lp ℝ p volume` (`1 ≤ p ≤ ∞`).
7. **Trigonometric Separable-Kernel Algebra and Norm Estimates (`TrigonometricKernels.lean`)**:
   - Proves the exact multiplication law `Papers.arxiv_2305_09851.trigKernelCLM_mul`,
     Proposition 2 (`trigKernelCLM_commutator`, `coeFn_trigKernelCLM_commutator`,
     `trigKernelCLM_commute_iff`), the unified Hölder norm estimate `norm_trigKernelCLM_le`,
     Remark 4's Schur estimate `norm_trigKernelCLM_le_schur`, and norm continuity
     `tendsto_trigKernelCLM`.
8. **Seven Trigonometric Non-Commuting Families (`FourierFamiliesA.lean`, `FourierFamiliesB.lean`, `FourierFamiliesC.lean`, `FourierFamiliesD.lean`)**:
   - Formalizes all seven trigonometric families satisfying `AB = δ B A²` (Theorems 2–8), including
     operator-norm convergence of `A_n`, `B_n`, and their commutators, parameter-space convergence
     along `𝓝[Λ] u₀`, concrete non-vacuity witnesses (`fam0_nonvacuous_witness`,
     `fam3_nonvacuous_witness`, `fam4_nonvacuous_witness`, `fam5_nonvacuous_witness`), and
     compiling `L²(ℝ)` counterexamples plus amended theorems for Theorems 3, 4, and 8.
9. **Unbounded-Domain Laurent-Kernel Family (`LaurentConvergence.lean`)**:
   - Proves `MemLp` of `I_{[α, ∞)}(t) / t` for `α > 0`, `1 < p ≤ ∞`, constructs
     `Papers.arxiv_2305_09851.laurentKernelA` and `Papers.arxiv_2305_09851.laurentKernelB`,
     proves Theorem 9 (`AB = δ B A² = 0`, commutator formula, operator-norm bounds, sequence
     convergence, and parameter-space convergence on `Λ = {(γ_{A,2}, γ_{B,2}, α) : 0 < α ≤ 1}`),
     and formalizes the boundary-closure behavior of the final Remark.

## Source-to-Lean Correspondence

| Paper Item (`main.tex`) | Lean Module | Key Declarations (`Papers.arxiv_2305_09851.*`) |
|:--- |:--- |:--- |
| Sec. 2, Eq. (2) (lines 227–230) | `Preliminaries.lean` | `integralPairing`, `integrableOn_mul_of_memLp`, `norm_integralPairing_le` |
| Sec. 2, Lemma 1 (lines 233–249) | `Preliminaries.lean` | `integralPairing_eq_iff_restrict`, `integralPairing_eq_iff` |
| Sec. 3, Eq. (3) & boundedness (lines 255–288) | `Preliminaries.lean` | `separableKernelCLM`, `coeFn_separableKernelCLM`, `norm_separableKernelCLM_le`, `separableKernelCLM_eq_separableKernelCLM_iff_ae_prod` |
| Sec. 3, iterated powers & `aeval` (lines 310–365) | `PolynomialPowers.lean` | `kernelPathWeight`, `separableKernelCLM_pow_succ_apply`, `coeFn_separableKernelCLM_pow_succ`, `aeval_separableKernelCLM_apply` |
| Sec. 3, Theorem 1 (lines 294–336) | `PolynomialCovariance.lean` | `aeval_mul_eq_mul_aeval_separableKernelCLM_iff` |
| Sec. 3, Remark 1 (lines 443–445) | `PolynomialCovariance.lean` | `aeval_mul_eq_mul_aeval_separableKernelCLM_iff_of_eq` |
| Sec. 3, Corollary 1 (lines 448–481) | `PolynomialCovariance.lean` | `mul_eq_mul_aeval_separableKernelCLM_iff` |
| Sec. 3, Corollary 2 (unlabelled, lines 487–527) | `PolynomialCovariance.lean` | `mul_eq_aeval_mul_separableKernelCLM_iff` |
| Sec. 3, Corollary 3 (lines 581–612) | `PolynomialCovariance.lean` | `mul_eq_smul_mul_pow_separableKernelCLM_iff` |
| Sec. 3, Remark 2 (adjoint & transposed kernel, lines 565–577) | `PolynomialExamples.lean` | `mul_eq_mul_aeval_iff_dualMap`, `integralPairing_separableKernelCLM_left`, `mul_eq_mul_aeval_iff_transposedKernel` |
| Sec. 3, Proposition 1 (lines 646–659) | `PolynomialExamples.lean` | `coeFn_mul_separableKernelCLM`, `coeFn_commutator_separableKernelCLM`, `prop1_literal_counterexample`, `witnessOperators_polynomial_covariance` |
| Sec. 4, Lemma 2 (lines 774–800) | `OperatorConvergence.lean` | `tendsto_commutator_left_zero_iff_commute`, `tendsto_commutator_right_zero_iff_commute` |
| Sec. 4, Remark 3 (matrix example, lines 802–822) | `OperatorConvergence.lean` | `commutatorCounterexampleLeft`, `commutatorCounterexampleRight`, `commutatorCounterexample_commute`, `not_exists_tendsto_commutatorCounterexampleLeft` |
| Sec. 4, Lemma 3 (lines 824–857) | `OperatorConvergence.lean` | `tendsto_commutator_zero_iff_commute` |
| Sec. 4, Proposition 2, Eqs. (8)–(10) & trigonometric operator (lines 859–895) | `TrigonometricIntegrals.lean` | `trigSigma1`, `trigSigma2`, `trigSigma1_eq`, `trigSigma2_eq`, `integral_sin_mul_cos_eq_zero`, `trigKernelCLM`, `coeFn_trigKernelCLM` |
| Sec. 4, Proposition 2 & Eq. (11) (lines 860–895) | `TrigonometricKernels.lean` | `trigKernelCLM_mul`, `trigKernelCLM_commutator`, `coeFn_trigKernelCLM_commutator`, `trigKernelCLM_commute_iff` |
| Sec. 4, Remark 4 (lines 906–928) | `TrigonometricKernels.lean` | `trigNormScale`, `norm_trigKernelCLM_le`, `norm_trigKernelCLM_le_schur`, `tendsto_trigKernelCLM` |
| Sec. 4, Theorem 2 (lines 934–977) | `FourierFamiliesA.lean` | `fam0_cov_rel`, `fam0_seq_cov_rels`, `fam0_commutator`, `fam0_tendsto_left`, `fam0_tendsto_right`, `fam0_tendsto_both`, `fam0_tendsto_commutator_param`, `fam0_nonvacuous_witness` |
| Sec. 4, Theorem 3 (unlabelled, lines 1084–1139) | `FourierFamiliesA.lean` | `fam1_cov_rel`, `fam1_commutator_eq_zero`, `fam1_seq_left_defect`, `fam1_tendsto_left_limit`, `fam1_tendsto_left_eq`, `fam1_tendsto_right`, `fam1_tendsto_commutator_param`, `fam1_printed_counterexample` |
| Sec. 4, Theorem 4 (unlabelled, lines 1318–1359) | `FourierFamiliesC.lean` | `fam2_cov_rel`, `fam2_commutator`, `fam2_tendsto_right`, `fam2_tendsto_commutator_param`, `fam2_printed_Btilde_counterexample` |
| Sec. 4, Theorem 5 (unlabelled, lines 1469–1520) | `FourierFamiliesC.lean` | `fam3_cov_rel`, `fam3_seq_cov_rels`, `fam3_commutator`, `fam3_tendsto_left`, `fam3_tendsto_right`, `fam3_tendsto_both`, `fam3_tendsto_commutator_param`, `fam3_nonvacuous_witness` |
| Sec. 4, Theorem 6 (unlabelled, lines 1694–1745) | `FourierFamiliesB.lean` | `fam4_cov_rel`, `fam4_commutator`, `fam4_tendsto_zero`, `fam4_tendsto_inv`, `fam4_tendsto_B_zero`, `fam4_tendsto_seq_commutator`, `fam4_tendsto_commutator`, `fam4_tendsto_commutator_apply`, `fam4_nonvacuous_witness` |
| Sec. 4, Theorem 7 (lines 1963–2003) | `FourierFamiliesB.lean` | `fam5_cov_rel`, `fam5_commutator`, `fam5_tendsto_zero`, `fam5_tendsto_B_zero`, `fam5_tendsto_seq_commutator`, `fam5_tendsto_commutator`, `fam5_tendsto_commutator_apply`, `fam5_nonvacuous_witness` |
| Sec. 4, Theorem 8 (lines 2180–2225) | `FourierFamiliesD.lean` | `fam6_cov_rel`, `fam6_commutator`, `fam6_tendsto_zero`, `fam6_tendsto_B_zero`, `fam6_tendsto_seq_commutator`, `fam6_tendsto_commutator`, `fam6_tendsto_commutator_apply`, `fam6_printed_sign_and_An_counterexample`, `fam6_reversed_interval_counterexample` |
| Sec. 4, Theorem 9 (lines 2368–2401) & Final Remark (lines 2475–2481) | `LaurentConvergence.lean` | `laurentKernelA`, `laurentKernelB`, `laurentKernel_cov_rel`, `coeFn_laurentKernel_commutator`, `tendsto_laurentKernelA_zero`, `tendsto_laurentKernel_commutator_zero`, `tendsto_laurentKernel_commutator_apply_of_lt_top`, `tendsto_laurentKernel_commutator_apply_top`, `tendsto_laurentKernel_commutator_boundary_curve`, `laurentKernel_nonvacuous_witness` |

## Module Breakdown

| Module | Role |
|:--- |:--- |
| `Papers/arxiv-2305.09851/Preliminaries.lean` | Restricted integral pairing, Lemma 1 (`L^p`–`L^q` uniqueness), finite-rank `separableKernelCLM` |
| `Papers/arxiv-2305.09851/OperatorConvergence.lean` | Lemmas 2–3 on operator-sequence commutator convergence & Remark 3 `ℝ²` counterexample |
| `Papers/arxiv-2305.09851/PolynomialPowers.lean` | Path weights, iterated operator powers, and `Polynomial.aeval` functional calculus |
| `Papers/arxiv-2305.09851/PolynomialCovariance.lean` | Theorem 1 (`H(A) B = B F(A)`), Remark 1, and Corollaries 1–3 |
| `Papers/arxiv-2305.09851/PolynomialExamples.lean` | Remark 2 (adjoint & transposed kernel), Proposition 1 (`G_A ≠ G_B` counterexample & repair), witnesses |
| `Papers/arxiv-2305.09851/TrigonometricIntegrals.lean` | Closed-form `trigSigma1`/`trigSigma2`, orthogonality, and `trigKernelCLM` definition |
| `Papers/arxiv-2305.09851/TrigonometricKernels.lean` | Proposition 2 (`trigKernelCLM` algebra & commutativity), Remark 4 Hölder/Schur bounds, norm continuity |
| `Papers/arxiv-2305.09851/FourierFamiliesA.lean` | Trigonometric Families 0 and 1 (Theorems 2–3, repaired limits & counterexample) |
| `Papers/arxiv-2305.09851/FourierFamiliesB.lean` | Trigonometric Families 2 and 3 (Theorems 4–5, repaired limit & counterexample) |
| `Papers/arxiv-2305.09851/FourierFamiliesC.lean` | Trigonometric Families 4 and 5 (Theorems 6–7 & non-vacuity witnesses) |
| `Papers/arxiv-2305.09851/FourierFamiliesD.lean` | Trigonometric Family 6 (Theorem 8, amended signs/intervals & two counterexamples) |
| `Papers/arxiv-2305.09851/LaurentConvergence.lean` | Unbounded-domain Laurent-kernel family (Theorem 9 & Final Remark boundary analysis) |
| `Papers/arxiv_2305_09851/` | Root re-export umbrella importing all 12 submodules |

## 1. Section 3, Proposition 1 (lines 646–659): pairing domains `Q_{G_A}` and `Q_{G_B}` vs. `Q_G`

- **Compiled statement**: The operators `A` and `B` are both defined by integration over the
  intersection `G = G_A ∩ G_B` (line 649), with `c_i, e_j ∈ L_q(G, μ)` (line 651), yet the
  displayed formulas for `AB`, `BA`, and `AB - BA` (lines 654–657) write the scalar pairings
  `Q_{G_A}(b_k, c_m)` and `Q_{G_B}(e_k, a_{i_1})` over `G_A` and `G_B` rather than over `G`.
- **Note**: When `G_A ≠ G_B`, composing two operators whose integration domain is `G`
  integrates the intermediate variable over `G`, not over `G_A` or `G_B` (indeed `c_m` and `e_k`
  are only assumed in `L_q(G, μ)`).
- **Lean counterexample**: `Papers.arxiv_2305_09851.prop1_literal_counterexample` in
  `Papers/arxiv-2305.09851/PolynomialExamples.lean` takes `X = ℝ` with Lebesgue measure,
  `p = q = 2`, `G_A = [0, 2]`, `G_B = [0, 1]` (so `G = [0, 1]`), and `a = b = c = e = 1_{[0, 2]}`.
  Both `A` and `B` are nonzero bounded operators on `L^2(ℝ)`, with `Q_G(b, c) = 1` and
  `Q_{G_A}(b, c) = 2`; testing on `x = 1_{[0, 1]}` shows `(AB x)(t)` does not agree almost
  everywhere with `∫_G a(t) Q_{G_A}(b, c) e(s) x(s) ds`.
- **Formalized statement**: Replacing `Q_{G_A}(b_k, c_m)` and `Q_{G_B}(e_k, a_{i_1})` by
  `Q_G(b_k, c_m)` and `Q_G(e_k, a_{i_1})` (equivalently assuming `G_A = G_B = G`) yields exact
  identities for `AB`, `BA`, and `AB - BA`, proved in
  `Papers.arxiv_2305_09851.coeFn_mul_separableKernelCLM` and
  `Papers.arxiv_2305_09851.coeFn_commutator_separableKernelCLM`.

---

## 2. Section 4, Theorem 3 (unlabelled, items 1–4, lines 1084–1139): commutator of `(A, B)`, sequence relation `A_n B = δ B A_n^2`, and limit commutation

- **Compiled statement**: For `A` with coefficients
  `(θ_{A,1}, θ_{A,2}, 1 / (δ σ_1), 0)` and `B` with coefficients
  `(θ_{B,1}, 0, -θ_{B,1}(δ σ_2 θ_{A,2} - 1) / (δ θ_{A,1} σ_1), 0)`, and `A_n` obtained by
  replacing `θ_{A,2}` with `θ_n` while keeping `B` fixed:
  - Item 1 (lines 1114–1119) states `A_n B = δ B A_n^2` and asserts
    `(AB - BA)x(t) = (θ_{B,1}(δ θ_{A,2} σ_2 - 1) / (δ^2 θ_{A,1} σ_1)) ∫_{α_1}^{β_1} I_{[α,β]}(t) (sin(ωt)cos(ωs) - sin(ωt)sin(ωs)) x(s) ds`.
  - Item 2 (lines 1121–1128) states that if `θ_n → 1 / (δ σ_2)`, then `A_n → Ã` with
    `A_n B - B A_n → 0` and `Ã B = B Ã`.
- **Note**: Because the `(sin, sin)` coefficient of `B` is coupled to `θ_{A,2}`, the
  operators `A` and `B` already commute identically (`AB - BA = 0`), contradicting the nonzero
  displayed commutator in item 1 whenever `θ_{B,1}(δ θ_{A,2} σ_2 - 1) ≠ 0`. For the same reason,
  varying `θ_{A,2}` to `θ_n` in `A_n` without updating `B` violates `A_n B = δ B A_n^2` whenever
  `θ_{B,1} (θ_n - θ_{A,2}) (1 + δ σ_2 θ_n) ≠ 0`, and the limit operator `Ã` at `θ_n → 1/(δ σ_2)`
  has commutator coefficient `θ_{B,1}(δ θ_{A,2} σ_2 - 1) / δ`, so `Ã B ≠ B Ã` and
  `A_n B - B A_n` does not converge to `0` unless `θ_{B,1}(δ θ_{A,2} σ_2 - 1) = 0`.
- **Lean counterexample**: `Papers.arxiv_2305_09851.fam1_printed_counterexample` in
  `Papers/arxiv-2305.09851/FourierFamiliesA.lean` takes `p = 2`, `[α, β] = [α_1, β_1] = [0, π]`,
  `ω = 1` (`σ_1 = σ_2 = π / 2 ≠ 0`), `δ = 1`, `θ_{A,1} = 1`, `θ_{A,2} = 0`, `θ_{B,1} = 1`, and
  `θ_n = 2 / π - 1 / (n + 2) → 1 / (δ σ_2)`, verifying every hypothesis of the theorem and
  refuting (i) the printed commutator formula in item 1, (ii) `A_n B = δ B A_n^2` for every `n`,
  and (iii) both `Ã B = B Ã` and `A_n B - B A_n → 0` in item 2.
- **Formalized statement**: Proved in `Papers.arxiv_2305_09851.fam1_cov_rel`,
  `Papers.arxiv_2305_09851.fam1_seq_right_cov_rel`,
  `Papers.arxiv_2305_09851.fam1_commutator_eq_zero`,
  `Papers.arxiv_2305_09851.fam1_seq_left_defect`,
  `Papers.arxiv_2305_09851.fam1_tendsto_left_limit` (giving exact necessary and sufficient
  conditions `θ_{B,1}(δ θ_{A,2} σ_2 - 1) = 0` for `Ã B = B Ã` and `A_n B - B A_n → 0`),
  `Papers.arxiv_2305_09851.fam1_tendsto_left_eq` (convergence `A_n → A` and `A_n B - B A_n → 0`
  when `θ_n → θ_{A,2}`), `Papers.arxiv_2305_09851.fam1_tendsto_right`, and
  `Papers.arxiv_2305_09851.fam1_tendsto_commutator_param`.

---

## 3. Section 4, Theorem 4 (unlabelled, item 2, lines 1345–1349): missing `θ_{B,3} sin(ωt) sin(ωs)` term in `B̃`

- **Compiled statement**: The sequence `B_n` is defined (line 1330) with kernel
  `I_{[α,β]}(t) (ς_n sin(ωt) cos(ωs) + θ_{B,3} sin(ωt) sin(ωs))`, while item 2 (line 1347)
  displays the limit operator `B̃` as
  `(B̃ x)(t) = ∫_{α_1}^{β_1} I_{[α,β]}(t) (δ / 2) θ_{A,1} θ_{B,3} σ_1 sin(ωt) cos(ωs) x(s) ds`,
  omitting the fixed term `θ_{B,3} sin(ωt) sin(ωs)`.
- **Note**: Whenever `θ_{B,3} ≠ 0`, `B_n` does not converge to the printed `B̃` (the
  difference has constant nonzero `sin(ωt) sin(ωs)` coefficient `θ_{B,3}`), and the printed `B̃`
  does not commute with `A` when `θ_{A,1} θ_{B,3} ≠ 0` (the commutator has coefficient
  `θ_{A,1} θ_{B,3} σ_1 ≠ 0`). Notice the paper's own proof at line 1366 cancels the
  `θ_{B,3} sin(ωt) sin(ωs)` term in `B_n - B̃`, confirming that the intended limit retains it.
- **Lean counterexample**: `Papers.arxiv_2305_09851.fam2_printed_Btilde_counterexample` in
  `Papers/arxiv-2305.09851/FourierFamiliesC.lean` takes `p = 2`, `[α, β] = [α_1, β_1] = [0, π]`,
  `ω = 1`, `δ = 1`, `θ_{A,1} = θ_{B,1} = θ_{B,3} = 1`, and constant sequence `ς_n = π / 4`,
  refuting both `B_n → B̃_printed` and `A B̃_printed = B̃_printed A`.
- **Formalized statement**: Restoring `+ θ_{B,3} sin(ωt) sin(ωs)` in `B̃`, both norm convergence
  `B_n → B̃`, commutator convergence `A B_n - B_n A → 0`, and `A B̃ = B̃ A` hold unconditionally;
  proved in `Papers.arxiv_2305_09851.fam2_tendsto_right`.

---

## 4. Section 4, Theorem 8 (lines 2180–2225): reversed interval inclusion, sign of `AB - BA`, and signs in `A_n`

- **Compiled statement**:
  1. Line 2187 writes `α_1 ≤ α`, `β_1 ≥ β` (reversed relative to `α ≤ α_1`, `β ≥ β_1` in the
     parameter set `Λ` at line 2200 and throughout Theorems 2–7).
  2. Lines 2191–2193 define `A_n` with kernel
     `I_{[α,β]}(t) ((1 / (δ σ_2)) cos(ωt) cos(ωs) + (1 / (δ σ_1)) sin(ωt) sin(ωs) - θ_n cos(ωt) sin(ωs))`,
     using `+ 1 / (δ σ_1)` instead of `- 1 / (δ σ_1)` as in `A` (line 2183) and `Ã` (line 2215).
  3. Item 1 (line 2209) states `(AB - BA)x(t) = + θ_{A,4} σ_2 θ_{B,2} ∫_{α_1}^{β_1} I_{[α,β]}(t) cos(ωt) sin(ωs) x(s) ds`.
- **Note**:
  1. Under the reversed inclusion `[α, β] ⊂ [α_1, β_1]`, the indicator `I_{[α,β]}(s)` restricts
     intermediate integrals to `[α, β]` rather than `[α_1, β_1]`, so the pairings no longer equal
     `σ_1, σ_2` and `AB = δ B A^2` fails.
  2. With `+ 1 / (δ σ_1)` in `A_n`, `A_n B - δ B A_n^2` has a nonzero `cos(ωt) sin(ωs)`
     coefficient `2 θ_n θ_{B,2} σ_2` (and `A_n - Ã` has a constant nonzero `sin(ωt) sin(ωs)`
     term `2 / (δ σ_1)`), so neither `A_n B = δ B A_n^2` nor `A_n → Ã` holds.
  3. For `A` and `B` as defined (lines 2183–2185), direct multiplication gives
     `(AB)x = (1 / (δ σ_2)) θ_{B,2} σ_2 cos·cos`, while
     `(BA)x = θ_{B,2} (1 / δ) cos·cos + θ_{B,2} σ_2 θ_{A,4} cos·sin`, so the true commutator
     coefficient is `- θ_{A,4} σ_2 θ_{B,2}`, not `+ θ_{A,4} σ_2 θ_{B,2}`.
- **Lean counterexamples**:
  - `Papers.arxiv_2305_09851.fam6_printed_sign_and_An_counterexample` in
    `Papers/arxiv-2305.09851/FourierFamiliesD.lean` (`p = 2`, `[α, β] = [α_1, β_1] = [0, π]`,
    `ω = 1`, `δ = 1`, `θ_{A,4} = θ_{B,2} = 1`, `θ_n = 1 / (n + 1)`, which satisfies both
    inclusion orders) refutes the positive sign in item 1, refutes `A_n B = δ B A_n^2` for the
    printed `A_n`, and refutes `A_n → Ã` for the printed `A_n`.
  - `Papers.arxiv_2305_09851.fam6_reversed_interval_counterexample` in
    `Papers/arxiv-2305.09851/FourierFamiliesD.lean` (`p = 2`, `α_1 = 0`, `α = 0`, `β = π / 2`,
    `β_1 = π`, `ω = 1`, `δ = 1`, `θ_{A,4} = θ_{B,2} = 1`) satisfies the printed reversed inclusion
    `α_1 ≤ α`, `β_1 ≥ β` and refutes `A B = δ B A^2`.
- **Formalized statement**: Restoring `α ≤ α_1`, `β_1 ≤ β`, restoring `- 1 / (δ σ_1)` and `+ θ_n` in
  `A_n`, and correcting the commutator sign to `- θ_{A,4} σ_2 θ_{B,2}`, all five items of the
  theorem hold unconditionally and are proved in `Papers.arxiv_2305_09851.fam6_cov_rel`,
  `Papers.arxiv_2305_09851.fam6_commutator`,
  `Papers.arxiv_2305_09851.coeFn_fam6_commutator`,
  `Papers.arxiv_2305_09851.fam6_tendsto_zero`,
  `Papers.arxiv_2305_09851.fam6_tendsto_B_zero`,
  `Papers.arxiv_2305_09851.fam6_tendsto_seq_commutator`,
  `Papers.arxiv_2305_09851.fam6_tendsto_commutator`, and
  `Papers.arxiv_2305_09851.fam6_tendsto_commutator_apply`.

---

## Minor Typographical Notes (Fixed Quietly in Signatures)

The following minor notational slips in the compiled TeX do not change the mathematical statements
once read in context and are handled directly in the corresponding Lean theorems:

- **Corollary 1 (line 467)**: writes `-\sum \delta_0 b_k(t) e_k(s)` for the constant term `f_0`
  of `F(z) = \sum_{j=0}^n f_j z^j` (compare condition 3 at line 478, which writes `f_0`).
- **Corollary 2 (line 493)**: writes `H(z) = \sum_{l=0}^{n_h} h_l z^j` (dummy exponent `j` for `l`).
- **Corollary 3 (line 584)**: swaps the letter labels `(a_i, b_i)` / `(c_j, e_j)` in the displayed
  equation while keeping `(a_i, c_i)` / `(b_j, e_j)` in the hypotheses and conditions (lines 586–610).
- **Theorem 5 (line 1484)**: omits the `+` sign between `\theta_n \sin(\omega t)\cos(\omega s)`
  and `\frac{1}{\delta\sigma_2}\cos(\omega t)\cos(\omega s)` in the display of `A_n`.
- **Theorem 9 (lines 2387, 2396)**: item 1 mentions `A_n B_n` and `A B_n` without explicitly
  introducing a sequence `B_n` (formalized for arbitrary coefficient sequences `β_n`), and item 3
  writes `\gamma_n \gamma_{B,2} \alpha^{(1-p)/p}` in place of
  `\gamma_{A,2} \gamma_{B,2} \alpha^{(1-p)/p}` (matching line 2397 and the proof at line 2464).
