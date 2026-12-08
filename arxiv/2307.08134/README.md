# Additivity of Symmetric and Subspace Designs (`arXiv:2307.08134`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Marco Buratti and Anamari Nakić, *Additivity of symmetric and subspace designs* (`arXiv:2307.08134`, submitted 2023-07-16), covering all definitions, lemmas, theorems, corollaries, and concrete field examples from the compiled LaTeX source (`main.tex` through `\end{document}`).

## Formalization Notes

The notes below record mathematical statement discrepancies identified while formalizing the compiled source `main.tex` (`arXiv:2307.08134`, submitted 2023-07-16; compiled through `\end{document}` at line 745) under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Each entry is backed by a verified Lean counterexample satisfying all standing assumptions of the source.

### 1. Literal Ambient-Group Strong Additivity vs. Image-Restricted Strong Additivity

- **Source locations**: Section 1 abstract and definition (L50–L51, L90–L91) vs. the proofs of Theorem 2.2 (Section 2, L289–L290) and Theorem 4.1 (Section 4, L453).
- **Note**: Section 1 literally defines a design `(V, B)` as strongly `G`-additive when `f` maps `B` onto the set of *all* zero-sum `k`-subsets of the entire ambient group `G` (`IsStronglyAdditiveUnderLiteral`). By contrast, the proofs of Theorems 2.2 and 4.1 verify the equivalence "`S` is a block of the design iff `S` is a zero-sum `k`-subset of `V` (equivalently `f(S)` is a zero-sum `k`-subset of `f(V)`)" (`IsStronglyAdditiveUnder`), which restricts candidate zero-sum `k`-subsets to the image `f(V) ⊆ G`.
- **Counterexamples**:
  - `not_isStronglyAdditiveUnderLiteral_fano` (`Papers/arxiv_2307_08134/SymmetricAdditivity.lean`): For the Fano `(7, 3, 1)` design (`Finset.paleySevenDiffSet.differenceSetDevelopment`), `|B| = 7`, whereas `Fin 7 → ZMod 2` contains at least `8` (in fact `21`) distinct zero-sum `3`-subsets `{e_i, e_j, e_i + e_j}` (`i < j`). Hence `¬ IsStronglyAdditiveUnderLiteral (Fin 7 → ZMod 2) 3 B`, while the repaired predicate holds (`fano_stronglyAdditive`).
  - `pg_two_two_not_isStronglyAdditiveUnderLiteral` (`Papers/arxiv_2307_08134/ProjectiveStrong.lean`): Similarly, `PG_1(2, 2)` (`pgBlocks (ZMod 2) (Fin 3 → ZMod 2) 1`) has `7` blocks, giving a counterexample to `IsStronglyAdditiveUnderLiteral (Fin 7 → ZMod 2) 3` while satisfying `IsStronglyAdditiveUnder (Fin 7 → ZMod 2) 3` (`pg_two_two_isStrongAdditive`).
- **Formalization choice**: Theorems 2.2 and 4.1 are proved using the image-restricted predicate `IsStronglyAdditiveUnder`, matching the actual arguments in L289–L290 and L453, while `IsStronglyAdditiveUnderLiteral` is retained explicitly for the counterexamples above.

### 2. Omitted Nontriviality Hypothesis `2 ≤ k - λ` (and `2 ≤ v`) in Section 2

- **Source locations**: Lemma 2.1 (`\label{doublecounting}`, L252–L255) and Theorem 2.2 (`\label{strongsymmetric}`, L269–L271).
- **Note**: Theorem 2.2 states that every symmetric `(v, k, λ)` design is strongly additive under `ℤ_{k - λ}^v`, omitting the nontriviality requirement `2 ≤ k - λ` (and `2 ≤ v` in Lemma 2.1 / Theorem 2.2 to exclude degenerate `v ≤ 1` designs where `λ = k` or `V` has no `2`-subsets).
- **Counterexample**:
  - `sharpness_four_three_two_counterexample` (`Papers/arxiv_2307_08134/SymmetricAdditivity.lean`): The complete `3`-subset design `B = (Finset.univ : Finset (Fin 4)).powersetCard 3` satisfies `B.IsSymmetricBIBD 4 3 2` (with `2 ≤ v = 4` and `0 < λ = 2 < k = 3 < v = 4`), yet `k - λ = 1`. The group `Fin 4 → ZMod (3 - 2)` has cardinality `1 < 4`, so no injective embedding into `Fin 4 → ZMod 1` exists; moreover, `¬ B.IsAdditiveDesign` holds, so the design is not additive under any abelian group.
- **Formalization choice**: `lemma_doubleCounting` includes `hv : 2 ≤ v`, and `theorem_symmetric_stronglyAdditive` includes `hv : 2 ≤ v` and `hkl : 2 ≤ k - l`.

### 3. Omitted Lower Bound `3 < v` (`3 ≤ t`) for Mersenne Prime Paley Designs

