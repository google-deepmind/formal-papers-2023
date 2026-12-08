# Engel's Theorem in Mathlib (`arXiv:2304.10424v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Oliver Nash, *"Engel's theorem in Mathlib"* (`arXiv:2304.10424v1`),
verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Engel's theorem in Mathlib*
- **Author(s)**: Oliver Nash (Department of Mathematics, Imperial College London)
- **Copyright**: Copyright © 2023 Oliver Nash (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.10424 (`arXiv:2304.10424v1`, submitted 2023-04-20); arXiv
  cs.LO / math.RT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (canonical URL: https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original paper is provided as-is without representations or
  warranties of any kind, as set forth in Section 5 of the Creative Commons Attribution 4.0
  International Public License (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2304_10424/` and
  `Papers/arxiv_2304_10424/*.lean`) and companion documentation (`Papers/arxiv_2304_10424/README.md`
) are an AI-generated Lean 4 formalization adapted from
  the source preprint `arXiv:2304.10424v1`, translating and formalizing the paper's mathematical
  definitions, statements, and proofs in Lean 4 over `Mathlib` and `TauCeti`. No endorsement by, or
  affiliation with, the original author is implied.

## Mathematical Scope

Every formalizable mathematical definition, equation, proposition, lemma, theorem, and corollary
across Sections 1–6 of `arXiv:2304.10424v1` is formalized unconditionally under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), with coefficients in an arbitrary commutative
ring $R$ and all declarations placed inside `namespace Papers.arxiv_2304_10424`:

1. **Lie Algebras, Associative Lie Rings, and Nilpotent Lie Modules (Sections 1–3.1)**:
   - Characterization of associative Lie rings (`IsAssociativeLieRing`) as 2-step nilpotent Lie
     rings (`isAssociativeLieRing_iff_lie_lie_eq_zero`,
     `isAssociativeLieRing_iff_lowerCentralSeries_two_eq_bot`,
     `isNilpotent_of_isAssociativeLieRing`, Footnote 2).
   - Explicit $k$-fold right-nested Lie bracket `iteratedLie` and Equation (1)
     (`lowerCentralSeries_le_iff_forall_iteratedLie_mem`,
     `lowerCentralSeries_eq_bot_iff_forall_iteratedLie`,
     `isNilpotent_iff_exists_forall_iteratedLie_eq_zero`).
   - Equation (2): every non-trivial nilpotent Lie module $M$ contains a non-zero element $m_0$
     annihilated by all $x \in L$, constructed directly via the minimal nilpotency length
     (`exists_iteratedLie_ne_zero_forall_lie_eq_zero`, `exists_ne_zero_forall_lie_eq_zero`,
     `nontrivial_max_triv_of_is_nilpotent`).
2. **Acting Nilpotently and Uniform Exponents (Section 3.2)**:
   - Nilpotent endomorphism action `ActsNilpotently R L M` (characterized both pointwise and on
     `(LieModule.toEnd R L M).range`), constant-sequence identity
     $\phi_x^k(m) = [x, [x, \ldots, [x, m]\cdots]]$ (`iteratedLie_const_eq_toEnd_pow`), uniform
     nilpotency of endomorphisms on a nilpotent Lie module (`nilpotent_endo_of_nilpotent_module`),
     and the Noetherian equivalence
     $(\forall x, \exists k, \phi_x^k = 0) \iff (\exists k, \forall x, \phi_x^k = 0)$
     (`forall_exists_pow_toEnd_eq_zero_iff_exists_forall`).
3. **Engel's Theorem, Proof Architecture, and Lattice Maximality (Sections 4 & 6)**:
   - Reduction to the image $L' = \mathrm{range}(\phi) \subseteq \mathrm{End}_R(M)$
     (`is_nilpotent_range_to_endomorphism_iff`), binomial-theorem nilpotency of $\mathrm{ad}$ on
     subalgebras of associative algebras (`is_nilpotent_ad_of_is_nilpotent`,
     `actsNilpotently_range_toEnd_self`), and the lower-central-series induction step
     (`lcs_le_lcs_of_is_nilpotent_span_sup_eq_top`, `isNilpotent_of_isNilpotent_span_sup_eq_top`).
   - Engelian subalgebra enlargement via Equation (3) ($[K, x] \subseteq K$ for some
     $x \in L' \setminus K$, `engelianSubalgebras`, `exists_notMem_and_lie_mem_of_isEngelian_ne_top`,
     `adjoinNormalizerSubalgebra`, `isEngelian_adjoinNormalizerSubalgebra`,
     `exists_gt_mem_engelianSubalgebras`).
   - The weaker Section 6 subalgebra lattice maximality condition (`HasSubalgebraMaximalElement`,
     `hasSubalgebraMaximalElement_iff_wellFoundedGT`, `hasSubalgebraMaximalElement_of_isNoetherian`,
     `hasSubalgebraMaximalElement_of_surjective`,
     `isNilpotent_iff_forall_of_range_hasSubalgebraMaximalElement`,
     `isEngelian_of_hasSubalgebraMaximalElement`,
     `isNilpotent_iff_forall_of_hasSubalgebraMaximalElement`).
   - Engel's theorem for Noetherian Lie algebras and Noetherian Lie modules
     (`is_engelian_of_is_noetherian`, `is_nilpotent_iff_forall`, `isNilpotent_iff_actsNilpotently`,
     `isNilpotent_iff_forall_of_isNoetherian_module`), unifying parts (a) and (b) of the
     traditional field-coefficient version (`engel_traditional_part_a`,
     `engel_traditional_part_a_ad`, `engel_traditional_part_b_noetherian`,
     `engel_traditional_part_b`, `engel_traditional_part_b_apply`).
4. **The Zero Root Space, Cartan Subalgebras, and Canonical Benchmarks (Section 5)**:
   - Nilpotency of the zero generalized weight space and zero root space derived via Engel's
     theorem (`isNilpotent_toEnd_genWeightSpace_zero`, `is_nilpotent_zero_weight_space`,
     `is_nilpotent_strict_zero_weight_space`, `isNilpotent_rootSpace_zero`).
   - Pointwise and uniform-exponent characterizations of $L^0 = \mathrm{rootSpace}\ H\ 0$
     (`mem_rootSpace_zero_iff`, `mem_rootSpace_zero_iff_exists_forall`,
     `mem_zero_root_subalgebra_iff`, `mem_zero_root_subalgebra_iff_exists_forall`), inclusion
     $H \subseteq L^0$ (`le_zero_root_subalgebra`), self-normalization
     (`normalizer_zero_root_subalgebra`), and Equation (4): $H = L^0 \iff H$ is a Cartan
     subalgebra when $L$ is Noetherian (`zero_root_subalgebra_eq_iff_is_cartan`,
     `eq_zero_root_subalgebra_iff_is_cartan`).
   - Intended-domain benchmarks on canonical `TauCeti` carriers: the non-abelian integral
     Heisenberg Lie algebra `TauCeti.heisenberg ℤ` (and `TauCeti.heisenberg ℚ` acting on
     $\mathbb{Q}^3$ for traditional part (b)), and the proper nontrivial diagonal Cartan
     subalgebra `TauCeti.slTwoDiagonalCartan ℤ` inside the non-nilpotent integral Lie algebra
     `LieAlgebra.SpecialLinear.sl (Fin 2) ℤ` witnessing Equation (4) over $\mathbb{Z}$.

## Section-to-Module Mapping

All declarations live in `namespace Papers.arxiv_2304_10424`.

| Paper Section | Lean 4 Module | Key Declarations |
|:--- |:--- |:--- |
| Section 1 (Introduction & Footnote 2) | `Papers.arxiv_2304_10424.Nilpotency` | `IsAssociativeLieRing`, `isAssociativeLieRing_iff_lie_lie_eq_zero`, `isAssociativeLieRing_iff_lowerCentralSeries_two_eq_bot`, `isNilpotent_of_isAssociativeLieRing` |
| Section 3.1 (Lower central series, Eqs. (1)–(2)) | `Papers.arxiv_2304_10424.Nilpotency` | `iteratedLie`, `isNilpotent_iff_exists_forall_iteratedLie_eq_zero`, `exists_iteratedLie_ne_zero_forall_lie_eq_zero`, `exists_ne_zero_forall_lie_eq_zero`, `nontrivial_max_triv_of_is_nilpotent` |
| Section 3.2 (Acting nilpotently & corollary) | `Papers.arxiv_2304_10424.Nilpotency`, `Papers.arxiv_2304_10424.Engel` | `ActsNilpotently`, `iteratedLie_const_eq_toEnd_pow`, `nilpotent_endo_of_nilpotent_module`, `forall_exists_pow_toEnd_eq_zero_iff_exists_forall` |
| Section 4 (Engel's theorem & traditional versions) | `Papers.arxiv_2304_10424.Engel` | `is_engelian_of_is_noetherian`, `is_nilpotent_iff_forall`, `isNilpotent_iff_actsNilpotently`, `engel_traditional_part_a`, `engel_traditional_part_a_ad`, `engel_traditional_part_b`, `engel_traditional_part_b_apply`, `engel_traditional_part_b_noetherian` |
| Sections 4.1–4.3 (Engelian algebras & main argument) | `Papers.arxiv_2304_10424.Engel` | `is_nilpotent_range_to_endomorphism_iff`, `is_nilpotent_ad_of_is_nilpotent`, `lcs_le_lcs_of_is_nilpotent_span_sup_eq_top`, `isNilpotent_of_isNilpotent_span_sup_eq_top`, `engelianSubalgebras`, `exists_notMem_and_lie_mem_of_isEngelian_ne_top`, `adjoinNormalizerSubalgebra`, `isEngelian_adjoinNormalizerSubalgebra`, `exists_gt_mem_engelianSubalgebras` |
| Section 5 (The zero root space & canonical benchmarks) | `Papers.arxiv_2304_10424.ZeroRootSpace` | `mem_rootSpace_zero_iff`, `mem_rootSpace_zero_iff_exists_forall`, `is_nilpotent_zero_weight_space`, `zero_root_subalgebra_eq_iff_is_cartan`, `heisenberg_isAssociativeLieRing`, `slTwoDiagonalCartan_int_zeroRootSubalgebra_eq` |
| Section 6 (Conclusion: lattice maximality condition) | `Papers.arxiv_2304_10424.Engel` | `HasSubalgebraMaximalElement`, `isNilpotent_iff_forall_of_range_hasSubalgebraMaximalElement`, `isEngelian_of_hasSubalgebraMaximalElement`, `isNilpotent_iff_forall_of_hasSubalgebraMaximalElement` |
