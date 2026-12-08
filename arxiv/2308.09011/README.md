# Formalization of `arXiv:2308.09011`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Characterizing bipartite distance-regularized graphs with vertices of
eccentricity 4* by Blas Fernández, Marija Maksimović, and Sanja Rukavina.

## Formalization Notes

The notes below document minor boundary conditions, parameter-order repairs, and a counterexample
encountered while formalizing Blas Fernández, Marija Maksimović, and Sanja Rukavina,
*Characterizing bipartite distance-regularized graphs with vertices of eccentricity 4*
(`arXiv:2308.09011v1`, source file `1designs-2-3-3.tex`, compiled lines 1–704).

### 1. Standing Hypothesis $t \neq k$ (and $y < k$) in Lemma 3.1

- **Source location**: `arXiv:2308.09011v1` (`1designs-2-3-3.tex`, Section 3, Lemma 3.1, line 312).
- **Statement in source**:
  > Let $\mathcal{D}=(\mathcal{P}, \mathcal{B}, \mathcal{I})$ be a quasi-symmetric
  > $(v,b,r,k,\lambda_1,0)$ SPBIBD of type $(k-1,t)$ with intersection numbers $x=0$ and $y>0$.
  > Then $y\leq t<k$. If $y>1$, then $t>y$ and $\lambda_1< t\lambda_1/y<r$.
- **Discrepancy**: In the paragraph immediately preceding Lemma 3.1 (line 308), the authors note
  that the degenerate cases $r = b$, $t = 0$, and $t = k$ (in which $\mathcal{D}$ is a $2$-design)
  are excluded from consideration. However, the formal statement of Lemma 3.1 omits the hypothesis
  $t \neq k$. Without $t \neq k$, a quasi-symmetric $2$-design with $x = 0$ and $y = 1$ satisfies
  every hypothesis of Lemma 3.1 while having $t = k$. Specifically, the affine plane
  $\mathrm{AG}(2, 2)$ is a quasi-symmetric $2$-$(4, 6, 3, 2, 1)$ design with block intersection
  numbers $x = 0$ and $y = 1 > 0$; viewed as a $(4, 6, 3, 2, 1, 0)$ SPBIBD of type
  $(k - 1, t) = (1, 2)$, it has $r = 3 < 6 = b$ and $y = 1 > 0$, yet $t = 2 = k$, so $t < k$ does
  not hold.
- **Lean counterexample**: `Papers.arxiv_2308_09011.agTwoTwo_isQuasiSymmetricSPBIBD` in
  `Papers/arxiv_2308_09011/SPBIBD.lean` constructs $\mathrm{AG}(2, 2)$ on `Fin 4` and `Fin 6` and
  proves that it is a quasi-symmetric $(4, 6, 3, 2, 1, 0)$ SPBIBD of type $(1, 2)$ with
  intersection numbers $x = 0$ and $y = 1$.
- **Repaired formalization**: `Papers.arxiv_2308_09011.cases_spbibd` in
  `Papers/arxiv_2308_09011/SPBIBD.lean` includes the standing assumptions `(hyk : y < k)` and
  `(htk : t ≠ k)` from Section 1 and Section 3 (line 308), matching the hypotheses
  $0 < y \leq t < k$ of Theorem 5.4, and proves $y \leq t < k$ as well as $t > y$, $y \mid t\lambda_1$,
  and $\lambda_1 < t\lambda_1 / y < r$ for $y > 1$.

### 2. Parameter Condition $y \le \lambda_1$ in Corollary 4.4

- **Source location**: `arXiv:2308.09011v1` (`1designs-2-3-3.tex`, Section 4, Corollary 4.4,
  lines 388–394).
- **Statement in source**:
  > Let $\mathcal{D}=(\mathcal{P}, \mathcal{B}, \mathcal{I})$ be a quasi-symmetric
  > $(v,b,r,k,\lambda_1,0)$ SPBIBD of type $(k-1,t)$ with intersection numbers $x=0$ and $y>0$.
  > Then $t<r$.
