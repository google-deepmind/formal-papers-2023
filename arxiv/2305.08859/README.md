# Formalization of *The bridge between Desargues' and Pappus' theorems* (`arXiv:2305.08859v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Ákos G. Horváth,
*"The bridge between Desargues' and Pappus' theorems"* (`arXiv:2305.08859v1`), proved under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on top of Mathlib's
`Configuration.ProjectivePlane` and `PaperLib.Combinatorics.Configuration.{AffinePlane,Desargues}`.

All declarations live inside `namespace Papers.arxiv_2305_08859` and are re-exported by
[`Papers/arxiv_2305_08859/`](Papers/arxiv_2305_08859/).

## Scope

- **Coverage**: every compiled axiom system, configuration statement, proposition, theorem, and
  synthetic implication proved in Sections 1–4 (and the paper's synthetic arrows in Figure
  `fig:implications`, together with Figures `fig:ppandpb`, `fig:HDimpliesLD`, `fig:wLDimpliesLD`,
  `fig:wDcD`, and `fig:wLDeqsPP`) of `projectiveplane_DM.tex` (`arXiv:2305.08859v1`) is
  formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Prior
  literature references cited in Section 1.1 and shown as background black nodes in Figure
  `fig:implications` (Hessenberg's theorem and Skornyakov/Pickert/Al-Dhahir's `D_1^1`, `D_2`,
  `\overline{D}_2`, `D_3`, `D'_2`, `P_1`, `P_4`, `P_5`) are not defined or proved in the paper.
- **Minor typographical slips in the source**: in `projectiveplane_DM.tex:194` (LD theorem),
  `$Z = AB \cap A'B'$` is formalized as `$Z = BC \cap B'C'$` matching Figure `fig:littledesargues`
  and Theorems `thm:HD` and `thm:wLD`; in `projectiveplane_DM.tex:306,331` (pP and LP theorems),
  `$A'c$` is formalized as `$A'C$`; in `projectiveplane_DM.tex:250` (proof of `thm:cwLD`),
  `$R, R^\star$` and `$X, Z$` denote `$Z, Z^\star$` and `$X, Y$`.

## Module Map

- [`Defs.lean`](Papers/arxiv_2305_08859/Defs.lean): Axioms P1–P3 (`IsPlaneOfIncidence`) and their equivalence with
  `Nonempty (Configuration.ProjectivePlane P L)`, projective incidence primitives (`join`, `meet`,
  `ConcurrentTriple`), non-degenerate configuration predicates (`IsPerspectiveTrianglePair`,
  `IsSideIntersections`, `IsAxialTrianglePair`, `IsPappusConfig`, `IsPappusCrossPoints`,
  `IsDualPappusConfig`, `IsDualPappusJoinLines`), and all configuration theorem definitions.
- [`Desargues.lean`](Papers/arxiv_2305_08859/Desargues.lean): synthetic Desargues implications on an arbitrary projective
  plane, including `desarguesForward_iff_converse`, `desargues_implies_hd`, `desargues_implies_ld`,
  `ld_implies_wld`, `hd_implies_ld` (Proposition `thm:HDimpliesLD`, 4-step proof matching
  Figure `fig:HDimpliesLD`), `hd_iff_desarguesForward`, `wld_implies_cwld` (Theorem `thm:cwLD`),
  `wld_swap_axis`, and `ld_iff_wd`, `ld_iff_cd`, `wd_iff_cd` (Figure `fig:wDcD`).
- [`Pappus.lean`](Papers/arxiv_2305_08859/Pappus.lean): synthetic Pappus implications on an arbitrary projective plane,
  including `pappus_iff_pappusBrianchon` (direct proof matching Figure `fig:ppandpb`),
  `spp_implies_pp`, `wld_implies_spp`, `spp_implies_wld`, `wld_iff_spp`
  (Proposition `thm:wLDequivalenttosPP`, Figure `fig:wLDeqsPP`), and `wld_implies_lp`
  (Proposition `thm:wLDequivalenttoLP`).
