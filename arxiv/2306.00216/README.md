# A New Estimate of the Transfinite Diameter of Bernstein Sets

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of:

> **Dimitri Jordan Kenne**, *A new estimate of the transfinite diameter of Bernstein sets*, `arXiv:2306.00216v2` (2023).

## Source & Attribution

- **Title**: *A new estimate of the transfinite diameter of Bernstein sets*
- **Author(s)**: Dimitri Jordan Kenne
- **Copyright**: Copyright © 2023 Dimitri Jordan Kenne (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.00216 (`arXiv:2306.00216v2`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

None.

## Mathematical Scope

This formalization covers all compiled definitions, lemmas, remarks, and theorems across Sections 1–3 of `arXiv:2306.00216v2` verbatim under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with all declarations residing inside `namespace Papers.arxiv_2306_00216`. Every compiled statement in `main.tex` holds without added hypotheses.

### Main Formalized Results

1. **Lower Bound for General Bernstein Sets — Theorem 1** (`\label{thm1}`, Section 1 lines 115–120 & Section 3 lines 277–300):
   - `IsBernsteinSet.nthTransfiniteDiameter_ge` and `IsBernsteinSet.transfiniteDiameter_ge`: if $K \subset \mathbb{C}^n$ ($n \ge 1$) is a Bernstein set of parameter $M > 0$, then $\delta_d(K) \ge \frac{1}{n M}$ for every $d \ge 1$ and $\delta(K) \ge \frac{1}{n M}$.
2. **Sharpness in Dimension One & Bound Comparisons — Remark 1** (Section 1 lines 121–123):
   - `closedBall_isBernsteinSet` and `transfiniteDiameter_closedBall_eq_radius`: every closed disk $D(0, R) \subset \mathbb{C}$ ($R > 0$) is a Bernstein set of parameter $M = 1 / R$ with $\delta(D(0, R)) = R$.
   - `inv_mul_gt_inv_exp_mul` and `inv_mul_gt_inv_mul_two_pow`: $\frac{1}{n M} > \frac{1}{e n M}$ for all $n \ge 1$ and $\frac{1}{n M} > \frac{1}{M 2^{n-1}}$ for all $n \ge 3$.
   - `closedBall_pi_isBernsteinSet` and `unitPolydisk_theorem1_and_theorem2_witness`: verifies joint satisfiability of all hypotheses of Theorem 1 and Theorem 2 on the closed polydisk $D(0, R)^n \subset \mathbb{C}^n$ ($n \ge 1$).
3. **Improved Lower Bound for Cartesian Product Bernstein Sets — Theorem 2** (`\label{thm2}`, Section 1 lines 125–130 & Section 3 lines 302–304):
   - `IsBernsteinSet.nthTransfiniteDiameter_pi_ge` and `IsBernsteinSet.transfiniteDiameter_pi_ge`: if $K = K_0 \times \dots \times K_{n-1} \subset \mathbb{C}^n$ ($n \ge 1$) is a Bernstein set of parameter $M > 0$, then $\delta_d(K) \ge \frac{1}{M}$ for every $d \ge 1$ and $\delta(K) \ge \frac{1}{M}$, proved directly via Lemma 3.2 and a Leja sequence.
4. **Graded-Lexicographic Order, Triangular Polynomials, and Multi-Index Derivative Estimates** (Sections 2–3):
   - `gradedLexLt_multiIndexDeriv_or_eq_zero` (**Lemma 2.1**), `finrank_restrictTotalDegree_eq_polySpaceDim`, `multiDegree_gradedLexIndex_le_iff`, `sum_multiDegree_gradedLexIndex_eq`, and `factorial_multiDegree_le_pow_mul_multiFactorial`.
   - `multiPDeriv_monomial_self`, `multiPDeriv_monomial_eq_zero_of_gradedLexLt`, `multiPDeriv_eq_multiFactorial_of_isLeadingMonomialPoly`, and `exists_pderiv_eq_mul_isLeadingMonomialPoly` (built on `MvPolynomial.multiPDeriv`).
   - `IsMarkovSet.supNormOn_multiPDeriv_le` (**Lemma 3.1**), `IsMarkovSet.supNormOn_multiPDeriv_pi_le` (**Lemma 3.2**, proved verbatim for all $P_i \in \mathcal{P}^i$ via Hahn–Banach extension of univariate coordinate derivative functionals and iterated tensor functionals), `IsMarkovSet.supNormOn_multiPDeriv_le_of_sum_le` / `IsMarkovSet.supNormOn_multiPDeriv_pi_le_of_sum_le` (**Remark 2**), and `isMarkovSet_blockPi_iff` / `isBernsteinSet_blockPi_iff` / `isMarkovSet_pi_iff` / `isBernsteinSet_pi_iff` (**Remark 3**, both arbitrary factor dimensions $K_j \subset \mathbb{C}^{n_j}$ and 1D factors $K_j \subset \mathbb{C}$).
   - `exists_lejaSequence`, `IsBernsteinSet.lejaSequence_vdmDet_ne_zero`, and `IsBernsteinSet.exists_oneDim_vdmDet_ge`.

## Section-to-Module Mapping

| Paper Section | Source Items (`main.tex`) | Lean Module |
| :--- | :--- | :--- |
| Section 1 (Introduction & Main Results) | Markov & Bernstein sets, Theorem 1, Remark 1, Theorem 2 | `MarkovBernstein.lean`, `MarkovProductBound.lean`, `TransfiniteDiameter.lean`, `ProductEstimate.lean`, `DiskOptimality.lean` |
| Section 2 (Preliminaries) | Graded-lexicographic index $\alpha$, $h_d$, $l_d$, Vandermonde $\V$, $\delta_d(K)$, $\delta(K)$, Leja sequences, $\partial_i$, Lemma 2.1 | `MultiIndexOrder.lean`, `PolynomialCalculus.lean`, `TransfiniteDiameter.lean` |
| Section 3 (Proofs of Theorems 1 & 2) | Class $\mathcal{P}^i$, Lemma 3.1, Lemma 3.2, Remarks 2–3, proofs of Theorem 1 and Theorem 2 | `PolynomialCalculus.lean`, `MarkovBernstein.lean`, `MarkovProductBound.lean`, `TransfiniteDiameter.lean`, `ProductEstimate.lean` |
| Paper Umbrella | Re-exports all modules of `Papers.arxiv_2306_00216` | `Papers/arxiv_2306_00216/` |
