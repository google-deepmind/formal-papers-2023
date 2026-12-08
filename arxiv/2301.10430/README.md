# Extremal Problems on Multigraphs (`arXiv:2301.10430`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ran Gu and Shuaichao Wang, *"On extremal problems on multigraphs"*
(`arXiv:2301.10430v1`, published in *Graphs and Combinatorics*, DOI
`10.1007/s00373-024-02850-0`).

## Source & Attribution

- **Title**: *On extremal problems on multigraphs*
- **Author(s)**: Ran Gu, Shuaichao Wang
- **Copyright**: Copyright © 2024 Ran Gu, Shuaichao Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.10430 (`arXiv:2301.10430v1`); DOI: https://doi.org/10.1007/s00373-024-02850-0; *Graphs and Combinatorics*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, constructions, lemmas, and parts `(i)`–`(iv)` of Theorem 1 in
`MULTIGRAPH.tex` are formalized under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorem axioms or unproved
hypotheses. Three minor mathematical discrepancies in intermediate steps are documented,
witnessed by formal counterexamples, and repaired cleanly in
[Formalization Notes](#formalization-notes) so that all headline conclusions hold in full.

## Module Structure

- **Shared Turán multigraph foundations**:
  - `PaperLib/Combinatorics/ExtremalGraphTheory/MultigraphProductTuran.lean`: discrete integral
    AM–GM inequalities (with equality characterization and strict forms), `(s, q)`-multigraphs
    (`ExtremalMultigraph.IsSQMultigraph`), multiplicity products
    (`ExtremalMultigraph.uniformTotalProd`), product extremal numbers and densities (`prodExtremal`,
    `prodDensity`), Katona–Nemetz–Simonovits averaging monotonicity, the Turán multigraph family
    `T_{r,d}(a, n)` (`turanWeight`, `IsTuranMultigraph`, `turanMaxEdges`, `turanMaxProd`), and
    `ExtremalMultigraph.DayFalgasRavryTreglownConjecture`.
- **Paper formalization (`namespace Papers.arxiv_2301_10430`)**:
  - [`Papers/arxiv_2301_10430/`](Papers/arxiv_2301_10430/): root export module.
  - [`Papers/arxiv_2301_10430/PartitionOpt.lean`](Papers/arxiv_2301_10430/PartitionOpt.lean):
    exact edge sums and products on `T_{2,2}(a, n)`, `Σ_{2,2}(a, 5) = 10a + 4`, analysis of
    `F(a) = ln(1 - 3/(a+1)) / ln(1 - 1/(a+1))`, Lemmas 2 and 3, and exact formulas for
    `Π_{2,2}(a, n)` at `n = 5, 6, 7`.
  - [`Papers/arxiv_2301_10430/SmallCasesAndAsymptotics.lean`](Papers/arxiv_2301_10430/SmallCasesAndAsymptotics.lean):
    averaging and AM–GM upper bounds for `n ≥ 5`, Theorem 1(i) (`n ≥ 8`, proved for `n ≥ 7`),
    Theorem 1(iii) (`n = 6`, including the `C_6` lower bound `a^9 (a+1)^6` and pointwise failure
    of Conjecture 1 at `n = 6`), Theorem 1(iv) (`n = 5`), and counterexample witnesses for Lemma 1
    and Case II Subcase 3(b)(ii).
  - [`Papers/arxiv_2301_10430/CaseN7.lean`](Papers/arxiv_2301_10430/CaseN7.lean): `G^{a+1}`,
    Claim 1, Case I elimination, sharp Case II–IV bounds, direct double-counting exclusion of
    `(a - 1)`-multiplicity edges at product `(a - 1) a^{11} (a + 1)^9` (plus the 9-edge `C_4`-free
    witness), and Theorem 1(ii).
  - [`Papers/arxiv_2301_10430/Main.lean`](Papers/arxiv_2301_10430/Main.lean): unified
    `theorem_one`, `conjecture_pointwise_equality_summary`, and the joint non-vacuity check
    `standing_hypotheses_inhabited`.
- **Formalization Notes**: See [Formalization Notes](#formalization-notes).

## Formalization Notes

This section records three minor mathematical discrepancies encountered while formalizing
Ran Gu and Shuaichao Wang, *"On extremal problems on multigraphs"* (`arXiv:2301.10430v1`,
published in *Graphs and Combinatorics*, DOI `10.1007/s00373-024-02850-0`). Every discrepancy
admits a clean local repair, and all parts of Theorem 1 remain true and are proved in full under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Truncated product index and index bounds in Lemma 1

- **Source location**: `MULTIGRAPH.tex:176–182` (`arXiv:2301.10430v1`).
- **Discrepancy**: Line 177 states `a, n \in [0, n]` (intended `t \in [0, n]`), and part (ii) on
  lines 180–181 omits `a \ge 1` and prints the upper limit of the product as `\Pi_{i=1}^t \omega_i`
  rather than the full `n`-term product `\Pi_{i=1}^n \omega_i`. Taken literally with `a = 1`,
  `n = 2`, `t = 0`, and `ω = (0, 2)`, the empty product `\Pi_{i=1}^0 \omega_i = 1` strictly
  exceeds `(1 - 1) * 1^{2 - 0 - 2} * (1 + 1)^{0 + 1} = 0`.
- **Lean witness**: `Papers.arxiv_2301_10430.erratum_lemma_one_literal_discrepancy`
  ([`Papers/arxiv_2301_10430/SmallCasesAndAsymptotics.lean`](Papers/arxiv_2301_10430/SmallCasesAndAsymptotics.lean)).
- **Repair**: The intended full-product inequalities over `s` (`#s = n`, `1 ≤ a`, `t + 2 ≤ #s`)
  are proved in `Finset.prod_le_pow_mul_pow_of_sum_eq`,
  `Finset.prod_le_mul_pow_mul_pow_of_le_pred`, and `Finset.prod_lt_mul_pow_mul_pow_of_lt_pred` in
  `PaperLib/Combinatorics/ExtremalGraphTheory/MultigraphProductTuran.lean`.

### 2. Missing 4-cycle configuration in Case II, Subcase 3(b)(ii) (`n = 7`)

- **Source location**: `MULTIGRAPH.tex:373–384` (`arXiv:2301.10430v1`).
- **Discrepancy**: Under `n = 7` and `a ≥ 3`, Subcase 3(b)(ii) fixes `w({1, 2}) = a + 2`,
  `w({2, 3}) = a + 1`, `w({1, 3}) = a`, and assumes no vertex in `{4, 5, 6, 7}` sends an edge of
  multiplicity `a + 1` into `{1, 2, 3}`. Lines 373–374 inspect only `{5, 6, 7}` instead of the
  four-vertex complement `{4, 5, 6, 7}` and conclude that `G` has at most `3` edges of multiplicity
  `a + 1` and `P(G) ≤ a^{17} (a + 1)^3 (a + 2)` (resulting in the overall Case II bound
  `P(G) ≤ a^{16} (a + 1)^4 (a + 2)` on line 384). In fact, `{4, 5, 6, 7}` can carry a 4-cycle of
  edges of multiplicity `a + 1` while keeping every 5-set at weight at most `10a + 4`, yielding
  `5` edges of multiplicity `a + 1` and product
  `a^{15} (a + 1)^5 (a + 2) > a^{16} (a + 1)^4 (a + 2) > a^{17} (a + 1)^3 (a + 2)` for all `a ≥ 3`.
- **Lean witness**: `Papers.arxiv_2301_10430.counterexampleGStar` and
  `Papers.arxiv_2301_10430.erratum_case_two_subcase_three`
  ([`Papers/arxiv_2301_10430/SmallCasesAndAsymptotics.lean`](Papers/arxiv_2301_10430/SmallCasesAndAsymptotics.lean)).
- **Repair**: `Papers.arxiv_2301_10430.seven_case_two_bound`
  ([`Papers/arxiv_2301_10430/CaseN7.lean`](Papers/arxiv_2301_10430/CaseN7.lean)) proves the sharp
  Case II upper bound `uniformTotalProd 2 w ≤ a ^ 15 * (a + 1) ^ 5 * (a + 2)` across all subcases.
  Since `a ^ 15 * (a + 1) ^ 5 * (a + 2) < (a - 1) * a ^ 11 * (a + 1) ^ 9` holds for all `a ≥ 3`,
  Theorem 1(ii) still holds as stated (`Papers.arxiv_2301_10430.seven_prod_lt_upper`).

### 3. Application of Claim 1 to a 9-edge graph (`n = 7`)

- **Source location**: `MULTIGRAPH.tex:409–413` (`arXiv:2301.10430v1`).
- **Discrepancy**: When showing that an `(n, 5, 10a + 4)`-multigraph on `7` vertices containing an
  edge `e` of multiplicity `a - 1`, `11` edges of multiplicity `a`, and `9` edges of multiplicity
  `a + 1` cannot exist, line 409 invokes Claim 1 (lines 324–344) to conclude that `G^{a+1}`
  contains a `C_4`. However, Claim 1 assumes Case I (`8` edges of multiplicity `a + 1` and all edge
  multiplicities in `{a, a + 1}`), and a simple graph on `7` vertices with `9` edges does not
  necessarily contain a `C_4` (for example, three triangles sharing a common vertex).
- **Lean witness**: `Papers.arxiv_2301_10430.erratum_nine_edge_no_c4`
  ([`Papers/arxiv_2301_10430/CaseN7.lean`](Papers/arxiv_2301_10430/CaseN7.lean)).
- **Repair**: `Papers.arxiv_2301_10430.seven_prod_lt_of_exists_weight_le_pred`
  ([`Papers/arxiv_2301_10430/CaseN7.lean`](Papers/arxiv_2301_10430/CaseN7.lean)) proves the strict
  inequality `uniformTotalProd 2 w < (a - 1) * a ^ 11 * (a + 1) ^ 9` directly by double counting
  over the 5-vertex complement `A = [7] \ e_0` (`3 k + 4 d_u ≤ 20`, `3 k + 4 d_v ≤ 20`, and
  `k + d_u + d_v = 9` force `k ≤ 1`, `d_u + d_v ≥ 8`, and at least `3` common `(a + 1)`-neighbors
  of `u, v` in `A`, yielding a 5-set of total multiplicity at least `10a + 5`).

### Minor Typographic Notes

- Lines 333 and 342 print `\binom{2}{2}a+4` in prose where `\binom{5}{2}a+4` is meant.
- Lines 436 and 441 write `\mathcal{T}_{2,2}(a,6) = ...` where `\Pi_{2,2}(a,6) = ...` is meant
  (line 443 displays `\Pi_{2,2}(a,6)`).
