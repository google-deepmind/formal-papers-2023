# Formalization of *Eigenvalue-less matrices from $\mathrm{SL}_3(\mathbb{F}_7)$ to $\mathrm{PSL}_3(\mathbb{F}_7)$* (`arXiv:2303.14393v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record factual discrepancies found between statements printed in the compiled text of
`main.tex` (`arXiv:2303.14393v1`, lines 1–3206) and verified
group-theoretic and matrix identities in $\mathrm{SL}_3(\mathbb{F}_7)$. Each item below is
paired with a Lean 4 counterexample and/or adjusted formulation under standard Lean axioms inside
[`ErrataCounterexamples.lean`](Papers/arxiv_2303_14393/ErrataCounterexamples.lean) and the main development modules.

### 1. `[1, 6]` listed instead of `[1, 5]` in Theorem `ConjClassOverview` (`main.tex:174, 176`)

- **Compiled source text**: Theorem `ConjClassOverview` (`main.tex:174, 176`) lists $\mathbf{[1, 6]}$ among the $18$ eigenvalue-less conjugacy classes and among the $12$ order-$57$ classes, omitting $\mathbf{[1, 5]}$ (which appears correctly in Section 1.2 at `main.tex:297` and in Theorem `order` at `main.tex:496`).
- **Note**: Over $\mathbb{F}_7$, $X^3 - X^2 + 6X - 1$ evaluates to $3^3 - 3^2 + 6\cdot 3 - 1 \equiv 35 \equiv 0 \pmod 7$, so matrices in $\mathbf{[1, 6]}$ have eigenvalue $3 \in \mathbb{F}_7$ and need not have order $57$. Meanwhile $X^3 - X^2 + 5X - 1$ has no roots in $\mathbb{F}_7$.
- **Lean verification & repair**:
  - Counterexample: `Papers.arxiv_2303_14393.mat16Example` ($\in$ `classSet 1 6`) has eigenvalue `3` (`mat16Example_hasEigenvalue_three`), `¬ HasNoEigenvalue mat16Example` (`not_hasNoEigenvalue_mat16Example`), `orderOf mat16Example ≠ 57` (`orderOf_mat16Example_ne_57`), and `(1, 6) ∉ validPairs` while `(1, 5) ∈ validPairs` (`pair_1_6_not_mem_validPairs`, `pair_1_5_mem_validPairs`).
  - Amended statement: `Papers.arxiv_2303_14393.conjClassOverview` in [`ConjugacyClassification.lean`](Papers/arxiv_2303_14393/ConjugacyClassification.lean) uses `validPairs` and `order57Pairs` containing `(1, 5)`.

### 2. Commuting dichotomy and simultaneous conjugacy (`main.tex:195-198, 736-739`)

#### 2(a). Excluding only `2I, 4I` rather than the full center `{I, 2I, 4I}`

- **Compiled source text**: Both the Introduction theorem (`main.tex:196`) and Section 4.2 (`main.tex:737`) state that every commuting collection of matrices excluding $2I, 4I$ consists either entirely of matrices with eigenvalues or entirely of eigenvalue-less powers of some $M$.
- **Note**: Because $I \in Z(\mathrm{SL}_3(\mathbb{F}_7))$ commutes with every matrix and has eigenvalue $1 \in \mathbb{F}_7$, the pair $\{I, M_2\}$ avoids $\{2I, 4I\}$ and commutes pairwise while mixing an eigenvalue-bearing matrix ($I$) and an eigenvalue-less matrix ($M_2$).
- **Lean verification & repair**:
  - Counterexample: `Papers.arxiv_2303_14393.not_commuting_dichotomy_excluding_only_two_four` (via `commuting_pair_one_matM2` for `{1, matM2}`).
  - Amended statement: `Papers.arxiv_2303_14393.commuting_dichotomy_excluding_center` in [`RelationsAndPSL.lean`](Papers/arxiv_2303_14393/RelationsAndPSL.lean) excludes the full center `Subgroup.center SL(3, ZMod 7)` (`= {1, scalarTwo, scalarFour}`).

#### 2(b). Requiring only equal orders instead of conjugate generators `M₁, M₂`

