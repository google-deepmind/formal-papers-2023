# Optimal Light Cone for Macroscopic Particle Transport in Long-Range Systems (`arXiv:2307.01059v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Tan Van Vu, Tomotaka Kuwahara, and Keiji Saito, *Optimal light cone for macroscopic particle transport in long-range systems: A quantum speed limit approach*, covering all theorems, lemmas, optimal-transport foundations, and state-transfer protocols from `main.tex` (`arXiv:2307.01059v2`). Every formalizable compiled result is proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero additional axioms.

## Formalization Notes

### Source Notes & Formalization Notes (`arXiv:2307.01059v2`)

This section documents mathematical statement discrepancies and proof-text notes encountered while formalizing `main.tex` (`arXiv:2307.01059v2`, Tan Van Vu, Tomotaka Kuwahara, and Keiji Saito, *Optimal light cone for macroscopic particle transport in long-range systems: A quantum speed limit approach*). Every discrepancy below pertains exclusively to the compiled source text.

### 1. Statement-Level Formalization Notes

#### 1.1 Shell Bound at Radius `r = 0` (Eq. (24), `main.tex:891–894`)

- **Source text**: Eq. (24) (`main.tex:891–894`) defines $\gamma$ as a constant satisfying
  $$|i[r + 1] \setminus i[r]| \le \gamma r^{D - 1} \quad \text{for any } r \ge 0,$$
  where $i[r] = \{j \in \Lambda \mid \|i - j\| < r\}$.
- **Note**: For every site $i \in \Lambda$, the open ball $i[0]$ is empty while $i \in i[1]$ (since $\|i - i\| = 0 < 1$), so $|i[1] \setminus i[0]| \ge 1$. For any spatial dimension $D \ge 2$ at $r = 0$, the right-hand side vanishes ($\gamma \cdot 0^{D - 1} = 0$), so no finite $\gamma \in \mathbb{R}$ can satisfy the bound at $r = 0$.
- **Resolution in formalization**: In Eq. (32) (`main.tex:938–943`) and Eq. (23) (`main.tex:889`), only positive integer radii $\ell \ge 1$ are used. Accordingly, `HasShellBound Λ D γ` (`Papers/arxiv_2307_01059/Defs.lean`) quantifies over $\ell \in \mathbb{N}$ with $1 \le \ell$, and `hasShellBound_intLattice` (`Papers/arxiv_2307_01059/SpeedLimit.lean`) establishes this bound on arbitrary subsets of $\mathbb{Z}^D \cap [-R, R]^D$.
- **Verified Lean counterexample** (using `intLatticeBox 2 1 ⊆ EuclideanSpace ℝ (Fin 2)`):

```lean
import Papers.arxiv_2307_01059
open Papers.arxiv_2307_01059

theorem errata_shell_zero_counterexample (γ : ℝ) :
    let Λ := intLatticeBox 2 1
    let i := intLatticePoint 2 (fun _ ↦ 0)
    IsUnitSpacedLattice Λ ∧ i ∈ Λ ∧ 0 ≤ (0 : ℝ) ∧
      ¬ (((siteShell Λ i 0).card : ℝ) ≤ γ * (0 : ℝ) ^ (2 - 1 : ℕ)) := by
  refine ⟨isUnitSpacedLattice_subset_intLattice Finset.Subset.rfl,
    mem_intLatticeBox_iff.2 ⟨_, fun _ ↦ by norm_num, rfl⟩, le_rfl, fun h ↦ ?_⟩
  have hmem : intLatticePoint 2 (fun _ ↦ 0) ∈ siteShell (intLatticeBox 2 1)
      (intLatticePoint 2 (fun _ ↦ 0)) 0 :=
    mem_siteShell_iff.2 ⟨mem_intLatticeBox_iff.2 ⟨_, fun _ ↦ by norm_num, rfl⟩,
      dist_nonneg, by simp⟩
  have hpos : (1 : ℝ) ≤ (siteShell (intLatticeBox 2 1)
      (intLatticePoint 2 (fun _ ↦ 0)) 0).card :=
    mod_cast Finset.card_pos.2 ⟨_, hmem⟩
  simp only [Nat.add_one_sub_one, pow_one, mul_zero] at h
  linarith
```

#### 1.2 Omitted Zero-Diagonal Assumption in Lemma 8 (`main.tex:855` vs. `1252`)

