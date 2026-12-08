# Inverse Formulae for $q$-analogues of Bipartite Distance Matrix (`arXiv:2309.10320`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Rakesh Jana, *"Inverse Formulae for $q$-analogues of Bipartite Distance Matrix"* (`arXiv:2309.10320`). All paper declarations reside in `namespace Papers.arxiv_2309_10320` and are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Two minor sign/factor discrepancies in the source TeX (`inverse-q-bd-matrix.tex:351` and `835-836`) are repaired to sharp identities, paired with explicit `pathGraph 4` counterexamples, and recorded in [Formalization Notes](#formalization-notes); all downstream theorems are proved in full from the repaired identities.

## Source & Attribution

- **Title**: *Inverse Formulae for $q$-analogues of Bipartite Distance Matrix*
- **Author(s)**: Rakesh Jana
- **Copyright**: Copyright © 2023 Rakesh Jana (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.10320 (`arXiv:2309.10320v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Canonical Foundations

- **Upstream carriers and background**: Reuses `Mathlib` `SimpleGraph` (trees, distances, `lapMatrix`, `adjMatrix`, `IsBipartiteWith`, `IsPerfectMatching`, `corona`), matrix rank/charpoly/adjugate/determinant APIs, and `PaperLib` modules:
  - `PaperLib.Combinatorics.SpectralGraph.QDistance` (`SimpleGraph.qBracket`, `SimpleGraph.qDistanceMatrix`, `SimpleGraph.expDistanceMatrix`, and the Bapat–Lal–Pati / Yan–Yeh tree determinant formulas `det_qDistanceMatrix`, `det_expDistanceMatrix`),
  - `PaperLib.Combinatorics.SimpleGraph.TreeMatchingRank` (equivalence between perfect matchings and full-rank adjacency matrices on finite trees),
  - `PaperLib.Combinatorics.SimpleGraph.PendantPruning` (degree characterization along longest paths),
  - `PaperLib.Combinatorics.FailedZeroForcing.Products` and `PaperLib.Combinatorics.Caterpillar.Basic` (`corona` tree and degree infrastructure).
- **Axioms**: Every theorem in `Papers.arxiv_2309_10320` depends solely on standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

- [`Papers/arxiv_2309_10320/`](Papers/arxiv_2309_10320/): Root export module importing all nine paper modules.
- [`Defs.lean`](Papers/arxiv_2309_10320/Defs.lean): `StandardBipartition` (with `swap`, `reindex`, `isoMap`, unique `matching`, and existence from full-rank adjacency matrices), alternating paths (`IsAltPath`, `IsEvenAltPath`, `IsOddAltPath`), `diffVal`, `qDeg`, bipartite adjacency/distance/$q$-distance/exponential-distance matrices, `qBipartiteLaplacian`, `bipartiteLaplacian`, `qSignedDegVec`, `signedDegVec`, `qTauVec`/`qTauLeft`/`qTauRight`, `tauVec`/`tauLeft`/`tauRight`, and $P_2$-attachment (`attachP2`, `attachP2Bipartition`).
- [`TreePeeling.lean`](Papers/arxiv_2309_10320/TreePeeling.lean): Base case `p = 1` (`isoPathGraphTwo`, `p_eq_one_props`), $P_2$-peeling (`exists_p2_peel_avoiding`, `exists_p2_peel`), attachment distance/degree/alternating-path/`diffVal` calculus, block recursions for `qBipartiteLaplacian` (`qBipartiteLaplacian_attachP2_l`, `qBipartiteLaplacian_attachP2_r`, Lemma `lem: add at l`), signed-degree entry sums (`sum_qSignedDegVec`, `sum_signedDegVec`, Lemma `lem: sum of mu`), and $\det \mathfrak{L}_q(T) = 1 - q^2$ (`det_qBipartiteLaplacian`, `det_bipartiteLaplacian`).
- [`BranchGluing.lean`](Papers/arxiv_2309_10320/BranchGluing.lean): Multi-branch tree gluing (`attachBranches`, `attachBranches_isTree`, `attachBranchesBipartition`) and $(m + 1) \times (m + 1)$ block decomposition of `qSignedDegVec` and `qBipartiteLaplacian` (`qSignedDegVec_attachBranches_l`, `qBipartiteLaplacian_attachBranches`, Remark `remark: understanding`).
- [`BranchDecomposition.lean`](Papers/arxiv_2309_10320/BranchDecomposition.lean): Intermediate prefix trees $F_1, \dots, F_s$ (`attachBranchesPrefix`, `attachBranchesPrefix_properties`), single-branch gluing (`attachBranch`, `qBipartiteLaplacian_attachBranch`), branch decomposition of an arbitrary finite tree at `[B.l k, B.r k]` (`exists_sBranch_decomposition`, `exists_twoBlock_branchDecomposition`), and trunk column action `qBipartiteLaplacian_mulVec_single_of_ncard_one`.
- [`QBipartiteProps.lean`](Papers/arxiv_2309_10320/QBipartiteProps.lean): Attachment recursions for `qTauRight`/`qTauLeft` (`qTauRight_attachP2_r` with sharp $q^2$ repair, `qTauRight_attachP2_l`, `qTauLeft_attachP2_l`, `qTauLeft_attachP2_r`, Lemma `lem: prop of taur`), `pathGraph 4` counterexamples (`lem_prop_taur_part_a_paper_counterexample`, `lem_prop_taur_part_a_paper_counterexample_int`, `lem_prop_taur_part_a_paper_not_forall`), and row/column sum identities (`qBipartiteLaplacian_mulVec_one`, `qBipartiteLaplacian_vecMul_one`, Theorem `th: properties`).
- [`BipartiteLaplacian.lean`](Papers/arxiv_2309_10320/BipartiteLaplacian.lean): Section 1 tree determinant wrappers (`det_tree_qDistanceMatrix`, `det_tree_expDistanceMatrix`, Theorem `th: det of Dq and De`) and Section 2 properties of the bipartite Laplacian (`bipartiteLaplacian_rowSum_eq_zero`, `bipartiteLaplacian_colSum_eq_zero`, `bipartiteLaplacian_adjugate`, `bipartiteLaplacian_cofactor`, `bipartiteLaplacian_rank`, `bipartiteLaplacian_charpoly_rootMultiplicity_zero`, `bipartiteLaplacian_eigenvector_sum_eq_zero`, `bipartiteLaplacian_corona`, `bipartiteLaplacian_eq_lapMatrix_of_iso_corona`, `isSymm_bipartiteLaplacian_iff_exists_corona`, bundled in `bipartiteLaplacian_properties`, Theorem `th: bl-properties` (a)–(g)), plus `pathGraph 4` and `pathGraph 6` non-vacuity/sharpness witnesses.
- [`ExpBipartiteDist.lean`](Papers/arxiv_2309_10320/ExpBipartiteDist.lean): Section 4 block recursions (`expBipartiteDistMatrix_attachP2_l`, `expBipartiteDistMatrix_attachP2_r`), determinant (`det_expBipartiteDistMatrix`, Theorem `th: det of expB`), trunk difference identities (`expColDiff`, `expBipartiteDistMatrix_attachCol_l`, `qBipartiteLaplacian_mulVec_trunk_expDiff`, `qBipartiteLaplacian_mulVec_expCol_l`), product identities (`qBipartiteLaplacian_mul_expBipartiteDistMatrix`, `expBipartiteDistMatrix_mul_qBipartiteLaplacian`), and inverse formula (`inv_expBipartiteDistMatrix_of_isUnit`, `inv_expBipartiteDistMatrix`, `isUnit_expBipartiteDistMatrix`).
- [`QBipartiteDist.lean`](Papers/arxiv_2309_10320/QBipartiteDist.lean): Section 5 block recursions (`qBipartiteDistMatrix_of_one`, `qBipartiteDistMatrix_attachP2_l`, `qBipartiteDistMatrix_attachP2_r`), attachment column identity (`qBipartiteDistMatrix_attachCol_l`, `qBipartiteLaplacian_mulVec_qDistCol_l`), and Lemma `lem: 111` together with its dual (`neg_qBipartiteLaplacian_mul_qBipartiteDistMatrix_add`, `neg_qBipartiteDistMatrix_mul_qBipartiteLaplacian_add`).
- [`QBipartiteInverse.lean`](Papers/arxiv_2309_10320/QBipartiteInverse.lean): `qBipartiteDistIndexPoly`, `qBipartiteDistIndex`, `bipartiteDistIndex`, Theorem `th: main-result-Btau-bd` (`qBipartiteDistMatrix_mulVec_qTauRight`, `qTauLeft_vecMul_qBipartiteDistMatrix`, `qBipartiteDistIndex_attachP2`), repaired signed determinant `det_qBipartiteDistMatrix` and `pathGraph 4` counterexample `not_det_qBipartiteDistMatrix_unsigned`, inverse formula `inv_qBipartiteDistMatrix`, oddness/nonvanishing of `bd(T)` (`odd_bipartiteDistIndex`, `bipartiteDistIndex_ne_zero`, `det_bipartiteDistMatrix`), and Section 2 Theorem `th: inverse of B` (`inv_bipartiteDistMatrix`).

## Source Correspondence

| Source item (`inverse-q-bd-matrix.tex`) | Lean declaration(s) in `Papers.arxiv_2309_10320` |
| :--- | :--- |
| Section 1, Theorem `th: det of Dq and De` (`L328-330`) | `det_tree_qDistanceMatrix`, `det_tree_qDistanceMatrix_of_subsingleton`, `det_tree_expDistanceMatrix` |
| Section 1, $\mathrm{bd}_q(T)$ & $\det {}^q\mathbb{B}(T)$ (`L351`, repaired) | `qBipartiteDistIndexPoly`, `qBipartiteDistIndex`, `det_qBipartiteDistMatrix`, `not_det_qBipartiteDistMatrix_unsigned` |
| Section 2, $\mathfrak{L}(T)$, $\mathrm{diff}_T(v)$, $\boldsymbol{\tau}$ (`L372-387, 424-428`) | `bipartiteLaplacian`, `IsAltPath`/`IsEvenAltPath`/`IsOddAltPath`, `diffVal`, `tauVec`, `tauLeft`, `tauRight` |
| Section 2, Theorem `th: bl-properties` (a)–(g) (`L393-417`) | `bipartiteLaplacian_properties` (and per-part theorems in `BipartiteLaplacian.lean`) |
| Section 2, Theorem `th: inverse of B` (`L430-439`) | `inv_bipartiteDistMatrix`, `isUnit_bipartiteDistMatrix`, `det_bipartiteDistMatrix` |
| Section 2, Attaching a $P_2$ (`L446-454`) | `attachP2`, `attachP2Bipartition` |
| Section 3, $k_q$, $\mathfrak{L}_q(T)$, ${}^q\boldsymbol{\mu}_v$ (`L457-502`) | `qDeg`, `qBipartiteLaplacian`, `qSignedDegVec` |
| Section 3, Lemma `lem: add at l` (a)–(b) (`L511-531`) | `qBipartiteLaplacian_attachP2_l`, `qBipartiteLaplacian_attachP2_r` |
| Section 3, Lemma `lem: sum of mu` (`L567-571`) | `sum_qSignedDegVec`, `sum_signedDegVec` |
| Section 3, Theorem $\det \mathfrak{L}_q = 1 - q^2$ (`L602-604`) | `det_qBipartiteLaplacian`, `det_bipartiteLaplacian` |
| Section 3, Remark `remark: understanding` & Fig. `fig: understanding` (`L628-706`) | `attachBranchesPrefix_properties`, `qSignedDegVec_attachBranches_l`, `qBipartiteLaplacian_attachBranches`, `exists_sBranch_decomposition`, `exists_twoBlock_branchDecomposition`, `qBipartiteLaplacian_mulVec_single_of_ncard_one` |
| Section 4, Theorem `th: det of expB` (`L715-717`) | `det_expBipartiteDistMatrix` |
| Section 4, Theorem $\mathbb{E}(T)^{-1}$ (`L722-727`) | `qBipartiteLaplacian_mul_expBipartiteDistMatrix`, `expBipartiteDistMatrix_mul_qBipartiteLaplacian`, `inv_expBipartiteDistMatrix` |
| Section 5, ${}^q\boldsymbol{\tau}, {}^q\boldsymbol{\tau}_r, {}^q\boldsymbol{\tau}_l$ (`L818-825`) | `qTauVec`, `qTauRight`, `qTauLeft` |
| Section 5, Lemma `lem: prop of taur` (a)–(b) (`L831-840`, (a) repaired) | `qTauRight_attachP2_r`, `qTauRight_attachP2_l`, `lem_prop_taur_part_a_paper_counterexample` |
| Section 5, Theorem `th: properties` (`L845-849`) | `qBipartiteLaplacian_mulVec_one`, `qBipartiteLaplacian_vecMul_one` |
| Section 5, Theorem `th: main-result-Btau-bd` (a)–(b) (`L887-893`) | `qBipartiteDistMatrix_mulVec_qTauRight`, `qTauLeft_vecMul_qBipartiteDistMatrix`, `qBipartiteDistIndex_attachP2` |
| Section 5, Lemma `lem: 111` (`L898-906`) | `neg_qBipartiteLaplacian_mul_qBipartiteDistMatrix_add`, `neg_qBipartiteDistMatrix_mul_qBipartiteLaplacian_add` |
| Section 5, Theorem ${}^q\mathbb{B}(T)^{-1}$ (`L982-987`) | `inv_qBipartiteDistMatrix`, `isUnit_qBipartiteDistMatrix` |

## Formalization Notes

Source: Rakesh Jana, *"Inverse Formulae for $q$-analogues of Bipartite Distance Matrix"*, `arXiv:2309.10320` (`inverse-q-bd-matrix.tex`).

Two minor statement discrepancies were found in the compiled TeX source during formalization. Both are repairable without weakening any downstream theorem; in each case we formalize the sharp repaired statement alongside a concrete counterexample on `pathGraph 4` proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), and all downstream theorems in the paper are proved in full from the repaired forms.

---

### 1. Missing $(-1)^{p-1}$ Sign Factor in $\mathrm{bd}_q(T)$ / $\det {}^q\mathbb{B}(T)$

- **Source location**: `inverse-q-bd-matrix.tex:351` (`arXiv:2309.10320`, Section 1, recalling Jana 2023, *Discrete Mathematics* 346(1), 113153).
- **Printed statement**:
  $$\mathrm{bd}_q(T) := \frac{\det {}^q\mathbb{B}(T)}{q^{p-1}(1+q)^{p-1}}, \qquad \det {}^q\mathbb{B}(T) = q^{p-1}(1+q)^{p-1}\mathrm{bd}_q(T).$$
- **Discrepancy**: Evaluating at $P_4$ ($p = 2$, bipartition $L = \{0, 2\}$, $R = \{1, 3\}$) gives
  $${}^q\mathbb{B}(P_4) = \begin{bmatrix} 1 & [3]_q \\ 1 & 1 \end{bmatrix}, \qquad \det {}^q\mathbb{B}(P_4) = 1 - (1 + q + q^2) = -q(1+q),$$
  whereas Theorem `th: main-result-Btau-bd` (`inverse-q-bd-matrix.tex:887-893`) yields $\mathrm{bd}_q(P_4) = 1$ (since $P_4$ is obtained by attaching a $P_2$ to $P_2$ with $\mathrm{bd}_q(P_2) = 1$ and $\mathrm{diff}_{P_2}(l_1) = -1$). Hence $\det {}^q\mathbb{B}(T)$ carries a sign factor $(-1)^{p-1}$. At $q = 1$ over $\mathbb{Z}$, $\det \mathbb{B}(P_4) = -2 \neq 2 = 1^{2-1}(1+1)^{2-1}\mathrm{bd}(P_4)$.
- **Sharp repair**: Define `qBipartiteDistIndexPoly` using the signed numerator $(-1)^{p-1} \det {}^q\mathbb{B}(T)$ divided by $(X(1+X))^{p-1}$ (`Papers.arxiv_2309_10320.qBipartiteDistIndexPoly` and `qBipartiteDistIndex` in `Papers/arxiv_2309_10320/QBipartiteInverse.lean`), giving the repaired identity `Papers.arxiv_2309_10320.det_qBipartiteDistMatrix`:
  $$(-1)^{p-1} \det {}^q\mathbb{B}(T) = q^{p-1}(1+q)^{p-1} \mathrm{bd}_q(T)$$
  (and `det_bipartiteDistMatrix` at $q = 1$). Notice that the paper's main inverse formula (`inv_qBipartiteDistMatrix`) uses `th: main-result-Btau-bd` (`qBipartiteDistMatrix *ᵥ qTauRight = qBipartiteDistIndex • 1`) and `lem: 111`, which both agree with this signed definition of $\mathrm{bd}_q(T)$.
- **Lean counterexample**: `Papers.arxiv_2309_10320.not_det_qBipartiteDistMatrix_unsigned` in `Papers/arxiv_2309_10320/QBipartiteInverse.lean` proves on `pathGraph 4` with standard bipartition `pathGraphFourBipartition` that `(pathGraph 4).IsTree`, `qBipartiteDistIndex (pathGraph 4) pathGraphFourBipartition (1 : ℤ) = 1`, `(qBipartiteDistMatrix (pathGraph 4) ... (1 : ℤ)).det = -2`, and `(qBipartiteDistMatrix ... (1 : ℤ)).det ≠ (1 : ℤ)^(2-1) * (1+1)^(2-1) * qBipartiteDistIndex ...`.

---

### 2. Missing $q^2$ Factor in Lemma `lem: prop of taur` (a) ($v = r_k$)

- **Source location**: `inverse-q-bd-matrix.tex:835-836` (`arXiv:2309.10320`, Section 5, Lemma `lem: prop of taur` (a), citing Jana 2023, *Discrete Mathematics* 346(1), Lemma 13).
- **Printed statement**:
  $$\text{If } v = r_k \text{ for some } k, \text{ then } {}^q\boldsymbol{\tau}_r(\widehat{T}) = \begin{bmatrix} {}^q\boldsymbol{\tau}_r(T) \\ 0 \end{bmatrix} - (1 + \mathrm{diff}_T(v)) \begin{bmatrix} \mathbf{e}_k \\ -1 \end{bmatrix}.$$
- **Discrepancy**: Attaching a $P_2$ at $r_k$ increments $d(r_k)$ by $1$ while leaving $\mathrm{diff}(r_k)$ unchanged on $R$. By definition, ${}^q\boldsymbol{\tau}(r_k) = (1 - d(r_k))(1 + \mathrm{diff}(r_k))q^2 - \mathrm{diff}(r_k)$, so the $k$-th entry changes by $-(1 + \mathrm{diff}_T(r_k))q^2$, not $-(1 + \mathrm{diff}_T(r_k))$. The printed expression omitted the $q^2$ factor from $q = 1$. In Lemma `lem: 111` and Theorem `th: main-result-Btau-bd`, the $q^2$ factor is required for the $\mathbf{e}_k$-entry cancellation when $v = r_k$.
- **Sharp repair**: `Papers.arxiv_2309_10320.qTauRight_attachP2_r` (and dual `qTauLeft_attachP2_l`) in `Papers/arxiv_2309_10320/QBipartiteProps.lean` prove the exact formula
  $${}^q\boldsymbol{\tau}_r(\widehat{T}) = \begin{bmatrix} {}^q\boldsymbol{\tau}_r(T) \\ 0 \end{bmatrix} - (1 + \mathrm{diff}_T(r_k)) \begin{bmatrix} q^2 \mathbf{e}_k \\ -1 \end{bmatrix}.$$
  At $q = 1$, this specializes to the literal formula (`tauRight_attachP2_r`).
- **Lean counterexamples**: Proved on `pathGraph 4` with swapped bipartition `B₄ := pathGraphFourBipartition.swap` (where `B₄.r 0 = 0`, `diffVal = 0`, and `qTauRight (pathGraph 4) B₄ q 0 = 0`) in `Papers/arxiv_2309_10320/QBipartiteProps.lean`:
  - `Papers.arxiv_2309_10320.lem_prop_taur_part_a_paper_counterexample`: for every commutative ring `R` and `q : R` with `q ^ 2 ≠ 1`, the `(Fin.castSucc 0)` entry on `attachP2 (pathGraph 4) (B₄.r 0)` equals `-q ^ 2`, which differs from the printed `-1`.
  - `Papers.arxiv_2309_10320.lem_prop_taur_part_a_paper_counterexample_int`: concrete integer witness at `q = 2` (`-4 ≠ -1`).
  - `Papers.arxiv_2309_10320.lem_prop_taur_part_a_paper_not_forall`: direct negation of the universally quantified printed statement.