- **Compiled source text**: `main.tex:197-198` and `main.tex:738-739` assert that two commuting eigenvalue-less collections are simultaneously conjugate iff there exist $M_1$ and $M_2$ of the same order such that both collections are matching powers of $M_1$ and $M_2$ modulo their common order.
- **Note**: Having equal order does not imply conjugacy in $\mathrm{SL}_3(\mathbb{F}_7)$. For example, $M_2 \in \mathbf{[0, 2]}$ and $M_2^2 \in \mathbf{[3, 4]}$ both have order $19$ and no eigenvalues, and the singletons $(M_2) = (M_2^1)$ and $(M_2^2) = ((M_2^2)^1)$ agree in exponent $k = 1 \pmod{19}$, yet $\mathrm{tr}(M_2) = 0 \neq 3 = \mathrm{tr}(M_2^2)$, so they are not conjugate.
- **Lean verification & repair**:
  - Counterexample: `Papers.arxiv_2303_14393.not_simultaneous_conjugacy_of_same_order` (witnessed by `![matM2]` and `![matM2 ^ 2]` in `simultaneous_conjugacy_same_order_witness`).
  - Amended statement: `Papers.arxiv_2303_14393.simultaneous_conjugacy_iff_rep` and `simultaneous_conjugacy_of_mod_orderOf` in [`RelationsAndPSL.lean`](Papers/arxiv_2303_14393/RelationsAndPSL.lean) add the missing conjugacy hypothesis `IsConj M₁ M₂`.

### 3. Section 5 subgroup-size lemma and normalizer size (`main.tex:830-845`)

- **Compiled source text**: In the Section 5 lemma (`main.tex:830-840`), the second list (`main.tex:834`) omits $2^5 \cdot 3^2 \cdot 7^3 \cdot 19$ (present in the table at `main.tex:821`), the third list (`main.tex:838`) reproduces the first list verbatim with a placeholder note `[next one needs to be multiplied by 9]` (`main.tex:837`) rather than the actual valid multiples of $3^2 \cdot 19$, and the proof (`main.tex:844`) writes that $|N_H(P)|$ has size $19$ or $57$ (omitting $3^2 \cdot 19 = 171$).
- **Note**: Under the literal printed union of lists (`literalUnionList`), neither $H = \mathrm{SL}_3(\mathbb{F}_7)$ (order $5630688$) nor $H = N_{\mathrm{SL}_3(\mathbb{F}_7)}(P)$ (order $171$) appears, and $|N_H(P)| = 171 \notin \{19, 57\}$ when $H = N_{\mathrm{SL}_3(\mathbb{F}_7)}(P)$.
- **Lean verification & repair**:
  - Counterexample: `Papers.arxiv_2303_14393.not_mem_literalUnionList_top` and `Papers.arxiv_2303_14393.not_mem_literalUnionList_normalizer`.
  - Amended statement: `Papers.arxiv_2303_14393.natCard_subgroup_mem_table_of_sylow19_le` and `natCard_normalizer_in_subgroup_sylow19` in [`SubgroupStructure.lean`](Papers/arxiv_2303_14393/SubgroupStructure.lean), classifying all $15$ valid entries of `subgroupSizeTable` (matching `main.tex:818-823`).

### 4. Section 1.3 representative printed for `[-1, 4]` (`main.tex:317`)

- **Compiled source text**: At `main.tex:317`, the matrix printed as a representative of $\mathbf{[-1, 4]}$ is $\begin{pmatrix} 0 & 2 & 3 \\ 0 & 1 & -1 \\ 1 & 0 & 0 \end{pmatrix}$.
- **Note**: In $\mathbb{F}_7$, this matrix has determinant $2 \neq 1$ (so it does not lie in $\mathrm{SL}_3(\mathbb{F}_7)$) and trace $1 \neq -1$.
- **Lean verification & repair**:
  - Counterexample: `Papers.arxiv_2303_14393.erratumMatMinus14_det_and_trace` confirms `.det = 2 ≠ 1` and `Matrix.trace = 1 ≠ -1`.
  - Verified representative: `Papers.arxiv_2303_14393.mat64` ($\begin{pmatrix} 0 & 0 & 1 \\ 1 & 0 & -4 \\ 0 & 1 & -1 \end{pmatrix}$) satisfies `mat64 ∈ classSet (-1) 4` and `orderOf mat64 = 57` (`mat64_mem_classSet`, `orderOf_mat64`).

