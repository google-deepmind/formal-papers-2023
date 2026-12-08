# Saturation results around the Erdős–Szekeres problem

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Gábor Damásdi, Zichao Dong, Manfred Scheucher, and Ji Zeng, *Saturation results around the Erdős–Szekeres problem* (`arXiv:2312.01223v3`, DOI `10.1016/j.ejc.2025.104236`), built inside `namespace Papers.arxiv_2312_01223` on shared canonical carriers from `Mathlib`, `TauCeti`, and `PaperLib`.

## Source & Attribution

- **Title**: *Saturation results around the Erdős–Szekeres problem*
- **Author(s)**: Gábor Damásdi, Zichao Dong, Manfred Scheucher, Ji Zeng
- **Copyright**: Copyright © 2026 Gábor Damásdi, Zichao Dong, Manfred Scheucher, Ji Zeng (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.01223v3 (`arXiv:2312.01223v3`); DOI: https://doi.org/10.1016/j.ejc.2025.104236; European Journal of Combinatorics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled mathematical definitions, intermediate observations and lemmas, propositions, main theorems, and Section 6 open-problem statements from `main.tex` (strictly up to `\end{document}`) are formalized in `Papers/arxiv_2312_01223/` with zero `sorry`.

- **Boundary clarifications & repairs**: Three source statement discrepancies at boundary indices (`prop:cc_satexist` at $k = 2$ or $\ell = 2$, `thm:sat_c` at $(k, \ell) = (4, 4)$ under $\binom{0}{0} = 1$, and the center index in Property V of Section 5) are formalized with explicit counterexamples and sharp repaired hypotheses documented under `## Formalization Notes` below.
- **Appendix A computer search (`sec:code`)**: The SageMath verification `8points.py` checking $(4, 5)$-cup-cap saturation of the 8-point set is replaced in [`EightPoints.lean`](Papers/arxiv_2312_01223/EightPoints.lean) by self-contained formal Farkas/decision-tree proofs (`isCupCapSaturated_eightPointSet`, `isCupCapSaturated_veryGenericEightPointSet`) verified directly by the Lean kernel.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** The Erdős–Szekeres convex polygon conjecture (`EuclideanGeometry.ErdosSzekeresPolygonConjecture`) and the Section 6 open problems (`Papers.arxiv_2312_01223.TransThreePathSaturationProblem`, `Papers.arxiv_2312_01223.HoleSaturationFiniteProblem`) are formalized as explicit `Prop` definitions, not assumed as axioms.

## Module Map

### Entry Point

- [`Papers/arxiv_2312_01223/`](Papers/arxiv_2312_01223/): Umbrella module re-exporting all 17 leaf modules under `Papers.arxiv_2312_01223`.

### Sequence and Hypergraph Path Saturation (Sections 1.1, 1.4, 2, 3)

- [`SequenceSaturation.lean`](Papers/arxiv_2312_01223/SequenceSaturation.lean): Monotone subsequence saturation (`IsSeqSaturated`, `ramSeq`, `satSeq`), transitive 2-colorings (`IsTransColoring`), partial transitive coloring extension, the Moshkovitz–Shapira vertex labeling (`not_vertexLabel_ge_of_lt`, `obs:ord`), and the proof of `satSeq_eq_ramSeq` (`thm:sat_s`).
- [`HypergraphSaturation.lean`](Papers/arxiv_2312_01223/HypergraphSaturation.lean): Ordered complete $r$-uniform hypergraph monotone-path saturation (`IsPathSaturated`, `ramPath`, `satPath`, `ramPathSym`, `satPathSym`), sequence-to-graph reduction (`ramPath_two_eq_ramSeq_succ`), Moshkovitz–Shapira iterated down-set labeling bounds (`tupleLabel_dropFirst_not_le_dropLast`, `ramPath_eq_card_downsetPosetTower`), and `satPath_eq_ramPath` / `satPathSym_eq_card_symDownsetPosetTower` (`thm:sat_p`, `ms_injective`, `ms_bijective`, `hypergraph`).

### Cup–Cap Saturation (Sections 1.2, 4, Appendix A)

- [`CupCapDefs.lean`](Papers/arxiv_2312_01223/CupCapDefs.lean): Planar cup–cap Ramsey/saturation predicates (`IsGenericWithRespectTo`, `ramCupCap`, `IsCupCapSaturated`, `satCupCap`), symmetries, vertical/spanned lines, rays, and `IsVeryGeneric` point sets.
- [`CupCapSaturation.lean`](Papers/arxiv_2312_01223/CupCapSaturation.lean): Mandatory $(k - 1)$-cup and $(\ell - 1)$-cap lemmas (`IsCupCapSaturated.hasCup_pred`, `IsCupCapSaturated.hasCap_pred` for `prop:cc_satexist`), boundary counterexamples (`isCupCapSaturated_four_two_singleton_counterexample`, `isCupCapSaturated_two_four_singleton_counterexample`), and rotational perturbations to `IsVeryGeneric` point sets.
- [`EightPoints.lean`](Papers/arxiv_2312_01223/EightPoints.lean): Formal kernel verification of both the paper's 8-point set (`eightPointSet`) and its very generic variant (`veryGenericEightPointSet`) as $(4, 5)$-cup-cap-saturated.
- [`CupCapLowerBounds.lean`](Papers/arxiv_2312_01223/CupCapLowerBounds.lean): Exact small values (`thm:sat_csmall`: `satCupCap_one_left`, `satCupCap_two_left`, `satCupCap_three_left`, `satCupCap_four_four`, symmetric right cases, and very generic realizations), disjoint shadow lemma (`cupCapShadow`, `IsCupCapSaturated.exists_disjoint_shadow_cups`, `IsCupCapSaturated.exists_disjoint_shadow_caps` for `shadow`), and the general linear lower bound `two_mul_add_two_mul_sub_fourteen_le_satCupCap` (`thm:sat_c`).
- [`CupCapUpperBounds.lean`](Papers/arxiv_2312_01223/CupCapUpperBounds.lean): Exact evaluation `satCupCap_four_five` / `satCupCap_five_four` (`thm:sat45`), the recursive combination lemma `satCupCap_combine_le` (`lem:cupcombine`) with very generic preservation (`exists_isVeryGeneric_isCupCapSaturated_combine`), the upper bound `satCupCap_le_binom_sub` (`thm:sat_c`), and the `(4, 4)` counterexample `thm_sat_c_four_four_counterexample`.

### Convex Polygon Saturation and Final Remarks (Sections 1.3, 5, 6)

- [`AngleSaturation.lean`](Papers/arxiv_2312_01223/AngleSaturation.lean): Angle-robust saturation `IsAngleCupCapSaturated` and the flattening lemma `exists_flatten_isAngleCupCapSaturated` (`lem:rotate`).
- [`GonConstruction.lean`](Papers/arxiv_2312_01223/GonConstruction.lean): Construction package `GonConfig` encoding Properties I)–VI) (`exists_gonConfig`), the parabolic height hierarchy (`GonConfig.height_hierarchy`), and $n$-gon-freeness (`GonConfig.isPolygonFree_blocksUnion`).
- [`PolygonRegions.lean`](Papers/arxiv_2312_01223/PolygonRegions.lean): `IsGoodPoint`, interior disks `gonDisk` / `gonDisksUnion`, tube regions `gonTube` / `gonLeftCone` / `gonRightCone` / `gonTubesUnion`, and ball/slope helpers.
- [`PolygonDisk.lean`](Papers/arxiv_2312_01223/PolygonDisk.lean): Interior disk saturation `prop_disk_good` (`prop:disk`).
- [`PolygonTubes.lean`](Papers/arxiv_2312_01223/PolygonTubes.lean): Tube triangle lemma `obs_tube_triangle` (`lem:tubetriangle`) and tube saturation `prop_tube_good` (`prop:tube`).
- [`PolygonOuterRegions.lean`](Papers/arxiv_2312_01223/PolygonOuterRegions.lean): Piecewise-linear curves `gonLowerY` ($\overleftrightarrow{C_2}$), `gonUpperY` ($\overleftrightarrow{C_{n-2}}$), outer region `gonOuter`, and the 6-region partition `mem_gonOuter_partition_six`.
- [`PolygonOuterLower.lean`](Papers/arxiv_2312_01223/PolygonOuterLower.lean): Saturation on $\mathbf{O}_{DL} \cup \mathbf{O}_{DR}$ (`exists_good_outer_lower`).
- [`PolygonOuterUpper.lean`](Papers/arxiv_2312_01223/PolygonOuterUpper.lean): Saturation on $\mathbf{O}_{UL} \cup \mathbf{O}_{UR}$ (`exists_good_outer_upper`).
- [`PolygonOuter.lean`](Papers/arxiv_2312_01223/PolygonOuter.lean): Saturation on $\mathbf{O}_L \cup \mathbf{O}_R$ (`exists_good_outer_middle`) and `prop_outer_good` (`prop:outer`).
- [`PolygonSaturation.lean`](Papers/arxiv_2312_01223/PolygonSaturation.lean): `ramGon`, `IsGonSaturated`, `satGon`, the general construction theorem `exists_isGonSaturated_card_eq_sum` (`thm:gconstruction`), saturation of the 1961 Erdős–Szekeres construction `es1961_isGonSaturated`, main theorem `satGon_le_seven_eighths_ramGon` (`thm:sat_g`), strict separation `satGon_lt_ramGon`, lower bound `sub_one_le_satGon`, Section 6 open problems (`TransThreePathSaturationProblem`, `HoleSaturationFiniteProblem`), and the Property V counterexample `gonConfig_propertyV_ball_pi_counterexample`.

