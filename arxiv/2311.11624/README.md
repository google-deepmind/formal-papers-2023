# Fine shape of metrizable spaces as a left fraction localization (`arXiv:2311.11624`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`, `module` system) of Vladislav Zemlyanoy, *Fine shape of metrizable spaces as a left fraction localization* (`arXiv:2311.11624`, source `fSh_frac.tex`).

## Source & Attribution

- **Title**: *Fine shape of metrizable spaces as a left fraction localization*
- **Author(s)**: Vladislav Zemlyanoy
- **Copyright**: Copyright © 2025 Vladislav Zemlyanoy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.11624 (`arXiv:2311.11624v3`, submitted 2025-10-11); arXiv math.AT (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

Root import: [Papers/arxiv_2311_11624/](Papers/arxiv_2311_11624/) (`Papers.arxiv_2311_11624`).

### Paper Formalization Modules (`Papers/arxiv_2311_11624/`)

| Module | Paper Section(s) | Key Formalized Contents |
| :--- | :--- | :--- |
| [Approaching.lean](Papers/arxiv_2311_11624/Approaching.lean) | §§2.1, 2.3 | `MetrizableCat`, `MetrizableHomotopyCat`, `IsApproachingMap`, `ApproachingCat`, `ApproachingHomotopyCat`, `extensionSet`, `IsAdditiveHomotopy` |
| [FineShape.lean](Papers/arxiv_2311_11624/FineShape.lean) | §2.5 (Lem. 2.19–Prop. 2.28) | `AmbientArEmbedding`, `FineShapeHom`, `FineShapeCat`, `homotopyToFineShape`, `IsFineShapeEquiv`, 2-out-of-3 & retract closure |
| [FdrEmbedding.lean](Papers/arxiv_2311_11624/FdrEmbedding.lean) | §§2.4 (Prop. 2.18), 3 (Def. 3.1–Lem. 3.6) | `ar_prop_*` (1)–(7), `IsFdrEmbedding`, `IsFdrEmbedding.isFineShapeEquiv`, `H_extend`, `negl_mc`, `rel_cyl_h_negl` |
| [FdrComposition.lean](Papers/arxiv_2311_11624/FdrComposition.lean) | §3 (Lem. 3.7–Prop. 3.10) | `fdr_ar_change`, `fdr_ar_property`, `isFdrEmbedding_id`, `IsFdrEmbedding.comp`, homeomorphism invariance |
| [FdrCylinderBoundary.lean](Papers/arxiv_2311_11624/FdrCylinderBoundary.lean) | §3 (Lem. 3.11–Cor. 3.14) | Epigraph AR homotopy lemma, `isFdrEmbedding_cylinder_top_zero`, Remark 3.13 (`not_isSubsetRetract_cylTopZero_cantorSeq`), `isFdrEmbedding_cylinder_boundary` |
| [FdrEquivalence.lean](Papers/arxiv_2311_11624/FdrEquivalence.lean) | §3 (Thm. 3.15–Rem. 3.17) | `isFdrEmbedding_iff_isClosedEmbedding_and_isFineShapeEquiv` (`WC_is_fdr`), homotopic / 2-out-of-3 / retract corollaries (`WC_is_fdr_cor` (1)–(3)) |
| [Localization.lean](Papers/arxiv_2311_11624/Localization.lean) | §§2.6 (Def. 2.29–Prop. 2.31), 4, 5 | `LeftInvertibilityConditions`, `fdr_Ore_2`, `fdr_Ore_3`, `fdrClass`, counterexample `not_isomorphisms_le_fdrClass`, `FdrLocalizationCat` (`MorphismProperty.LeftFraction.Localization`), `locFrac`, `locFracOfClass`, `functorS`, `define_S` |
| [ApproachingCylinder.lean](Papers/arxiv_2311_11624/ApproachingCylinder.lean) | §6 (Def. 6.1, Rem. 6.2, Prop. 6.3(1a)) | `ApproachingCylinder`, `fineShapeSub`, `inclDomAC`, `inclCodAC`, `inclDomFC`, `inclCodFC`, `upperHalfHomeomorph` |
| [ApproachingCylinderGluing.lean](Papers/arxiv_2311_11624/ApproachingCylinderGluing.lean) | §6 (Prop. 6.3(1b)) | `complHomeomorphGluingProd`, `complHomeomorphGluingGraph`, hybrid graph-gluing counterexample (`hybrid_gluing_not_homeomorph_compl`) |
| [ApproachingCylinderProps.lean](Papers/arxiv_2311_11624/ApproachingCylinderProps.lean) | §6 (Prop. 6.3(2)) | `isDeformationNegligible_fineShapeSub`, unrescaled homotopy non-additivity counterexample (`pushCylinder_not_additive`), speed-2 additive repair `isAdditiveDeformationNegligible_fineShapeSub` |
| [ApproachingCylinderIso.lean](Papers/arxiv_2311_11624/ApproachingCylinderIso.lean) | §6 (Prop. 6.3(3)–(4)) | `approachingCylinderIso`, `isAbsoluteRetract_approachingCylinder`, `fineShapeCylinderIso` |
| [FineShapeCylinder.lean](Papers/arxiv_2311_11624/FineShapeCylinder.lean) | §6 (Prop. 6.4, Cor. 6.5, Intro Thm. 1.3) | `isFdrEmbedding_inclCodFC_emb`, `fineShapeCat_inclDomFC_emb_comp_inv_inclCodFC_emb`, `exists_fSh_cospan_closedEmbedding_repr` |
| [FineShapeCylinderProps.lean](Papers/arxiv_2311_11624/FineShapeCylinderProps.lean) | §6 (Rem. 6.6, Prop. 6.7) | `metrizableCylinderFineShapeIsoBase`, `metrizableCylinderFineShapeIsoFC`, `embedPartialCylinder`, `embedMappingCylinder`, `homotopic_inclCodFC_comp_inclDomFC` |
| [FineShapeCylinderExtend.lean](Papers/arxiv_2311_11624/FineShapeCylinderExtend.lean) | §6 (Prop. 6.8, Rem. 6.9) | `acExtendMap`, `isApproachingMap_acExtendMap`, `extendsOnSubspace_acExtendMap_dom`, `extendsOnSubspace_acExtendMap_cod` |
| [Equivalence.lean](Papers/arxiv_2311_11624/Equivalence.lean) | §7 (Lem. 7.1, Rem. 7.2, Thm. 7.3) | `fraction_equiv`, `fraction_equiv_ambient`, `functorT`, `functorT_unique`, `define_T` |
| [EquivalenceMain.lean](Papers/arxiv_2311_11624/EquivalenceMain.lean) | §7 (Cor. 7.4, Thm. 7.5, Intro Thms. 1.4–1.5) | `maps_fSh_homotopic`, `ST_inverse`, `fdrLocalizationEquivFineShape`, `fdrLocalizationCatIsoFineShape`, `localization_iso_fineShapeCat`, non-vacuity witnesses |
| [MrozikCylinder.lean](Papers/arxiv_2311_11624/MrozikCylinder.lean) | Appendix (part 1/5) | `MrozikAmbientCylinder`, `mrozikRetraction`, `isClosed_mrozikSubSet_of_compactSpace`, `isApproachingMap_mrozikRetraction_of_compactSpace` |
| [MrozikCounterexample.lean](Papers/arxiv_2311_11624/MrozikCounterexample.lean) | Appendix (part 2/5) | `PlStar`, `isAbsoluteRetractForMetrizable_plStar`, `mrozikCounterexamplePhi`, `mrozik_counterexample_not_approaching` |
| [MrozikCompactNegligible.lean](Papers/arxiv_2311_11624/MrozikCompactNegligible.lean) | Appendix (part 3/5) | `isDeformationNegligible_mrozikSubSet`, `mrozikApproachingObj`, `mrozikInclCodHom`, `mrozikRetractionHom` |
| [MrozikCompactHomotopy.lean](Papers/arxiv_2311_11624/MrozikCompactHomotopy.lean) | Appendix (part 4/5) | `mrozikRetractHomotopy`, `mrozikApproachingObj_iso_base` |
| [MrozikCompactIso.lean](Papers/arxiv_2311_11624/MrozikCompactIso.lean) | Appendix (part 5/5) | `approachingCylinderObj_iso_base`, `mrozikQuotientMap`, `mrozikQuotientHom`, `mrozikCylinderIsoApproachingCylinder`, `mrozik_approaching_equiv_compact`, `witness_mrozik_compact_unitInterval` |

### Reusable Background Modules (`PaperLib/Topology/`)

Paper-independent metrizability, join, cylinder, and absolute-retract prerequisites developed for this formalization reside in:

- `PaperLib.Topology.Metrizable.NagataSmirnov` & `ClosedGluing`: Nagata–Smirnov metrization theorem, Hanai–Morita–Stone theorem, and closed adjunction spaces `ClosedGluing`.
- `PaperLib.Topology.Metrizable.JoinMetric` & `PaperLib.Topology.Metrizable.Join`: metric joins `M ⋆ N`, continuity/properness/metrizability (`MetrizableJoin`).
- `PaperLib.Topology.Metrizable.MappingCylinder`, `CylinderDeformation`, `PartialCylinder`: `MetrizableCylinder`, cylinder strong deformation retractions, and partial mapping cylinders `PartialMetrizableCylinder`.
- `PaperLib.Topology.Metrizable.RelativeCylinder`: `ScaledRelativeCylinder`, `RelativeMetrizableCylinder`, coercive scale criterion `IsCoerciveScale`, and the non-coercive scale counterexample.
- `PaperLib.Topology.InfiniteDimensionalManifolds.DeformationNegligible` & `AbsoluteRetractGluing`: `IsAbsoluteRetractForMetrizable`, `IsNeighborhoodRetract`, `IsDeformationNegligible`, `IsAdditiveDeformationNegligible`, and Borsuk/AR gluing theorems.

## Formalization Notes

During formalization of Vladislav Zemlyanoy, *Fine shape of metrizable spaces as a left fraction localization* (`arXiv:2311.11624`, `fSh_frac.tex`, 2025-10-11), four statements required minor sharp formulations (with compiling counterexamples on genuine carriers and full downstream proofs under standard Lean axioms):

### 1. Coerciveness hypothesis for relative metrizable mapping cylinders

- **Source location**: Definition 2.7 & Remark 2.8 (`fSh_frac.tex:421-438`).
- **Observation**: Asking only $h^{-1}(0) = X$ without a boundary coerciveness condition allows $h(m_k) \to 0$ along non-compact sequences $m_k \in M \setminus X$ that do not accumulate in $X$. In that case, $MC(f|X)$ depends homeomorphically on the choice of $h$ and the inclusion $M \to MC(f|X)$ can fail to be an embedding.
- **Counterexample (`PaperLib/Topology/Metrizable/RelativeCylinder.lean`)**: Take $M = \{0\} \cup [1, \infty) \subseteq \mathbb{R}$, $X = \{0\}$, $N = [0, 1]$, and $f(0) = 0$, $f(m) = 1/m$ for $m \ge 1$ (with $f|_X$ proper and injective onto $Y = \{0\}$). Comparing $h_1(m) = f(m)$ ($0 \mapsto 0$, $m \mapsto 1/m$) and $h_2(0) = 0$, $h_2(m) = 1$ ($m \ge 1$):
  - `TopologicalSpace.compactSpace_scaledRelativeCylinder_decaying`: $MC(f|X; h_1)$ is compact,
  - `TopologicalSpace.not_compactSpace_scaledRelativeCylinder_unit`: $MC(f|X; h_2)$ is noncompact,
  - `TopologicalSpace.isEmpty_homeomorph_scaledRelativeCylinder_nonCoercive`: there is no homeomorphism between $MC(f|X; h_1)$ and $MC(f|X; h_2)$,
  - `TopologicalSpace.not_isEmbedding_inclDom_nonCoerciveDecayingScale`: $m \mapsto (m, h_1(m), f(m))$ fails to be an embedding into $MC(f|X; h_1)$ (sending $k + 1 \to 0$).
- **Sharp repair**: In `PaperLib/Topology/Metrizable/RelativeCylinder.lean`, `TopologicalSpace.IsCoerciveScale f X h` adds the exact hypothesis that $h^{-1}(0) = X$ and whenever $h(m_k) \to 0$ with $f(m_k)$ converging in $N$, $(m_k)$ admits a subsequence converging to a point of $X$ (automatically satisfied when $M$ is compact, when $f$ is proper, or via `TopologicalSpace.canonicalScale` and `TopologicalSpace.exists_isCoerciveScale`). Under `IsCoerciveScale`, `ScaledRelativeCylinder.scaleHomeomorph` and `ScaledRelativeCylinder.isClosedEmbedding_inclDom` hold in full generality.

### 2. Left-invertibility Axiom (1) for the class $[FDR]$

- **Source location**: Definition 2.29(1) (`\label{def_Ore}`, `fSh_frac.tex:808-815`) and Theorem 4.5 (`fSh_frac.tex:1446-1454`).
- **Observation**: Definition 2.29(1) requires a left-invertible class $\Sigma$ in $\mathrm{C}$ to "contain all isomorphisms of $\mathrm{C}$ and be closed under composition", and Theorem 4.5 states that $[FDR] \subseteq \mathrm{hM}$ satisfies Definition 2.29. In $\mathrm{hM}$, isomorphisms are homotopy equivalences, whereas every morphism in $[FDR]$ is represented by an injective closed FDR-embedding $i \colon A \to X$. Thus $[FDR]$ contains identities and homeomorphism classes and is closed under composition (`IsMultiplicative`), but does not contain all isomorphisms of $\mathrm{hM}$.
- **Counterexample (`Papers/arxiv_2311_11624/Localization.lean`)**: For the constant map $[0,1] \to \{\ast\}$:
  - `Papers.arxiv_2311_11624.isIso_toHomotopyCat_unitInterval_punit`: defines an isomorphism in `MetrizableHomotopyCat.{0}`,
  - `Papers.arxiv_2311_11624.not_fdrClass_unitInterval_punit` & `Papers.arxiv_2311_11624.not_isomorphisms_le_fdrClass`: does not belong to `fdrClass`, since every `IsFdrEmbedding` is injective whereas $0 \ne 1$ in $[0,1]$.
- **Sharp repair**: Because Gabriel–Zisman's calculus of left fractions only requires $\Sigma$ to contain identities and be closed under composition (`MorphismProperty.IsMultiplicative`, proved for `fdrClass` via Proposition 3.10 / `instIsMultiplicativeFdrClass`) together with the two left Ore conditions (`fdr_Ore_2`, `fdr_Ore_3`), `fdrClass.HasLeftCalculusOfFractions` (`instHasLeftCalculusOfFractionsFdrClass`), the localization `FdrLocalizationCat` (`left_exists`, Corollary 4.6), and the functor `functorS` (`define_S`, Theorem 5.1) hold unconditionally under standard Lean axioms (`fdrClass` also contains all homeomorphism classes via `fdrClass_contains_homeomorphs`).

### 3. Gluing space for the complement $AC(\phi, H) \setminus FC(\phi, H)$

- **Source location**: Proposition 6.3(1) (`\label{AC_FC_props}`, `fSh_frac.tex:1625-1632`).
- **Observation**: Proposition 6.3(1) writes $AC(\phi, H) \setminus FC(\phi, H) \approx MC(p) \cup_{\Gamma_\phi} MC(q)$ where $p \colon M \setminus X \to (M \setminus X) \times (N \setminus Y)$ is $m \mapsto (m, \phi(m))$ and $q \colon (M \setminus X) \times (N \setminus Y) \to N \setminus Y$ is second projection, glued along the graph $\Gamma_\phi \subseteq (M \setminus X) \times (N \setminus Y)$. With $p$ having codomain $(M \setminus X) \times (N \setminus Y)$ rather than $\Gamma_\phi$, points of $(M \setminus X) \times (N \setminus Y) \setminus \Gamma_\phi$ at the base level of $MC(p)$ remain unglued to $MC(q)$, producing extra connected components.
- **Counterexample (`Papers/arxiv_2311_11624/ApproachingCylinderGluing.lean`)**:
  - `Papers.arxiv_2311_11624.hybrid_gluing_not_homeomorph_compl`: for $M = [0,1]$, $X = \{0\}$, $N = \mathrm{Bool} \times [0,1]$, $Y = \mathrm{Bool} \times \{0\}$, and $\phi(m) = (\mathrm{false}, m)$, `↥((fineShapeSub φ w)ᶜ)` has two connected components whereas the hybrid gluing along $\Gamma_\phi$ of $MC(p)$ and $MC(q)$ admits a continuous surjection onto `Fin 3`, proving `IsEmpty` of the space of homeomorphisms between them.
- **Sharp repair**: Both mathematically intended homeomorphisms are proved in full in `Papers/arxiv_2311_11624/ApproachingCylinderGluing.lean` (`complHomeomorphGluingProd`, gluing along $(M \setminus X) \times (N \setminus Y)$, and `complHomeomorphGluingGraph`, gluing $MC(p_\Gamma)$ and $MC(q)$ along $\Gamma_\phi$).

### 4. Additivity of the approaching cylinder deformation homotopy

- **Source location**: Proposition 6.3(2) proof (`\label{AC_FC_props}`, `fSh_frac.tex:1671-1684, 1715-1716`).
- **Observation**: When $Y \subseteq N$ is additively homotopy negligible (witnessed by an additive homotopy $G$), the proof constructs a piecewise deformation homotopy $F \colon AC(\phi, H) \times [0,1] \to AC(\phi, H)$ moving $C_+(\phi, H)$ downward along $s - t$ for $t \le s$ and along $G_{t - s}$ afterward, and states that $F$ is additive ($F_{t'}(F_t(z)) = F_{\min(t+t',1)}(z)$). With unrescaled time $s - t$ on $C_{+,0}(\phi, H)$ vs $H_t$ on $M$ and $G_t$ on $N \cup C_-$, crossing $s = 1/2$ consumes time $s$ rather than $1$ while $H$ and $G$ advance at speed $1$.
- **Counterexample (`Papers/arxiv_2311_11624/ApproachingCylinderProps.lean`)**:
  - `Papers.arxiv_2311_11624.pushCylinder_not_additive`: for $M = N = [0,1]$, $X = Y = \{0\}$, $\phi(m) = m/2$, $H(x,t) = G(x,t) = \min(x+t, 1)$ (both additive), at $z = (0, 1/2, 1/4) \in C_{+,0}(\phi, H)$ with $t = 1/2$ and $t' = 3/4$, $F_{3/4}(F_{1/2}(z)) = (1, 0, 1)$ while $F_1(z) = (1, 0, 3/4)$.
- **Sharp repair**: Rescaling time across the $s$-coordinate by speed $2$ (setting $H_{\min(2t,1)}$, $G_{\min(2t,1)}$, and crossing $s - 2t \le 0$ via $\min(2t - s, 1)$) makes the piecewise homotopy strictly additive whenever $H$ and $G$ are additive (`scaledPushCylinderHomotopy φ w 2`, `isAdditiveDeformationNegligible_fineShapeSub` in `ApproachingCylinderProps.lean`), cleanly preserving every downstream application in `FineShapeCylinder.lean` and `Equivalence.lean`.

## Verification

All declarations across `Papers.arxiv_2311_11624` and the supporting `PaperLib.Topology.*` modules compile with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
