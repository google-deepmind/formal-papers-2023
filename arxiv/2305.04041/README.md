# Formalization of `arXiv:2305.04041v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ahmed Zahari, *Classification, $\alpha^k$-Derivations and Centroids of
$4$-dimensional Complex Hom-associative Dialgebras* (`arXiv:2305.04041v1`,
`main.tex`).

All sound definitions, structure theory (Section 2), structure-constant varieties and
$\mathrm{GL}_n(K)$-orbit correspondences (Section 3), graded derivation and triple-derivation
theory (Section 4), and associative-dialgebra centroid theory (Section 5) are formalized under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Several key classification,
derivation, and centroid claims in Sections 3–5 fail under the paper's standing and local
hypotheses; each is formally disproved in `namespace Papers.arxiv_2305_04041` under standard
Lean axioms only (with standing-hypothesis non-vacuity witnesses). Two downstream 4-dimensional
tables—Theorem 4.11 and Theorem 5.10—depend strictly on the refuted 4-dimensional classification
(Theorem 3.3) and are omitted (see `## Formalization Notes` below).

## Formalization Notes

All discrepancies below refer to `main.tex` (`arXiv:2305.04041v1`)
and are verified in Lean 4 under standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

### Repairable Local Discrepancies

1. **Definition 2.4 — Hom-dendriform third identity (`main.tex:237`, `arXiv:2305.04041v1`):**
   - *Source text:* Prints $(x \prec y + x \succ y) \prec \alpha(z)$ instead of
     $(x \prec y + x \succ y) \succ \alpha(z)$ (cf. `main.tex:278`).
   - *Formalization:* The paper's own 3-dimensional example (`main.tex:249`) refutes the literal
     printed identity (`Papers.arxiv_2305_04041.not_isLiteralLine237HomDendriform_exampleThreeDim`)
     while satisfying the corrected Hom-dendriform axiom (`Dialgebra.HomDendriformAlgebra`,
     `Papers.arxiv_2305_04041.homDendriform_exampleThreeDim`).

2. **Example 2.7 — Two-dimensional Hom-Zinbiel tables (`main.tex:262–264`, `arXiv:2305.04041v1`):**
   - *Source text:* Lists three 2-dimensional tables on $\{e_1, e_2\}$ as Hom-Zinbiel algebras.
   - *Formalization:* Over $\mathbb{C}$, none of the three tables satisfies the Hom-Zinbiel
     identity (`Papers.arxiv_2305_04041.not_isHomZinbiel_tableOne`,
     `Papers.arxiv_2305_04041.not_isHomZinbiel_tableTwo`,
     `Papers.arxiv_2305_04041.not_isHomZinbiel_tableThree`), and tables (2)–(3) fail
     multiplicativity. A nonzero multiplicative 2-dimensional complex Hom-Zinbiel algebra is given
     in `Papers.arxiv_2305_04041.homZinbiel_repairedTwoDim` ($\alpha(e_2) = e_1 + e_2$,
     $e_2 \circ e_2 = e_1$).