### Shared Mathematical Infrastructure Imported

- `PaperLib.Order.Monotone.ErdosSzekeres`: Classical Erdős–Szekeres monotone subsequence theorem.
- `PaperLib.Combinatorics.Hypergraph.MonotonePath`: Iterated down-set poset towers and ordered hypergraph monotone tight-path Ramsey theory.
- `PaperLib.Geometry.Euclidean.CupCap.{Basic,Ramsey,Polygon}`: Planar generic sets, cup/cap sequences, cup–cap Ramsey theory, reflections, and cup–cap polygon gluing (`lem:cupcap_obv_combine`, `lem:cupcap_combine`, `lem:cupcap_combine_common`).
- `PaperLib.Geometry.Euclidean.{ConvexPosition,ConvexTriangle,PolygonRamsey}`: Planar convex position, Carathéodory/slope-chain lemmas, Happy Ending theorem ($n = 4$), rotational genericity, parabolic height hierarchy, 1961 lower bound $2^{n-2} \le \mathrm{ram}_{\mathsf{g}}(n)$, and `ErdosSzekeresPolygonConjecture`.

## Formalization Notes

Three boundary or typographical discrepancies identified between `main.tex` (`arXiv:2312.01223v3`, DOI `10.1016/j.ejc.2025.104236`) and the exact statements proved under standard Lean axioms in `Papers/arxiv_2312_01223/` are paired with formally verified counterexamples (satisfying all standing assumptions) and sharp repaired theorems:

