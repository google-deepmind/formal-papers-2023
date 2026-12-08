# Formalization of *Some applications of a new approach to factorization* (`arXiv:2312.08145`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete Lean 4 formalization of Laura Cossu's paper *Some applications of a new approach to factorization* (`arXiv:2312.08145`), covering the abstract premonoid factorization framework, classical algebraic applications (unit-cancellative and Dedekind-finite monoids, direct-sum decompositions of modules of finite uniform dimension, the Lasker–Noether theorem, Halter-Koch's irreducible decomposition in $r$-Noetherian monoids, and reduced power monoids), idempotent and transposition factorizations in $\mathrm{r.fix}$-premonoids of finite transformation monoids (including Howie's theorem and its quantitative refinement), and reflection factorizations in orthogonal groups (recovering the Cartan–Dieudonné theorem).

All definitions, lemmas, propositions, theorems, and corollaries are completely proved with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Some applications of a new approach to factorization*
- **Author(s)**: Laura Cossu
- **Copyright**: Copyright © 2023 Laura Cossu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.08145 (`arXiv:2312.08145v2`; submitted 2023-12-13, updated 2024-01-10); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Architecture

### Paper Modules (`Papers.arxiv_2312_08145`)

- [`Papers/arxiv_2312_08145/`](Papers/arxiv_2312_08145/): Root umbrella importing and re-exporting all formalization modules for `arXiv:2312.08145`.
- [`Papers/arxiv_2312_08145/AbstractPremonoids.lean`](Papers/arxiv_2312_08145/AbstractPremonoids.lean): Section 2 — premonoids, units, quarks, irreducibles of degree $s$, height, strong Artinianity, Tringali's abstract factorization theorem (`thm: FTF`), bounded-length quark factorization (`thm: strongly Artinian`), Cossu–Tringali's characterization of factorability (`Proposition 2.8`), and explicit counterexamples (`Remark 2.1` and `Remark 2.3`, including the Puiseux monoid $\langle 1/p \mid p \text{ prime}\rangle$).
- [`Papers/arxiv_2312_08145/ClassicalApplications.lean`](Papers/arxiv_2312_08145/ClassicalApplications.lean): Section 3 — atomicity of unit-cancellative monoids with ACCPL and ACCPR, factorability of Dedekind-finite monoids with ACCP, direct-sum decompositions of modules of finite uniform dimension, the Lasker–Noether primary decomposition theorem, Halter-Koch's irreducible decomposition for $r$-Noetherian commutative monoids, and factorability of reduced finite power monoids `ReducedFinPowerMonoid M` (`PaperLib.Algebra.Group.Pointwise.PowerMonoid.Defs`).
- [`Papers/arxiv_2312_08145/TransformationMonoid.lean`](Papers/arxiv_2312_08145/TransformationMonoid.lean): Section 4 — $\mathrm{r.fix}$-premonoids, fixed-point characterization on full transformation monoids, height formulas, characterization of quarks and irreducibles in the singular submonoid as quasi-identities, Howie's theorem, quantitative bound $2(n - |\mathrm{fix}(\alpha)|) - 1$, and transposition bound $n - |\mathrm{fix}(\alpha)| - 1$ on symmetric groups.
- [`Papers/arxiv_2312_08145/EndomorphismOrthogonal.lean`](Papers/arxiv_2312_08145/EndomorphismOrthogonal.lean): Section 5 — $\mathrm{r.fix}$-premonoids on endomorphism rings of finite free modules over principal ideal domains, characterization of quarks in $\mathrm{Aut}_D(M)$, characterization of quarks and irreducibles in $\mathcal{O}(n)$ as reflections, and the Cartan–Dieudonné theorem.

### Supporting Library Modules (`PaperLib`)

- `PaperLib.GroupTheory.Semigroup.Premonoid`: General universe-polymorphic theory of premonoids, height, strong Artinianity, abstract factorization theorems, two-sided divisibility premonoids, and right-fixed-point premonoids.
- `PaperLib.GroupTheory.Semigroup.WeakIdealSystem`: Weak ideal systems (multiplicative hull operators) on commutative monoids, $r$-ideals, $r$-Noetherianity, and finite irreducible decompositions.
- `PaperLib.RingTheory.OreLocalization.UniformDimAdditivity`: Invariance of Goldie uniform dimension under essential extensions, finite product and direct-sum additivity, and equivalence between finite Goldie dimension and $\mathrm{udim}_R(M) < \top$.
- `PaperLib.Algebra.Group.Pointwise.PowerMonoid.Defs`: Existing canonical `ReducedFinPowerMonoid` carrier used in Proposition 3.6.

## Paper-to-Lean Correspondence

