# Denniston Partial Difference Sets Exist in the Odd Prime Case (`arXiv:2311.00512v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of James A. Davis, Sophie Huczynska, Laura Johnson, and John Polhill,
*"Denniston partial difference sets exist in the odd prime case"*
([`arXiv:2311.00512v3`](https://arxiv.org/abs/2311.00512)).

## Source & Attribution

- **Title**: *Denniston partial difference sets exist in the odd prime case*
- **Author(s)**: James A. Davis, Sophie Huczynska, Laura Johnson, John Polhill
- **Copyright**: Copyright © 2023 James A. Davis, Sophie Huczynska, Laura Johnson, John Polhill (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.00512 (`arXiv:2311.00512v3`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized scope**: Every compiled mathematical definition, construction, intermediate lemma, proposition, theorem, corollary, and Negative Latin Square parameter remark in `main.tex` (`arXiv:2311.00512v3`; the source preprint contains no figures), together with full self-contained proofs of Brouwer's trace-transfer lemma, Ma's quadric partial difference set theorem (Theorem 2.6), Ma's character-sum characterization, the hyperplane Singer difference set theorem, and Delsarte's dual partial difference set theorems. Section 6 records open future-work questions and contains no theorems to prove.
- **Statement divergences**: Three minor typographical discrepancies in the source preprint (in the Section 1 Negative Latin Square `λ` formula, the Delsarte dual formulas of Theorem 4.2, and the sign of `√Δ` yielding the `r = m - 1` dual PDS in Theorem 5.2) are repaired cleanly in the main theorems and accompanied by formal counterexample/disproof theorems in [`ErrataWitnesses.lean`](Papers/arxiv_2311_00512/ErrataWitnesses.lean); see [Formalization Notes](#formalization-notes). (In addition, a minor index typo `C_i^{(p^m-1)/(p-1) - 1}` inside display equations of Case 1 of Theorem 5.1 on `main.tex:328-329` denotes `C_i^{(p^m-1)/(p-1), 2m}`.)

## Module Map

- [`Papers/arxiv_2311_00512/`](Papers/arxiv_2311_00512/) — root module re-exporting all six formalization modules below.
- [`QuadraticForms.lean`](Papers/arxiv_2311_00512/QuadraticForms.lean) — Sections 1–2 (`main.tex:70, 90-178`): paper quadratic forms and nondegeneracy (Definition 2.1: `IsPaperQuadraticForm`, `IsPaperNondegenerate`), Negative Latin Square parameters (`IsNegativeLatinSquareParams`), the norm quadratic form `quadFormNorm` (`Q(x) = x ^ (p^m + 1)`, Proposition 2.2), Brouwer's trace-transfer lemma (Lemma 2.3: `brouwerLemma_nondegenerate`), `quadFormTraceNorm` (`Q₀(x) = Tr_{m/1}(x ^ (p^m + 1))`), Theorem 2.4 (Ma's Theorem 2.6: `maTheorem`), and the Negative Latin Square quadric PDS `xSet` (Theorem 2.5: `xSet_isTypeIIPDS`).
- [`Cyclotomy.lean`](Papers/arxiv_2311_00512/Cyclotomy.lean) — Section 3.1 (`main.tex:182, 189-237`): primitive elements (`IsPrimitiveElement`), cyclotomic classes `cyclotomicClass` (Definition 3.1), disjointness/partition/cardinality lemmas, subdivision across divisors `e ∣ e' ∣ q - 1`, and prime-subfield identification `𝔽_pˣ = C_0^{e, m}`.
- [`Characters.lean`](Papers/arxiv_2311_00512/Characters.lean) — Section 4 (`main.tex:265-292`): finite-field additive trace characters (`fieldTraceAddChar`, `fieldTraceAddCharEquiv`), product characters (`prodAddCharEquiv`), Ma's character-sum characterization (Theorem 4.1: `characterTHPDSs`), repaired Delsarte dual PDS theorems (Theorem 4.2: `dualPDS_pos_repaired`, `dualPDS_neg_repaired`), and trace-kernel dichotomy over cyclotomic classes (`sum_fieldTraceAddChar_cyclotomicClass`).
- [`SingerCyclotomy.lean`](Papers/arxiv_2311_00512/SingerCyclotomy.lean) — Section 3.2 & Section 4 (`main.tex:204-259, 277`): `isPrimitiveElement_norm`, Theorem 3.2 (`cycPDS_preimage`, `cycPDS_biUnion`), hyperplane Singer difference set (`traceHyperplaneSingerDiffSet`, `isDifferenceSet_traceHyperplaneSingerDiffSet`), Lemma 3.3 (`traceT_eq_biUnion`, `quadricNormIndices_eq_biUnion`), Theorem 3.4 (`cyclotomicUnionPDS`, `xSet_eq_cyclotomicUnionPDS`), and Corollary 3.5 (`shiftedQuadricPDS_isTypeIIPDS`, `charSum_shiftedQuadricPDS_mem`).
- [`MainConstruction.lean`](Papers/arxiv_2311_00512/MainConstruction.lean) — Section 5 & Section 1 (`main.tex:65, 72, 74, 298-413`): construction `dennistonSet` (`𝒟`), faithful three-case character-sum proof of Theorem 5.1 (`mainresultsmallcase`, `r = 1`), Delsarte dual construction (Theorem 5.2: `dualDennistonNeg_isTypeIIPDS`, `finalTheorem_dualPDSNeg_in_prod` for `r = m - 1`, alongside `dualDennistonPos_isTypeIIPDS` and `card_dualDennistonPos_ne_denniston_r_sub_one`), abstract elementary abelian existence (`exists_dennistonPDS_in_module`, `exists_dennistonPDS_zmod` for `r ∈ {1, m - 1}`), and the Negative Latin Square classification for Denniston parameters (`not_isNegativeLatinSquareParams_of_denniston_odd`, `isNegativeLatinSquareParams_of_denniston_even_half`, `eq_half_of_isNegativeLatinSquareParams_denniston`).
- [`ErrataWitnesses.lean`](Papers/arxiv_2311_00512/ErrataWitnesses.lean) — joint non-vacuity witnesses (`nonvacuity_denniston_m2`, `nonvacuity_denniston_m3`) realizing all standing hypotheses on `𝔽₉ × 𝔽₈₁` (`|F × E| = 729`) and `𝔽₂₇ × 𝔽₇₂₉` (`|F × E| = 19683`), plus formal disproofs for all three notes logged in [Formalization Notes](#formalization-notes).

## Shared Mathematical Infrastructure (`PaperLib`)

The general, paper-independent finite-field quadratic form, quadric PDS, and Delsarte character-duality foundations used here reside in `PaperLib/`:

- `PaperLib.LinearAlgebra.QuadraticForm.FiniteTraceTransfer` — polar kernel transfer for Scharlau/trace transfers, Brouwer's criterion in arbitrary characteristic (`nondegenerate_traceTransfer_iff_fintype`), characteristic-free hyperbolic plane splitting, and finite quadric fiber counts (`finiteQuadricSign`).
- `PaperLib.Combinatorics.DifferenceSet.QuadricPDS` — Ma's Theorem 2.6 constructing Type II regular partial difference sets from nondegenerate quadrics `Finset.quadricZeroFinset` across all characteristics and signs.
- `PaperLib.Combinatorics.DifferenceSet.CharacterDuality` — Ma's character-sum characterization (`Finset.isRegularPDS_iff_charSum_mem`) and Delsarte's dual PDS theorems (`Finset.dualPDSPos`, `Finset.dualPDSNeg`, biduality via `AddChar.doubleDualEquiv`).
- Existing canonical foundations reused: `PaperLib.Combinatorics.DifferenceSet.Defs`, `PaperLib.Combinatorics.DifferenceSet.DennistonOddFibers`, `PaperLib.Combinatorics.BlockDesign.DifferenceSet`, `PaperLib.Combinatorics.Additive.Bohr`, `PaperLib.NumberTheory.GaussSum.TraceExponentialSum`, and `PaperLib.FieldTheory.Finite.SubfieldLattice`.

## Formalization Notes

All three items below concern minor typographical discrepancies in the compiled preprint
`main.tex`
(`arXiv:2311.00512v3`). Each is repaired in the main Lean 4 theorems (all downstream results
are proved in full under standard Lean axioms), and the literal preprint formulas are formally
refuted in [`ErrataWitnesses.lean`](Papers/arxiv_2311_00512/ErrataWitnesses.lean).

### 1. Negative Latin Square parameter formula (`main.tex:70`, `arXiv:2311.00512v3`)

- **Compiled statement**: Section 1 states that Negative Latin Square type PDSs have
  parameters `(n^2, r(n+1), -n + r + 3r^2, r^2 + r)`.
- **Discrepancy**: The third parameter `λ` transposes the coefficients `1` and `3`; the standard
  Negative Latin Square parameter is `r^2 + 3r - n` (`-n + 3r + r^2`), which satisfies the PDS
  counting identity `k(k - 1) = λ k + μ(v - k - 1)`. Whenever `r ≥ 2`,
  `(-n + r + 3r^2) - (r^2 + 3r - n) = 2r(r - 1) > 0`. (In particular, for `n = 9, r = 2` as in
  `main.tex:178` at `p = 3, m = 2`, the literal formula gives `λ = 5` rather than `λ = 1`, and
  no `(81, 20, 5, 6)`-regular PDS exists in any finite group.)
- **Formal disproof & repair**:
  - Disproofs (standard Lean axioms): `Papers.arxiv_2311_00512.erratum1_nls_formula_false_concrete`
    and `Papers.arxiv_2311_00512.erratum1_nls_formula_false_for_all_ge_two`.
  - Repaired definition & theorems: `Papers.arxiv_2311_00512.IsNegativeLatinSquareParams`
    (`QuadraticForms.lean`), `Papers.arxiv_2311_00512.xSet_isNegativeLatinSquare`,
    `Papers.arxiv_2311_00512.isNegativeLatinSquareParams_of_denniston_even_half`, and
    `Papers.arxiv_2311_00512.eq_half_of_isNegativeLatinSquareParams_denniston`.

### 2. Delsarte dual PDS parameter formulas (Theorem 4.2, `main.tex:285-290`, `arXiv:2311.00512v3`)

- **Compiled statement**: Theorem 4.2 defines:
  - `γ = k - λ`,
  - `λ* = (v - 2k + β - √Δ)/√Δ + [4k* - v^2/√Δ + (v - 2k + β - √Δ/√Δ)^2]/4`.
- **Discrepancy**: Three typographical errors appear in these parameter formulas (compare
  Delsarte 1973 and Ma 1994):
  1. `γ` should be `k - μ`, not `k - λ` (since `Δ = (λ - μ)^2 + 4(k - μ)`).
  2. In `λ*`, the subtracted term inside the bracket should be `v^2 / Δ`, not `v^2 / √Δ`.
  3. In the final squared term of `λ*`, parentheses are omitted around the numerator
     `((v - 2k + β - √Δ) / √Δ)^2` (as written, `√Δ / √Δ = 1`).
- **Formal disproof & repair**:
  - Disproofs (standard Lean axioms): `Papers.arxiv_2311_00512.erratum2_dualPDS_literal_false_zmod_four`
    (on `{1, 3} ⊆ ZMod 4`) and `Papers.arxiv_2311_00512.erratum2_dualPDS_literal_false_denniston`
    (on `dennistonSet` at `p = 3, m = 2`).
  - Repaired theorems: `Papers.arxiv_2311_00512.dualPDS_pos_repaired` and
    `Papers.arxiv_2311_00512.dualPDS_neg_repaired` (`Characters.lean`), backed by
    `Finset.IsRegularPDS.exists_isRegularPDS_dualPDSPos` and
    `Finset.IsRegularPDS.exists_isRegularPDS_dualPDSNeg` in
    `PaperLib.Combinatorics.DifferenceSet.CharacterDuality`.

### 3. Dual sign choice for the `r = m - 1` Denniston PDS (Theorem 5.2, `main.tex:283, 298-301, 410-413`, `arXiv:2311.00512v3`)

- **Compiled statement**: Section 4 (`main.tex:283`, before Theorem 4.2) defines
  `D* = {χ ∈ G* : χ(D) = 1/2((λ - μ) + √Δ)}`, and Section 4 (`main.tex:298-301`) together with
  Theorem 5.2 (`main.tex:410-413`) apply Theorem 4.2 to the `r = 1` Denniston PDS `𝒟`
  (Theorem 5.1) to obtain a PDS with the `r = m - 1` Denniston parameters.
- **Discrepancy**: Every nonprincipal regular PDS `D` has two complementary Delsarte dual
  eigensets in `G*`, corresponding to `+√Δ` (`Finset.dualPDSPos`) and `-√Δ`
  (`Finset.dualPDSNeg`). For the `r = 1` Denniston PDS `𝒟`, the `+√Δ` eigenset `dualPDSPos` has
  cardinality `(p^m - p^(m-1) + 1)(p^(2m) - 1)` (e.g. `560` at `p = 3, m = 2`, and `13832` at
  `p = 3, m = 3`), which strictly exceeds the `r = m - 1` Denniston cardinality
  `(p^(2m-1) - p^m + p^(m-1))(p^m - 1)` (`168` at `p = 3, m = 2`, `5850` at `p = 3, m = 3`). It is
  the complementary `-√Δ` eigenset `Finset.dualPDSNeg` that realizes the exact `r = m - 1`
  Denniston parameters.
- **Formal disproof & repair**:
  - Disproofs (standard Lean axioms): `Papers.arxiv_2311_00512.card_dualDennistonPos_ne_denniston_r_sub_one`,
    `Papers.arxiv_2311_00512.erratum3_pos_dual_not_denniston_r_sub_one`, and
    `Papers.arxiv_2311_00512.erratum3_pos_dual_concrete_m2_and_m3`.
  - Repaired theorems: `Papers.arxiv_2311_00512.dualDennistonNeg_isTypeIIPDS` and
    `Papers.arxiv_2311_00512.finalTheorem_dualPDSNeg_in_prod` (`MainConstruction.lean`),
    alongside the exact parameters of the `+√Δ` eigenset in
    `Papers.arxiv_2311_00512.dualDennistonPos_isTypeIIPDS`.