1. **Boundary cases $k = 2$ and $\ell = 2$ in Proposition 9 (`main.tex:505-520`, `arXiv:2312.01223v3`)**:
   - **Compiled statement**: Assumes $k, \ell \ge 2$ and claims every $(k, \ell)$-cup-cap-saturated set $P$ contains a $(k - 1)$-cup and an $(\ell - 1)$-cap. When $\ell = 2$ and $k \ge 3$ (symmetrically, $k = 2$ and $\ell \ge 3$), any singleton $P = \{(0, 0)\}$ is $(k, 2)$-cup-cap-saturated (adding any generic $q$ forms a $2$-cap), yet $|P| = 1 < k - 1$.
   - **Verified counterexamples** ([`CupCapSaturation.lean`](Papers/arxiv_2312_01223/CupCapSaturation.lean)): `Papers.arxiv_2312_01223.isCupCapSaturated_four_two_singleton_counterexample` (`IsCupCapSaturated 4 2 {planarPoint 0 0} ∧ ¬ HasCup ({planarPoint 0 0} : Set _) 3`) and `Papers.arxiv_2312_01223.isCupCapSaturated_two_four_singleton_counterexample`.
   - **Repaired theorems** ([`CupCapSaturation.lean`](Papers/arxiv_2312_01223/CupCapSaturation.lean)): `IsCupCapSaturated.hasCup_pred` (assumes `2 ≤ k` and `3 ≤ l`) and `IsCupCapSaturated.hasCap_pred` (assumes `3 ≤ k` and `2 ≤ l`), matching all downstream uses (`thm:sat_csmall` and `shadow`).

