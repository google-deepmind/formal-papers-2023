# Formalization of `arXiv:2312.10734v1` (Ipek–Okay)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Selman Ipek and Cihan Okay, *The degenerate vertices of the $2$-qubit $\Lambda$-polytope and their update rules*, `arXiv:2312.10734v1` (`ClassInt-v32.tex`), built under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) strictly inside `namespace Papers.arxiv_2312_10734`.

## Source & Attribution

- **Title**: *The degenerate vertices of the $2$-qubit $\Lambda$-polytope and their update rules*
- **Author(s)**: Selman Ipek, Cihan Okay
- **Copyright**: Copyright © 2023 Selman Ipek, Cihan Okay (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.10734 (`arXiv:2312.10734v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: All compiled definitions, intermediate lemmas, propositions, theorems, corollaries, lifts, vertex degeneracy counts, and projective Pauli update rules in `ClassInt-v32.tex` (`arXiv:2312.10734v1`) are formalized with verified counterexamples and sharp repairs for typographical and side-condition discrepancies documented in `## Formalization Notes` below.
- **Shared library carriers**: The formalization reuses `PaperLib` foundations in convex double-description geometry ([DoubleDescription.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Geometry/Convex/DoubleDescription.lean)), signed-graph incidence rank ([IncidenceRank.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/SignedGraph/IncidenceRank.lean)), and finite-dimensional quantum information ([Defs.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/LinearAlgebra/QuantumInformation/Defs.lean), [PauliGroup.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/LinearAlgebra/QuantumInformation/PauliGroup.lean), [ProjectiveMeasurement.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/LinearAlgebra/QuantumInformation/ProjectiveMeasurement.lean)), together with `Mathlib`.

## Module Map

Root import: [Papers/arxiv_2312_10734/](Papers/arxiv_2312_10734/)

| Module | Mathematical scope | Key source sections |
| :--- | :--- | :--- |
| [PauliBasis.lean](Papers/arxiv_2312_10734/PauliBasis.lean) | Two-qubit Pauli basis $T_a$, orthogonality, symplectic form $\omega$, product phase $\beta$, cocycle identity | §§2–3 |
| [PauliOperators.lean](Papers/arxiv_2312_10734/PauliOperators.lean) | Partition $E = \{0\} \sqcup E^{\mathrm{loc}} \sqcup E^{\mathrm{nl}}$, $(3 \times 3)$ grid indexing | §§2.1, 3 |
| [IsotropicSubspaces.lean](Papers/arxiv_2312_10734/IsotropicSubspaces.lean) | Outcome assignments, $9 + 6 = 15$ maximal isotropic subspaces, $60$ stabilizer projectors $\Pi_s$ | §§2.1, 3.1 |
| [StabilizerStates.lean](Papers/arxiv_2312_10734/StabilizerStates.lean) | Expectation space $\mathbb{R}^{15}$, $\Lambda_2 = \Lambda_2^{\mathrm{loc}} \cap \Lambda_2^{\mathrm{nl}}$, projection $\pi$, $\mathrm{MP} = \pi(\Lambda_2)$ | §§1–2.2 |
| [BellPolytopes.lean](Papers/arxiv_2312_10734/BellPolytopes.lean) | $(2,3,2)$ polytope $\mathrm{NS} = \Lambda_2^{\mathrm{loc}}$, $64$ deterministic vertices $D$, $\mathrm{CL}$, $\overline{\mathrm{CL}}$, $\overline{\mathrm{MP}}$, Eq. (11) witness | §§2.2, 5.1 |
| [CliffordGroup.lean](Papers/arxiv_2312_10734/CliffordGroup.lean) | Subgroup $G = \langle \mathrm{Cl}_1 \times \mathrm{Cl}_1, \mathrm{SWAP} \rangle$, Pauli normalizer action, polytope invariance | §§2.2, 3.1 |
| [CncDefs.lean](Papers/arxiv_2312_10734/CncDefs.lean) | Joint rank, polytope neighbors and degeneracy, cnc sets, $6 + 9 = 15$ maximal non-local cnc sets, $A_\Gamma^\chi$ | §§3.1, 6, App. A.1 |
| [MerminVertices.lean](Papers/arxiv_2312_10734/MerminVertices.lean) | Parameterization and cardinality of the $48$ $\bar T_1$ and $72$ $\bar T_2$ Mermin candidate vertices | §3.1 |
| [ChshHalfspaces.lean](Papers/arxiv_2312_10734/ChshHalfspaces.lean) | Boundary $\partial\Omega$, $72$ CHSH + $18$ NN halfspaces, canonical vectors $v, v', w_0..w_3, u_0..u_3, T_1..T_8$ | §§1, 2.2, 4.1, 4.3 |
| [ChshDuality.lean](Papers/arxiv_2312_10734/ChshDuality.lean) | $H$-representation of $\overline{\mathrm{CL}}$ and $\overline{\mathrm{MP}}$, Lemmas 4.2, 4.4, 4.5, Prop. 4.6, Lemma 4.7 | §§2.2, 4.1–4.2 |
| [ClassicalMermin.lean](Papers/arxiv_2312_10734/ClassicalMermin.lean) | Rank–nullity duality, two-polytope DD survival (Prop. 4.1 & Note 8), exact $\mathbb{R}^9$ rank engine, Prop. 4.3, $G$-equivariance | §§3.1, 4, App. A |
| [MerminCnc.lean](Papers/arxiv_2312_10734/MerminCnc.lean) | Non-local cnc classification, magic-square parity obstruction, $8$-assignment fiber count, realizations of $v, v'$ | §3.1 |
| [MerminSignedGraph.lean](Papers/arxiv_2312_10734/MerminSignedGraph.lean) | Deterministic-edge separation, reduced tight set $\hat{\mathcal{Z}}_u$, signed incidence graph $G_u^\sigma$ | App. B.2 (Lems. B.4–B.5) |
| [MerminSignedRank.lean](Papers/arxiv_2312_10734/MerminSignedRank.lean) | Proof that $b(G_u^\sigma) = 0$ and Zaslavsky rank separation $\mathrm{rank}(N[\mathcal{Z}_u]) = \lvert E_u\rvert + \lvert \hat{\mathcal{Z}}_u\rvert$ | App. B.2 (Lem. B.5) |
| [MerminPolytopeVertices.lean](Papers/arxiv_2312_10734/MerminPolytopeVertices.lean) | Theorem 3.1: $\mathrm{ext}(\mathrm{MP}) = 120$ Mermin vertices in two $G$-orbits ($48 + 72$), $\mathrm{MP} = \mathrm{conv}(\mathrm{ext}(\mathrm{MP}))$ | §3.1 (Thm. 3.1) |
| [MerminNeighbors.lean](Papers/arxiv_2312_10734/MerminNeighbors.lean) | Theorem B.1, Corollaries B.2–B.3, Prop. 4.8–4.9, CHSH tightness neighbor duality ($8 + 16 = 24$), Notes 2 & 6 | §§4.2–4.3, App. B.1 |
| [ChshSymmetry.lean](Papers/arxiv_2312_10734/ChshSymmetry.lean) | $G$-invariance of $\overline{\mathrm{CL}}, \overline{\mathrm{MP}}$, transitivity on $\bar T_2$ vertices, DD Condition (3) cross-ratio bound | §§4.1, 4.3 |
| [ClassicalLifts.lean](Papers/arxiv_2312_10734/ClassicalLifts.lean) | Lemma 5.3 tight facets of $u_0..u_3$, matrices $R_2^{(i)}$, Prop. 5.4, Rem. 5.5, Table 5 lifts, App. C–D | §§5.1–5.2, App. C–D |
| [Lambda2Vertices.lean](Papers/arxiv_2312_10734/Lambda2Vertices.lean) | Extremality & facet counts of $T_1..T_8$ ($6$ degenerate, $2$ non-degenerate), non-extremality of $\pi(T_4), \pi(T_8)$, $\mathrm{Cl}_2$ invariance | §§1, 2.1, 5.2 |
| [VertexEnumeration.lean](Papers/arxiv_2312_10734/VertexEnumeration.lean) | Lemma 4.10, Table 1 RREF, rank-$8/9$ certificates, Theorem 4.11 ($u_0..u_3 \in \mathrm{ext}(\overline{\mathrm{MP}})$), Notes 2 & 3 | §4.3 |
| [Tau3CliffordPolytope.lean](Papers/arxiv_2312_10734/Tau3CliffordPolytope.lean) | Remark 4.12: $\mathrm{Conv}(\tau_3) = \pi(\mathrm{Clifford\ polytope}) \subsetneq \overline{\mathrm{MP}} \subsetneq \overline{\mathrm{CL}}$ and Howard–Vala CHSH corollary | §4.3 (Rem. 4.12) |
| [UpdateRules.lean](Papers/arxiv_2312_10734/UpdateRules.lean) | Single-Pauli projectors $\Pi_a^r$, $\langle a \rangle^\perp$, Eq. (31)–(32) simplifications, extremality of all $240$ $T_2$ cnc vertices | §6 |
| [UpdateRulesExamples.lean](Papers/arxiv_2312_10734/UpdateRulesExamples.lean) | Lemmas 6.1–6.2, explicit $X \otimes I$ and $X \otimes X$ updates of $A_0..A_3$, Section 6 notes, post-measurement $T_2$ cnc hull | §6 |

## Index of Main Formalized Results

- **Section 2 ($\Lambda$-polytopes and classical polytope)**:
  - `lambda2Set_eq_inter` and `lambda2Set_iff_op_trace_nonneg` (`StabilizerStates.lean`)
  - `piProj_image_lambda2NlocSet` and `piProj_image_lambda2Set` (`StabilizerStates.lean`)
  - `nonSignalingSet_eq_lambda2LocSet` and `piProj_image_lambda2Set_inter_classicalPolytopeSet` (`BellPolytopes.lean`)
  - `cliffordActExpectation_image_lambda2Set`, `cliffordActNonLocal_image_merminPolytopeSet` (`CliffordGroup.lean`), and full Clifford group invariance `cliffordActExpectation_mem_extremePoints_lambda2Set_iff` (`Lambda2Vertices.lean`)
- **Section 3 & Appendix B.2 (Mermin polytope)**:
  - Classification of non-local and maximal non-local cnc sets: `nonLocalCncSet_structure`, `isMaxNonLocalCncSet_iff_mem` (`MerminCnc.lean`)
  - Deterministic-edge separation and Zaslavsky incidence graph rank (Lemmas B.4–B.5): `halfspaceLinSpan_activeHalfspaces_mermin_eq_sup` (`MerminSignedGraph.lean`), `merminSignedGraph_balancedHalfFreeComponentCount_eq_zero`, `finrank_activeHalfspaces_mermin_eq_add` (`MerminSignedRank.lean`)
  - Theorem 3.1: `merminPolytopeSet_extremePoints`, `merminPolytopeSet_eq_convexHull`, `merminVertexFinset_eq_two_orbits` (`MerminPolytopeVertices.lean`)
- **Section 4 & Appendices A–B (Classical part of $\mathrm{MP}$ and $\overline{\mathrm{MP}}$ vertices)**:
  - Two-polytope DD survival (Proposition 4.1 & Note 8): `mem_extremePoints_inter_of_dd_conditions`, `prop4_1_printed_counterexample` (`ClassicalMermin.lean`)
  - $H$-representation of $\overline{\mathrm{CL}}$ and $\overline{\mathrm{MP}}$: `barCLSet_eq_polyhedron`, `barMPSet_eq_polyhedron` (`ChshDuality.lean`)
  - Lemmas 4.2, 4.4, 4.5, Proposition 4.3, Proposition 4.6, Lemma 4.7: `card_inter_cncBoundary_of_mem_t1BarCncFinset`, `card_inter_cncBoundary_of_mem_t2BarCncFinset`, `merminT1VertexFinset_subset_extremePoints_barMPSet`, `chshDualEquiv`, `bijOn_chshDualHalfspaceMap_and_cut`, `card_merminT1VertexFinset_tight_chsh`, `card_merminT2VertexFinset_tight_chsh` (`ChshDuality.lean`, `ClassicalMermin.lean`)
  - Theorem B.1, Corollaries B.2–B.3, Propositions 4.8–4.9: `isPolytopeNeighbor_merminHalfspaces_iff`, `card_cncBoundary_inter_and_eq_gamma_of_neighbor`, `halfspaceSlack_chshHalfspace_eq_zero_iff_isPolytopeNeighbor`, `card_merminVertexFinset_neighbors_of_t2Bar`, `jointRank_canonV_wVec`, `corollary_common_neighbors_canonVPrime` (`MerminNeighbors.lean`)
  - Condition (3) cross-ratio bound, Lemma 4.10, Table 1 RREF, Theorem 4.11: `crossRatio_nonNeighbor_t2Bar` (`ChshSymmetry.lean`), `jointActiveHalfspaces_chshHalfspaces_canonV_wVec`, `tightMermin_iff_rrefTable`, `finrank_uActiveHalfspaces`, `uVec_mem_extremePoints_barMPSet`, `cliffordActNonLocal_uVec_mem_extremePoints_barMPSet` (`VertexEnumeration.lean`)
  - Remark 4.12 (Clifford polytope & Howard–Vala corollary): `piProj_image_cliffordPolytopeSet_eq_convexHull_tau3Orbit`, `convexHull_tau3Orbit_ssubset_barMPSet`, `barMPSet_ssubset_barCLSet`, `howard_vala_chsh_outside_cliffordPolytopeSet`, `howard_vala_chsh_separating_halfspace`, `expectationVecOfOp_chshViolatingWitness_notMem_cliffordPolytopeSet` (`Tau3CliffordPolytope.lean`)
- **Sections 1 & 5 and Appendices C–D (Degenerate vertices of $\Lambda_2$)**:
  - Lemma 5.1 & lifts in $\Lambda_2^{\mathrm{loc}}$ and $\mathrm{CL}$: `isEvenOn_or_isOddOn_nonLocal_of_isDetAssignment`, `mem_classicalPolytopeSet_and_piProj_eq_iff` (`BellPolytopes.lean`)
  - Lemma 5.3, Proposition 5.4, Remark 5.5: `card_activeHalfspaces_barCLHalfspaces_uVec`, `image_r2Cols_eq_tightDetVertices`, `r2Weights_spec`, `r2Weights_unique_of_ne_two`, `r2FeasibleSet_eq_singleton_of_ne_two`, `extremePoints_r2FeasibleSet_two`, `uniformMix_table5LiftCols` (`ClassicalLifts.lean`)
  - Vertex degeneracy classification & non-extremality of $\pi(T_4), \pi(T_8)$: `lambda2RepT_mem_extremePoints`, `card_activeHalfspaces_lambda2RepT`, `isDegenerateVertex_lambda2RepT`, `isNonDegenerateVertex_lambda2RepT_three`, `isNonDegenerateVertex_lambda2RepT_seven`, `piProj_lambda2RepT_three_mem_barMPSet_not_extreme`, `piProj_lambda2RepT_seven_mem_barMPSet_not_extreme` (`Lambda2Vertices.lean`)
- **Section 6 (Projective Pauli update rules)**:
  - All $240$ $T_2$ cnc vertices in $\Lambda_2$: `expectationVecOfOp_pauliSubsetOp_pauliPerp_mem_extremePoints` (`UpdateRules.lean`)
  - Lemmas 6.1–6.2, explicit $X \otimes I$ and $X \otimes X$ updates of $A_0..A_3$, general post-measurement $T_2$ cnc convex hull theorem: `pauliMeasProj_mul_detOp_of_isLocalPauli`, `pauliMeasProj_mul_detOp_of_isNonLocalPauli`, `AOp_localUpdate_XI`, `AOp_nonLocalUpdate_XX`, `postMeasExpectation_mem_convexHull_t2Cnc_of_mem_lambda2Set`, `postMeasExpectation_AOp_mem_convexHull_t2Cnc` (`UpdateRulesExamples.lean`)

## Formalization Notes

All line citations below refer to the compiled LaTeX source
`ClassInt-v32.tex` (`arXiv:2312.10734v1`).
Every source discrepancy noted below has a compiling counterexample or witness theorem proved
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) alongside its repaired
statement in `Papers.arxiv_2312_10734`.

### 1. Deterministic-vertex tableau ($Z \otimes Z$ entry)

- **Source location**: Section 2.2, Equation (11) (`\label{eq:deterministic-vertices}`,
  `ClassInt-v32.tex:507`).
- **Discrepancy**: The bottom-right ($Z \otimes Z$) entry of the deterministic-vertex tableau is
  printed as $(-1)^{r_1 + s_1}$ rather than $(-1)^{r_2 + s_2}$.
- **Counterexample witness**: `Papers.arxiv_2312_10734.detVertexPrinted_notMem_nonSignalingSet`
  and `Papers.arxiv_2312_10734.detVertexPrinted_notMem_lambda2LocSet` (`BellPolytopes.lean`)
  show that for $r = (0, 0, 1)$ and $s = (0, 0, 0)$, the printed tableau has Born probability
  $p(0, 1 \mid 2, 2) = -1/2 < 0$, placing it outside $\mathrm{NS} = \Lambda_2^{\mathrm{loc}}$.
- **Repaired formulation**: `Papers.arxiv_2312_10734.bitAssignOfBits` and
  `Papers.arxiv_2312_10734.detVertexOfBits` use $(-1)^{r_2 + s_2}$ at $Z \otimes Z$ and are
  proved to lie in `detVertexFinset`, `nonSignalingSet`, and `lambda2LocSet`.

### 2. Printed tableau for $w_1$ in Proposition 4.9

- **Source location**: Section 4.3, Proposition 4.9 (`\label{pro:wi}`, Equation (20b)
  `\label{eq:u1}`, `ClassInt-v32.tex:1166–1174`); also note that Lemma 4.10(2)
  (`ClassInt-v32.tex:1253`) prints $n = 1$ for $i = 1$.
- **Discrepancy**: The displayed tableau for $w_1$ duplicates the tableau for $w_0$, rather than
  encoding $\frac{1}{4}(I + XX - XY - YX - YY + ZZ)$ uniquely determined by the compiled tight
  CHSH constraints in Lemma 4.10(2) (`ClassInt-v32.tex:1255–1284`), the compiled RREF constraints
  in Table 1(b) (`ClassInt-v32.tex:1431–1440`), Theorem 4.11 (`ClassInt-v32.tex:1367–1373`, where
  $u_1 = \frac{1}{2}(v + w_1)$), and Figure 6 (`neighbors.png`, `ClassInt-v32.tex:2558–2565`).
  With the duplicated tableau, $\mathrm{rank}(v, w_{1,\mathrm{printed}}) = 7 \ne 6$ and
  $\frac{1}{2}(v + w_{1,\mathrm{printed}}) = u_0 \ne u_1$.
- **Counterexample witness**: `Papers.arxiv_2312_10734.w1Printed_ne_wVec_one`,
  `Papers.arxiv_2312_10734.jointRank_canonV_w1Printed` (`= 7`), and
  `Papers.arxiv_2312_10734.midpoint_canonV_w1Printed` (`= uVec 0`) in `VertexEnumeration.lean`
  (with `w1Printed` defined in `ChshHalfspaces.lean`).
- **Repaired formulation**: `Papers.arxiv_2312_10734.wVec 1` ($XX = 1$, $XY = -1$, $YX = -1$,
  $YY = -1$, $ZZ = 1$, matching Lemma 4.10(2), Table 1(b), and $u_1$) satisfies
  `wVec_one_mem_merminT2VertexFinset`, `jointRank_canonV_wVec 1` (`= 6`),
  `jointRank_canonVPrime_wVec 1` (`= 8`), `tight_eqs_wVec 1`, `uVec_eq_convexComb 1`, and
  `uVec_mem_extremePoints_barMPSet 1`.

### 3. Convex combination sign in Theorem 4.11

- **Source location**: Section 4.3, Theorem 4.11 (`\label{thm:vertices of MP bar}`, Equation (21)
  `\label{eq:ui}`, `ClassInt-v32.tex:1345`).
- **Discrepancy**: The display prints $u_i = p v + (p - 1) w_i$ instead of
  $u_i = p v + (1 - p) w_i$ (as written on `ClassInt-v32.tex:1118`).
- **Counterexample witness**: `Papers.arxiv_2312_10734.uVecPrinted_ne_uVec`
  (`VertexEnumeration.lean`) proves `uVecPrinted i ≠ uVec i` for every $i \in \mathrm{Fin}\,4$,
  and `Papers.arxiv_2312_10734.uVecPrinted_notMem_barMPSet` shows that for $i \in \{0, 1, 3\}$
  the printed vector violates a Mermin inequality and lies outside $\overline{\mathrm{MP}}$ (at
  $i = 2$, `Papers.arxiv_2312_10734.uVecPrinted_two_mem_barMPSet` records that `uVecPrinted 2`
  lies inside $\overline{\mathrm{MP}}$ as a distinct midpoint / uniform mixture of four
  deterministic vertices).
- **Repaired formulation**: `Papers.arxiv_2312_10734.uVec_eq_convexComb`
  ($u_i = p_i v + (1 - p_i) w_i$) and `Papers.arxiv_2312_10734.uVec_mem_extremePoints_barMPSet`
  establish extremality of $u_0, u_1, u_2, u_3$ in $\overline{\mathrm{MP}}$.

### 4. Classical lift binary parameter tuple for $u_0$

- **Source location**: Section 5.2 (`ClassInt-v32.tex:2185`), under the least-Hamming-weight
  convention of Remark 5.2 (`ClassInt-v32.tex:1648–1656`).
- **Discrepancy**: Line 2185 lists $\alpha = (0, 0, 1, 1)$ for $u_0$, whereas Table 5(a) and
  $T_3$ (`ClassInt-v32.tex:179–191, 2093–2105`) select $\alpha = (0, 0, 1, 0)$ (complementing
  column 4's canonical weight-$3$ bit vector $(0, 0, 1, 0, 1, 1)$ to $(1, 1, 0, 1, 0, 0)$). Using
  $\alpha = (0, 0, 1, 1)$ still yields an extreme point of $\Lambda_2$ projecting to $u_0$, but
  with $20$ active stabilizer facets (type $T_6$) rather than $21$ (type $T_3$).
- **Witnesses and repair**: `ClassicalLifts.lean` and `Lambda2Vertices.lean` formalize both tuples
  (`table5Alpha 0` and `u0AlphaPrinted`), proving `u0PrintedLift_piProj_and_ne`,
  `u0PrintedLift_mem_extremePoints`, `card_activeHalfspaces_u0PrintedLift` (`= 20`), alongside
  `uniformMix_table5LiftCols 0` (`= lambda2RepT 2`) and `card_activeHalfspaces_lambda2RepT 2`
  (`= 21`).

### 5. Section 6 explicit update coefficients and summands

- **Source location**: Section 6 (`ClassInt-v32.tex:2257, 2291, 2296`).
- **Discrepancies**:
  1. For $T_a = X \otimes I$ and $i = 3$ (`ClassInt-v32.tex:2257`), the convex decomposition
     weights of $A_3$ are $(1/6, \dots, 1/6)$ rather than $(1/4, \dots, 1/4)$, so
     $\Pi_{XI}^0 A_3 \Pi_{XI}^0 = \frac{1}{6}(A^{\chi_3^{(1)}} + A^{\chi_3^{(3)}})$ (trace $1/3$),
     not $\frac{1}{4}(A^{\chi_3^{(1)}} + A^{\chi_3^{(3)}})$ (trace $1/2$).
  2. For $T_a = X \otimes X$ and $i = 2, 3$ (`ClassInt-v32.tex:2291, 2296`), the parenthesized
     pairs print $A^{\gamma_0^{(j)}} + A^{\gamma_0^{(j)}}$ instead of
     $A^{\gamma_0^{(j)}} + A^{\gamma_1^{(j)}}$, and line 2296 writes coefficients
     $\frac{1}{4}, \frac{1}{8}$ instead of $\frac{1}{6}, \frac{1}{12}$ (from $A_3$'s $6$-column
     uniform mixture).
- **Counterexample witnesses (`UpdateRulesExamples.lean`)**:
  `AOp_localUpdate_XI_erratum_three`, `AOp_nonLocalUpdate_XX_erratum_two`, and
  `AOp_nonLocalUpdate_XX_erratum_three`.
- **Repaired formulation (`UpdateRulesExamples.lean`)**: `AOp_localUpdate_XI` and
  `AOp_nonLocalUpdate_XX` prove the exact coefficients and distinct-index summands.

### 6. Theorem B.1 neighbor characterization in expectation coordinates

- **Source location**: Appendix B.1, Theorem B.1 (`\label{thm:MP1 neighbors}`,
  `ClassInt-v32.tex:2534–2553`).
- **Discrepancies**:
  1. **(Step-size normalization, line 2542)**: The display writes
     $w_a = v_a + \frac{(-1)^{\varphi(a)}}{2}$ off $\Omega$ (carried over from probability
     coordinates in the cited reference), whereas in $\pm 1$ expectation coordinates the step size
     is $(-1)^{\varphi(a)}$.
  2. **(Loop-complement sufficiency, lines 2537–2552)**: Requiring
     $\Omega = (\{0\} \cup E^{\mathrm{nl}}) \setminus (\Omega_v \triangle \Omega_w)$ to be maximal
     cnc, agreement $v|_{\Omega} = w|_{\Omega}$, and outcome-assignment extendability onto $\Omega$
     is necessary for adjacency in $\mathrm{MP}$, but is not sufficient when fewer than two of
     $\Omega_v, \Omega_w, \Omega$ have type $\bar T_2$ ($|\Omega_v| + |\Omega_w| + |\Omega| < 16$):
     two $\bar T_1$ vertices whose loop complement is a $\bar T_2$ cnc set can satisfy all stated
     conditions with joint rank $7 < 8$.
- **Counterexample witnesses (`MerminNeighbors.lean`)**:
  `not_exists_cncSet_half_diff_canonV_canonVPrime` refutes the $\pm 1/2$ step formula on
  `(canonV, canonVPrime)`, and `erratum4b_loopComplement_nonNeighbor` exhibits two $\bar T_1$
  vertices (`erratum4bLeftParam`, `erratum4bRightParam`) whose loop complement is a $\bar T_2$
  cnc set with an extending outcome assignment and $\pm 1$ coordinate difference, yet
  `jointRank = 7 ≠ 8`.
- **Repaired formulation (`MerminNeighbors.lean`)**: `canonV_canonVPrime_coordDiff` and the exact
  equivalences `isPolytopeNeighbor_merminHalfspaces_iff` and
  `isPolytopeNeighbor_merminHalfspaces_iff_coordDiff` (including the sharp cardinality side
  condition $|\Omega_p| + |\Omega_q| + |\Omega| \ge 16$).

### 7. Appendix D $4 \times 4$ linear system for $u_0$

- **Source location**: Appendix D (`ClassInt-v32.tex:2739–2744`).
- **Discrepancy**: The fourth displayed equation (from the $Y \otimes X$ row of $R_2^{(0)}$, whose
  first column is $-1$) is printed as $\frac{1}{2} = q_1 + q_2 + q_3 + q_4$ rather than
  $\frac{1}{2} = -q_1 + q_2 + q_3 + q_4$, contradicting the first equation
  $1 = q_1 + q_2 + q_3 + q_4$.
- **Counterexample & repair (`ClassicalLifts.lean`)**: `u0LinearSystemPrinted_inconsistent` proves
  the literal $4 \times 4$ system has no solution, and `u0LinearSystem_unique` proves the repaired
  system has unique solution $(1/4, 1/4, 1/4, 1/4)$.

### 8. Side conditions in Proposition 4.1 (two-polytope DD survival)

- **Source location**: Section 4, Proposition 4.1
  (`\label{pro:DD for intersection of pair of polytopes}`, `ClassInt-v32.tex:735–762`) and
  Appendix A.4 (`ClassInt-v32.tex:2492–2514`).
- **Discrepancy**: The statement of Proposition 4.1 requires Condition (2) ($h \cdot v \ge 0$ for
  $h \in H_2$) only on $V_1 \setminus V'_1$ rather than on all of $V_1$, omits neighbor
  non-positivity ($h_v \cdot w \le 0$ for neighbors $v, w \in V'_1$ in $P_1$), and omits strict
  positivity $h_v \cdot w > 0$ ($p \in (0, 1]$). Without neighbor non-positivity (or without
  Condition (2) on $V'_1$), an intermediate DD vertex $u = p v + (1 - p) w$ obtained by cutting
  $v \in V'_1$ with $h_v$ can violate another inequality $h_w \in H'_2$ (or
  $h \in H_2 \setminus H'_2$).
- **Counterexample witness (`ClassicalMermin.lean`)**:
  `Papers.arxiv_2312_10734.prop4_1_printed_counterexample` constructs explicit full-dimensional
  polygons $P_1 = [-1, 1]^2$ and $P_2$ in $\mathbb{R}^2$ satisfying all literal Conditions (1)–(3)
  of Proposition 4.1 where cutting adjacent vertices $v = (1, 1)$ and $w = (1, -1)$ yields the
  intermediate vertex $u = (1, 0) \in \mathrm{ext}(P_1 \cap \{h_v \ge 0\})$ with
  $u \notin P_1 \cap P_2$.
- **Repaired formulation (`ClassicalMermin.lean`)**:
  `Papers.arxiv_2312_10734.mem_extremePoints_inter_of_dd_conditions` includes neighbor
  non-positivity (`hnbr`), Condition (2) on all of $V_1$ (`hrest`), and $h_v \cdot w > 0$ (`hgt`).
  On $(P_1, P_2) = (\mathrm{MP}, \overline{\mathrm{CL}})$, these hypotheses hold automatically by
  Proposition 4.8 ($h_v \cdot w = 0$ on neighbors of $v$) and non-negativity of NN box inequalities
  on all of $\mathrm{MP}$.

### 9. Minor prose and typographical notes

- **Section 3.1 (`ClassInt-v32.tex:701`)**: The text prints $72 = 6 \times 8$ for the
  $9 \times 8 = 72$ type-$\bar T_2$ vertices (`MerminVertices.lean`,
  `card_merminT2VertexFinset : merminT2VertexFinset.card = 72`).
- **Section 4.3 (`ClassInt-v32.tex:1148–1195`)**: Proposition 4.9 groups $w_0, w_1, w_2, w_3$
  together as representative $\bar T_2$-style non-neighbors of $v$; `wVec 0, wVec 1, wVec 3`
  belong to `merminT2VertexFinset`, while `wVec 2` belongs to `merminT1VertexFinset`
  (`MerminNeighbors.lean`: `wVec_zero_mem_merminT2VertexFinset`,
  `wVec_one_mem_merminT2VertexFinset`, `wVec_two_mem_merminT1VertexFinset`,
  `wVec_three_mem_merminT2VertexFinset`).
- **Section 6 (`ClassInt-v32.tex:2237, 2266`)**: Lemmas 6.1 and 6.2 share the duplicate TeX label
  `\label{lem:local update}` in the source file.
