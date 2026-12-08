# Betweenness Algebras (`arXiv:2309.00159v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Ivo Düntsch, Rafał Gruszczyński, and Paula Menchón**, *Betweenness algebras* (`arXiv:2309.00159v1`). Every definition, construction, lemma, proposition, theorem, corollary, figure, table, and example in Sections 2–8 of the compiled preprint is formalized inside `namespace Papers.arxiv_2309_00159` and verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no external axiom pillars and no unproved conditional hypotheses.

## Formalization Notes

The notes below record three minor statement discrepancies observed while formalizing the compiled source `part_1.tex` of Ivo Düntsch, Rafał Gruszczyński, and Paula Menchón, *Betweenness algebras* (`arXiv:2309.00159v1`), along with the corresponding counterexamples and amended statements in `namespace Papers.arxiv_2309_00159`.

### 1. Symmetry of $g$ (`ABT1_g`) in Definition 6.3 and Proposition 6.5

- **Source location**: `part_1.tex`, Section 6, Definition 6.3 (line 759) and Proposition 6.5 (lines 778–780).
- **Note**: Definition 6.3 defines a *strong betweenness algebra* by replacing `(ABT0)` and `(ABT2)` in the definition of a betweenness algebra (Definition 6.1, lines 701–715) with `(ABT2^s)`, listing `(ABT1_f)`, `(ABT3)`, `(wMIA)`, and `(ABT2^s)` while omitting `(ABT1_g)` ($g(a, b) = g(b, a)$). Proposition 6.5 then states that because `(ABT2^s)` entails both `(ABT0)` and `(ABT2)`, every strong betweenness algebra is a betweenness algebra (and Theorem 6.6 on lines 792–794 characterizes full complex algebras of strong betweenness frames as strong betweenness algebras). Without `(ABT1_g)`, however, the four-element PS-algebra $\mathfrak{A}_1$ already constructed by the authors in Example 6.2 (`part_1.tex`, lines 736–740) satisfies `(ABT1_f)`, `(ABT2^s)`, `(ABT3)`, and `(wMIA)` while failing `(ABT1_g)`, so it is not a betweenness algebra.
- **Formalized counterexample and repair**:
  - Literal unamended predicate: `Papers.arxiv_2309_00159.IsLiteralStrongBetweennessAlgebra` (`Papers/arxiv_2309_00159/Defs.lean`).
  - Counterexample on the four-element Boolean algebra `Set Bool`: `Papers.arxiv_2309_00159.erratum1_literalStrong_not_isBetweennessAlgebra` (`Papers/arxiv_2309_00159/ComplexAlgebras.lean`), proving `IsLiteralStrongBetweennessAlgebra ex62Algebra1 ∧ ¬ ABT1g ex62Algebra1 ∧ ¬ IsBetweennessAlgebra ex62Algebra1`.
  - Amended definition and implication: `Papers.arxiv_2309_00159.IsStrongBetweennessAlgebra` includes `ABT1g`, under which Proposition 6.5 (`Papers.arxiv_2309_00159.prop_strong_b_algebra_is_b_algebra` in `Defs.lean`) and the strong-frame equivalence in Theorem 6.6 (`Papers.arxiv_2309_00159.isStrongBetweennessAlgebra_fullComplexPS_iff` in `ComplexAlgebras.lean`) hold unconditionally.

### 2. Two-Element Boundary Case in Corollary 6.8(1)