2. **Boundary case $(k, \ell) = (4, 4)$ in Theorem 2 (`main.tex:103-110`, `arXiv:2312.01223v3`)**:
   - **Compiled statement**: Claims $2k + 2\ell - 14 \le \mathrm{sat}_{\mathsf{c}}(k, \ell) \le \binom{k + \ell - 4}{k - 2} - 2\binom{k + \ell - 8}{k - 4}$ for all $k, \ell \ge 4$ with $\binom{0}{0} = 1$. At $(k, \ell) = (4, 4)$, the upper bound evaluates to $\binom{4}{2} - 2\binom{0}{0} = 4 < 6 = \mathrm{sat}_{\mathsf{c}}(4, 4)$ (`thm:sat_csmall`, `main.tex:529`). The inductive proof in Section 4 (`main.tex:627-633`) requires $k + \ell \ge 9$.
   - **Verified counterexample** ([`CupCapUpperBounds.lean`](Papers/arxiv_2312_01223/CupCapUpperBounds.lean)): `Papers.arxiv_2312_01223.thm_sat_c_four_four_counterexample` (proves the strict inequality in both `ℕ` and `ℤ`).
   - **Repaired theorems** ([`CupCapLowerBounds.lean`](Papers/arxiv_2312_01223/CupCapLowerBounds.lean), [`CupCapUpperBounds.lean`](Papers/arxiv_2312_01223/CupCapUpperBounds.lean)): `satCupCap_four_four` (`satCupCap 4 4 = 6`) and `satCupCap_le_binom_sub` (proving the binomial upper bound for `4 ≤ k`, `4 ≤ l`, and `9 ≤ k + l`).

3. **Ball center index in Property V (`main.tex:812`, `arXiv:2312.01223v3`)**:
   - **Compiled statement**: Property V (`main.tex:812`) states that $\mathsf{line}(x, y)$ and $\mathsf{line}(z, w)$ intersect in $\mathbf{B}(p_i, \varepsilon)$ for $(x, y, z, w) \in P_i \times P_{i+1} \times P_{i+1} \times P_{i+2}$. Since $y, z \in P_{i+1} \subset \mathbf{B}(p_{i+1}, \delta)$ and $\mathbf{B}(p_i, \varepsilon) \cap \mathbf{B}(p_{i+1}, \varepsilon) = \varnothing$, the intersection lies in $\mathbf{B}(p_{i+1}, \varepsilon)$ (as used in `prop:tube`, `main.tex:1020-1023`) and outside $\mathbf{B}(p_i, \varepsilon)$.
   - **Verified counterexamples** ([`PolygonSaturation.lean`](Papers/arxiv_2312_01223/PolygonSaturation.lean)): `Papers.arxiv_2312_01223.gonConfig_inter_exists_and_notMem_ball_left` and `Papers.arxiv_2312_01223.gonConfig_propertyV_ball_pi_counterexample` (exhibiting an explicit `GonConfig 5` witness).
   - **Repaired field** ([`GonConstruction.lean`](Papers/arxiv_2312_01223/GonConstruction.lean)): `GonConfig.inter_in_ball` (`dist u (gonCenter ⟨i + 1, _⟩) < cfg.eps`).