3. **Proposition 2.14 — Multiplicativity under linear base-change transport (`main.tex:399`, `arXiv:2305.04041v1`):**
   - *Source text:* Claims that the transported dialgebra $(A, \dashv', \vdash', \alpha')$
     defined via an invertible linear map $f$ is multiplicative without requiring the source
     dialgebra $(A, \dashv, \vdash, \alpha)$ to be multiplicative.
   - *Formalization:* Multiplicativity of `selfTransport` holds if and only if the source
     dialgebra is multiplicative (`Papers.arxiv_2305_04041.isMultiplicative_selfTransport_iff`),
     with a concrete non-multiplicative counterexample in
     `Papers.arxiv_2305_04041.not_isMultiplicative_selfTransport_nonMultTwoDimComplex`.

4. **Proposition 2.15 — Conjugation of morphisms by automorphisms (`main.tex:431`, `arXiv:2305.04041v1`):**
   - *Source text:* Writes $(\mathcal{A}, \dashv, \vdash, \Phi\alpha\Phi^{-1})$ without primes on
     the transported products $\dashv', \vdash'$ (which are restored in the proof at `main.tex:455`).
   - *Formalization:* The unprimed conjugation fails to be a Hom-dialgebra automorphism on a
     concrete 2-dimensional complex example
     (`Papers.arxiv_2305_04041.not_isHomDialgebraHom_unprimed_conj_projScaleAutComplex`), while
     conjugation into the transported dialgebra yields a valid group isomorphism
     (`Papers.arxiv_2305_04041.autConjSelfMulEquiv`).

5. **Eq. (3.4) — Fourth structure-constant polynomial identity (`main.tex:486`, `arXiv:2305.04041v1`):**
   - *Source text:* Prints $\gamma_{jk}^q$ on the right-hand side instead of $\delta_{jk}^q$ as
     required by $(e_i \dashv e_j) \vdash \alpha(e_k) = \alpha(e_i) \vdash (e_j \vdash e_k)$.
   - *Formalization:* The literal printed equation is refuted on a valid 2-dimensional
     Hom-associative dialgebra (`Papers.arxiv_2305_04041.not_satisfiesLiteralEq486_hd2_1`),
     while the repaired equation (`Papers.arxiv_2305_04041.SatisfiesRepairedEq486`) is proved
     equivalent to the fourth Hom-associativity axiom in
     `Papers.arxiv_2305_04041.repairedEq486_of_mem_homDialgebraLocus`.

6. **Section 4.1 — One-sided inner $\alpha^{k+1}$-derivation formula (`main.tex:1545–1566`, `arXiv:2305.04041v1`):**
   - *Source text:* Claims that $g \mapsto \alpha^k(g) \dashv f$ and $g \mapsto \alpha^k(g) \vdash f$
     define inner $\alpha^{k+1}$-derivations for $\alpha(f) = f$.
   - *Formalization:* Both one-sided maps fail the $\alpha^{k+1}$-Leibniz rule even when
     $\alpha = \mathrm{id}$ (`Papers.arxiv_2305_04041.refute_leftInner_isAlphaPowDerivation`,
     `Papers.arxiv_2305_04041.refute_rightInner_isAlphaPowDerivation`). The two-sided twisted
     adjoint $g \mapsto \alpha^k(g) \dashv f - f \vdash \alpha^k(g)$ is proved to be an
     $\alpha^{k+1}$-derivation in `Papers.arxiv_2305_04041.twistedAdjoint_isAlphaPowDerivation`.

7. **Propositions 5.4–5.7 — Centroid and central-derivation identities (`main.tex:2236–2314`, `arXiv:2305.04041v1`):**
   - *Source text:* States composition and commutator identities for $\alpha$-centroids and
     $\alpha$-derivations without restricting to $\alpha = \mathrm{id}$ or shifting the twist
     exponent from $\alpha^k$ to $\alpha^{k+1}$ (and prints $\Gamma(\mathcal{A})$ in place of
     $Z(\mathcal{A})$ in Proposition 5.4(iii), `main.tex:2241`).
   - *Formalization:* All four propositions hold verbatim when $\alpha = \mathrm{id}$
     (`Papers.arxiv_2305_04041.comp_derivation_of_isAlphaCentroid_of_id`,
     `Papers.arxiv_2305_04041.commutator_derivation_of_isAlphaCentroid_of_id`,
     `Papers.arxiv_2305_04041.commutator_centroid_mem_centralDerivation_of_id`,
     `Papers.arxiv_2305_04041.isCentralDerivation_iff_centroid_and_derivation_of_id`,
     `Papers.arxiv_2305_04041.isAlphaCentroid_comp_iff_isCentralDerivation_of_id`,
     `Papers.arxiv_2305_04041.isAlphaPowDerivation_comp_iff_commutator_central_of_id`), and for
     general $\alpha$ composition produces an $\alpha^{k+1}$-derivation
     (`Papers.arxiv_2305_04041.comp_alphaPowDerivation_of_isAlphaCentroid`). Concrete
     counterexamples for every part under general $\alpha \ne \mathrm{id}$ are given in
     `Papers.arxiv_2305_04041.refute_prop54_i_centroid_comp_derivation`,
     `Papers.arxiv_2305_04041.refute_prop54_ii_centroid_commutator_derivation`,
     `Papers.arxiv_2305_04041.refute_prop54_iii_commutator_centroid_central`,
     `Papers.arxiv_2305_04041.refute_prop55_centroid_comp_derivation`,
     `Papers.arxiv_2305_04041.refute_prop56_centralDerivation_eq_inter`,
     `Papers.arxiv_2305_04041.refute_prop57_i_comp_iff_central`, and
     `Papers.arxiv_2305_04041.refute_prop57_ii_comp_iff_commutator_central`.

8. **Definition 5.1 & Eq. (5.8)–(5.9) — Quadratic vs. linear centroid equations (`main.tex:2216–2217, 2325–2326`, `arXiv:2305.04041v1`):**
   - *Source text:* Literally prints the quadratic conditions
     $\psi(x) \bullet \alpha(y) = \psi(x) \bullet \psi(y) = \alpha(x) \bullet \psi(y)$ in
     Definition 5.1 (`main.tex:2216–2217`) and the matching quadratic structure-constant sum
     $\sum_{k,p} c_{ki} c_{pj} \gamma_{kp}^q$ (and $\delta_{kp}^q$) in Eq. (5.8)–(5.9)
     (`main.tex:2325–2326`), whereas Sections 5.1–5.2
     (`main.tex:2260–2261, 2273, 2290, 2297, 2425–2435`) consistently apply the linear centroid
     definition $\psi(x \bullet y) = \psi(x) \bullet \alpha(y) = \alpha(x) \bullet \psi(y)$ (for
     which scalar multiples and linear combinations remain centroids).
   - *Formalization:* Both predicates (`HomDialgebra.IsAlphaCentroid` and
     `HomDialgebra.IsQuadraticAlphaCentroid`) and both matrix characterizations
     (`Papers.arxiv_2305_04041.centroid_iff_matrix_eqs` and
     `Papers.arxiv_2305_04041.quadraticCentroid_iff_matrix_eqs`) are formalized. The
     counterexamples `Papers.arxiv_2305_04041.not_isQuadraticAlphaCentroid_two_smul_id_singleSquare`
     and `Papers.arxiv_2305_04041.not_literalCeq34_two_smul_id_singleSquare` show that on the
     nontrivial 2-dimensional dialgebra `singleSquareHomDialgebra 0`, `2 • id` satisfies the
     linear centroid condition and `centroid_iff_matrix_eqs` yet violates literal Definition 5.1
     and literal Eq. (5.8)–(5.9) (so the literal quadratic condition is not closed under scalar
     multiplication).

### Refuted Claims & Omitted Downstream Dependents

Each statement below from `main.tex` (`arXiv:2305.04041v1`) has a public zero-`sorry` disproof
theorem in `Papers.arxiv_2305_04041` under standard Lean axioms only:

- **Theorem 3.1 (`main.tex:503–630`, `arXiv:2305.04041v1`):**
  `Papers.arxiv_2305_04041.refute_theo1_completeness` constructs `eigenTwoWitness2D`
  (multiplicative, nonzero products, bijective $\alpha = \mathrm{diag}(1, 2)$) which is not
  isomorphic to any dialgebra with any of the 9 listed twisting maps
  (`eigenTwoWitness2D_isEmpty_equiv_theo1`); listed entries $\mathcal{H}d_2^2$ and
  $\mathcal{H}d_2^6$ also fail the Hom-dialgebra axioms
  (`Papers.arxiv_2305_04041.refute_theo1_hd2_2_invalid`,
  `Papers.arxiv_2305_04041.refute_theo1_hd2_6_invalid`). Standing-hypothesis non-vacuity
  is proved in `exists_nontrivial_homDialgebra_fin2_complex`.
- **Theorem 3.2 (`main.tex:695–954`, `arXiv:2305.04041v1`):**
  `Papers.arxiv_2305_04041.refute_td2_completeness` constructs `eigenTwoWitness3D`
  (multiplicative, nonzero products, bijective $\alpha = \mathrm{diag}(1, 2, 1)$) not isomorphic
  to any algebra with any of the 14 listed twisting maps (`eigenTwoWitness3D_isEmpty_equiv_td2`);
  entries $\mathcal{H}d_3^1$ and $\mathcal{H}d_3^4$ also fail multiplicativity
  (`Papers.arxiv_2305_04041.refute_td2_hd3_1_not_multiplicative`,
  `Papers.arxiv_2305_04041.refute_td2_hd3_4_not_multiplicative`). Standing-hypothesis
  non-vacuity is proved in `exists_nontrivial_mult_homDialgebra_fin3_complex`.
- **Theorem 3.3 (`main.tex:998–1520`, `arXiv:2305.04041v1`):**
  `Papers.arxiv_2305_04041.refute_td3_completeness` proves that all 20 listed twisting maps
  $\alpha$ are non-injective (`not_injective_td3Alpha`), hence none is isomorphic to
  `idWitness4DReal` ($\alpha = I$) or `eigenTwoWitness4DReal` ($\alpha = \mathrm{diag}(1, 2, 1, 1)$);
  entry $\mathcal{H}d_4^7$ fails multiplicativity
  (`Papers.arxiv_2305_04041.refute_td3_hd4_7_not_multiplicative`).
  Standing-hypothesis non-vacuity is proved in `exists_nontrivial_mult_homDialgebra_fin4_real`.
- **Propositions 4.6–4.7 (`main.tex:1647–1679`, `arXiv:2305.04041v1`):**
  `Papers.arxiv_2305_04041.refute_prop46_pro1` and
  `Papers.arxiv_2305_04041.refute_prop47_genTripleDerivation` refute the printed cyclic-sum
  conditions on `truncPoly3HomDialgebra`, while
  `Papers.arxiv_2305_04041.isAssocTripleDerivation_iff_jordan_and_symm`
  and `isGenAssocTripleDerivation_iff_genJordan_and_symm` give the exact characteristic-zero
  polarizations.
- **Theorems 4.9–4.10 & Corollary 4.12 (`main.tex:1734–1925, 2200–2206`, `arXiv:2305.04041v1`):**
  `singleSquareHomDialgebra n` has $\dim_{\mathbb{C}} \mathrm{Der}_\alpha = 1 + (n + 1)^2$,
  attaining $2 \ne 1$ in 2D (`Papers.arxiv_2305_04041.refute_thm49_2d_derivation_dim`), $5 > 4$ in 3D
  (`Papers.arxiv_2305_04041.refute_thm410_dthieo2_3d_derivation_dim`), and (with
  `zeroIdHomDialgebra 2` and `coordProdHomDialgebra 4`) disproving the dimension bounds of
  Corollary 4.12 (`Papers.arxiv_2305_04041.refute_cor412_dim_bounds`).
- **Theorem 5.8 (`main.tex:2329–2437`, `arXiv:2305.04041v1`):**
  `singleSquareHomDialgebra 0` has $\dim_{\mathbb{C}} \mathrm{Cent}_{(\alpha)} = 2$ and admits a
  nonzero nilpotent centroid (`isAlphaCentroid_singleSquareZeroNilpotentCentroid`), refuting the
  2-dimensional centroid classification (`Papers.arxiv_2305_04041.refute_thm58_cthieo1_2d_centroid`).
- **Theorem 5.9 (`main.tex:2440–2613`, `arXiv:2305.04041v1`):**
  `singleSquareHomDialgebra 1` has $\dim_{\mathbb{C}} \mathrm{Cent}_{(\alpha)} = 5 > 4$, refuting
  the claimed 3-dimensional centroid upper bound
  (`Papers.arxiv_2305_04041.refute_thm59_cthieo2_3d_centroid`).
- **Corollary 5.11 (`main.tex:2867–2873`, `arXiv:2305.04041v1`):**
  Using $\dim_{\mathbb{C}} \mathrm{Cent}_{(\alpha)}(\text{singleSquareHomDialgebra } n) = 1 + (n + 1)^2$,
  the witnesses `zeroIdHomDialgebra 2` (dimension $4 > 3$), `zeroIdHomDialgebra 3` (dimension
  $9 > 5$), and `singleSquareHomDialgebra 2` (dimension $10 > 6$) refute all three claimed
  centroid-dimension upper bounds (`Papers.arxiv_2305_04041.refute_cor511_centroid_dim_bounds`).
- **Downstream tables of Theorem 3.3 (not formalized):**
  Theorem 4.11 (`main.tex:1926–2198`, 4-dimensional derivation table) and
  Theorem 5.10 (`main.tex:2615–2865`, 4-dimensional centroid table) tabulate
  entries indexed directly by the refuted 4-dimensional classification (Theorem 3.3).

## Modules

### Paper Modules (`Papers.arxiv_2305_04041`)

- [`Papers/arxiv_2305_04041/`](Papers/arxiv_2305_04041/): Root export module re-exporting all
  four paper modules.
- [`Papers/arxiv_2305_04041/Structure.lean`](Papers/arxiv_2305_04041/Structure.lean): Section 2 (`main.tex:191–457`) —
  Hom-associative dialgebras, subdialgebras, ideals, strict bar-units, Hom-dendriform, Hom-Zinbiel,
  and Hom-dipterous algebras, Yau twisting/untwisting, and base-change transport.
- [`Papers/arxiv_2305_04041/Classification.lean`](Papers/arxiv_2305_04041/Classification.lean): Section 3
  (`main.tex:459–1520`) — structure-constant variety $\mathcal{H}d_n(K)$, $\mathrm{GL}_n(K)$-orbit
  isomorphism-class bijection, 2-dimensional complex Jordan reduction, non-vacuity witnesses, and
  refutations of Theorems 3.1, 3.2, and 3.3.
- [`Papers/arxiv_2305_04041/Derivations.lean`](Papers/arxiv_2305_04041/Derivations.lean): Section 4 (`main.tex:1523–2206`)
  — $\alpha^k$-derivations, graded commutators, twisted adjoint inner derivations, Hom-associative
  triple systems and triple derivations, basis matrix equations, and refutations of Propositions
  4.6–4.7, Theorems 4.9–4.10, and Corollary 4.12.
- [`Papers/arxiv_2305_04041/Centroids.lean`](Papers/arxiv_2305_04041/Centroids.lean): Section 5 (`main.tex:2208–2874`) —
  linear and literal quadratic $\alpha$-centroids, centralizers, center, central derivations,
  associative-dialgebra ($\alpha = \mathrm{id}$) repairs of Propositions 5.4–5.7 alongside
  general-$\alpha$ counterexamples for every part, both literal quadratic (`quadraticCentroid_iff_matrix_eqs`)
  and repaired linear (`centroid_iff_matrix_eqs`) basis matrix equations with separation witnesses,
  and refutations of Theorems 5.8–5.9 and Corollary 5.11.

### Supporting General Library Modules (`PaperLib`)

- `PaperLib.Algebra.Dialgebra.HomDialgebra`: Universe-polymorphic Hom-associative dialgebras,
  subdialgebras, ideals, morphisms, equivalences, strict and Hom bar-units, Yau twisting, and
  untwisting.
- `PaperLib.Algebra.Dialgebra.RelatedAlgebras`: Hom-dendriform, Hom-Zinbiel, and left/right
  Hom-dipterous algebras, symmetrization functors, and Yau twists.
- `PaperLib.Algebra.Dialgebra.StructureVariety`: Structure-constant affine spaces, Zariski
  closedness of Hom-dialgebra loci, and $\mathrm{GL}_n(K)$-action orbit quotients.
- `PaperLib.Algebra.Dialgebra.Derivations`: $\alpha^k$-derivations, graded Lie bracket, twisted
  adjoint inner derivations, Hom-associative triple systems, and triple derivations.
- `PaperLib.Algebra.Dialgebra.Centroids`: $\alpha$-centroids, quadratic $\alpha$-centroids,
  Hom-centralizers, Hom-center, central derivations, and basis matrix characterizations.

## Source & Attribution

- **Title**: *Classification, $\alpha^k$-Derivations and Centroids of $4$-dimensional Complex Hom-associative Dialgebras*
- **Author(s)**: Ahmed Zahari
- **Copyright**: Copyright © 2023 Ahmed Zahari (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.04041 (`arXiv:2305.04041`); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