- **Source location**: `part_1.tex`, Section 6, Corollary 6.8(1) (lines 827–831).
- **Note**: Corollary 6.8(1) states that in any betweenness algebra $\mathfrak{A} = \langle A, f, g \rangle$, if $A$ has at most one atom, then $g^{-1}[\{\mathbf{1}\}] = (\{\mathbf{0}\} \times A) \cup (A \times \{\mathbf{0}\})$. Theorem 6.7(1) (line 801) explicitly records the disjunction $|A| = 2 \vee a \cdot b = \mathbf{0}$ when $g(a, b) = \mathbf{1}$ for nonzero $a, b \in A$. When $|A| = 2$, $A = \{\mathbf{0}, \mathbf{1}\}$ has exactly one atom ($\mathbf{1}$), and the full complex betweenness algebra $\mathfrak{A}_0 = \mathfrak{Cm}^{ps}(\langle \{x\}, \{\langle x, x, x \rangle\} \rangle)$ (studied in Example 8.2, lines 1275–1285) satisfies $g(\mathbf{1}, \mathbf{1}) = \mathbf{1}$, so $(\mathbf{1}, \mathbf{1}) \in g^{-1}[\{\mathbf{1}\}] \setminus ((\{\mathbf{0}\} \times A) \cup (A \times \{\mathbf{0}\}))$.
- **Formalized counterexample and repair**:
  - Counterexample on `Set Unit`: `Papers.arxiv_2309_00159.erratum2_cor68_part1_counterexample` (`Papers/arxiv_2309_00159/SufficiencyAtoms.lean`), exhibiting a nontrivial betweenness algebra whose atom set is a subsingleton (`{Set.univ}`) and for which `(Set.univ, Set.univ)` maps to `⊤`.
  - Amended statement: `Papers.arxiv_2309_00159.cor_g_preimage_top_of_two_lt_card` (`Papers/arxiv_2309_00159/SufficiencyAtoms.lean`) adds the sharp cardinality guard `2 < #A` (equivalently `4 ≤ #A` for Boolean algebras), and `Papers.arxiv_2309_00159.exists_betweennessAlgebra_two_lt_card_subsingleton_atoms` verifies joint satisfiability of all hypotheses on the atomless Boolean algebra `FreeBooleanAlgebra ℕ`.

### 3. Transposed Final-Argument Order in Example 8.9

- **Source location**: `part_1.tex`, Section 8, Example 8.9 (lines 1448–1450).
- **Note**: Under the canonical-frame convention fixed in Section 7 (`part_1.tex`, lines 1083–1089), the middle coordinate represents the betweenness output ultrafilter:
  $$S_g(\mathscr{U}_1, \mathscr{U}_2, \mathscr{U}_3) \iff g[\mathscr{U}_1 \times \mathscr{U}_3] \cap \mathscr{U}_2 \neq \emptyset.$$
  In Example 8.9 on $(\mathbb{Q}, B_\le)$, the first calculation correctly pairs the outer intervals $X = (-\infty, 0) \in \mathscr{U}_X$ and $Z = (1, +\infty) \in \mathscr{U}_Z$ with the middle interval $Y = [0, 1] \in \mathscr{U}_Y$ via $\llbracket B_\le \rrbracket[\mathscr{U}_X \times \mathscr{U}_Z] \cap \mathscr{U}_Y \neq \emptyset$, i.e., $S_{\llbracket B_\le \rrbracket}(\mathscr{U}_X, \mathscr{U}_Y, \mathscr{U}_Z)$. The concluding sentence, however, writes that for any free ultrafilters $\mathscr{U}_1 \ni (r, p)$ and $\mathscr{U}_2 \ni (q, s)$ with $r < p < q < s$, any free ultrafilter $\mathscr{U} \ni (p, q)$ satisfies $S_{\llbracket B \rrbracket}(\mathscr{U}_1, \mathscr{U}_2, \mathscr{U})$ instead of $S_{\llbracket B \rrbracket}(\mathscr{U}_1, \mathscr{U}, \mathscr{U}_2)$. For the literal order $(\mathscr{U}_1, \mathscr{U}_2, \mathscr{U})$, one has $\langle B_\le \rangle((r, p), (p, q)) \subseteq (r, q)$, which is disjoint from $(q, s) \in \mathscr{U}_2$, so even $Q_{\langle B_\le \rangle}(\mathscr{U}_1, \mathscr{U}_2, \mathscr{U})$ (and hence $S_{\llbracket B_\le \rrbracket}(\mathscr{U}_1, \mathscr{U}_2, \mathscr{U})$) fails for all such triples.