- **Source location**: Section 3, Corollary 3.5 (L423–L425).
- **Note**: Corollary 3.5 states that if `v = 2^t - 1` is a Mersenne prime, then `Paley(v)` is almost strictly `ℤ₂^t`-additive. At `t = 2`, `v = 2^2 - 1 = 3` is prime, yet `λ = (3 - 3)/4 = 0`, `k = (3 - 1)/2 = 1`, `k - λ = 1` is not divisible by `2`, and `Paley(3)` consists of singleton blocks `{{1}, {2}, {0}}`, forcing any additive embedding `f` to satisfy `f 1 = 0 = f 2`, violating injectivity.
- **Counterexample**:
  - `paley_three_not_additive_counterexample` (`Papers/arxiv_2307_08134/CyclicDesigns.lean`): Proves `(2^2 - 1).Prime`, `¬ IsAdditiveUnder G (FiniteField.quadraticResidues (ZMod 3)).differenceSetDevelopment` for every abelian group `G`, and `¬ IsAlmostStrictlyAdditiveUnder (Fin 2 → ZMod 2) (FiniteField.quadraticResidues (ZMod 3)).differenceSetDevelopment`.
- **Formalization choice**: `corollary_mersenne_paley_almostStrictlyAdditive` includes the bound `3 < v` (equivalently `3 ≤ t`, giving `1 ≤ λ` and `2 ∣ k - λ`).

### Non-Discrepancy Note (Section 5, Theorem 5.1 & Corollary 5.2)

- In contrast to the prose summary in the Section 1 outline (L178), Theorem 5.1 (L537–L539) and Corollary 5.2 (L588–L590) literally state `EA(q^n)`-additivity (`IsAdditiveUnder`) rather than smooth additivity. This matches the mathematics: `PG_1(2, 2)` is strongly additive under `Fin 3 → ZMod 2` (`EA(2^3)`), as verified in `pg_two_two_isStrongEmbedding_ea8` (`Papers/arxiv_2307_08134/SubspaceAdditivity.lean`).

## Source & Attribution

