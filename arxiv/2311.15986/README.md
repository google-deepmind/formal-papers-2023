# On rank two theories with eight supercharges part II: Lefschetz pencils (`arXiv:2311.15986v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All compiled-source discrepancies verified in `lefchetz.tex`
(`arXiv:2311.15986v1`) are recorded below with exact compiled locations, mathematical
explanations, compiling Lean 4 counterexamples inside `namespace Papers.arxiv_2311_15986`,
and sharp amended theorems.

---

### 1. Sign of $n_i$ in the component Euler characteristic condition (Section 2.1, line 548)

1. **Source location**: `lefchetz.tex` (`arXiv:2311.15986v1`),
   Section 2.1, line 548.
2. **Note**: Line 548 prints the admissibility condition on a component $B_i$ of genus
   $g_i$ with $n_i$ boundary curves as $\chi_i = 2 - 2g_i + n_i \ge 0$. For a compact orientable
   surface $\Sigma_{g_i, n_i}$ of genus $g_i$ with $n_i$ boundary curves, the Euler
   characteristic is $\chi_i = 2 - 2g_i - n_i$, and the Deligne–Mumford / Matsumoto–Montesinos
   hyperbolic stability condition is $\chi_i < 0$ (equivalently $2g_i + n_i > 2$). Under the
   printed expression $2 - 2g_i + n_i \ge 0$, a smooth genus-two surface $(2, 0)$ fails since
   $2 - 4 + 0 = -2 < 0$, while the unstable surfaces $(0, 0)$, $(0, 1)$, $(0, 2)$, and $(1, 0)$
   satisfy $2 - 2g_i + n_i \ge 0$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2311_15986/DegenerationData.lean`):
   - `Papers.arxiv_2311_15986.printed_euler_ineq_counterexample`
4. **Sharp amended theorems** (`Papers/arxiv_2311_15986/DegenerationData.lean`):
   - `Papers.arxiv_2311_15986.IsAdmissibleComponent` (`isAdmissibleComponent_iff`),
     `Papers.arxiv_2311_15986.isAdmissibleComponent_genus_two_pieces`,
     `Papers.arxiv_2311_15986.CutSystem.components_le_two_mul_genus_sub_two`,
     `Papers.arxiv_2311_15986.CutSystem.totalCutCurves_le_three_mul_genus_sub_three`,
     `Papers.arxiv_2311_15986.genus_two_cutSystem_classification`,
     `Papers.arxiv_2311_15986.genus_two_strata_admissible`.

---

### 2. Second order-$5$ valency pair in Table `rank1` (Section 2.1, line 967)

1. **Source location**: `lefchetz.tex` (`arXiv:2311.15986v1`),
   Section 2.1, Table `rank1`, line 967.
2. **Note**: The second $n = 5$ pair is printed as
   $(\frac{1}{5} + \frac{1}{5} + \frac{2}{5},\; \frac{4}{5} + \frac{4}{5} + \frac{3}{5})$.
   Although both tuples satisfy Riemann–Hurwitz for $g = 2$, their Nielsen monodromy rotation
   sums are $\frac{4}{5} \notin \mathbb{Z}$ and $\frac{11}{5} \notin \mathbb{Z}$, violating
   Nielsen–Hurwitz integrality $\sum \sigma_i / \lambda_i \in \mathbb{Z}$. The valid second $n = 5$
   pair is $(\frac{1}{5} + \frac{2}{5} + \frac{2}{5},\; \frac{4}{5} + \frac{3}{5} + \frac{3}{5})$
   (with sums $1$ and $2$, matching Tables `fac1`, lines 2767 and 2773).
3. **Compiling Lean counterexample** (`Papers/arxiv_2311_15986/DegenerationData.lean`):
   - `Papers.arxiv_2311_15986.table_rank1_n5_printed_not_nielsen`
4. **Sharp amended theorems** (`Papers/arxiv_2311_15986/DegenerationData.lean`):
   - `Papers.arxiv_2311_15986.table_rank1_n5_repaired_valid`,
     `Papers.arxiv_2311_15986.genusTwoPeriodicMaps_valid`.

---

### 3. Strict upper bound on modular inverse $\delta^{(j)}$ (Section 2.1, line 1046)

1. **Source location**: `lefchetz.tex` (`arXiv:2311.15986v1`),
   Section 2.1, line 1046.
2. **Note**: Line 1046 requires $\sigma^{(j)} \delta^{(j)} \equiv 1 \pmod{\lambda^{(j)}}$
   with $0 \le \delta^{(j)} < \lambda^{(j)} - 1$ for $\lambda^{(j)} > 1$. When
   $\sigma^{(j)} = \lambda^{(j)} - 1$ (e.g., $\frac{1}{2}$, $\frac{2}{3}$, $\frac{3}{4}$, or any
   $\lambda \ge 2$), the unique modular inverse in $\{0, \dots, \lambda - 1\}$ is
   $\delta = \lambda - 1$, so no solution satisfies $0 \le \delta < \lambda - 1$. The sharp bound
   is $0 \le \delta^{(j)} < \lambda^{(j)}$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2311_15986/DegenerationData.lean`):
   - `Papers.arxiv_2311_15986.printed_delta_bound_counterexample`