- **Formalized counterexample and repair**:
  - Universal refutation and concrete free-ultrafilter counterexample: `Papers.arxiv_2309_00159.erratum3_ex89_literal_order_false` and `Papers.arxiv_2309_00159.erratum3_ex89_counterexample` (`Papers/arxiv_2309_00159/OrderedFrames.lean`).
  - Repaired middle-slot statement: `Papers.arxiv_2309_00159.ex89_canonS_of_mem_Ioo` (`Papers/arxiv_2309_00159/OrderedFrames.lean`), proving that every ultrafilter $\mathscr{U}$ containing $(p, q)$ satisfies `canonS (fullComplexPS (orderBetweenness ℚ)) U₁ U U₂` and that a free ultrafilter $\mathscr{U}$ with this property exists whenever $r < p < q < s$.

## Source & Attribution

- **Title**: *Betweenness algebras*
- **Author(s)**: Ivo Düntsch, Rafał Gruszczyński, Paula Menchón
- **Copyright**: Copyright © 2023 Ivo Düntsch, Rafał Gruszczyński, Paula Menchón (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.00159 (`arXiv:2309.00159v1`); arXiv math.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

All results in this directory are proved solely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). General paper-independent prerequisites used by the paper are built on `Mathlib` and reusable `PaperLib` modules:

- `PaperLib.Order.BooleanAlgebra.StoneDuality` and `PaperLib.Order.BooleanAlgebra.OperatorDuality`: Stone prime-filter spectrum `StoneSpectrum`, Jónsson–Tarski duality for $n$-ary possibility operators, Düntsch–Orłowska duality for $n$-ary sufficiency operators, atomic and principal ultrafilters, and bounded-morphism / generated-subframe Stone duality.
- `PaperLib.Logic.Modal.PolyadicFrame` and `PaperLib.Logic.Modal.GoldblattThomason`: polyadic relational frames, bounded and co-bounded morphisms, generated subframes, disjoint unions, ultrafilter extensions, and the polyadic Goldblatt–Thomason theorem together with its sufficiency counterpart (proved via $\aleph_0$-saturated elementary extensions from `PaperLib.ModelTheory.Saturation.ElementaryExtension`).
- `PaperLib.Algebra.Universal.CongruenceIntersection`: universal-algebraic discriminator terms (`FirstOrder.Language.IsDiscriminatorTermOn`) and Werner's simplicity theorem (`FirstOrder.Language.IsDiscriminatorTermOn.isSimpleStructure`).
- `PaperLib.Order.BooleanAlgebra.FreeAtomless`: countable-generator free atomless Boolean algebras (`FreeBooleanAlgebra ℕ`).

## Module Map