### 5. Scope of $M \mapsto M^{11}$ in Section 4.1 (`main.tex:707-711`)

- **Compiled source text**: Section 4.1 (`main.tex:707-711`) states that "for all valid $i, j$", $M \mapsto M^7$ and its inverse $M \mapsto M^{11} = M^{7^2}$ give bijections $\mathbf{[i, j]} \to \mathbf{[i, j]}$.
- **Note**: Since $7^2 = 49 \equiv 11 \pmod{19}$, this holds on the $6$ order-$19$ classes (`order19Pairs`) and in $\mathrm{PSL}_3(\mathbb{F}_7)$. However, on the $12$ order-$57$ classes, $7^2 = 49 \not\equiv 11 \pmod{57}$: scaling by $2I$ satisfies $(2I)^{11} = 4I$, so $M \mapsto M^{11}$ maps $M_1 \in \mathbf{[0, 4]}$ to $M_1^{11} \in \mathbf{[0, 1]}$ and $(M_1^7)^{11} = M_3 \neq M_1$. Across all $18$ classes (`validPairs`), the actual inverse of $M \mapsto M^7$ is $M \mapsto M^{49}$.
- **Lean verification & repair**:
  - Counterexample: `Papers.arxiv_2303_14393.matM1_pow_11_counterexample` and `not_pow_11_mapsTo_classSet_0_4`.
  - Amended statements: `pow_7_bijOn_validPairs` and `pow_49_bijOn_validPairs` hold on all $18$ classes in [`RelationsAndPSL.lean`](Papers/arxiv_2303_14393/RelationsAndPSL.lean), while `pow_bijOn_order19_id` and `pslClass_pow_cycles` establish $M \mapsto M^{11}$ as the inverse of $M \mapsto M^7$ on `order19Pairs` and `PSL(3, ZMod 7)`.

### 6. Matrix entry misprints in Table 1 (`main.tex:420`) and Table 2 (`main.tex:1965-1968`)

- **Table 1 (`k = 10`, `main.tex:420`)**: The bottom-right $(2, 2)$ entry of $M_2^{10}$ is printed as $1$ instead of $-1$. With $1$, the printed matrix `erratumTable1Pow10` has determinant $2 \neq 1$ and trace $5 \neq 3$; the actual power `matM2 ^ 10` has $(2, 2)$ entry `-1`, determinant `1`, trace `3`, and lies in `classSet 3 1` (`erratumTable1Pow10_det_and_trace`, `matM2_pow_10_contrast`, `coe_matM2_pow_10`).
- **Table 2 (`k = 8`, `main.tex:1965-1968`)**: The third row of the $8$th power is printed as $(1, 0, 0)$ instead of $(-1, 0, -1)$. With $(1, 0, 0)$, the printed matrix `erratumTable2Pow8` has determinant $4 \neq 1$ and trace $4 \neq 3$; the actual power `mat13Table ^ 8` has third row `![-1, 0, -1]`, determinant `1`, trace `3`, and lies in `classSet 3 1` (`erratumTable2Pow8_det_and_trace`, `mat13Table_pow_8_contrast`, `coe_mat13Table_pow_8`).

### 7. Cubic polynomial misprint and heading typo in Section 7.13 (`main.tex:2518, 2557`)

- **Compiled source text**: Section 7.13 (`main.tex:2518`) is titled *"Number of solutions to determinant 1 and trace 1 matrices stabiliser"*, and row `(b = 1, d = 4)` of its `49`-row table (`main.tex:2557`) prints the cubic `$a^3 + 2a^2 + 6$` with solutions `0, 2, 3`.
- **Note**:
  1. Section 7.13 computes the determinant-`1` condition for matrices commuting with `matM1`, which has trace `0` (as stated in `main.tex:2636`), not trace `1`.
  2. Evaluating `$a^3 + 2a^2 + 6$` over $\mathbb{F}_7$ at `0, 2, 3` gives `6, 1, 2 ≠ 0` (its unique root in $\mathbb{F}_7$ is `6`). By the general cubic rearrangement at `main.tex:2525`, row `(b = 1, d = 4)` has polynomial `$a^3 + 2a^2 + 6a$`, whose roots are `{0, 2, 3}`.