- **Discrepancy**: For a non-flag $(p, B)$, double counting pairs $(q, B')$ with $q \in B \cap B'$
  and $p \in B'$ shows that the number of blocks $B' \ni p$ intersecting $B$ in $y$ points is
  $t\lambda_1 / y$ rather than $t$. Thus the proof's deduction that $t = r$ forces $|B \cap B'| = y$
  for every flag $(p, B')$ requires $t\lambda_1 / y = t$ (i.e. $y = \lambda_1$), and the conclusion
  $t \le t\lambda_1 / y < r$ follows from Lemma 3.1 whenever $y \le \lambda_1$ (in particular
  whenever $y = 1$, which is the only case needed downstream in the paper, namely in Proposition
  4.12; Lemma 4.5 is proved via duality without invoking Corollary 4.4 for $y > 1$). When
  $y > \lambda_1$, the dual of a quasi-symmetric SPBIBD with $y < \lambda_1$ and
  $k \le t\lambda_1 / y$ has parameters $r' = k$, $\lambda'_1 = y$, $y' = \lambda_1 > \lambda'_1$,
  and $t' = t\lambda_1 / y \ge r'$.
- **Lean counterexample**: `Papers.arxiv_2308_09011.hyperovalAffinePlanes_isQuasiSymmetricSPBIBD`
  in `Papers/arxiv_2308_09011/SPBIBD.lean` and
  `Papers.arxiv_2308_09011.counterexample_t_lt_r_of_quasiSymmetric_spbibd` in
  `Papers/arxiv_2308_09011/IncidenceGraph.lean` construct the $24$ affine planes in
  $\mathbb{F}_4^3$ (`HyperovalPoint`, `HyperovalBlock`) whose $6$ normal directions form a
  projective hyperoval in $\mathrm{PG}(2, 4)$, proving that they form a quasi-symmetric
  $(64, 24, 6, 16, 2, 0)$ SPBIBD of type $(15, 10)$ with intersection numbers $x = 0$ and
  $y = 4 > 2 = \lambda_1$ satisfying $0 < y < k$, $t \neq k$, and $r < b$, while $t = 10 > 6 = r$
  (`¬ (10 < 6)`).
- **Repaired formalization**: `Papers.arxiv_2308_09011.t_lt_r_of_quasiSymmetric_spbibd` in
  `Papers/arxiv_2308_09011/IncidenceGraph.lean` includes the explicit bound `(hyl : y ≤ lam₁)` and
  proves $t < r$, while `Papers.arxiv_2308_09011.t_lt_r_of_quasiSymmetric_spbibd_y_eq_one` proves
  $t < r$ without any extra assumption when $y = 1$.

### 3. Parameter-Order Typo $(b_0', b_0) \to (b_0, b_0')$ in Lemmas 5.1 and 5.3

- **Source location**: `arXiv:2308.09011v1` (`1designs-2-3-3.tex`, Section 5, Lemma 5.1, line 621;
  Lemma 5.3, line 649; also echoed in the proofs of Theorems 5.2 and 5.4).
- **Discrepancy**: In the statements of Lemmas 5.1 and 5.3, the SPBIBD parameter tuple
  $(v, b, r, k, \lambda_1, \lambda_2)$ is written with $(r, k) = (b_0', b_0)$, reversing the
  point-replication number $r$ and block size $k$. In the proofs immediately following, the authors
  correctly note that every point in $Y$ is contained in $b_0$ blocks ($r = b_0$) and every block
  in $Y'$ has size $b_0' = b_1 + 1$ ($k = b_0'$).
- **Repaired formalization**: `Papers.arxiv_2308_09011.isDistanceSemiregular_to_isSPBIBD` (Lemma
  5.1) and `Papers.arxiv_2308_09011.isBipartiteDistanceRegularized_to_quasiSymmetric_spbibd` (Lemma
  5.3) in `Papers/arxiv_2308_09011/Characterization.lean` use the corrected parameter order
  $(r, k) = (b_0, b_0')$ (with $b_0' = b_1 + 1$), consistent with the proofs and with the standard
  $(v, b, r, k, \lambda_1, \lambda_2)$ convention of Section 3.

## Source & Attribution

- **Title**: *Characterizing bipartite distance-regularized graphs with vertices of eccentricity 4*
- **Author(s)**: Blas Fernández, Marija Maksimović, Sanja Rukavina
- **Copyright**: Copyright © 2023 Blas Fernández, Marija Maksimović, Sanja Rukavina (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.09011 (`arXiv:2308.09011v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Boundary Notes

- All definitions, lemmas, propositions, corollaries, and theorems in Sections 1–5 of
  `arXiv:2308.09011v1` (`1designs-2-3-3.tex`, compiled lines 1–704) are
  formalized in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Canonical `Mathlib` and `PaperLib` types (`SimpleGraph`, `SimpleGraph.Iso`, `SimpleGraph.dist`,
  `SimpleGraph.distSphere`, `Configuration.leviGraph`, `Configuration.Dual`, `IsGeneralizedQuadrangle`)
  are used throughout.
- Lemma 3.1 includes the standing non-$2$-design boundary condition $t \neq k$ (and $y < k$)
  stated in the text immediately preceding the lemma, Corollary 4.4
  (`t_lt_r_of_quasiSymmetric_spbibd`) includes the parameter condition $y \le \lambda_1$ (with
  `t_lt_r_of_quasiSymmetric_spbibd_y_eq_one` handling $y = 1$ unconditionally), and Lemmas 5.1 and
  5.3 repair the $(b_0', b_0) \to (b_0, b_0')$ parameter-order typo; see `## Formalization Notes`
  for details and the compiling counterexamples (`agTwoTwo_isQuasiSymmetricSPBIBD`,
  `hyperovalAffinePlanes_isQuasiSymmetricSPBIBD`, and
  `counterexample_t_lt_r_of_quasiSymmetric_spbibd`).
- Explicit non-vacuity witnesses are formalized in `SPBIBD.lean`
  (`agTwoTwo_isQuasiSymmetricSPBIBD`, `hyperovalAffinePlanes_isQuasiSymmetricSPBIBD`) and
  `MainTheorem.lean` (`kNNDesign_isQuasiSymmetricSPBIBD` and `kNNDesignLeviIso`, realizing the
  subdivision graphs of $K_{n,n}$ for every $n \ge 2$).

## Module Overview

- `Papers/arxiv_2308_09011/`: Public umbrella module exporting all ten submodules.
- `Papers/arxiv_2308_09011/DistanceRegularized.lean`: Distance-regularized, bipartite
  distance-regularized, and distance-semiregular graph predicates, sphere recurrences, and
  partition uniformity.
- `Papers/arxiv_2308_09011/BipartiteParameters.lean`: Partition intersection numbers (`eccentLeft`,
  `eccentRight`, `bLeft`, `cLeft`, `bRight`, `cRight`) and Lemma 2.1 (`pTwoI`).
- `Papers/arxiv_2308_09011/TwoYHomogeneous.lean`: `(almost) 2-Y-homogeneous` predicates, the scalars
  $\Delta_i$ (`deltaScalar`, Definition 2.2), and the `(i) ↔ (iii)` and `(i) → (ii)`
  implications in Theorems 2.3 and 2.4.
- `Papers/arxiv_2308_09011/TwoYHomogeneousCriteria.lean`: Universal variance identity, sphere and
  moment invariance along $\Gamma_i(x) \cap \Gamma_i(y)$, and the full three-way `List.TFAE`
  equivalences completing Theorem 2.3 (`three_tfae_isTwoYHomogeneous`) and Theorem 2.4
  (`three_tfae_isAlmostTwoYHomogeneous`) for all $D \ge 3$.
- `Papers/arxiv_2308_09011/SPBIBD.lean`: Special partially balanced incomplete block designs
  (`IsSPBIBD`), quasi-symmetric designs (`IsQuasiSymmetricDesign`), partial geometries, generalized
  quadrangles, duality (`dual_isSPBIBD`), Lemma 3.1 (`cases_spbibd`), Theorem 3.2
  (`cases2_spbibd`), and the $\mathrm{AG}(2, 2)$ and $\mathbb{F}_4^3$ hyperoval SPBIBD
  counterexamples (`agTwoTwo_isQuasiSymmetricSPBIBD`,
  `hyperovalAffinePlanes_isQuasiSymmetricSPBIBD`).
- `Papers/arxiv_2308_09011/IncidenceGraph.lean`: Incidence graph (`Configuration.leviGraph`)
  distance-regularity results: Lemma 4.1, Lemma 4.2, Lemma 4.3, Corollary 4.4 (and
  `counterexample_t_lt_r_of_quasiSymmetric_spbibd`), Lemma 4.5, and Theorem 4.6.
- `Papers/arxiv_2308_09011/HomogeneityCriteria.lean`: Point-side `(almost) 2-P-homogeneous` criteria
  (Propositions 4.7, 4.8, 4.9, and 4.10).
- `Papers/arxiv_2308_09011/BlockHomogeneity.lean`: Block-side `(almost) 2-B-homogeneous` criteria
  (Propositions 4.12, 4.13, 4.14, and 4.15).
- `Papers/arxiv_2308_09011/Characterization.lean`: Correspondences between distance-semiregular or
  bipartite distance-regularized graphs with eccentricity 4 and SPBIBDs (Lemma 5.1, Theorem 5.2,
  Lemma 5.3, and Theorem 5.4).
- `Papers/arxiv_2308_09011/MainTheorem.lean`: Explicit non-vacuity witnesses (`kNNDesign`) and
  the main `2-Y-homogeneous` characterization (Theorem 5.5) via subdivision graphs of $K_{n,n}$
  (`n ≥ 2`).

## Paper-to-Lean Correspondence

| Paper Item (`1designs-2-3-3.tex`) | Module | Lean Declaration(s) |
| :--- | :--- | :--- |
| Section 1–2: Distance-regularized, bipartite, and distance-semiregular graphs | `DistanceRegularized.lean`, `BipartiteParameters.lean` | `IsDistanceRegularizedAt`, `IsDistanceRegularized`, `IsBipartitePartition`, `IsBipartiteDistanceRegularized`, `IsDistanceSemiregular`, `eccentLeft`, `eccentRight`, `bLeft`, `cLeft`, `bRight`, `cRight` |
| Lemma 2.1 (line 205) | `BipartiteParameters.lean` | `pTwoI`, `ncard_distSphere_two_inter_eq_pTwoI` |
| Section 2: `(almost) 2-Y-homogeneous` (line 219) | `TwoYHomogeneous.lean` | `IsAlmostTwoYHomogeneous`, `IsTwoYHomogeneous` |
| Definition 2.2 (line 228) | `TwoYHomogeneous.lean` | `deltaScalar` |
| Theorem 2.3 (line 242) | `TwoYHomogeneous.lean`, `TwoYHomogeneousCriteria.lean` | `isTwoYHomogeneous_iff_forall_deltaScalar_eq_zero`, `forall_deltaScalar_eq_zero_of_exists_const`, `three_tfae_isTwoYHomogeneous` |
| Theorem 2.4 (line 256) | `TwoYHomogeneous.lean`, `TwoYHomogeneousCriteria.lean` | `isAlmostTwoYHomogeneous_iff_forall_deltaScalar_eq_zero`, `forall_deltaScalar_eq_zero_of_exists_const`, `three_tfae_isAlmostTwoYHomogeneous` |
| Section 3: SPBIBD, quasi-symmetric design, partial geometry, generalized quadrangle | `SPBIBD.lean` | `IsOneDesign`, `IsSPBIBD`, `IsQuasiSymmetricDesign`, `IsPartialGeometry`, `IsGeneralizedQuadrangleDesign`, `dual_isSPBIBD`, `isPartialGeometry_iff_isQuasiSymmetric_spbibd` |
| Lemma 3.1 (line 311) | `SPBIBD.lean` | `cases_spbibd` (with standing $t \neq k$, $y < k$; counterexample `agTwoTwo_isQuasiSymmetricSPBIBD`; see `## Formalization Notes`) |
| Theorem 3.2 (line 329) | `SPBIBD.lean` | `cases2_spbibd` |
| Lemma 4.1 (line 346) | `IncidenceGraph.lean` | `eccentVal_leviGraph_inl_eq_four` |
| Lemma 4.2 (line 358) | `IncidenceGraph.lean` | `isDistanceSemiregular_leviGraph_inl` |
| Lemma 4.3 (line 374) | `IncidenceGraph.lean` | `exists_blockInterCount_zero_and_y` |
| Corollary 4.4 (line 388) | `SPBIBD.lean`, `IncidenceGraph.lean` | `t_lt_r_of_quasiSymmetric_spbibd` (repaired with $y \le \lambda_1$; counterexamples `hyperovalAffinePlanes_isQuasiSymmetricSPBIBD`, `counterexample_t_lt_r_of_quasiSymmetric_spbibd`; see `## Formalization Notes`), `t_lt_r_of_quasiSymmetric_spbibd_y_eq_one` |
| Lemma 4.5 (line 397) | `IncidenceGraph.lean` | `eccentVal_leviGraph_inr_eq_four` |
| Theorem 4.6 (line 413) | `IncidenceGraph.lean` | `isBipartiteDistanceRegularized_leviGraph` |
| Proposition 4.7 (line 438) | `HomogeneityCriteria.lean` | `prop_k2_isTwoYHomogeneous`, `prop_k2_iff_subdivisionGraph_krr` |
| Proposition 4.8 (line 452) | `HomogeneityCriteria.lean` | `prop_P1_almost_and_not_twoYHomogeneous` |
| Proposition 4.9 (line 473) | `HomogeneityCriteria.lean` | `prop_k3_almostTwoYHomogeneous_iff` |
| Proposition 4.10 (line 495) | `HomogeneityCriteria.lean` | `prop_k4_twoYHomogeneous_iff` |
| Proposition 4.12 (line 526) | `BlockHomogeneity.lean` | `prop_r2_isTwoYHomogeneous`, `prop_r2_iff_subdivisionGraph_kkk` |
| Proposition 4.13 (line 540) | `BlockHomogeneity.lean` | `prop_B1_almost_and_not_twoYHomogeneous` |
| Proposition 4.14 (line 558) | `BlockHomogeneity.lean` | `prop_k30_almostTwoYHomogeneous_iff` |
| Proposition 4.15 (line 580) | `BlockHomogeneity.lean` | `prop_k40_twoYHomogeneous_iff` |
| Lemma 5.1 (line 621) | `Characterization.lean` | `isDistanceSemiregular_to_isSPBIBD` (repairs $(b_0', b_0) \to (b_0, b_0')$; see `## Formalization Notes`) |
| Theorem 5.2 (line 638) | `Characterization.lean` | `dsg_eccentLeft_four_iff_spbibd_leviGraph` |
| Lemma 5.3 (line 649) | `Characterization.lean` | `isBipartiteDistanceRegularized_to_quasiSymmetric_spbibd` (repairs $(b_0', b_0) \to (b_0, b_0')$; see `## Formalization Notes`) |
| Theorem 5.4 (line 659) | `Characterization.lean` | `bipartiteDistanceRegularized_eccent_four_iff_quasiSymmetric_spbibd` |
| Theorem 5.5 (line 672) | `MainTheorem.lean` | `isTwoYHomogeneous_eccentLeft_four_cRight_two_iff_subdivision_knn` |