- **Source text**: Line `855` states that the cost matrix $[c_{ij}]$ may be arbitrary provided only that `(i)` symmetry ($c_{ij} = c_{ji}$) and `(ii)` the triangle inequality ($c_{ij} + c_{jk} \ge c_{ik}$) hold. Lemma 8 (`main.tex:1206–1212`) then asserts Kantorovich–Rubinstein duality $\mathcal{W}(\mathbf{x}, \mathbf{y}) = \max_{\boldsymbol{\phi}} \boldsymbol{\phi}^\top (\mathbf{x} - \mathbf{y})$ (Eq. (58)).
- **Note**: Zero diagonal ($c_{ii} = 0$) is omitted at line `855`, even though the proof of Lemma 8 explicitly invokes $c_{ii} = 0$ at line `1252` ($\tilde{f}_i \le -g_i$). Without $c_{ii} = 0$, equality fails: for the uniform positive cost $c_{ij} = 1$ (which is symmetric and satisfies $1 \le 1 + 1$) and $\mathbf{x} = \mathbf{y} = (\tfrac{1}{2}, \tfrac{1}{2})$, one has $\mathcal{W}(\mathbf{x}, \mathbf{x}) = 1$ whereas $\boldsymbol{\phi}^\top (\mathbf{x} - \mathbf{x}) = 0$ for every potential $\boldsymbol{\phi}$.
- **Resolution in formalization**: `lemma5_kantorovich_rubinstein` (`Papers/arxiv_2307_01059/OptimalTransport.lean`) explicitly includes the zero-diagonal hypothesis `hc_zero : ∀ i, c i i = 0` alongside symmetry and the triangle inequality (which match all applications in the paper, where $c_{ij} = \|i - j\|^{\alpha_\epsilon}$ or `fockPathDist` satisfies $c_{ii} = 0$).
- **Verified Lean counterexample** (using `wassersteinDist` and `IsOneLipschitz` on `Fin 2`):

```lean
import Papers.arxiv_2307_01059
open Papers.arxiv_2307_01059
open scoped BigOperators

theorem errata_kr_counterexample :
    let c : Fin 2 → Fin 2 → ℝ := fun _ _ ↦ 1
    let x : Fin 2 → ℝ := fun _ ↦ (1 / 2 : ℝ)
    (∀ i j, c i j = c j i) ∧ (∀ i j k, c i k ≤ c i j + c j k) ∧
      wassersteinDist c x x = 1 ∧
      sSup {r : ℝ | ∃ φ, IsOneLipschitz c φ ∧ ∑ i, φ i * (x i - x i) = r} = 0 := by
  refine ⟨fun _ _ ↦ rfl, fun _ _ _ ↦ by norm_num, ?_, ?_⟩
  · refine le_antisymm ?_ ?_
    · exact (wassersteinDist_le_transportCost (fun _ _ ↦ zero_le_one)
        (π := fun _ _ ↦ (1 / 4 : ℝ))
        ⟨fun _ _ ↦ by norm_num, fun i ↦ by fin_cases i <;> norm_num,
          fun j ↦ by fin_cases j <;> norm_num⟩).trans_eq (by simp [transportCost]; norm_num)
    · refine le_wassersteinDist_of_couplings (fun _ ↦ by norm_num) (fun _ ↦ by norm_num) rfl
        fun π hπ ↦ ?_
      have hs : ∑ i : Fin 2, ∑ j : Fin 2, π i j = 1 := by simp_rw [hπ.2.1]; norm_num
      simp only [transportCost, one_mul, hs, le_refl]
  · refine le_antisymm
      (csSup_le ⟨0, fun _ ↦ 0, fun _ _ ↦ by norm_num, by simp⟩
        fun r ⟨_, _, hr⟩ ↦ by simp at hr; linarith)
      (le_csSup ⟨0, fun r ⟨_, _, hr⟩ ↦ by simp at hr; linarith⟩
        ⟨fun _ ↦ 0, fun _ _ ↦ by norm_num, by simp⟩)
```

### 2. Proof-Text Formalization Notes (Theorem Statements Unaffected)

#### 2.1 Sign Exponent in Lemma 4 Proof (Eq. (49), `main.tex:1063`, `1128–1131`)

- **Source text**: For odd $M = 2\bar{M} - 1$ and $\lambda_k = M - 2k$, Eq. (49) (`main.tex:1063`) writes $e^{-i\pi \lambda_k / 2} = i (-1)^{\bar{M} + k + 1}$.
- **Note**: Since $-i\pi (2\bar{M} - 1 - 2k)/2 = i\pi/2 + i\pi(k - \bar{M})$, the exact value is $i (-1)^{\bar{M} + k}$, so Eq. (49) and line `1131` differ from the exact entry by an overall factor of $-1$. This does not affect Lemma 4, which only concerns the modulus $|[e^{-i\pi G / 2}]_{1, M-1}| = 1$.
- **Verified Lean check**:

```lean
import Papers.arxiv_2307_01059

theorem errata_lemma1_sign_counterexample :
    let M : ℕ := 3
    let Mbar : ℕ := 2
    let k : ℕ := 0
    M = 2 * Mbar - 1 ∧
      Complex.exp (-Complex.I * Real.pi * ((M : ℂ) - 2 * k) / 2) ≠
        Complex.I * (-1 : ℂ) ^ (Mbar + k + 1) := by
  refine ⟨rfl, fun h ↦ ?_⟩
  have heq : (-Complex.I * Real.pi * (((3 : ℕ) : ℂ) - 2 * ((0 : ℕ) : ℂ)) / 2) =
      ((-3 * Real.pi / 2 : ℝ) : ℂ) * Complex.I := by push_cast; ring
  have him := congrArg Complex.im h
  rw [heq, Complex.exp_ofReal_mul_I_im] at him
  simp only [pow_succ, pow_zero, mul_neg, mul_one, neg_mul, Complex.neg_im, Complex.I_im] at him
  have hsin : Real.sin (-(3 * Real.pi) / 2) = 1 := by
    rw [show (-(3 * Real.pi) / 2 : ℝ) = Real.pi / 2 - 2 * Real.pi by ring,
      Real.sin_sub_two_pi, Real.sin_pi_div_two]
  linarith
```

#### 2.2 Non-Resonant Degeneracy in Lemma 5 Proof (`main.tex:1163`, `1171`)

- **Source text**: The proof of Lemma 5 asserts that $G$ has distinct real eigenvalues (`main.tex:1163`) and that $\lim_{U \to +\infty} |v_m^r\rangle = [\delta_{mi}]^\top$ for every $m \neq k - 1, k$ (`main.tex:1171`).
- **Note**: The diagonal detuning $d_m = (M - m)(M + m - 2k + 1)$ satisfies the reflection symmetry $d_m = d_{2k - 1 - m}$. Consequently, whenever $2 \le k \le M - 1$, non-resonant levels pair up with identical leading-order $O(U)$ eigenvalues. In particular, at $M = 5, k = 3$ (where $2k - 1 = M$), the entire matrix $H(U)$ commutes with the site-reversal involution $R_{mn} = \delta_{m, 5-n}$, forcing every nondegenerate eigenvector to satisfy $|w_1| = |w_4|$ and hence $\max_i |w_i - (\mathbf{e}_1)_i| \ge \tfrac{1}{2}$ for all $U$. Lemma 5 itself (`lemma2_state_transfer` in `Papers/arxiv_2307_01059/SupersonicTransport.lean`) nonetheless holds unconditionally for all $M \ge 3$ and $1 \le k \le M$, and is proved in Lean via quantitative $O(1/U)$ block-gap Duhamel integration by parts (`norm_exp_zenoHam_sub_zenoEffHam_le`), which requires only separation between $\{k - 1, k\}$ and $\{k - 1, k\}^c$ without diagonalizing the orthogonal complement.
- **Verified Lean check** (on `detuneDiag` and `zenoHam` at `M = 5, k = 3`):

