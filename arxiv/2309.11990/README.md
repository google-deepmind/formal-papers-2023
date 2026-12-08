# Formalization of *On $\sigma$-compact Hattori spaces* (`arXiv:2309.11990v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete, `sorry`-free Lean 4 formalization of Vitalij A. Chatyrko, *On $\sigma$-compact Hattori spaces* (`arXiv:2309.11990v1`, `main.tex`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorems. All declarations live strictly inside `namespace Papers.arxiv_2309_11990` and use canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (`TopologicalSpace.SorgenfreyLine`, `TopologicalSpace.IsScatteredSpace`, `Descriptive.IsBoldfaceSigma0 2`, `cantorSet`, `Irrational`, `IsGδ`).

## Source & Attribution

- **Title**: *On $\sigma$-compact Hattori spaces*
- **Author(s)**: Vitalij A. Chatyrko
- **Copyright**: Copyright © 2023 Vitalij A. Chatyrko (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.11990 (`arXiv:2309.11990v1`); arXiv math.GN (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every definition, remark, lemma, proposition, theorem, and corollary in Sections 1–3 of `main.tex` (`arXiv:2309.11990v1`) is formalized and verified in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Cited background theorems used by the paper—including Kannan–Rajagopalan's $G_\delta$ theorem for second-countable scattered spaces (`\cite[Corollary 4]{KR}`), Kulesza / Bouziad–Sukhacheva's characterization of Hattori spaces homeomorphic to the Sorgenfrey line (`\cite[Theorem 6]{K}`, `\cite[Theorem 2.8]{BS}`), and Bouziad–Sukhacheva's characterization of Hattori spaces homeomorphic to the irrational numbers (`\cite[Proposition 3.6]{BS}`)—are proved from first principles under standard Lean axioms rather than axiomatized.

## Module Map

| Module | Contents & Main Results |
|:--- |:--- |
| `Papers.arxiv_2309_11990` (`Papers/arxiv_2309_11990/`) | Umbrella module exporting the complete formalization |
| `Defs.lean` | Kannan–Rajagopalan countability and $G_\delta$ theorems (`countable_of_isScatteredSpace_real`, `isGδ_of_isScatteredSpace_real`); Sorgenfrey compact/$\sigma$-compact/Lindelöf/separable API (`SorgenfreyLine.isSigmaCompact_iff_countable`, `SorgenfreyLine.not_sigmaCompactSpace`); `HattoriSpace A` carrier, neighborhood bases, comparison maps, and separation/Lindelöf/separable instances |
| `Subspaces.lean` | Extreme cases $H(\emptyset) \simeq_t \mathbb{R}_\ell$ (`homeomorphSorgenfreyLine`, `not_sigmaCompactSpace_empty`) and $H(\mathbb{R}) \simeq_t \mathbb{R}$ (`homeomorphReal`, `instSigmaCompactSpaceUniv`); Lemma 2.1 subspace topologies (`induced_ofReal_eq_of_subset`, `induced_ofSorgenfrey_eq_of_subset_compl`); Remark 2.7 nowhere-dense invariance (`isNowhereDense_ofReal_image_iff`) |
| `Characterizations.lean` | Section 3 (a) equivalence `IsSigmaCompact ↔ Descriptive.IsBoldfaceSigma0 2` (`isSigmaCompact_of_isBoldfaceSigma0_two`, `isBoldfaceSigma0_two_of_isSigmaCompact`, `HattoriSpace.isSigmaCompact_iff_isBoldfaceSigma0_two`); Proposition 1.1 (`countable_and_isNowhereDense_of_sigmaCompactSpace`); Proposition 2.2 (`sigmaCompactSpace_of_countable_isGδ`, `sigmaCompactSpace_of_countable_isClosed`); Corollary 2.3 (`sigmaCompactSpace_of_countable_isScatteredSpace`); Theorem 2.4 five-way characterization (`tfae_sigmaCompactSpace`) |
| `IrrationalBaire.lean` | Baire space homeomorphism $\mathbb{N}^\mathbb{N} \simeq_t \mathbb{P}$ (`nonempty_homeomorph_nat_nat_irrational`), topological embedding $\mathbb{P} \hookrightarrow \mathbb{C}$ (`exists_isEmbedding_irrational_cantorSet`), and Section 3 (c) characterization of $\sigma$-compact subsets of $\mathbb{P}$ (`isSigmaCompact_irrational_iff_exists_isBoldfaceSigma0_two_cantorSet`) |
| `BaireAndCantor.lean` | Ternary Cantor interval families $\mathcal{C}_n$ (`cantorIntervalStep`, `cantorIntervalFamily`), endpoint sets $B_1$ (`cantorLeftEndpoints`) and $B_2$ (`cantorRightEndpoints`), Remark 2.6 identifications ($B_1, B_2 \simeq_t \mathbb{Q}$, $\mathbb{C} \setminus B_1, \mathbb{C} \setminus B_2 \simeq_t \mathbb{P}$), nowhere density, and failure of `IsGδ` |
| `CantorExamples.lean` | Remark 2.5 (`exists_isCompact_closure_and_not_isSigmaCompact_ofReal_closure`), Proposition 2.8 ($H(A_1)$ is $\sigma$-compact, $B_1 \simeq_t \mathbb{Q}$, $\mathrm{Cl}_{H(A_1)}(B_1) \simeq_t \mathbb{C}$), Corollaries 2.9–2.10, Proposition 2.11 ($H(A_2)$ is not $\sigma$-compact, $B_2 \simeq_t \mathbb{N}$), Corollaries 2.12–2.13 and Section 1 refutation of Proposition 1.2 (`not_forall_sigmaCompactSpace_of_countable_isScatteredSpace_hattori`), Section 3 remark on subsets containing $[a, b] \in \mathcal{C}_n$ (`not_isSigmaCompact_of_cantorIntervalFamily_subset`) |
| `IrrationalHattori.lean` | Proposition 3.4 characterization of $H(A) \simeq_t \mathbb{P}$ (`nonempty_homeomorph_irrational_iff`) and Corollary 3.5 $\sigma$-compact subsets (`isSigmaCompact_iff_exists_isBoldfaceSigma0_two_cantorSet_of_dense_countable_compl`) |
| `ScatteredGluing.lean` | Affine rescaling (`sorgenfreyIcoHomeomorph`) and countable disjoint interval gluing (`homeomorph_Ico_sorgenfrey_of_disjoint_cover`, `goodIco_of_countable_cover_hereditarilyGood`) on half-open intervals |
| `ScatteredSingletonGluing.lean` | Two-sided singleton gluing across isolated points of $A$ (`goodIco_of_singleton_split`) and global $\mathbb{Z}$-tiling (`homeomorph_sorgenfreyLine_of_forall_goodIco`) |
| `ScatteredHattori.lean` | Proposition 3.2 characterization of $H(A) \simeq_t \mathbb{R}_\ell$ (`nonempty_homeomorph_sorgenfreyLine_iff_isScatteredSpace`) and Corollary 3.3 $\sigma$-compact subsets when $A$ is scattered (`isSigmaCompact_iff_countable_of_isScatteredSpace`) |
