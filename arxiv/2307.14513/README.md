# Formalization of *On the Dimension of Cofinite Modules* (`arXiv:2307.14513`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On the dimension of cofinite modules*
- **Author(s)**: Majid Rahro Zargar, Ghader Ghasemi
- **Copyright**: Copyright © 2023 Majid Rahro Zargar, Ghader Ghasemi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.14513 (`arXiv:2307.14513v1`); arXiv math.AC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

None.

## Scope & Remarks

This formalization covers all definitions, theorems, motivating examples, counterexamples,
remarks, and cited literature steps in `main.tex` (`arXiv:2307.14513`,
dated 2023-07-26). Every theorem and construction in `Papers.arxiv_2307_14513` is verified with
zero `sorry`s strictly **under standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), without custom axioms or external axiomatized pillars.

In the concluding Remark (`main.tex` L257–266), the nonzero element $x$ of the local ring
$(R, \mathfrak{m})$ is tacitly a non-unit ($x \in \mathfrak{m}$), which is required for
$V(Rx) \neq \emptyset$ and $\dim(R/Rx) = 1$; the Lean statements
`isCofinite_span_localCohomology_one_of_no_mcm`,
`ringKrullDim_quotient_span_sup_annihilator_localCohomology_one_eq_one`, and
`nonComplete_remark_of_no_mcm` record `hx_m : x ∈ IsLocalRing.maximalIdeal R` explicitly while
`localCohomologyZeroQuotEquivHom` and `annihilator_localCohomology_one_eq_bot_of_no_mcm` only
require `x ≠ 0`.

## Module Map (`namespace Papers.arxiv_2307_14513`)

- [`Papers/arxiv_2307_14513/`](Papers/arxiv_2307_14513/): Public umbrella re-exporting all six
  paper modules.
- [`Defs.lean`](Papers/arxiv_2307_14513/Defs.lean):
  - Hartshorne `I`-cofiniteness (`IsCofinite`), subcategory $\mathscr{C}(R, I)_{cof}$
    (`isCofiniteObjectProperty`), Abelian ideal class $\mathscr{A}(R)$
    (`IsCofiniteAbelianIdeal`, `isCofiniteAbelianIdeals`), and universe/equivalence transfer
    (`isCofinite_iff_of_small`, `isCofinite_iff_of_sameUniv`, `isCofinite_iff_of_linearEquiv`,
    `isCofinite_iff_of_ringEquiv`, `IsCofinite.small`).
  - Support/power-torsion equivalence, finiteness of `(0 :_M I^n)` and `Ass_R M`, two-out-of-three
    short exact sequence and product closure (`isCofinite_prod_iff`), universe-polymorphic
    `\mathscr{A}(R)` closure (`IsCofiniteAbelianIdeal.ker_and_coker`), membership of `⊥` and
    regular principal ideals in `\mathscr{A}(R)`, coset prime avoidance, and radical helpers.
- [`ZeroDim.lean`](Papers/arxiv_2307_14513/ZeroDim.lean):
  - Melkersson's cofiniteness criterion (`[Me1, Lemma 2.1]`: `isCofinite_of_isArtinian_of_finite_hom`)
    and Artinianity in dimension zero (`[Me2, Lemma 2.1]`:
    `isArtinian_of_isCofinite_of_supportDim_le_zero`) over arbitrary Noetherian rings.
  - Bahmanpour's zero-dimensional annihilator identity (`[B3, Lemma 2.1]`:
    `ringKrullDim_quotient_sup_annihilator_eq_zero_of_isArtinian` and subsingleton companion),
    Melkersson's attached-prime identity (`ringKrullDim_quotient_sup_attachedPrime_eq_zero`), and
    local-torsion persistence (`[B3, Lemma 2.4]`:
    `isArtinian_and_isCofinite_powerTorsion_maximalIdeal`,
    `isArtinian_and_isCofinite_localCohomology_zero_maximalIdeal`).
  - Abelian closure of `I`-cofinite modules of dimension `≤ 0` / `< 1` (`[BNS, Theorem 2.7]`:
    `isCofinite_ker_coker_of_supportDim_le_zero`, `isCofinite_ker_coker_of_supportDim_lt_one`).
  - Introductory motivating examples: `E_R(k)` (`injectiveHull_residueField_isCofinite_and_dim_lt`,
    `exists_injectiveHull_residueField_isCofinite_and_dim_lt`,
    `injectiveHull_residueField_witness`) and `⊥`-cofinite finitely generated modules
    (`isCofinite_bot_dim_eq_of_finite`).
- [`PositiveDim.lean`](Papers/arxiv_2307_14513/PositiveDim.lean):
  - `[SHA, Proposition 15.22]` (`ringKrullDim_quotient_span_singleton_add_one_of_isListSystemOfParameters`),
    uniform `Ext` finiteness (`finite_ext_of_isCofinite_of_annihilator`),
    `[B2, Lemma 4.2]` (`localCohomology_one_principal_isCofinite_and_dim`), and
    `[B1, Theorem 3.4]` (`annihilator_localCohomology_one_principal_eq`).
  - Main Theorem 2.5 (`theorem_2_5`), Introduction Theorem (`intro_theorem`), affirmative answer to
    the Introduction Question (`intro_question`, including subsingleton `M`), Pirmohammadi's
    special case `[GP1]` (`pirmohammadi_corollary`, `pirmohammadi_corollary_mem`), and joint
    positive-dimensional witness (`pirmohammadi_corollary_witness`).
- [`FerrandRaynaudWitness.lean`](Papers/arxiv_2307_14513/FerrandRaynaudWitness.lean):
  - `[B4, Corollary 3.6]` (`localCohomology_one_not_finite_of_no_mcm`).
  - Explicit construction of a 2-dimensional Noetherian local domain `FerrandRaynaudRing`
    (`ferrandRaynaudRing_ringKrullDim`) admitting no nonzero maximal Cohen–Macaulay module
    (`ferrandRaynaudRing_no_nonzero_mcm`, `[HOK, §1]`, `[FR]`), witnessing non-finiteness of
    $H^1_{\mathfrak{m}}(R)$ (`exists_twoDim_noetherian_local_domain_no_nonzero_mcm`).
- [`NonCompleteRemark.lean`](Papers/arxiv_2307_14513/NonCompleteRemark.lean):
  - Concluding Remark (`main.tex` L254–269): isomorphism `(2.3)`
    (`localCohomologyZeroQuotEquivHom`), faithfulness `annihilator_localCohomology_one_eq_bot_of_no_mcm`,
    Artinianity and `(Rx)`-cofiniteness (`isArtinian_localCohomology_one_of_no_mcm`,
    `isCofinite_span_localCohomology_one_of_no_mcm`), dimension gap $1 \neq 0$, and necessity of
    completeness (`not_isAdicComplete_of_twoDim_no_mcm`, `nonComplete_remark_of_no_mcm`,
    `ferrandRaynaudRing_nonComplete_remark`).
- [`HartshorneExample.lean`](Papers/arxiv_2307_14513/HartshorneExample.lean):
  - Hartshorne's counterexample over `R = k[[x, y, z, w]]`, `I = (x, z)`, `t = xy - zw`,
    `M = R ⧸ (t)` (`hartshorne_isZero_localCohomology_ne_two`,
    `hartshorne_exact_localCohomology_two`, `hartshorne_localCohomology_two_isCofinite`,
    `hartshorne_support_localCohomology_two`, `hartshorne_supportDim_localCohomology_two`,
    `hartshorne_not_isCofinite_localCohomology_two_quot`,
    `hartshorne_not_isCofiniteAbelianIdeal`, `hartshorne_counterexample`).