| Module | Sections Covered | Summary |
|:--- |:--- |:--- |
| `Papers/arxiv_2309_00159/` | All (Sections 2–8) | Top-level umbrella re-exporting all modules in `Papers.arxiv_2309_00159`. |
| `Papers/arxiv_2309_00159/Defs.lean` | Sections 2–3, core Sec. 5–8 | $n$-ary possibility and sufficiency operators (`thm_repP`, `thm_appFrameRep`, `thm_repS_algebra`, `thm_repS_frame`), PS-algebras (`PSAlgebra`, `PSHom`, `PSEquiv`, `PSSubalgebra`), ternary betweenness relations (`BT0`–`BT2s`, `IsBetweennessRel`, `IsWeakBetweennessRel`, `IsStrongBetweennessRel`, `exWnot3Rel`, `prop_B_is_weak_B`), complex operators (`possBetw`, `suffBetw`, `fullComplexPS`), algebraic axioms (`ABT0`–`ABT2s`, `wMIA`, `cond5ForD`), canonical extensions (`canonQ`, `canonS`, `canonicalExtPS`, `stonePSHom`), and representability classes (`IsRepresentableBetweennessAlgebra`, `IsFullComplexBetweennessAlgebra`, `IsBinaryMIA`). |
| `Papers/arxiv_2309_00159/NonDefinability.lean` | Section 4 | Ternary bounded and co-bounded morphisms (`IsFirstSlotBoundedMorphism`, `IsTernaryBoundedMorphism`, `IsTernaryCoBoundedMorphism`), polyadic Goldblatt–Thomason and sufficiency criteria (`th_key_for_possibility`, `th_key_for_insufficiency`), strongly antisymmetric binary relations (`IsStronglyAntisymmetric`, `prop_B_from_SA`, `prop_B_from_poset`), and non-definability of weak betweenness and betweenness frame classes (`thm_BnotP`, `thm_BnotS`). |
| `Papers/arxiv_2309_00159/ComplexAlgebras.lean` | Section 5, Section 6.1–6.6 | Complex-algebra postulates (`BT0c`–`BT2sc`), frame–complex equivalences (`th_BTi_iff_BTic`), `(wMIA)` and sufficiency-union reconstruction (`lem_g2f2Cm`, `prop_B_eq_iUnion_suff`), independence of `(wMIA)` and of `(ABT1_f)` vs. `(ABT1_g)` (`exists_abt0_to_abt3_not_wMIA`, `ex_ABT1_indep`), and full complex betweenness algebra characterizations (`th_full_complex_is_BTA`). |
| `Papers/arxiv_2309_00159/SufficiencyAtoms.lean` | Section 6.7–6.10, Figs. 1–2 | Atomicity, disjointness, partner uniqueness, and overlap exclusion when $g(a, b) = \mathbf{1}$ (`th_g_1_atoms`, `fig_impossible_overlap`), preimage and antichain corollaries (`cor_g_preimage_top_of_two_lt_card`, `cor_g_image_top_antichain`), the four-point atom-pair example (`ex_g_on_pairs_of_atoms`), and the strengthened `(ABTW)` theorem (`thm_ABTW_plus`). |
| `Papers/arxiv_2309_00159/Discriminator.lean` | Section 6.12–6.17, Table 1 | Equivalence of `(ABTW)` and `cond5ForD` (`lem_for_d`), the 8-element separation algebra (`table1Algebra`), unary and ternary discriminator characterizations (`lem_unaryDiscriminator_iff`, `thm_unaryDiscriminator_iff_ABTW`, `cor_wdisc`, `cor_disc`), Werner simplicity, and product non-closure (`prop_weak_b_not_closed_products`). |
| `Papers/arxiv_2309_00159/Representation.lean` | Section 7 | Ultrafilter simulation `wMIA 𝔄 ↔ canonS 𝔄 ≤ canonQ 𝔄` (`lem_S2Q2`), canonical-frame betweenness properties (`lem_cmp`), closure under canonical extensions and Stone PS-embedding (`thm_repalg`, `thm_repalg_weak`, `thm_repalg_strong`), and representability of binary mixed betweenness algebras (`IsBetweennessAlgebra.isRepresentable_of_isBinaryMIA`). |
| `Papers/arxiv_2309_00159/Representability.lean` | Section 8 (general) | Principal-ultrafilter embedding into `canonQ` and `canonS`, two-element classification $\mathfrak{A}_0$ and $\mathfrak{A}_1$ (`ex_QnotS`, `exists_psEquiv_ex82Algebra_of_card_eq_two`), subalgebra copies of $\mathfrak{A}_1$ when $4 \le \#A$ (`thm_CmNotSubalg`), the 8-element non-representable betweenness algebra (`ex_non_b_representable`), principal coincidence and finite MIAs (`lem_Q_eq_S_princ`, `isBinaryMIA_fullComplexPS_of_finite`), and non-existence of infinite betweenness MIAs (`th_no_infinite_b_MIAS`). |
| `Papers/arxiv_2309_00159/OrderedFrames.lean` | Ex. 6.11, Ex. 8.6, 8.8, 8.9 | Concrete linear-order betweenness frames and full complex algebras on $[0, 1]$ and $[0, 1)$, $(\mathbb{N}, \le)$ (`ex_notMIA`), $(\mathbb{Z}, \le)$ (`ex88ParitySubalgebra`, `ex_Z_free_canonQ_not_canonS`), and $(\mathbb{Q}, \le)$ (`ex89_exists_free_canonS`, `ex89_canonS_of_mem_Ioo`). |