- **Lean verification & repair**:
  - Counterexample: `Papers.arxiv_2303_14393.erratumRow14Poly_disproof` in [`ErrataCounterexamples.lean`](Papers/arxiv_2303_14393/ErrataCounterexamples.lean) contrasts `erratumRow14Poly` (`a^3 + 2a^2 + 6`) with `trueRow14Poly` (`a^3 + 2a^2 + 6a`).
  - Amended statements: `Papers.arxiv_2303_14393.matM1Cubic_sub_one_eq`, `centralizerTableSpec`, `centralizerTable_rows_spec`, and `centralizerTable_sum_eq` in [`ConjugacyPrelims.lean`](Papers/arxiv_2303_14393/ConjugacyPrelims.lean) verify all `49` rows (with `(1, 4)` repaired to `a^3 + 2a^2 + 6a`) and confirm the total solution count `57`.

### 8. Conjugate intersection and order-`57` avoidance remarks in Section 5 (`main.tex:765–779`)

- **Compiled source text**: Section 5 prose states (`main.tex:765–776`) that conjugates of the block upper triangular subgroup *"intersect non trivially either in pairs or 3 at a time but not more"* and that matrices lying in multiple conjugates are diagonalizable; and (`main.tex:778`) that *"there are many order 19 and 57 subgroups which contain [eigenvalue-less matrices] and don't intersect any of the other maximal subgroups."*
- **Note**:
  1. Conjugates of `blockUpperTriangular` intersect nontrivially in much larger families: `diag(3, 3, 4) ∈ SL(3, F_7)` lies in `9` distinct conjugates (`8` lines in its `3`-eigenspace plus `1` in its `4`-eigenspace), and `1` lies in all `57` conjugates.
  2. Common elements of distinct conjugates need not be diagonalizable: the transvection `I + E_{01}` fixes `8` lines in $\mathbb{F}_7^3$, hence lies in `8` distinct conjugates of `blockUpperTriangular`, while `(M - I)^2 = 0 ≠ M - I` rules out diagonalizability over `ZMod 7`.
  3. Every subgroup `H` of `SL_3(F_7)` of order `57` contains an element of order `3` (which has an eigenvalue in $\mathbb{F}_7$), so `H` intersects at least one conjugate of `blockUpperTriangular` nontrivially; in particular, `⟨matM1⟩` contains `Z(SL_3(F_7))`, which lies in every conjugate of `blockUpperTriangular`. (By contrast, order-`19` subgroups intersect every conjugate of `blockUpperTriangular` trivially, so any maximal subgroup containing one cannot be conjugate to `blockUpperTriangular`.)
- **Lean verification**:
  - Counterexamples: `diag334_mem_nine_conjugates`, `unipotentTransvection_not_diagonalizable_and_mem_eight_conjugates`, `exists_mem_conj_blockUpperTriangular_of_natCard_eq_57`, and `zpowers_matM1_nontrivial_inter_all_conjugates` in [`ErrataCounterexamples.lean`](Papers/arxiv_2303_14393/ErrataCounterexamples.lean).
  - Validated Section 5 statements: `inf_conj_blockUpperTriangular_eq_bot_of_natCard_eq_19` and `exists_isCoatom_not_conj_blockUpperTriangular` in [`SubgroupStructure.lean`](Papers/arxiv_2303_14393/SubgroupStructure.lean).

### 9. Minor typographical slips in explanatory prose

The following localized typographical slips appear only inside proof prose or an unfinished transition sentence and do not alter any theorem statement or Lean proof:

- `main.tex:331`: incomplete sentence ("The order of $M$ is," for `mat62 ∈ [-1, 2]`, verified to have order `57` with `mat62 ^ 19 = scalarTwo` in `orderOf_mat62` and `mat62_pow_19`).
- `main.tex:1102`: proof of `18PairsRepresentAllNonEigenMatrices` writes `[5, 2], [5, 4]` where the theorem statement (`main.tex:1093`) has `[5, 1], [5, 2]` (verified in `traceNoEigenSet_five_eq`).
- `main.tex:1545-1550`: proof of `AllPairsHaveTheSameSize` lists `M^2, M^4, M^5, M^8 ∈ [0, 2]` instead of `[3, 4], [1, 3], [4, 3], [2, 0]`, and `M^9 ∈ [3, 1]` instead of `[1, 3]` (bypassed via verified powers `k ∈ {2, 4, 5, 8, 10}` in `ncard_classSet_eq_of_mem_validPairs`).
- `main.tex:2258`: in the `SL(3, ZMod 7)` generator reduction for `genY`, the printed right-hand multiplier has determinant $(bf)^{-1}$ rather than $1$; `closure_genXYZ_eq_top` in [`MaximalSubgroup.lean`](Papers/arxiv_2303_14393/MaximalSubgroup.lean) achieves the same elimination using two determinant-$1$ elementary transvections.
- `main.tex:2636`: summary prose refers to "triplets $(a, b, c)$" for the $(a, b, d)$ solutions counted in the centralizer table (`main.tex:2528-2634`).

## Source & Attribution

