# Formalization of `arXiv:2303.14754v1` — *Categories with dependent arrows*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Paper**: Iosif Petrakis, *Categories with dependent arrows*
  ([arXiv:2303.14754](https://arxiv.org/abs/2303.14754), staged source dated 2023-03-26,
  `arXiv:2303.14754v1`)
- **Source**: `main.tex`
- **Package modules**: [`Papers/arxiv_2303_14754/`](Papers/arxiv_2303_14754/)
  (`Papers.arxiv_2303_14754`)
- **Scope & Formalization Notes**: All declarations live strictly inside
  `namespace Papers.arxiv_2303_14754` with zero `sorry`s and standard Lean axioms (`propext`,
  `Classical.choice`, `Quot.sound`), built over `Mathlib`,
  `PaperLib.CategoryTheory.Logic.ElementaryTopos`, and `PaperLib.Topology.BishopSpace.Setoid`. All
  compiled definitions, examples, propositions, and theorems strictly before `\end{document}` are
  formalized faithfully; one statement discrepancy in Section 2 (Example 2.7, `main.tex` line 1472)
  is documented with a counterexample and repaired weak identity isomorphism under
  `## Formalization Notes` below.

## Source & Attribution

- **Title**: *Categories with dependent arrows*
- **Author(s)**: Iosif Petrakis
- **Source**: [https://arxiv.org/abs/2303.14754](https://arxiv.org/abs/2303.14754) (staged preprint
  `arXiv:2303.14754v1`, 2023-03-26)
- **Copyright**: Copyright © 2023 Iosif Petrakis (retained by the original author(s) / copyright
  holder(s) under CC BY 4.0).
- **Source Paper License**:
  [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/)
  ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its
  disclaimer of warranties and limitation of liability (Section 5 of
  [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2303_14754/` and
  `Papers/arxiv_2303_14754/*.lean`) and this `README.md` are a modified, adapted work generated
  autonomously by AI from the source preprint: informal definitions, examples, propositions, and
  theorems were translated into Lean 4 declarations with machine-checked proofs (and formalization
  notes recorded under `## Formalization Notes`). Nothing in this formalization implies endorsement
  by, or affiliation with, the original author or copyright holder.

## Formalization Notes

- **Slice weak identity isomorphism (Example 2.7, `main.tex:1472`, `arXiv:2303.14754v1`)**:
  After defining pullback composition $\lambda \circ f : b \times_a c \to b$ in $\mathcal{C}/b$ for
  $f : b \to a$ and $\lambda : c \to a$, `main.tex` lines 1447–1470 draw the pullback square of
  $1_a : a \to a$ along $f : b \to a$ (yielding $1_b : b \to b$, i.e., $1_a \circ f \cong 1_b$ in
  $\mathcal{C}/b$), and line 1472 writes that "the arrows $\lambda \circ 1_a : b \times_a a \to b$
  and $1_b$ are isomorphic in $\mathcal{C}/b$." For a general object $\lambda : c \to a$ of
  $\mathcal{C}/a$, $\lambda \circ 1_a$ lies in $\mathcal{C}/a$ (not $\mathcal{C}/b$ when $b \neq a$),
  and even when $b = a$ it is isomorphic to $\lambda$ in $\mathcal{C}/a$ rather than to $1_a$.
  - **Counterexample**: [`not_iso_pullback_id_empty`](Papers/arxiv_2303_14754/FamExamples.lean) and
    [`exists_not_iso_pullback_id_terminal`](Papers/arxiv_2303_14754/FamExamples.lean) prove in `Type 0` (at
    $a = b = \mathrm{PUnit}$ and $\lambda : \mathrm{Empty} \to \mathrm{PUnit}$) that
    `(Over.pullback (𝟙 PUnit)).obj λ` is not isomorphic to `Over.mk (𝟙 PUnit)` in `Over PUnit`.
  - **Repaired formulation**: [`sliceWeakFamIdIso`](Papers/arxiv_2303_14754/FamExamples.lean) proves the weak identity law
    `(wfam₁)` as $\lambda \circ 1_a \cong \lambda$ in $\mathcal{C}/a$ (with `(wfam₂)` in
    [`sliceWeakFamCompIso`](Papers/arxiv_2303_14754/FamExamples.lean)), while [`pullbackMkIdIso`](Papers/arxiv_2303_14754/FamExamples.lean)
    formalizes the illustrated pullback $1_a \circ f \cong 1_b$ in $\mathcal{C}/b$.
- **Section 4 notation and universe polymorphism (Theorem 4.6, Example 4.7, Definition 4.8)**:
  Minor typographic slips in Section 4 prose—such as writing $\mathrm{dHom}(a)$ for
  $\mathrm{fHom}(a)$ in the statements of Theorem 4.6 and Example 4.7—are formalized using
  `fHom a`. In Definition 4.8, `DepCategory.presheaf` is stated universe-polymorphically into
  `Type w'` without assuming `IsLocallySmallDep`.
- **Dependent-arrow equalities across equal family-arrows (Section 5, Proposition 5.6)**:
  Equalities between dependent arrows indexed over propositionally equal family-arrows (in
  global-element naturality of `pr₂` and Proposition 5.6) are expressed in Lean using `HEq` and
  explicit transport via `dHomTransport`.

## Module Architecture & Dependency DAG

```
FamCategory (FamCategory, FamFunctor, FamNatTrans, prod/over/under, fHom(C), WeakFamCategory, CofamCategory)
  ├──▶ FamExamples (types, Topology.BishopSet / BishopSetFamily, const, Under, Cat presheaves, Topos classifier, sliceWeakFam)
  └──▶ FamSigma (FamSigmaCategory, FamSigmaFunctor, trivial/const/coslice/slice/CommRing, Prop. 3.7)
         │
         ▼
DepCategory (DepCategory, trivial/types/bishSet/bishSetPlain/const, Thm. 4.6 / DependentObj, Ex. 4.7, dHom(C))
         │
         ▼
DepSigma (DepSigmaCategory, Thm. 5.4, pr₂_comp_globalElement, Prop. 5.6)
         │
         ▼
DepSigmaExamples (trivial, BishSetFamily.sigma, types, bishSet, const, Ex. 5.5, non-degenerate witnesses)
```

| File | Lines | Mathematical Scope |
| :--- | ---: | :--- |
| [`FamCategory.lean`](Papers/arxiv_2303_14754/FamCategory.lean) | 661 | `FamCategory`, `Total`, `IsLocallySmall`, `IsSmall`, `IsLarge`, `FamFunctor` (including `const`), `FamNatTrans` (vertical/horizontal composition), `prod`/`over`/`under`, `presheaf`, `CatOfElements` ($\mathrm{fHom}(\mathcal{C})$) and `equivOpElements`, `WeakFamCategory`, and Section 6 `CofamCategory` + `cofamEquivFamOp` |
| [`FamExamples.lean`](Papers/arxiv_2303_14754/FamExamples.lean) | 452 | Section 2 examples (`types`, canonical `Topology.BishopSet` & `BishopSetFamily` with `boolFin2`, `bishSetPlain`, `const`, `coslice` via `Under`, `catPresheaf` on `Cat`, `ofClassifier` / `ofPowerObjects` / `ofTopos` + `toposTypes`, `sliceWeakFam` + repaired `(wfam₁)` iso & line 1472 counterexample) |
| [`FamSigma.lean`](Papers/arxiv_2303_14754/FamSigma.lean) | 720 | Section 3 `FamSigmaCategory` (Definition 3.1), `FamSigmaFunctor`, `trivial`, `const`, `coslice`, `sliceWeakSigma*`, `commRing` on `SingleObj (Multiplicative R)` + `FamSigmaFunctor.ofRingHom` + nonexistence of terminal objects for nontrivial rings (`witness_commRing_int_no_terminal`), and Proposition 3.7 (`transportArrow`, `transportIso`) |
| [`DepCategory.lean`](Papers/arxiv_2303_14754/DepCategory.lean) | 674 | Section 4 `DepCategory` (Definition 4.1), `dHomTransport`, `TotalDep`, `IsLocallySmallDep`, `IsSmallDep`, `IsLargeDep`, `trivial`/`types`/`bishSet`/`bishSetPlain`/`const`, Theorem 4.6 (`DependentObj`, `toDepCategory`), Example 4.7 (`constDependentObjEquiv`), and `DepCategory.presheaf` / `CatOfElements` ($\mathrm{dHom}(\mathcal{C})$) |
| [`DepSigma.lean`](Papers/arxiv_2303_14754/DepSigma.lean) | 540 | Section 5 `DepSigmaCategory` (Definition 5.1), Theorem 5.4 (`pr₂Canonical`, `toDepSigmaCategory`), global-element naturality of `pr₂` (`pr₂_comp_globalElement`), and Proposition 5.6 (`fiberLift`, fiber-lift and transport equations) |
| [`DepSigmaExamples.lean`](Papers/arxiv_2303_14754/DepSigmaExamples.lean) | 479 | Section 3/5 `Type u` & `Topology.BishopSet` `(fam, Σ)`- and `(dep, Σ)`-structures (`BishSetFamily.sigma`, `FamSigmaCategory.types`, `FamSigmaCategory.bishSet`, `DepSigmaCategory.types`, `DepSigmaCategory.bishSet`), `trivial` & `const`, Example 5.5 (`constCanonicalPr₂_eq`), and named witnesses |
| [`Papers/arxiv_2303_14754/`](Papers/arxiv_2303_14754/) | 74 | Pure-import umbrella re-exporting all 6 submodules |

All Lean declarations in the table below reside inside `namespace Papers.arxiv_2303_14754`.

## Source Correspondence Table

| Source Item (`main.tex`) | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Sec. 2, Definition 2.1 (`:1193–1269`) | `FamCategory`, `FamCategory.Total`, `FamCategory.IsLocallySmall`, `FamCategory.IsSmall`, `FamCategory.IsLarge` | `FamCategory` |
| Sec. 2, Example 2.2 (`:1274–1286`) | `FamCategory.types`, `Topology.BishopSet`, `BishopSetFamily`, `BishopSetFamily.boolFin2`, `FamCategory.bishSet` | `FamExamples` |
| Sec. 2, Example 2.3 (`:1292–1312`) | `FamCategory.const` | `FamExamples` |
| Sec. 2, Example 2.4 (`:1320–1323`) | `FamCategory.coslice` | `FamExamples` |
| Sec. 2, Example 2.5 (`:1328–1331`) | `FamCategory.catPresheaf` | `FamExamples` |
| Sec. 2, Example 2.6 (`:1338–1400`) | `FamCategory.ofClassifier`, `FamCategory.ofPowerObjects`, `FamCategory.ofTopos`, `FamCategory.toposTypes` | `FamExamples` |
| Sec. 2, Weak $\mathrm{fam}$ & Example 2.7 (`:1402–1474`) | `WeakFamCategory`, `sliceWeakFam`, `sliceWeakFamIdIso`, `sliceWeakFamCompIso`, `pullbackMkIdIso`, `not_iso_pullback_id_empty`, `exists_not_iso_pullback_id_terminal` | `FamCategory`, `FamExamples` |
| Sec. 2, Prose (`:1477–1525`) | `FamFunctor` (`id`, `comp`, `const`), `FamNatTrans` (`id`, `vcomp`, `hcomp`), `FamCategory.prod`, `FamCategory.over`, `FamCategory.under` | `FamCategory` |
| Sec. 2, Definition 2.8 (`:1535–1572`) | `FamCategory.presheaf`, `FamCategory.CatOfElements`, `FamCategory.CatOfElements.equivOpElements` | `FamCategory` |
| Sec. 3, Definition 3.1 (`:1604–1701`) | `FamSigmaCategory`, `FamSigmaCategory.sigmaMap_comp_pr₁`, `FamSigmaCategory.isPullback_paste` | `FamSigma` |
| Sec. 3, Example 3.2 (`:1706–1734`) | `FamSigmaCategory.trivial` | `FamSigma` |
| Sec. 3, Example 3.3 (`:1738–1758`) | `FamSigmaCategory.types`, `BishopSetFamily.sigma`, `FamSigmaCategory.bishSet` | `DepSigmaExamples` |
| Sec. 3, Example 3.4 (`:1763–1822`) | `FamSigmaCategory.const`, `FamSigmaCategory.coslice` | `FamSigma` |
| Sec. 3, Example 3.5 (`:1834–1863`) | `sliceSigmaObj`, `slicePr₁`, `sliceSigmaMap`, `sliceWeakSigma_isPullback`, `sliceWeakSigmaIdIso`, `sliceWeakSigmaCompIso` | `FamSigma` |
| Sec. 3, Example 3.6 (`:1869–1929`) | `FamSigmaFunctor`, `isPullback_of_commSq_singleObj_addGroup`, `FamSigmaCategory.commRing`, `FamSigmaFunctor.ofRingHom`, `not_hasTerminal_singleObj_multiplicative_of_nontrivial`, `witness_commRing_int_no_terminal` | `FamSigma` |
| Sec. 3, Proposition 3.7 (`:2135–2272`) | `FamSigmaCategory.mono_sigmaMap_of_isTerminal`, `FamSigmaCategory.pr₁_comp_eq_terminal_from_of_isTerminal`, `FamSigmaCategory.transportArrow`, `FamSigmaCategory.transportIso` (and `*Terminal` variants) | `FamSigma` |
| Sec. 4, Definition 4.1 (`:2322–2344`) | `DepCategory`, `DepCategory.dHomTransport`, `DepCategory.TotalDep`, `DepCategory.IsLocallySmallDep`, `DepCategory.IsSmallDep`, `DepCategory.IsLargeDep` | `DepCategory` |
| Sec. 4, Example 4.2 (`:2379–2383`) | `DepCategory.trivial` | `DepCategory` |
| Sec. 4, Example 4.3 (`:2391–2422`) | `DepCategory.types`, `DepCategory.bishSet`, `witness_bishSet_boolFin2_depArrow` | `DepCategory` |
| Sec. 4, Example 4.4 (`:2424–2429`) | `DepCategory.bishSetPlain`, `FamCategory.bishSetPlain` | `DepCategory`, `FamExamples` |
| Sec. 4, Example 4.5 (`:2435–2441`) | `DepCategory.const` | `DepCategory` |
| Sec. 4, **Theorem 4.6** (`:2485–2696`) | `FamSigmaCategory.DependentObj`, `DependentObj.app`, `DependentObj.app_comp_sigmaMap`, `DependentObj.app_comp_pr₁`, `DependentObj.app_id_heq`, `DependentObj.app_comp_heq`, `FamSigmaCategory.toDepCategory`, `witness_commRing_int_dependentObj` | `DepCategory` |
| Sec. 4, Example 4.7 (`:2703–2712`) | `DepCategory.constDependentObjEquiv`, `constDependentObjEquiv_apply_app`, `constDependentObjEquiv_symm_app` | `DepCategory` |
| Sec. 4, Definition 4.8 (`:2731–2744`) | `DepCategory.presheaf`, `DepCategory.CatOfElements`, `DepCategory.CatOfElements.equivOpElements` | `DepCategory` |
| Sec. 5, Definition 5.1 (`:2767–2800`) | `DepSigmaCategory`, `DepSigmaCategory.comp_comp_pr₁_eq`, `DepSigmaCategory.pr₂_comp_eq` | `DepSigma` |
| Sec. 5, Examples 5.2–5.3 (`Type`/`BishSet`, `:2839–2861`) | `DepSigmaCategory.trivial`, `DepSigmaCategory.types`, `DepSigmaCategory.bishSet`, `DepSigmaCategory.const`, `witness_bishSet_boolFin2_pr₂` | `DepSigmaExamples` |
| Sec. 5, **Theorem 5.4** (`:2872–3071`) | `FamSigmaCategory.pr₂Canonical`, `pr₂Canonical_comp_sigmaMap`, `pr₂Canonical_comp_pr₁`, `pr₂Canonical_comp_heq`, `FamSigmaCategory.toDepSigmaCategory`, `witness_commRing_int_depSigma`, `witness_commRing_int_pr₂` | `DepSigma`, `DepSigmaExamples` |
| Sec. 5, Example 5.5 (`:3082–3156`) | `DepSigmaCategory.constCanonicalPr₂_snd`, `DepSigmaCategory.constCanonicalPr₂_eq`, `DepSigmaCategory.constDependentObjEquiv_symm_pr₂Canonical` | `DepSigmaExamples` |
| Sec. 5, Proposition 5.6 (and global-element naturality of `pr₂`, `:3186–3363`) | `DepSigmaCategory.pr₂_comp_globalElement`, `DepSigmaCategory.fiberLift`, `fiberLift_comp_pr₁`, `fiberLift_comp_sigmaMap`, `dApp_pr₂_eq_dApp_pr₂_fiberLift`, `globalElement_eq_iff_transportArrow`, `dApp_pr₂_congr_of_fiberLift`, `dApp_pr₂_congr` (and `*Terminal` variants), `witness_globalElement_fiberLift_types` | `DepSigma`, `DepSigmaExamples` |
| Sec. 6, `cofam`-categories (`:3464–3510`) | `CofamCategory`, `CofamCategory.toFunctor`, `CofamCategory.CatOfElements`, `CofamCategory.cofamEquivFamOp` | `FamCategory` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system Papers.arxiv_2303_14754
```
