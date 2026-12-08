# Bounded Trajectories of the $3x+\gamma$ Problem (`arXiv:2310.07071v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Bonded Trajectories of the $3x+\gamma$ Problem* (source `.tex` title: *Bounded
  Trajectories of the $3x+\gamma$ Problem*)
- **Author(s)**: Benjamin Bairrington
- **Copyright**: Copyright © 2023 Benjamin Bairrington (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.07071 (`arXiv:2310.07071v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are
  an AI-generated mathematical formalization adapted from the source preprint. No endorsement by
  or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all mathematical definitions, propositions, lemmas, theorems,
corollaries, and key worked numerical examples compiled in
`Thesis_wo_USTC.tex` (`arXiv:2310.07071v1`), **completely proved
under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) inside
`namespace Papers.arxiv_2310_07071`.

Specifically:
- **Chapter 1** (overview definitions and summary results: Propositions 1.5.1, 1.5.2, 1.5.3,
  Theorem 1.5.4, Proposition 1.5.5, and Theorem 1.5.6):
  all formalized definitions (including `collatzInt`, `compressedCollatzInt`,
  `compressedCharStep`, and the bridge to `Nat.CollatzConjecture`) and summary theorems are proved
  (Section 1.2–1.3 literature prose summarizing external works is non-theorem background commentary).
- **Chapter 2** (fundamentals of bounded trajectories: Definitions 2.1.1–2.1.7, Propositions 2.1.1
  and 2.1.2, bounded-trajectory loop existence, Definitions 2.2.1–2.2.3, and Proposition 2.2.1):
  formalized in full, including the full even-to-odd reduction (`even_to_odd_reduction`,
  `zeroGap_even_reduction_last`, `loopGapVec_even_reduction`), with Chapter 2 statement
  discrepancies (Definition 2.1.2 and Proposition 2.1.1) documented, disproved by Lean
  counterexamples, and repaired in `## Formalization Notes` below.
- **Chapter 3** (matrices $\mathcal{P}, \mathcal{L}_n, \mathcal{D}_n, \mathcal{M}_n, \mathcal{R}_n$,
  odd-prime divisibility Lemmas 3.2.2–3.2.7, valuation balance Proposition 3.2.8, Theorem 3.2.9,
  Proposition 3.2.11, Vandermonde and circulant theory Lemma 3.3.1, Proposition 3.3.2, Lemmas 3.3.3
  and 3.3.4, Brualdi–Newman Theorem 3.3.5, Leibniz-term correspondence Lemma 3.3.6, Proposition
  3.3.7, Corollary 3.3.7.1, Sburlati's Lemma 3.3.8, and the central Theorem 3.3.9): proved in full,
  reusing canonical upstream carriers including `Nat.collatzStep`, `Nat.collatzClassicStep`,
  `Nat.CollatzConjecture`, `Matrix.vandermonde`, `Matrix.rowCirculant`, `Matrix.circulantPoly`,
  `Combinatorics.congruenceWeakCompositions`, `Nat.GeneratesUnitsMod`,
  `ZMod.irreducible_of_dvd_cyclotomic_of_natDegree`, and `padicValNat` (with the proof-step
  determinant-scaling slip in Lemma 3.3.6 documented below).
- **Chapter 4** (`Perspectives`: repaired Stars-and-Bars upper bound on odd-starting integral
  loops in §4.2, sharp $3x+1$ ratio bounds $\ln 3 / \ln 2 < \rho / \nu \le 2$ in Proposition 4.2.1,
  $\mathrm{SL}(\nu, \mathbb{R})$ transformations Propositions 4.3.1 and 4.3.2, one-row-sum
  transformations Proposition 4.4.1, Lemma 4.4.2, and Theorem 4.4.3, Poole's stochastic group
  $S(\nu, F)$ bridged to `Matrix.stochasticGroup`, equivalence relations Proposition 4.5.1,
  homogeneous affine group bridged to `Matrix.realAffineSubgroup` and `AffineEquiv`, and the
  affine fixed-point Theorem 4.5.2): formalized in full under standard Lean axioms (the empty
  Corollary 4.2.1.1 environment at `Thesis_wo_USTC.tex:2780-2782` contains no statement, and the
  §4.2 strict-inequality discrepancy is documented, disproved, and repaired below).

## Module Structure

| Module | Source Coverage (`Thesis_wo_USTC.tex`) | Key Declarations |
| :--- | :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2310_07071/Defs.lean) | Ch. 1–3 definitions (Defs. 2.1.1–2.1.7, 2.2.1–2.2.3, 3.1.1–3.1.3; $\mathcal{M}_n$ in §3.2; weights $z_i$ in §3.3.2) | `collatzGamma`, `chiStep`, `charTraj`, `StartsIntegralLoopOfLength`, `zeroCount`, `oneCount`, `oddIndex`, `zeroGap`, `loopGapVec`, `integralLoopVec`, `cyclicPermMatrix`, `loopMatrixD`, `loopMatrixM`, `loopWeightZ`, `loopMatrixR`, `collatzConjecture_iff_collatzInt` |
| [`Trajectories.lean`](Papers/arxiv_2310_07071/Trajectories.lean) | Ch. 1–2 (Props. 1.5.1, 2.1.1, 2.1.2, 2.2.1; boundedness) | `zeroGap_telescope`, `even_to_odd_reduction`, `loopGapVec_even_reduction`, `collatzGamma_iterate_formula_general`, `collatzGamma_iterate_formula`, `three_pow_lt_two_pow_of_startsIntegralLoopOfLength`, `two_pow_loopGapVec_mul_integralLoopVec_succ`, `integral_loop_formula`, `exists_startsIntegralLoopOfLength_of_isBoundedTrajectory` |
| [`SeqProdMatrix.lean`](Papers/arxiv_2310_07071/SeqProdMatrix.lean) | §3.1, §3.2.1, §3.3.2 (Def. 3.1.1, Prop. 3.1.1, $\mathcal{M}_n$, generalized sequential-product matrix, Lemma 3.3.6) | `loopMatrixD_pow_apply`, `loopMatrixM_apply`, `seqProdMatrix`, `exponentTransformMatrix`, `exponentTransformInvMatrix`, `seqProdMatrix_leibniz_term_eq`, `seqProdMatrix_leibniz_term_eq_of_rel`, `det_seqProdMatrix_eq_sign_mul_det_rowCirculant`, `errata_exponentTransformMatrix_det_counterexamples` |
| [`LoopMatrices.lean`](Papers/arxiv_2310_07071/LoopMatrices.lean) | §1.5 & §3.2 (Props. 1.5.2, 1.5.3, 3.2.1, Lemmas 3.2.2–3.2.7, Prop. 3.2.8, Thm. 3.2.9, Props. 3.2.10–3.2.11) | `loopMatrixD_pow_oneCount`, `integralLoopVec_eq_smul_loopMatrixM_mulVec_threeVec`, `odd_prime_two_of_three_dvd_loop_step`, `startsIntegralLoopOfLength_div_prime`, `card_scaledLoopPairs_eq_prod`, `padicValNat_loop_balance`, `prime_dvd_det_loopMatrixM_of_valuation_gt`, `prime_two_pow_sub_three_pow_dvd_det_loopMatrixM` |
| [`CirculantPrelims.lean`](Papers/arxiv_2310_07071/CirculantPrelims.lean) | §3.3.1 & §3.3.2 (Lemma 3.3.1, Prop. 3.3.2, Lemmas 3.3.3–3.3.4, Thm. 3.3.5, Lemma 3.3.8) | `det_vandermonde_complex`, `det_rowCirculant_complex_exp`, `rank_rowCirculant_complex`, `det_rowCirculant_dvd_prime_iff_common_root`, `congruenceTupleCount_eq`, `prime_dvd_det_rowCirculant_iff` |
| [`CirculantDeterminant.lean`](Papers/arxiv_2310_07071/CirculantDeterminant.lean) | §1.5 & §3.3.2 (Props. 1.5.5, 3.3.7, Cor. 3.3.7.1, Thms. 1.5.6 and 3.3.9) | `abs_det_loopMatrixM_eq_abs_det_loopMatrixR`, `abs_det_loopMatrixM_eq_norm_prod_exp`, `prime_not_dvd_det_loopMatrixM_iff`, `not_two_pow_sub_three_pow_dvd_det_loopMatrixM`, `central_theorem_example_19_485` |
| [`Perspectives.lean`](Papers/arxiv_2310_07071/Perspectives.lean) | §4.2–4.4 (§4.2 bound, Props. 4.2.1, 4.3.1, 4.3.2, 4.4.1, Lemma 4.4.2, Thm. 4.4.3, `stochasticGroup`) | `oddIntegralLoopStarts`, `ncard_oddIntegralLoopStarts_le_choose`, `errata_starsAndBars_strict_lt_counterexample`, `collatz_one_zeroCount_div_oneCount_bounds`, `det_loopMatrixD_sub_three`, `integralLoopVecReal_loopMatrixDReal_identities`, `slLoopTransform`, `ors_loop_transform`, `row_sum_loopMatrixMReal_mul_inv`, `stochasticGroup`, `transpose_ors_mem_stochasticGroup`, `orsGL_mem_matrix_stochasticGroup` |
| [`PerspectivesAffine.lean`](Papers/arxiv_2310_07071/PerspectivesAffine.lean) | §4.5 (Prop. 4.5.1, Thm. 4.5.2) | `sl_and_ors_loop_equiv`, `homogeneousAffineGroup`, `homogeneousAffineGroup_succ_real_eq_realAffineSubgroup`, `homogeneousAffineGroupEquivAffineEquiv`, `loopEigenMatrixA`, `pap_part3_conj_mem_affine`, `pap_part5_fixedPt`, `pap_inhomogeneous_fixedPt`, `perspectives_distinct_loops_witness` |
| [`Papers/arxiv_2310_07071/`](Papers/arxiv_2310_07071/) | Umbrella export | Publicly re-exports all eight modules above |

## Formalization Notes

Four minor statement and proof-step discrepancies identified against
`Thesis_wo_USTC.tex` (`arXiv:2310.07071v1`) are recorded below with
their Lean 4 counterexamples and repaired formulations in `namespace Papers.arxiv_2310_07071`:

1. **Index Shift in the Characteristic Trajectory Recurrence (Definition 2.1.2, `Thesis_wo_USTC.tex:261-279,728-742`)**:
   Definition 2.1.2 defines $\chi_\gamma : \mathbb{Z}_{>0} \to \{0, 1\}$ by the parity of
   $C_\gamma(n)$, sets $\chi_\gamma^0(n) \equiv n \pmod 2$, and writes
   $\chi_\gamma^{k+1}(n) = \chi_\gamma \circ C_\gamma^{k+1}(n)$ for $k \ge 0$. Because
   $\chi_\gamma(m)$ already applies one step of $C_\gamma$ before taking parity, evaluating
   $\chi_\gamma(C_\gamma^{k+1}(n))$ records the parity of $C_\gamma^{k+2}(n)$ rather than
   $C_\gamma^{k+1}(n)$, disagreeing with the paper's own worked example (`L273-279`, $n = 7, \gamma = 1$)
   and falsifying the Integral Loop Formula (Proposition 2.1.2).
   - **Counterexample**: `Papers.arxiv_2310_07071.errata_charTrajLiteral_counterexample`
     (`Trajectories.lean`), using `Papers.arxiv_2310_07071.charTrajLiteral` (`Defs.lean`), shows
     that on the integral loop $\gamma = 1, n = 1$ of minimal period $3$, the literal recurrence
     yields $(1, 0, 1)$, making the right-hand side of Proposition 2.1.2 evaluate to
     $-5/7 \ne 1$, and at $n = 7, \gamma = 1$, `charTrajLiteral 1 7 1 ≠ (collatzGamma 1)^[1] 7 % 2`.
   - **Repair**: `Papers.arxiv_2310_07071.charTraj` (`Defs.lean`) defines
     $\chi_\gamma^i(n) = C_\gamma^i(n) \bmod 2$, satisfying `charTraj_zero` and `charTraj_succ`
     ($\chi_\gamma^{k+1}(n) = \chi_\gamma(C_\gamma^k(n))$).

2. **Nonempty Odd-Step Requirement ($\nu \ge 1$) in the Split $C_\gamma^N(n)$ Formula (Proposition 2.1.1, Eq. (2.3), `Thesis_wo_USTC.tex:768-778`)**:
   Equation (2.3) separates the $r = 0$ summand $3^{\nu - 1}$ outside the sum
   $\sum_{r=1}^{\nu - 1} 3^{\nu - 1 - r} 2^{\sum_{j=1}^r m_j}$. When $n$ is even and $N \le v_2(n)$,
   we have $\nu = 0$, so $3^{\nu - 1} = 3^{-1} = 1/3$ contributes a spurious $\gamma / 3$ term
   instead of an empty sum $\sum_{r=0}^{\nu - 1}$.
   - **Counterexample**: `Papers.arxiv_2310_07071.errata_tt_Cg_oneCount_zero_counterexample`
     (`Trajectories.lean`) proves for $\gamma = 1, n = 2, N = 1$ ($\nu = 0, \rho = 1, m_0 = 1$)
     that $C_1^1(2) = 1$, whereas the split expression evaluates over $\mathbb{R}$ to $4/3 \ne 1$.
   - **Repair**: `Papers.arxiv_2310_07071.collatzGamma_iterate_formula_general` (`Trajectories.lean`)
     writes the sum uniformly over $0 \le r < \nu$ for all $\nu \ge 0$, while
     `Papers.arxiv_2310_07071.collatzGamma_iterate_formula` proves the exact split
     $3^{\nu-1} + \sum_{r=1}^{\nu-1}$ form under the explicit hypothesis $\nu > 0$
     (`0 < oneCount γ n N`), which holds automatically on every integral loop of a positive integer
     (`oneCount_pos_of_startsIntegralLoopOfLength`).

3. **Determinant Scaling in the Proof of Lemma 3.3.6 (`Thesis_wo_USTC.tex:2338`)**:
   In the proof of Lemma 3.3.6, the text asserts that the $n \times n$ linear transformation
   defining the exponent change of variables (whose matrix `exponentTransformMatrix n` has a $1/n$
   prefactor) has determinant $n^{n-1}(n-1)/2$ and is non-vanishing for all $n \ge 1$. Because
   pulling $1/n$ out of an $n \times n$ determinant multiplies by $1/n^n$, the determinant is $0$
   at $n = 1$, $1/4 \ne 1$ at $n = 2$, and $1/3 \ne 9$ at $n = 3$.
   - **Counterexample**: `Papers.arxiv_2310_07071.errata_exponentTransformMatrix_det_counterexamples`
     (`SeqProdMatrix.lean`) proves `(exponentTransformMatrix 1).det = 0`,
     `¬ IsUnit (exponentTransformMatrix 1)`, `(exponentTransformMatrix 2).det = 1 / 4 ≠ 1`, and
     `(exponentTransformMatrix 3).det = 1 / 3 ≠ 9`.
   - **Repair**: `Papers.arxiv_2310_07071.isUnit_exponentTransformMatrix` (`SeqProdMatrix.lean`)
     proves invertibility for $n \ge 2$ directly by matrix multiplication, and
     `Papers.arxiv_2310_07071.seqProdMatrix_leibniz_term_eq` and
     `Papers.arxiv_2310_07071.seqProdMatrix_leibniz_term_eq_of_rel` prove Lemma 3.3.6 for
     all $n > 0$ without invoking `L2338`.

4. **Strict Inequality and Unfixed Parameters in the Section 4.2 Stars-and-Bars Bound (`Thesis_wo_USTC.tex:2647-2651`)**:
   Section 4.2 writes `# {integral loops with ρ zeros and ν ones} < \binom{ρ - 1}{ν - 1}` for
   $2^\rho - 3^\nu \ge 0$ without fixing $\gamma$ or odd starting integers and with strict `<`.
   When $\gamma$ varies, every odd $k > 0$ starts a minimal length-$3$ loop for $C_k$ with $\rho = 2,
   \nu = 1$; even with fixed $\gamma = 1$ and odd starts at $(\rho, \nu) = (2, 1)$, the loop set
   is $\{1\}$ of cardinality $1 = \binom{1}{0}$, refuting strict `<`.
   - **Counterexample**: `Papers.arxiv_2310_07071.errata_starsAndBars_strict_lt_counterexample`
     (`Perspectives.lean`) proves `(0 : ℤ) ≤ 2^2 - 3^1`, `oddIntegralLoopStarts 1 2 1 = {1}`,
     `(oddIntegralLoopStarts 1 2 1).ncard = 1`,
     `¬ ((oddIntegralLoopStarts 1 2 1).ncard < (2 - 1).choose (1 - 1))`, and
     `∀ k : ℕ, Odd k → k ∈ oddIntegralLoopStarts k 2 1`.
   - **Repair**: `Papers.arxiv_2310_07071.oddIntegralLoopStarts_finite` and
     `Papers.arxiv_2310_07071.ncard_oddIntegralLoopStarts_le_choose` (`Perspectives.lean`) prove
     finiteness and the non-strict bound `(oddIntegralLoopStarts γ ρ ν).ncard ≤ (ρ - 1).choose (ν - 1)`
     for every fixed odd $\gamma$.