```lean
import Papers.arxiv_2307_01059
open Papers.arxiv_2307_01059
open scoped Matrix

theorem errata_lemma2_palindromic_degeneracy (c U : ℝ) :
    let rev : Fin 6 → Fin 6 := fun m ↦ ⟨5 - m.1, by omega⟩
    let R : Matrix (Fin 6) (Fin 6) ℂ := Matrix.of fun m n ↦ if m = rev n then 1 else 0
    detuneDiag 5 3 ⟨1, by decide⟩ = detuneDiag 5 3 ⟨4, by decide⟩ ∧
      zenoHam 5 3 c U * R = R * zenoHam 5 3 c U ∧
      ∀ (w : Fin 6 → ℂ) (α : ℂ), ‖α‖ = 1 → R *ᵥ w = α • w →
        (1 / 2 : ℝ) ≤ ‖w - Pi.single 1 1‖ := by
  intro rev R
  refine ⟨by norm_num [detuneDiag_apply], ?_, ?_⟩
  · have hrev_invol : ∀ m : Fin 6, rev (rev m) = m := fun m ↦ Fin.ext (by dsimp [rev]; omega)
    have hdiag_rev (m : Fin 6) : detuneDiag 5 3 (rev m) = detuneDiag 5 3 m := by
      simp only [detuneDiag_apply, rev, Nat.cast_sub (by omega : m.1 ≤ 5)]; ring
    have hsyl_rev (i j : Fin 6) :
        sylvesterSymMatrix 5 i (rev j) = sylvesterSymMatrix 5 (rev i) j := by
      simp only [sylvesterSymMatrix_apply, rev]
      split_ifs <;> try omega
      · congr 1; exact_mod_cast (by rw [Nat.sub_sub_self (by omega : i.1 ≤ 5), mul_comm])
      · congr 1; exact_mod_cast (by rw [Nat.sub_sub_self (by omega : i.1 ≤ 5), mul_comm])
      · rfl
    ext i j
    rw [Matrix.mul_apply, Matrix.mul_apply]
    rw [Finset.sum_eq_single (rev j) (fun x _ hx ↦ by simp [R, hx]) (by simp)]
    rw [Finset.sum_eq_single (rev i) (fun x _ hx ↦ by
      simp [R, show i ≠ rev x from fun h ↦ hx (by rw [h, hrev_invol])]) (by simp)]
    simp only [R, Matrix.of_apply, hrev_invol, ↓reduceIte, mul_one, one_mul, zenoHam_def,
      Matrix.add_apply, Matrix.smul_apply, smul_eq_mul, zenoDetuneMat_def, Matrix.diagonal_apply,
      zenoCoupling_def, Matrix.map_apply, hsyl_rev i j, hdiag_rev i]
    rcases eq_or_ne (rev i) j with rfl | h
    · simp [hrev_invol]
    · simp [h, show i ≠ rev j from fun h' ↦ h (by rw [h', hrev_invol])]
  · intro w α hα hRw
    have hw14 : w 1 = α * w 4 := by
      simpa [R, rev, Matrix.mulVec, dotProduct, Fin.sum_univ_six, Pi.smul_apply] using
        congr_fun hRw 4
    have hn4 : ‖w 4‖ = ‖w 1‖ := by rw [hw14, norm_mul, hα, one_mul]
    have htri : (1 : ℝ) ≤ ‖w 1 - 1‖ + ‖w 4‖ := by
      calc (1 : ℝ) = ‖(1 : ℂ)‖ := by simp
        _ = ‖(1 - w 1) + w 1‖ := by simp
        _ ≤ ‖1 - w 1‖ + ‖w 1‖ := norm_add_le _ _
        _ = ‖w 1 - 1‖ + ‖w 4‖ := by rw [norm_sub_rev, hn4]
    have h1 := norm_le_pi_norm (w - Pi.single (1 : Fin 6) (1 : ℂ)) 1
    simp only [Pi.sub_apply, Pi.single_eq_same] at h1
    have h4 := norm_le_pi_norm (w - Pi.single (1 : Fin 6) (1 : ℂ)) 4
    simp only [Pi.sub_apply, Pi.single_eq_of_ne (by decide : (4 : Fin 6) ≠ 1), sub_zero] at h4
    linarith
```

## Source & Attribution