| Paper Reference | Description | Lean Declaration(s) (`Papers.arxiv_2312_08145`) |
|:--- |:--- |:--- |
| Section 2.1, Remark 2.1 | Premonoids, units, quarks, irreducibles, atoms, Dedekind-finite/acyclic/unit-cancellative relations, antimatter and subpremonoid properties | `atom_isIrreducible`, `quark_isIrreducible`, `isIrreducibleOfDegree_of_mem_discreteIcc`, `div_irreducible_atom_quark_coincide_of_isAcyclic`, `affinePosRat_isUnitCancellative_and_not_isAcyclic`, `multiplicative_nnrat_no_classicalAtom_and_no_div_irreducible`, `unionSet_no_classicalAtom`, `div_subpremonoid_eq_div_of_divisor_closed` |
| Theorem 2.2 (`thm: FTF`) | Every Artinian premonoid is $s$-factorable for every $s \ge 2$ | `artinian_premonoid_isSFactorable`, `artinian_premonoid_isFactorable` |
| Remark 2.3 (`rem:height`) | Height properties, strong Artinianity, and Artinian non-strongly-Artinian Puiseux monoid $\langle 1/p \mid p \text{ prime}\rangle$ | `finite_premonoid_isStronglyArtinian`, `height_eq_one_iff_isQuark`, `height_eq_zero_iff_isUnit`, `height_subpremonoid_le_and_isStronglyArtinian`, `isStronglyArtinian_isArtinian_and_height_lt`, `primeReciprocalSubmonoid_div_isArtinian_and_not_isStronglyArtinian` |
| Theorem 2.4 (`thm: strongly Artinian`) | Bounded-length quark factorization $(s-1)\mathrm{ht}(x) - (s-2)$ | `strongly_artinian_bounded_quark_factorization` |
| Proposition 2.5 (Cossu–Tringali 2023, Prop. 2.8) | Equivalence between factorability over $A$ and existence of an Artinian premonoid | `subset_closure_iff_exists_artinian_premonoid` |
| Section 3.1, Corollary 3.1 | Unit-cancellative monoids with ACCPL and ACCPR are atomic | `accp_of_isUnitCancellative_of_accpl_accpr`, `unitCancellative_accpl_accpr_atomic` |
| Corollary 3.2 | Dedekind-finite monoids with ACCP factor into irreducibles | `dedekindFinite_accp_factorable` |
| Section 3.2, Corollary 3.3 (`corollary cat`) | Finite uniform dimension modules decompose as direct sums of indecomposables | `corollary_cat_finite_uniformDim_direct_sum` |
| Section 3.3, Corollary 3.4 | Lasker–Noether primary decomposition theorem | `lasker_noether_primary_decomposition` |
| Section 3.3, Corollary 3.5 | Irreducible $r$-ideal decomposition in $r$-Noetherian monoids | `halter_koch_r_noetherian_irreducible_decomposition` |
| Section 3.4, Proposition 3.6 | Dedekind-finiteness, trivial unit group, and factorability of reduced power monoids $\mathcal{P}_{\mathrm{fin},1}(M)$ | `reducedPowerMonoid_dedekindFinite_and_factorable` |
| Definition 4.1 (`def:rfix`) | $\mathrm{r.fix}$-preorder and $\mathrm{r.fix}$-premonoid | `rfixSet`, `rfixPremonoid`, `rfixPremonoid_le_iff`, `rfixPremonoid_isUnit_iff` |
| Lemma 4.2 (`fix-preorder`) & Remark 4.3 | $f \preceq_{\mathrm{r.fix}} g \iff \mathrm{fix}(g) \subseteq \mathrm{fix}(f)$ and height bound | `rfixPremonoid_end_le_iff`, `rfixPremonoid_end_isStronglyArtinian`, `rfixPremonoid_end_height_le` |
| Propositions 4.4 & 4.5 | Quarks and irreducibles in the singular transformation monoid are quasi-identities | `isQuark_singularSubmonoid_iff`, `isQuasiIdentity_of_isIrreducible_singularSubmonoid` |
| Corollary 4.6 (`cor: Howie`) & Theorem 4.7 | Howie's theorem and quantitative bound $2(n - |\mathrm{fix}(\alpha)|) - 1$ | `exists_prod_isQuasiIdentity`, `exists_prod_isQuasiIdentity_length_le` |
| Proposition 4.8 & Theorem 4.9 | Quarks in symmetric groups are transpositions and bound $n - |\mathrm{fix}(\alpha)| - 1$ | `isQuark_permSubmonoid_iff`, `exists_prod_isSwap_length_le` |
| Remark 5.1 & Proposition 5.2 | $\mathrm{r.fix}$-premonoid on $\mathrm{End}_D(M)$ over a PID and characterization of quarks in $\mathrm{Aut}_D(M)$ | `fixSubmodule_exists_isCompl`, `rfix_end_le_iff`, `rfix_end_isStronglyArtinian`, `isQuark_unitSubmonoidEnd_iff` |
| Remark 5.3 & Proposition 5.4 | Quarks and irreducibles in $\mathcal{O}(n)$ are orthogonal reflections | `isQuark_orthogonalSubmonoid_iff`, `isIrreducible_orthogonalSubmonoid_iff` |
| Corollary 5.5 (`cor: CD`) | Cartan–Dieudonné theorem (at most $n$ reflections) | `cartan_dieudonne_of_innerProductSpace`, `cartan_dieudonne_euclideanSpace` |