4. **Sharp amended theorems** (`Papers/arxiv_2311_15986/DegenerationData.lean`):
   - `Papers.arxiv_2311_15986.valencyDelta_lt`,
     `Papers.arxiv_2311_15986.valencyDelta_mul_modEq`,
     `Papers.arxiv_2311_15986.valencyDelta_unique`.

---

### 4. Rational-surface discriminant sum constraint $\sum d_x$ (Section 3.1, line 2260)

1. **Source location**: `lefchetz.tex` (`arXiv:2311.15986v1`),
   Section 3.1, line 2260.
2. **Note**: The displayed constraint prints $\sum d_x = 2$, whereas the rational-surface
   invariant sum for genus-two Lefschetz fibrations is $\sum d_x = 20$ (as stated in footnote 2 on
   line 246 and implied by the $(n, m)$ pairs $(20, 0), (18, 1), (16, 2)$ listed on line 2265).
   None of those pairs satisfy $n + 2m = 2$, which only admits $(2, 0)$ and $(0, 1)$.
3. **Compiling Lean counterexample** (`Papers/arxiv_2311_15986/DegenerationData.lean`):
   - `Papers.arxiv_2311_15986.printed_rational_surface_sum_counterexample`
4. **Sharp amended theorems** (`Papers/arxiv_2311_15986/DegenerationData.lean`):
   - `Papers.arxiv_2311_15986.satisfiesRationalSurfaceConstraint_iff`,
     `Papers.arxiv_2311_15986.rationalSurfacePairs_classification`.

---

### 5. Valency data of the order-$2$ hyperelliptic involution $I / \tilde{I}$ (Section 3.3.1, Tables `fac1`, `fac2`, and `fac4`, lines 2770, 2790, and 2826)

1. **Source location**: `lefchetz.tex` (`arXiv:2311.15986v1`),
   Section 3.3.1, Tables `fac1` (line 2770), `fac2` (line 2790), and `fac4` (line 2826).
2. **Note**: In the rows for $\eta^5 = \tilde{I}$, $\epsilon^4 = \tilde{I}$, and
   $\phi_4^3 = I$, the valency data column prints four $\frac{1}{2}$ terms
   ($\frac{1}{2} + \frac{1}{2} + \frac{1}{2} + \frac{1}{2}$). By the Riemann–Hurwitz formula with
   $n = 2$ and $g' = 0$, four $\frac{1}{2}$ branch points yield $2g - 2 = 2(-2 + 4 \cdot \frac{1}{2}) = 0$,
   i.e. $g = 1$ rather than $g = 2$; a genus-two involution with $g' = 0$ has six Weierstrass
   branch points ($\frac{1}{2} + \frac{1}{2} + \frac{1}{2} + \frac{1}{2} + \frac{1}{2} + \frac{1}{2}$),
   as correctly given in Table `rank1` (line 970).
3. **Compiling Lean counterexample** (`Papers/arxiv_2311_15986/DegenerationData.lean`):
   - `Papers.arxiv_2311_15986.hyperelliptic_four_halves_fails_hurwitz`
4. **Sharp amended theorems** (`Papers/arxiv_2311_15986/DegenerationData.lean`):
   - `Papers.arxiv_2311_15986.sixHalvesData`,
     `Papers.arxiv_2311_15986.genusTwoPeriodicMaps_valid`.