- **Title**: *Additivity of symmetric and subspace designs*
- **Author(s)**: Marco Buratti, Anamari Nakic
- **Copyright**: Copyright © 2023 Marco Buratti, Anamari Nakic (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08134 (`arXiv:2307.08134v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Axioms**: Every definition, lemma, theorem, corollary, concrete construction, and counterexample in `Papers.arxiv_2307_08134` is proved strictly **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external axioms, and zero unproved conjecture assumptions.
- **Canonical carriers**: Designs are formalized using canonical shared design and projective-geometry carriers (`Finset.IsTDesign`, `Finset.IsBIBD`, `Finset.IsSymmetricBIBD`, `Finset.IsAdditiveDesign`, `Finset.IsDifferenceSet`, `Finset.differenceSetDevelopment`, `FiniteField.quadraticResidues`, `Configuration.IsBlockDesign`, `ℙ K W`, `Projectivization.Subspace`, `qBinom`, `FiniteField.Extension`, `GaloisField`, `AdjoinRoot`, and `Group.IsElementaryAbelianPGroup`).
- **Source notes & repairs**: Three source statement discrepancies (all backed by compiling counterexamples) are recorded in `## Formalization Notes`:
  1. Strong additivity (`IsStronglyAdditiveUnder`) matches zero-sum `k`-subsets of `f(V)` as proved in Sections 2 and 4, rather than the literal Section 1 ambient-group wording (`IsStronglyAdditiveUnderLiteral`).
  2. Theorem 2.2 and Lemma 2.1 require nontriviality (`2 ≤ v` and `2 ≤ k - λ` for `ℤ_{k-λ}`).
  3. Corollary 3.5 for Mersenne prime Paley designs requires `3 < v` (`3 ≤ t`), excluding `Paley(3)`.

## Module Map

- `Papers/arxiv_2307_08134/` — Root export module importing all six submodules.
- `Papers/arxiv_2307_08134/Defs.lean` — Additivity predicates (`IsEmbedding`, `IsAdditiveUnder`, `IsStrongEmbedding`, `IsStronglyAdditiveUnder`, `IsStronglyAdditiveUnderLiteral`, `IsSmoothEmbedding`, `IsSmoothlyAdditiveUnder`, `IsStrictlyAdditiveUnder`, `IsAlmostStrictlyAdditiveUnder`), `IsElementaryAbelianAddGroup`, `IsCyclicDesign`, projective geometry designs `pgBlocks`, and `IsSubspaceDesign`.
- `Papers/arxiv_2307_08134/SymmetricAdditivity.lean` — Section 2: Lemma 2.1, Theorem 2.2, Fano `(7, 3, 1)` joint witness and literal counterexample, and `(4, 3, 2)` sharpness counterexample.
- `Papers/arxiv_2307_08134/CyclicDesigns.lean` — Section 3: cyclic symmetric BIBD difference-set representation, Theorem 3.1, Singer's cyclic theorem and Corollary 3.2, and Paley Corollaries 3.4 & 3.5 with `Paley(3)` counterexample.
- `Papers/arxiv_2307_08134/CyclicExamples.lean` — Section 3: Gordon `(465, 145, 45)` and `(910, 405, 180)` conditional additivity results and Example 3.3 (`PG(2, 3)` via `AdjoinRoot (X^3 + 2X^2 + 1)`).
- `Papers/arxiv_2307_08134/ProjectiveStrong.lean` — Section 4: Theorem 4.1 (`PG_d(n, q)` strong additivity) and `PG_1(2, 2)` literal counterexample.
- `Papers/arxiv_2307_08134/SubspaceAdditivity.lean` — Section 5: Theorem 5.1, Corollary 5.2, `PG_1(2, 2)` strong `EA(2^3)`-embedding witness, and Example 5.3 (`PG_1(3, 3)` via `AdjoinRoot (X^4 + X + 2)`).

## Source-to-Lean Correspondence

| Compiled Source (`main.tex`) | Lean Declaration(s) | Module |
|:--- |:--- |:--- |
| Section 1 (L84–L108): additivity notions | `IsEmbedding`, `IsAdditiveUnder`, `IsStrongEmbedding`, `IsStronglyAdditiveUnder`, `IsStronglyAdditiveUnderLiteral`, `IsSmoothlyAdditiveUnder`, `IsStrictlyAdditiveUnder`, `IsAlmostStrictlyAdditiveUnder` | `Defs.lean` |
| Section 1 (L130–L143): `EA(q)`, `PG_d(n, q)`, `2-(n, k, λ)_q` | `IsElementaryAbelianAddGroup`, `pgBlocks`, `isBIBD_pgBlocks`, `IsSubspaceDesign`, `pgBlocks_isSubspaceDesign` | `Defs.lean` |
| Section 2 (L242–L245): symmetric parameters | `symmetricBIBD_block_card_lt`, `symmetricBIBD_param_eq`, `symmetricBIBD_lambda_lt`, `symmetricBIBD_card_filter_mem_eq`, `symmetricBIBD_card_inter_eq_of_ne` | `SymmetricAdditivity.lean` |
| Lemma 2.1 (`\label{doublecounting}`, L252–L267) | `lemma_doubleCounting` | `SymmetricAdditivity.lean` |
| Theorem 2.2 (`\label{strongsymmetric}`, L269–L311) | `isStronglyAdditiveUnder_blocks_of_isSymmetricBIBD`, `theorem_symmetric_stronglyAdditive` | `SymmetricAdditivity.lean` |
| Section 3 (L316–L320): cyclic → difference set | `IsCyclicDesign`, `cyclicSymmetric_exists_differenceSet` | `Defs.lean`, `CyclicDesigns.lean` |
| Theorem 3.1 (`\label{wow}`, L330–L359) | `theorem_cyclic_symmetric_additive_galoisField`, `theorem_cyclic_symmetric_additive`, `theorem_cyclic_symmetric_additive_of_isElementaryAbelian` | `CyclicDesigns.lean` |
| Section 3 (L361–L369): Gordon open parameters | `orderOf_two_zmod_465`, `gordon_465_cyclic_symmetric_additive`, `orderOf_three_zmod_910`, `gordon_910_cyclic_symmetric_additive` | `CyclicExamples.lean` |
| Section 3, Corollary 3.2 (L371–L382) | `pgBlocks_isCyclic`, `pgBlocks_pred_isCyclic`, `orderOf_prime_zmod_qBinom_eq`, `corollary_pg_pointHyperplane_additive`, `corollary_pg_plane_additive` | `CyclicDesigns.lean` |
| Section 3, Example 3.3 (L384–L405) | `singerPoly_irreducible`, `singerGen_orderOf`, `singerD_isDifferenceSet`, `singer_sigma_pos_eq`, `singer_sigma_neg_eq`, `singer_embNeg_isSmoothEmbedding`, `example_singer_pg_two_three` | `CyclicExamples.lean` |
| Section 3, Corollary 3.4 (L407–L417) | `corollary_paley_additive` | `CyclicDesigns.lean` |
| Section 3, Corollary 3.5 (L419–L425) | `corollary_mersenne_paley_almostStrictlyAdditive` | `CyclicDesigns.lean` |
| Section 4, Theorem 4.1 (L433–L528) | `theorem_pg_stronglyAdditive`, `theorem_pg_pointHyperplane_stronglyAdditive` | `ProjectiveStrong.lean` |
| Section 5, Theorem 5.1 (L537–L584) | `theorem_subspaceDesign_additive_extension`, `theorem_subspaceDesign_additive`, `theorem_subspaceDesign_additive_of_isElementaryAbelian` | `SubspaceAdditivity.lean` |
| Section 5, Corollary 5.2 (L588–L590) | `corollary_pg_additive` | `SubspaceAdditivity.lean` |
| Section 5, Example 5.3 (L592–L612) | `pg133Poly_irreducible`, `pg133Gen_orderOf`, `pgBlocks_pg133_eq_orbits`, `example_pg_one_three_three` | `SubspaceAdditivity.lean` |