- **Title**: *Eigenvalue-less matrices from SL$_3(\mathbb{F}_7)$ to PSL$_3(\mathbb{F}_7)$*
- **Author(s)**: Juan Lucas Callo, George Chen, Yasiru Jayasooriya, Leo Li, Jingni Liao, William Liu, Michael Sun, Haibing Wang
- **Copyright**: Copyright © 2023 Juan Lucas Callo, George Chen, Yasiru Jayasooriya, Leo Li, Jingni Liao, William Liu, Michael Sun, Haibing Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.14393 (`arXiv:2303.14393v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This Lean 4 development formalizes the mathematical definitions, constructions, tables, lemmas, propositions, and theorems of `main.tex` (`arXiv:2303.14393v1`, compiled lines 1–3206 up to `\end{document}`, excluding `%`-commented draft notes and post-`\end{document}` text).

- **Canonical carriers**: Results are stated on canonical `Mathlib` and `TauCeti` carriers—`ZMod 7`, `GaloisField 7 3`, `Matrix.SpecialLinearGroup (Fin 3) (ZMod 7)`, `Matrix.GeneralLinearGroup (Fin n) (ZMod 7)`, `Matrix.ProjectiveSpecialLinearGroup (Fin 3) (ZMod 7)`, `Matrix.charpoly`, `Module.End.HasEigenvalue`, `Sylow 19 SL(3, ZMod 7)`, `ConjClasses`, `Subgroup.centralizer`, `Subgroup.normalizer`, `IsCoatom`, and `IsSimpleGroup`—reusing `TauCeti.LinearAlgebra.Projectivization.PSL.Simple` and `TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection`.
- **Source discrepancies repaired**: Several minor statement and matrix-entry discrepancies in `arXiv:2303.14393v1` (such as `[1, 6]` vs. `[1, 5]` in `ConjClassOverview`, excluding only `2I, 4I` vs. `{I, 2I, 4I}` and equal-order vs. conjugate generators in simultaneous conjugacy, and the third row of the Section 5 subgroup-size lemma) are proved in amended form in the main modules and refuted on genuine `SL(3, ZMod 7)` witnesses in [`ErrataCounterexamples.lean`](Papers/arxiv_2303_14393/ErrataCounterexamples.lean); see `## Formalization Notes` for line-by-line citations.

## Module Map

- [`Papers/arxiv_2303_14393/`](Papers/arxiv_2303_14393/): Root export module importing all ten submodules.
- [`Defs.lean`](Papers/arxiv_2303_14393/Defs.lean): `mat3`, `secondCharCoeff`, `charPolyPair`, `HasNoEigenvalue`, `classSet` (`[i, j]`), `traceNoEigenSet`, `noEigenSet`, central scalars `scalarTwo`/`scalarFour` and center order `3`, the `18` irreducible pairs (`validPairs` partitioned into `order19Pairs` and `order57Pairs`), scalar extension `extMatrix`, and Section 1–2 representatives (`matM1`, `matM2`, `matM3`, `mat10`, `mat13`, `mat15`, `mat62`).
- [`GroupSizes.lean`](Papers/arxiv_2303_14393/GroupSizes.lean): Column-counting and orbit-stabilizer formulas for `|GL(2, ZMod 7)|`, `|GL(3, ZMod 7)|`, `|SL(n, ZMod 7)| = |GL(n, ZMod 7)| / 6`, `|SL(2, ZMod 7)|`, `|SL(3, ZMod 7)| = 2^5 * 3^3 * 7^3 * 19`, `|PSL(3, ZMod 7)| = 2^5 * 3^2 * 7^3 * 19`, and `IsSimpleGroup PSL(3, ZMod 7)`.
- [`CharPolyAndScaling.lean`](Papers/arxiv_2303_14393/CharPolyAndScaling.lean): Six linear non-vanishing inequalities characterizing `HasNoEigenvalue`, zero-entry upper bound (`≤ 6`), determinant/order/eigenvalue properties of `2M` and `4M`, scaling and inversion bijections on `[i, j]`, trace partitions, and exhaustion by the `18` valid pairs.
- [`EigenvaluesExt.lean`](Papers/arxiv_2303_14393/EigenvaluesExt.lean): Frobenius-orbit eigenvalues over `GaloisField 7 3`, order invariance under commuting/extension/coprime powers, exclusion of orders `1` and `3`, order `19`/`57` classification, direct order-`19` proofs for `[0, 2]`, `[4, 3]`, `[3, 1]`, `[1, 3]`, and power-image class invariance.
- [`MaximalSubgroup.lean`](Papers/arxiv_2303_14393/MaximalSubgroup.lean): `blockUpperTriangular` (`|H| = 2^5 * 3^2 * 7^3`), eigenvector/conjugacy equivalence, double-coset maximality criterion, generation of `SL(3, ZMod 7)` by `genX`, `genY`, `genZ`, and `isCoatom_blockUpperTriangular`.
- [`ConjugacyPrelims.lean`](Papers/arxiv_2303_14393/ConjugacyPrelims.lean): Parametric centralizers of `matM1`, `matM2`, `matM3` (cardinality `57`), Section 7.13 cubic rearrangement and repaired `49`-row solution table, Sylow `19` theorems and six `n₁₉` divisor candidates, disjointness of distinct order-`19` subgroups, and conjugacy-class size invariance.
- [`ConjugacyClassification.lean`](Papers/arxiv_2303_14393/ConjugacyClassification.lean): `20`-power Table 1 for `matM2`, uniform class cardinality across `validPairs`, explicit `18` conjugacy classes of size `2^5 * 3^2 * 7^3`, exact order `19`/`57` characterization, `n₁₉ = 2^5 * 3 * 7^3`, total count `2^6 * 3^4 * 7^3`, trace-table counts, and repaired `conjClassOverview`.
- [`SubgroupStructure.lean`](Papers/arxiv_2303_14393/SubgroupStructure.lean): Proof of no elements of order `9` or `27` in `SL(3, ZMod 7)`, Sylow `19` normalizer order `3^2 * 19 = 171`, `P ⊔ Z(SL) ≤ N(P)` of order `3 * 19 = 57`, the repaired `15`-entry subgroup-size table for `P ≤ H`, trivial intersection of order-`19` subgroups with conjugates of `blockUpperTriangular`, and existence of a maximal subgroup outside that conjugacy class.
- [`RelationsAndPSL.lean`](Papers/arxiv_2303_14393/RelationsAndPSL.lean): `18` pairwise commuting powers of `matM1` covering all classes, `20`-power Table 2 for `mat13Table`, order-preserving Section 4.1 power-map cycles and `validPairs` bijections, cyclic centralizer structure, repaired commuting dichotomy excluding the full center of `SL(3, ZMod 7)`, simultaneous conjugacy criterion, collapse of the `18` `SL` classes into `6` order-`19` conjugacy classes of size `2^5 * 3^2 * 7^3` in `PSL(3, ZMod 7)`, and projective cycle permutations.
- [`ErrataCounterexamples.lean`](Papers/arxiv_2303_14393/ErrataCounterexamples.lean): Explicit `SL(3, ZMod 7)` counterexamples and contrasts for all verified source discrepancies listed in `## Formalization Notes`.