---

### 6. Printed $5 \times 5$ Jones representation matrices (Section 4.2, lines 3235–3236)

1. **Source location**: `lefchetz.tex` (`arXiv:2311.15986v1`),
   Section 4.2, lines 3235–3236.
2. **Note**: The explicit $5 \times 5$ matrices printed for $\tau_1, \dots, \tau_5$ duplicate
   $\tau_2 = \tau_1$ verbatim and permute/misprint entries of $\tau_3$ in rows 3–4 (in particular,
   rows 3–4 of the printed $\tau_3$ contain `[0, 0, 0, q, 0]` and `[0, 0, 1, -1, 0]` instead of
   `[0, 0, q, 0, 0]` and `[0, 0, 0, q, 0]`). Consequently, the printed matrices violate
   $[\tau_1, \tau_3] = 1$, $\tau_2 \tau_3 \tau_2 = \tau_3 \tau_2 \tau_3$, and the quadratic Hecke
   relation $(T_3 - q I_5)(T_3 + I_5) = 0$. Replacing $T_2$ and $T_3$ by the Young-diagram $(3, 3)$
   Iwahori–Hecke matrices gives a representation satisfying all Hecke, braid, and Birman–Hilden
   relations (after scalar normalization $t^{-2} T_i$ with $q = t^5$), under which $\sigma = (\tau_1 \tau_2)^6$
   acts non-trivially (`jonesRep_sepTwist_ne_one`).
3. **Compiling Lean counterexample** (`Papers/arxiv_2311_15986/Representations.lean`):
   - `Papers.arxiv_2311_15986.printedJonesMat_erratum`
4. **Sharp amended theorems** (`Papers/arxiv_2311_15986/Representations.lean`):
   - `Papers.arxiv_2311_15986.jonesHeckeMat`, `jonesHeckeMat_sq`, `jonesHeckeMat_comm`,
     `jonesHeckeMat_braid`, `jonesHeckeMat_I`, `jonesHeckeMat_zeta_pow_six`,
     `Papers.arxiv_2311_15986.jonesRep`, `Papers.arxiv_2311_15986.jonesRep_sepTwist_ne_one`,
     `Papers.arxiv_2311_15986.sepTwist_ne_one`.

---

### 7. Symplectic basis block form $J$ and sign of $\varphi_2(\tilde{I}_1)$ in Meyer's cocycle (Section 4.3, lines 3242–3279)

1. **Source location**: `lefchetz.tex` (`arXiv:2311.15986v1`),
   Section 4.3, lines 3242–3264.
2. **Note**:
   - **(a) Symplectic matrix $J$ and $(a_1, b_1, a_2, b_2)$ basis**: Line 3252 defines
     $J = \begin{pmatrix} 0 & I_2 \\ -I_2 & 0 \end{pmatrix}$ (`printedMeyerJ`) in the split Darboux
     basis $(a_1, a_2, b_1, b_2)$, whereas Section 4.1 writes the homology matrices
     $\mathrm{Sp}(\alpha)$ in the paired basis $(a_1, b_1, a_2, b_2)$ with intersection matrix
     $J_{\mathrm{hom}} = \mathrm{diag}(J_2, J_2)$ (`homologyJ`). Pairing the Section 4.1 matrices
     directly with `printedMeyerJ` yields a non-symmetric form on $V_{A, B}$
     (`printed_meyer_J_asymmetric`). Furthermore, with $(a_i, b_i) = 1$, reordering `homologyJ`
     to $(a_1, a_2, b_1, b_2)$ via `sympBasisEquiv` yields the paper's
     $+J = \begin{pmatrix} 0 & I_2 \\ -I_2 & 0 \end{pmatrix} = -\mathrm{Matrix.J}$ (since
     Mathlib's canonical symplectic form `Matrix.J (Fin 2) ℝ` is
     $\begin{pmatrix} 0 & -I_2 \\ I_2 & 0 \end{pmatrix}$). Using $+J$ (equivalently
     $+\mathrm{homologyJ}$) in the bilinear form $(x_1 + y_1)^T J (I_4 - B) y_2$ negates
     $\tau_2$ relative to `Matrix.symplecticGroup.meyerCocycle` (`meyerTau`, which uses
     $-J = \mathrm{Matrix.J}$), so pairing that sign with $\varphi_2(\tau_i) = 3/5$ and the
     central-extension convention $\varphi_2(g h) = \varphi_2(g) + \varphi_2(h) - \tau_2(g, h)$
     yields the opposite-sign extension `SignedMeyerCentralExt` (`val(I²) = 24 ≠ 0`) and
     obstructs descent from $B_6$ to $M_2$; descent with $\varphi_2(\tau_i) = 3/5$ requires
     $-J = \mathrm{Matrix.J}$ (equivalently $-\mathrm{homologyJ}$ in the $(a_1, b_1, a_2, b_2)$
     basis).
   - **(b) Sign of $\varphi_2(\tilde{I}_1)$**: Line 3264 prints $\phi_2(\tilde{I}_1) = \frac{4}{5}$.
     By the cocycle evaluation on $\sigma = (\tau_1 \tau_2)^6$ (`meyerFun_sepTwist`),
     $\varphi_2(\tilde{I}_1) = -\frac{4}{5}$, which also reconciles line 3278
     $\sigma(\tilde{I}_1) = -\varphi_2(\tilde{I}_1) + \mathrm{sgn}(f^{-1}(D))$ with
     $\mathrm{sgn}(f^{-1}(D)) = -1$ and $\sigma(\tilde{I}_1) = -\frac{1}{5}$.