- [`RealPlane.lean`](Papers/arxiv_2305_08859/RealPlane.lean): Euclidean real projective plane proof of
  Proposition `thm:wLDimpliesLDinR` (`projectiveplane_DM.tex:255-267`, Figure `fig:wLDimpliesLD`),
  constructing the explicit Archimedean finite `wLD`-step chain (`exists_archimedean_wld_chain`),
  proving relation propagation along `wLD` steps (`wld_implies_ld_of_equiv_rel_real`), and
  deducing `wld_implies_ld_real` on `PG₂(ℝ)` by collineation to `stdLineAtInfinity ℝ` and
  `residualCoordPlaneIso ℝ` without bypassing the `WeakLittleDesargues` hypothesis.
- [`Main.lean`](Papers/arxiv_2305_08859/Main.lean): Theorem 1 (`main_theorem`), complete implication
  summary (`implications_summary`, Figure `fig:implications`), `PG₂(K)` models of Desargues' and
  Pappus' theorems (`ofField_desargues`, `ofField_all_desargues_specializations`, `ofField_pappus`,
  `ofField_pappusBrianchon`), and explicit non-vacuity witnesses (`nonvacuous_wld_real`,
  `nonvacuous_spp_real`).

## Correspondence Table

| Source item (`projectiveplane_DM.tex`) | Lean declaration (`Papers.arxiv_2305_08859.*`) | Module |
|---|---|---|
| Theorem 1 (`thm:main`, L99–107) | `main_theorem` | `Main.lean` |
| Figure `fig:implications` (L111–116) | `implications_summary` | `Main.lean` |
| Axioms P1–P3 (L126–134) | `IsPlaneOfIncidence`, `nonempty_projectivePlane_iff_isPlaneOfIncidence` | `Defs.lean` |
| Desargues (`thm:desargues`, L139–151) | `Desargues`, `desarguesForward_iff_converse`, `ofField_desargues` | `Defs.lean`, `Desargues.lean`, `Main.lean` |
| Pappus & Pappus–Brianchon (`thm:pp`, `thm:pb`, `fig:ppandpb`, L155–169) | `Pappus`, `PappusBrianchon`, `pappus_iff_pappusBrianchon`, `ofField_pappus` | `Defs.lean`, `Pappus.lean`, `Main.lean` |
| LD & HD theorems (`thm:LD`, `thm:HD`, L193–201) | `LittleDesargues`, `HomologueDesargues`, `desargues_implies_ld`, `desargues_implies_hd` | `Defs.lean`, `Desargues.lean` |
| Proposition `thm:HDimpliesLD` (L205–226) | `hd_implies_ld`, `hd_iff_desarguesForward` | `Desargues.lean` |
| wLD & cwLD theorems (`thm:wLD`, `thm:cwLD`, L234–251) | `WeakLittleDesargues`, `ConverseWeakLittleDesargues`, `ld_implies_wld`, `wld_implies_cwld` | `Defs.lean`, `Desargues.lean` |
| Proposition `thm:wLDimpliesLDinR` (L255–267) | `exists_archimedean_wld_chain`, `wld_implies_ld_of_equiv_rel_real`, `wld_implies_ld_real` | `RealPlane.lean` |
| wD & cD theorems (`thm:wD`, `thm:cD`, `fig:wDcD`, L271–286) | `WeakDesargues`, `CollapsingDesargues`, `ld_iff_wd`, `ld_iff_cd`, `wd_iff_cd` | `Defs.lean`, `Desargues.lean` |
| sPP & pP theorems (`thm:sPP`, `thm:pP`, L299–307) | `StrongPerspectivePappus`, `PerspectivePappus`, `spp_implies_pp` | `Defs.lean`, `Pappus.lean` |
| Proposition `thm:wLDequivalenttosPP` (L312–326) | `wld_implies_spp`, `spp_implies_wld`, `wld_iff_spp` | `Pappus.lean` |
| LP theorem & Proposition `thm:wLDequivalenttoLP` (L330–342) | `LittlePappus`, `wld_implies_lp` | `Defs.lean`, `Pappus.lean` |

## Source & Attribution

- **Title**: *The bridge between Desargues' and Pappus' theorems*
- **Author(s)**: Ákos G. Horváth
- **Copyright**: Copyright © 2023 Ákos G. Horváth (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.08859 (`arXiv:2305.08859v1`); arXiv math.HO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