- **Title**: *Optimal light cone for macroscopic particle transport in long-range systems: A quantum speed limit approach*
- **Author(s)**: Tan Van Vu, Tomotaka Kuwahara, Keiji Saito
- **Copyright**: Copyright © 2023 Tan Van Vu, Tomotaka Kuwahara, Keiji Saito (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.01059 (`arXiv:2307.01059v2`); DOI: https://doi.org/10.22331/q-2024-09-25-1483; Quantum 8, 1483 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Canonical Mathematical Objects

All formalizations are placed inside `namespace Papers.arxiv_2307_01059` (`Papers/arxiv_2307_01059/` and its five submodules) on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers:

- Finite-dimensional $D$-dimensional lattices live in `EuclideanSpace ℝ (Fin D)`.
- Quantum density matrices use `Matrix.IsDensityMatrix` (`PaperLib.InformationTheory.QuantumEntropy.Gibbs`).
- Discrete $L^1$-Wasserstein duality bridges directly to `TauCeti.exists_cost_eq_finiteDualValue` (`TauCeti.MeasureTheory.OptimalTransport.Finite.Duality`) and `OptimalTransport.FiniteProbMeasure` (`PaperLib.MeasureTheory.OptimalTransport.FiniteKantorovich`).
- Riemann zeta bounds use `Mathlib`'s `riemannZeta` and Dirichlet series convergence.
- Unitary time evolution uses matrix exponentials `NormedSpace.exp` (`Mathlib` and `TauCeti.Analysis.Normed.Algebra.MatrixExponential`).

Two source-statement discrepancies identified during formalization (Eq. (24) at radius `r = 0` for `D ≥ 2`, and the omitted diagonal assumption $c_{ii} = 0$ in Lemma 8), along with two proof-text notes in Lemmas 4 and 5, are documented with verified counterexamples in [Formalization Notes](#formalization-notes). Note also that `theorem2_markov_derivation` explicitly records `x_{X_c}(0) = N₀ / N` (`hx0_eq`) and `μ' = ΔN₀ / N < μ` so Eq. (12) follows directly from Theorem 2 (Eq. (8)), whereas `theorem1_transport_speed_limit` holds unconditionally for arbitrary initial states without `hx0_eq`; in Theorem 1 Remark (iii), the single-particle `N = 1` optimality remark cites `[Tran.2020.PRX]` Theorem 11 while the multi-particle `N ≥ 3` $O(L)$ protocol is constructed in `remark_iii_optimal_linear_protocol`.

## Module & Declaration Inventory

| Source Item (`main.tex`, `arXiv:2307.01059v2`) | Lean Declaration(s) | Module |
|:--- |:--- |:--- |
| Fock sector, ladder/number/hopping operators, `LongRangeBoseHubbard`, `IsVonNeumannEvolution`, `siteBall`, `siteShell`, `HasShellBound`, `regionDist` | `FockConfig`, `bosonAnnihil`, `bosonCreate`, `bosonNumber`, `bosonHop`, `LongRangeBoseHubbard`, `IsVonNeumannEvolution`, `siteBall`, `siteShell`, `HasShellBound`, `regionDist` | `Defs.lean` |
| Lemma 8 (Eq. (58)) | `lemma5_kantorovich_rubinstein`, `wassersteinDist_eq_sSup_oneLipschitz`, `wassersteinDist_eq_dist_finiteProbMeasure` | `OptimalTransport.lean` |
| Unified speed limit (Eq. (20)) | `unified_speed_limit_integral`, `unified_speed_limit` | `OptimalTransport.lean` |
| Snowflake & Fock-graph metric (Eq. (41) setup) | `dist_rpow_triangle`, `FockPathCost`, `fockPathDist`, `fockPathDist_transfer_lower_bound` | `OptimalTransport.lean` |
| Lemma 4 | `lemma1_state_transfer`, `lemma1_vonNeumann_trajectory`, `exp_sylvesterSymMatrix_pi_div_two`, `norm_exp_sylvesterSymMatrix_pi_div_two` | `StateTransfer.lean` |
| Lemma 6 | `lemma3_state_transfer`, `lemma3_vonNeumann_trajectory`, `lemma3_isVonNeumannEvolution` | `StateTransfer.lean` |
| $\mathbb{Z}^D$ shell bound (Eq. (24)) & zeta shell sum | `hasShellBound_intLattice`, `exists_hasShellBound_intLattice`, `zeta_shell_sum_bound` | `SpeedLimit.lean` |
| Theorem 1 (Eq. (5)) | `theorem1_transport_speed_limit`, `theorem1_linear_regime`, `theorem1_sublinear_regime` | `SpeedLimit.lean` |
| Theorem 2 (Eq. (8)) & Eqs. (9), (11), (12) | `theorem2_probability_bound`, `theorem2_macroscopic_prob_bound`, `markov_region_prob_lower_bound`, `theorem2_markov_derivation` | `SpeedLimit.lean` |
| Joint interacting non-vacuity check | `nonvacuity_theorem1_theorem2_witness` | `SpeedLimit.lean` |
| Lemma 5 | `lemma2_state_transfer`, `norm_exp_zenoEffHam_eq_one`, `norm_exp_zenoHam_sub_zenoEffHam_le`, `tendsto_norm_exp_zenoHam` | `SupersonicTransport.lean` |
| Lemma 7 | `lemma4_state_transfer` | `SupersonicTransport.lean` |
| Theorem 1 Remark (iii) optimal $O(L)$ protocol | `remark_iii_optimal_linear_protocol` | `SupersonicTransport.lean` |
| Theorem 3 (Eq. (13)) | `interactionTunnelingHam`, `theorem3_total_time_lt_pi_div_J`, `theorem3_supersonic_transport` | `SupersonicTransport.lean` |