3. **Compiling Lean counterexamples** (`Papers/arxiv_2311_15986/MeyerSignature.lean`):
   - `Papers.arxiv_2311_15986.printed_meyer_J_asymmetric`
   - `Papers.arxiv_2311_15986.plusMeyerFun_I_sq_ne_zero`
   - `Papers.arxiv_2311_15986.meyerFun_sepTwist_ne_pos_four_fifths`
4. **Sharp amended theorems** (`Papers/arxiv_2311_15986/Representations.lean` and `MeyerSignature.lean`):
   - `Papers.arxiv_2311_15986.sympBasisEquiv`, `homologyJ_submatrix_sympBasisEquiv`,
     `Papers.arxiv_2311_15986.meyerTau`, `meyerExtHom`, `meyerFun`, `meyerFun_sepTwist`,
     `localSignatureOfDisk_I1`, `localSignatureOfDisk_I1Tilde`.

## Source & Attribution

- **Title**: *On rank two theories with eight supercharges part II: Lefschetz pencils*
- **Author(s)**: Dan Xie
- **Copyright**: Copyright © 2023 Dan Xie (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.15986 (`arXiv:2311.15986v1`); arXiv hep-th (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized mathematical scope**: All formalizable combinatorial, group-theoretic, representation-theoretic, and signature-cocycle results in `lefchetz.tex` (`arXiv:2311.15986v1`, lines 1–3544): Matsumoto–Montesinos cut systems, periodic maps, Hirzebruch–Jung dual-graph chains, rational-surface `(n, m)` bounds, rank-one `SL(2, ℤ)` Kodaira and global Seiberg–Witten factorizations, the Birman–Hilden presentation of `M₂`, genus-two positive Dehn twist factorizations and Hurwitz/conjugation moves, the symplectic homology and Jones `(3, 3)` Hecke representations, and Meyer's 2-cocycle `τ₂` and rational signature function `φ₂`.
- **Outside mathematical scope**: Physical gauge-theory / superconformal interpretations, algebraic hyperelliptic curve families (`\cite{Xie:2023zxn}`), holomorphic Seiberg–Witten differentials, and external 3d mirror Higgs-branch computations (`\cite{Xie:2023lko}`) that are referenced heuristically or deferred to companion papers are not modeled.

## Reusable Library Support (`PaperLib/`)

- `PaperLib/Geometry/Symplectic/MeyerCocycle.lean`: Coordinate-free Meyer signature 2-cocycle `TauCeti.SymplecticForm.meyerCocycle` on linear symplectomorphisms of a real symplectic vector space `(V, ω)`, identified with the Kashiwara–Maslov triple index (`TauCeti.SymplecticForm.meyerCocycle_eq_maslovTripleIndex`), together with cocycle, symmetry, conjugation, dimension-bound, Gram-matrix evaluation, and `Matrix.symplecticGroup l ℝ` specializations.
- Also reuses `TauCeti.BraidGroup 6` (`TauCeti.GroupTheory.SpecificGroups.Braid.Basic`), `TauCeti.SymplecticForm.maslovTripleIndex` (`PaperLib.Geometry.Symplectic.KashiwaraIndex`), `TauCeti.minusContinuant` / `TauCeti.hjExpand` / `TauCeti.linearPlumbing` (`PaperLib.LowDimTopology.Plumbing.HirzebruchJung`), `Matrix.signature` (`TauCeti.LinearAlgebra.Matrix.Signature`), and `Mathlib` `SL(2, ℤ)`, `Matrix.symplecticGroup`, `Matrix.charpoly`, and `SimpleGraph`.

## Source-to-Lean Correspondence

| Paper Section / Reference (`lefchetz.tex`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Sec. 2.1, cut systems & strata (L548–660, Fig. `weightedgenustwo`) | `Papers/arxiv_2311_15986/DegenerationData.lean` | `surfaceEulerChar`, `IsAdmissibleComponent`, `CutSystem.components_le_two_mul_genus_sub_two`, `CutSystem.totalCutCurves_le_three_mul_genus_sub_three`, `genus_two_cutSystem_classification`, `genus_two_strata_admissible` |
| Sec. 2.1, periodic maps (L951–1011, Tables `rank1`, `periodicboun`) | `Papers/arxiv_2311_15986/DegenerationData.lean` | `ValencyPair`, `PeriodicMapData`, `satisfiesNielsenSum_iff_dvd`, `genusOnePeriodicMaps_valid`, `genusTwoPeriodicMaps_valid`, `badGenusTwoSCFTMaps_subset_valid`, `periodicBoundaryTable_valid` |
| Sec. 2.1–2.2, HJ dual graphs & gluing (L1016–2192, Figs. `scft1`, `IRfree`, `abelian`, `iib`) | `Papers/arxiv_2311_15986/DegenerationData.lean` | `valencyChain_map_int_eq_minusContinuant_drop`, `valencyChain_unique`, `valencyPlumbing_isNegativeDefinite`, `det_neg_valencyPlumbing`, `valencyDelta_unique`, `neg_one_le_nonAmphidromeK`, `nonAmphidrome_negOne_example`, `zero_le_amphidromeK`, `scft_dual_graph_chains`, `irfree_and_abelian_dual_graph_chains` |
| Sec. 3.1, rational-surface invariant constraint (L246, L2255–2276) | `Papers/arxiv_2311_15986/DegenerationData.lean` | `ElementaryFiberType`, `totalDx`, `totalDeltax`, `SatisfiesRationalSurfaceConstraint`, `rationalSurfacePairs_classification` |
| Sec. 3.2, rank-one `SL(2, ℤ)` & Kodaira/SW words (L2345–2536, Table `genus1mgp`, Ex. 1, Eq. `rankoneaf`) | `Papers/arxiv_2311_15986/RankOneFactorizations.lean` | `rankOnePairing`, `rankOneTransvection`, `slTau1`, `slTau2`, `closure_slTau1_slTau2_eq_top`, `IsPositiveDehnWord`, `hurwitz_word_move`, `braid_word_move`, `kodaira_II`–`kodaira_Ik`, `e8_I3star_factorization`, `su2_af_identity`, `su2_af_split`, `kk5d_I9_identity`, `kk6d_identity`, `n2star_I4_I1_sq`, `n2star_I2_cube` |
| Sec. 3.3, Birman–Hilden `M₂`, shifts & conjugation (L2541–2709, Eqs. `fundamental`, `eta`, `basic`, `conju`) | `Papers/arxiv_2311_15986/GenusTwoMCG.lean` | `GenusTwoMCG`, `tau`, `GenusTwoMCG.lift`, `GenusTwoMCG.toPerm`, `tau_ne_one`, `not_commute_tau_succ`, `HurwitzEquiv`, `globalConj`, `tau_mul_zetaRange`, `tau_mul_zeta_pow`, `eta_eq_zeta_tau`, `tau_eq_zeta_eta`, `closure_zeta_eta_eq_top`, `eta_pow_five_eq_hyperellipticInvAlt`, `eps_pow_four_eq_eta_pow_five`, `conj_zetaRange_tau`, `conj_halfTwist_tau`, `isConj_prod_tau_zpow_perm` |
| Sec. 3.3.1–3.3.2 & 4.4–4.5, positive factorizations & global SW words (L2710–3060, Tables `fac1`–`fac4`, `gl1`, `gl2`) | `Papers/arxiv_2311_15986/GenusTwoFactorizations.lean` | `IsNonSepDehnTwist`, `IsSepDehnTwist`, `not_isNonSepDehnTwist_and_isSepDehnTwist`, `IsPositiveTwistFactorization`, `HasPositiveFactorization`, `eta_pow_four_eq`, `eps_pow_three_eq`, `zeta_pow_three_eq`, `eta_pow_seven_eq`, `phi4_pow_three_eq_I`, `eta/eps/zeta/phi4_family_positive_factorizations`, `i4_config_8_6`–`i4_config_2_2_hurwitzEquiv`, `global_type_20_0`/`18_1`/`16_2`, `gl1_row_1`–`10`, `gl2_row_1`–`9`, `su3_global_identity`, `su3_flavor_split_identity`, `su2_su2_global_identity`, `kk5d_so20_global_identity`, `kk6d_i111_hurwitz_chain` |
| Sec. 4.1–4.2 & 4.4–4.5, symplectic/Jones reps, BPS quiver & KK monodromies (L3066–3239, 3311–3455) | `Papers/arxiv_2311_15986/Representations.lean` | `homologyJ`, `genusTwoPairing`, `genusTwoTransvection`, `sympRep`, `sympRepReal`, `homologyMat`, `sympRep_sepTwist`, `symplecticGroup_charpoly_palindromic`, `homologyMat_charpoly_eq`, `jonesHeckeMat`, `jonesRep`, `jonesRep_sepTwist_ne_one`, `sepTwist_ne_one`, `homologyMat_su3_charpoly`, `su3_charge_pairings`, `su3_bps_quiver_matrix`, `homologyMat_so20_5d_charpoly`, `not_isOfFinOrder_so20_5d`, `homologyMat_Inpq_charpoly`, `not_isConj_tau1_sq_tau3_tau1_tau3_tau5` |
| Sec. 4.3, Meyer 2-cocycle, `φ₂`, & local signature conservation (L3240–3303, Eqs. `sigequation`, `signature1`) | `Papers/arxiv_2311_15986/MeyerSignature.lean` | `meyerTau`, `meyerTau_cocycle`, `abs_meyerTau_le`, `MeyerCentralExt`, `meyerExtHom`, `meyerFun`, `meyerFun_word`, `meyerFun_tau`, `meyerFun_sepTwist`, `meyerFun_zeta`, `meyerFun_eta`, `localSignatureOfDisk`, `localSignature`, `twist_counts_of_signature_conservation`, `global_pencil_signature_of_rational_surface` |

## Modules & Line Counts

| Module | Purpose | Lines |
|:--- |:--- | ---: |
| `Papers/arxiv_2311_15986/` | Root umbrella module | 78 |
| `Papers/arxiv_2311_15986/DegenerationData.lean` | Cut systems, periodic maps, HJ chains, gluing, `∑ d_x = 20` | 1,462 |
| `Papers/arxiv_2311_15986/RankOneFactorizations.lean` | Rank-one `SL(2, ℤ)` Kodaira & global SW factorizations | 897 |
| `Papers/arxiv_2311_15986/GenusTwoMCG.lean` | Birman–Hilden presentation of `M₂` & Hurwitz moves | 1,291 |
| `Papers/arxiv_2311_15986/GenusTwoFactorizations.lean` | Genus-two positive factorizations & global SW identities | 1,469 |
| `Papers/arxiv_2311_15986/Representations.lean` | Symplectic, repaired Jones Hecke reps, BPS quiver, KK order | 1,480 |
| `Papers/arxiv_2311_15986/MeyerSignature.lean` | Meyer cocycle `τ₂`, function `φ₂`, signature conservation | 1,422 |
| `PaperLib/Geometry/Symplectic/MeyerCocycle.lean` | Reusable Meyer signature 2-cocycle library module | 896 |
