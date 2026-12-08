# Formalization of arXiv:2305.15939 — *Weakly turbulent solution to the Schrödinger equation on the two-dimensional torus with real potential decaying to zero at infinity*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Paper**: Ambre Chabert, *Weakly turbulent solution to the Schrödinger equation on the two-dimensional torus with real potential decaying to zero at infinity* ([arXiv:2305.15939v2](https://arxiv.org/abs/2305.15939))
- **Source**: `main.tex`
- **Package modules**: `Papers/arxiv_2305_15939/` (`Papers.arxiv_2305_15939`)
- **Upstream Infrastructure Reused**:
  - `TauCeti.Analysis.Matrix.Normed`, `TauCeti.Analysis.Normed.Algebra.Basic`, `TauCeti.Analysis.Normed.Lp.Basic`, `TauCeti.Analysis.Normed.Lp.DiscreteConvolution`
  - `PaperLib.Analysis.Calculus.HyperbolicTransition` (`Real.smoothTransition`, `Real.smoothPlateauCutoff`)
  - `PaperLib.Analysis.Sobolev.PeriodicBox.{Basic,Embedding,Schrodinger}` (`PeriodicBox.PeriodicBoxSobolev`, `PeriodicBox.eval`, `PeriodicBox.toL2`, `PeriodicBox.negLaplacian`, `PeriodicBox.mul`, `PeriodicBox.exists_unique_volterra_stronglyContinuous`, `PeriodicBox.norm_le_exp_of_volterra_ineq`)
- **Verification**: `0` errors, `0` warnings, `0` `sorry`s, standard Lean axioms (`[propext, Classical.choice, Quot.sound]`).

## Source & Attribution

- **Title**: *Weakly turbulent solution to the Schrödinger equation on the two-dimensional torus with real potential decaying to zero at infinity*
- **Author(s)**: Ambre Chabert
- **Source**: [https://arxiv.org/abs/2305.15939](https://arxiv.org/abs/2305.15939) (latest arXiv record: [`arXiv:2305.15939v2`](https://arxiv.org/abs/2305.15939v2), 2024-04-10); DOI: [10.2140/apde.2025.18.2061](https://doi.org/10.2140/apde.2025.18.2061); Journal reference: Analysis & PDE 18 (2025) 2061-2080
- **Copyright**: Copyright © 2023–2024 Ambre Chabert (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2305_15939/` and `Papers/arxiv_2305_15939/**/*.lean`) and accompanying `README.md` are a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, lemmas, and theorems were translated into Lean 4 declarations with machine-checked proofs (and any formalization discrepancies recorded in `## Formalization Notes`). Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Highlights & Architectural Design

1. **Integer-Lattice Resonance Geometry & Infinite-Dimensional $(\mathcal{RFS})$ Reduction (`ResonantLattice.lean`, `ResonantSystemODE.lean`)**:
   - Formalized `gammaResPlus`, `gammaResMinus` with exact inner-product orthogonality characterizations (`mem_gammaResPlus_iff`, `mem_gammaResMinus_iff`) and constructed orthogonal mode families (`IsResonantFamily`, `exists_resonantFreqFamilies`, canonical `resM` / `resL` from `baseMode = ![10, 0]`) satisfying $(P_1)$–$(P_{10})$ and two-sided factorial bounds.
   - Lifted $(\mathcal{RFS})$ to a bounded skew-symmetric operator `rfsOp` on `lp (fun _ : Fin 2 → ℤ ↦ ℂ) 2`, proving exact $\ell^2$ norm conservation (`norm_rfs_eq_of_hasDerivWithinAt`), support invariance on $\Lambda' \cup \Sigma$ (`rfs_eq_zero_outside_support`), exact chain reduction (`rfs_hasDerivWithinAt_chain`), and an explicit nontrivial time-varying solution witness (`exists_nontrivial_rfs_chain_solution`).
2. **Matrix Exponential Energy-Transfer Cascade & Smooth Potential Decay (`MatrixTransfer.lean`, `SmoothProfile.lean`, `PotentialSobolev.lean`)**:
   - Identified `transferExpMat` with `NormedSpace.exp (T • transferMat)`, proved $\ell^2$ energy preservation and the exact finite-time energy-transfer Moves 1–3 (`transferExpMat_move1`, `transferExpMat_move2`, `transferExpMat_move3`), and resolved **Note 2** (`transferExpMat_move1_erratum_mismatch`, `potR_succ_def`).
   - Built $C^\infty$ plateau bumps `bumpUnit` from `Real.smoothTransition`, super-exponential weights `betaSeq k = |l_k|^{-|l_k|}`, stage schedule `stageTime`, real periodic physical potential `potentialPhys` (resolving **Note 1**), quotient-torus descent `potentialTorus`, and Sobolev potential curve `potentialSobolev s` satisfying `lim_{t → ∞} ‖iteratedDeriv m (potentialSobolev s) t‖ = 0` (`tendsto_norm_iteratedDeriv_potentialSobolev_zero`).
3. **Explicit Resonant Cascade & Oscillatory Forcing (`ResonantSolution.lean`)**:
   - Constructed the global $C^\infty$ cascade `(resP, resS)` and lattice solution `resA` solving $(\mathcal{RFS})$ with exact conserved $\ell^2$ norm `1`, established Remark 3.1's complex-exponential decomposition and integration-by-parts oscillatory bounds (`exists_norm_integral_resA_mul_potR_exp_le`), and repaired Section 4.2 active-mode localization (**Note 3**) via `activeModeFinset` (`card ≤ 6`, `resA_mul_potR_one_erratum_witness`).
4. **Modal-to-Sobolev & Classical Torus Schrödinger Bridge (`SchrodingerBridge.lean`)**:
   - Bridged arbitrary smooth weighted-$\ell^1$ solutions of $(\mathcal{FS})$ to `PeriodicBox.PeriodicBoxSobolev torusLen s` (`modalToSobolev`), $C^\infty$ $2\pi$-periodic physical-space functions (`modalToPhys`), and `Fin 2 → AddCircle (2 * Real.pi)` quotient-torus functions (`modalToTorus`), proving both the abstract equation `schrodinger_ode_modalToSobolev`, the classical PDE `classical_schrodinger_modalToPhys`, $L^2$ conservation, and Note 1 sign sensitivity (`classical_schrodinger_neg_potential_ne`).
5. **Backward Volterra Cauchy Scheme, Quantitative Asymptotics & Master Theorem 1.1 (`GrowthAsymptotics.lean`, `Perturbation.lean`, `PerturbationBounds.lean`, `TurbulentSolution.lean`)**:
   - Constructed backward-truncated Volterra solutions `pertTrunc N` via strongly continuous Banach fixed points in weighted $\ell^1(\mathbb{Z}^2, \mathbb{C})$, derived uniform Sobolev-weighted $\ell^1_r$ bounds and Cauchy estimates by retaining `potR (activePotIdx s) s` inside backward Grönwall integrals (resolving **Notes 4 & 5a**), and passed to the global perturbation `pertC` and full solution `fullA = resA + pertC`.
   - Proved the master Theorem 1.1 (`exists_weakly_turbulent_schrodinger_solution`) exhibiting global $C^\infty$ periodic solutions (`turbulentSolPhys`, `turbulentSolSobolev`, `turbulentSolTorus`) with conserved $L^2$ norm `2 * π`, unbounded $H^s$ growth, quantitative logarithmic lower bounds (`c * (log t)^{s(1-δ)} ≤ ‖u(t)‖_{H^s}` on `t ≥ exp 1` and on `t > 1` for `0 < δ ≤ 1`, resolving **Note 5b**), and quantitative subpolynomial potential decay (Eq. (5.16)).

## Source-to-Lean Correspondence

All paper declarations reside in `namespace Papers.arxiv_2305_15939`.

| Paper Item (`arXiv:2305.15939v2`) | Primary Lean Module(s) | Key Declarations (`Papers.arxiv_2305_15939.*`) |
|:--- |:--- |:--- |
| Sec. 1.1 (Theorem 1.1, Eqs. (1.1)–(1.4)) | `PotentialSobolev.lean`, `SchrodingerBridge.lean`, `TurbulentSolution.lean` | `exists_weakly_turbulent_schrodinger_solution`, `turbulentSolPhys`, `turbulentSolSobolev`, `turbulentSolTorus`, `classical_schrodinger_turbulentSolPhys` |
| Sec. 2.1 (Eqs. (2.1)–(2.2), $(\mathcal{FS})$, $(\mathcal{RFS})$, $\ell^2$ conservation) | `ResonantLattice.lean`, `ResonantSystemODE.lean`, `SchrodingerBridge.lean` | `rfsOp`, `re_inner_rfsOp_eq_zero`, `norm_rfs_eq_of_hasDerivWithinAt`, `schrodinger_ode_modalToSobolev`, `classical_schrodinger_modalToPhys` |
| Sec. 2.2 (Lemma 2.1 resonance characterization) | `ResonantLattice.lean` | `gammaResPlus`, `gammaResMinus`, `mem_gammaResPlus_iff`, `mem_gammaResMinus_iff` |
| Sec. 2.3 (Lemma 2.2, Lemma 2.3 support & Eq. (2.4)) | `ResonantLattice.lean`, `ResonantSystemODE.lean` | `IsResonantFamily`, `exists_resonantFreqFamilies`, `resM`, `resL`, `rfsStepZeroOutside`, `rfs_eq_zero_outside_support`, `rfs_hasDerivWithinAt_chain` |
| Sec. 3.1 (3-mode ODE, $\exp(T A)$, Moves 1–3) | `MatrixTransfer.lean` | `transferMat`, `transferExpMat`, `exp_smul_transferMat`, `transferExpMat_move1`, `transferExpMat_move2`, `transferExpMat_move3`, `transferExpMat_move1_erratum_mismatch` |
| Sec. 3.2–3.3 (Explicit $r_k$, $T_n$, cascade $(p_k, s_k)$, Remark 3.1) | `SmoothProfile.lean`, `ResonantSolution.lean` | `bumpUnit`, `holdTime`, `stageTime`, `potR`, `resP`, `resS`, `resA`, `res_stageTime`, `hasDerivAt_resA`, `sum_norm_resA_sq` |
| Sec. 3.4 ($\beta_k = \lvert l_k \rvert^{-\lvert l_k \rvert}$, Sobolev decay of $V$) | `SmoothProfile.lean`, `PotentialSobolev.lean` | `betaSeq`, `activePotIdx`, `potV`, `potentialPhys`, `potentialSobolev`, `tendsto_norm_iteratedDeriv_potentialSobolev_zero` |
| Sec. 4.1–4.2 (Eq. (4.3), active modes $E_k$, oscillatory IBP) | `ResonantLattice.lean`, `ResonantSolution.lean`, `Perturbation.lean` | `activeModeFinset`, `resA_mul_potR_eq_zero_of_notMem_activeModeFinset`, `resA_mul_potR_one_erratum_witness`, `exists_norm_integral_resA_mul_potR_exp_le`, `pertForcing`, `exists_tsum_sobolevWeight_integral_pertForcing_le` |
| Sec. 4.3–4.4 (Backward Volterra $c^N$, Grönwall $\ell^1_r$ bounds) | `Perturbation.lean`, `PerturbationBounds.lean` | `pertTrunc`, `pertTruncWeightedLP`, `hasDerivAt_pertTrunc`, `integral_potR_activePotIdx_stage`, `exists_norm_pertTruncWeightedLP_le`, `tendsto_betaSeq_sq_mul_stageTime_sub_atTop` |
| Sec. 5.1–5.2 (Cauchy limit $c^N \to c$, $b = a + c$, unbounded $H^s$ growth) | `PerturbationBounds.lean`, `TurbulentSolution.lean` | `exists_norm_pertTruncWeightedLP_sub_le`, `pertC`, `fullA`, `hasDerivAt_fullA`, `norm_turbulentSolSobolev_zero`, `tendsto_norm_turbulentSolSobolev_atTop`, `tendsto_erratum_five_gronwall_rhs_atTop` |
| Sec. 5.3–5.4 (Quantitative growth rate Eq. (5.12) & decay rate Eq. (5.16)) | `GrowthAsymptotics.lean`, `TurbulentSolution.lean` | `exists_norm_turbulentSolSobolev_ge_log_rpow_atTop`, `exists_norm_turbulentSolSobolev_ge_log_rpow`, `exists_norm_iteratedDeriv_potentialSobolev_le_subpoly`, `tendsto_rpow_mul_exp_subpoly_atTop`, `erratum_five_turbulentSolSobolev_counterexample` |

## Formalization Notes

Statement discrepancies and formalization notes discovered while formalizing
`main.tex` (`arXiv:2305.15939v2`; Ambre Chabert, *Weakly turbulent
solution to the Schrödinger equation on the two-dimensional torus with real potential decaying to
zero at infinity*) are documented below, each with its exact source location, mathematical
explanation, compiling Lean 4 witness satisfying all standing and local hypotheses, and
amended theorem(s) in `namespace Papers.arxiv_2305_15939`.

### 1. Spurious Minus Sign in $V(t, x)$ (Section 2.1, Eq. (2.2) vs. $(\mathcal{FS})$ & Section 1.1, Eq. (1.1))

1. **Source location**:
   - `main.tex` (`arXiv:2305.15939v2`), Section 2.1, Eq. (2.2) (line 162), compared against $(\mathcal{FS})$ (line 167) and Section 1.1, Eq. (1.1) and Theorem 1.1 / Eq. (1.2) (lines 88–90 & 95–98).
2. **Explanation**:
   Eq. (2.2) writes
   $$
   V(t, x) = -\sum_{n \in \mathbb{Z}^2} 2 v_n(t) \sin(|n|^2 t) e^{i n \cdot x}
   $$
   with real even coefficients $v_{-n} = v_n$, while Eq. (1.1) (and Theorem 1.1, Eq. (1.2)) requires $i\partial_t u = -\Delta u + V u$ and line 167 specifies the interaction-picture ODE $(\mathcal{FS})$ as
   $$
   \partial_t a_n = \sum_{m \in \mathbb{Z}^2} a_m(t) v_{n-m}(t)\left(e^{-i\omega_{m,n}^+ t} - e^{-i\omega_{m,n}^- t}\right),
   $$
   where $\omega_{m,n}^\pm = |m|^2 \pm |m-n|^2 - |n|^2$. Differentiating $u(t,x) = \sum_n a_n(t) e^{i(n\cdot x - |n|^2 t)}$ gives $i\partial_t u + \Delta u = i \sum_n \partial_t a_n(t) e^{i(n\cdot x - |n|^2 t)}$. Matching this with $+V u$ (and using $2\sin(\theta) = -i(e^{i\theta} - e^{-i\theta})$ so $-i \cdot 2\sin(|n-m|^2 t) e^{i(|n|^2 - |m|^2)t} = -(e^{-i\omega_{m,n}^+ t} - e^{-i\omega_{m,n}^- t})$) yields a sign $-1$ in $(\mathcal{FS})$ when Eq. (2.2)'s leading minus sign is kept, whereas omitting Eq. (2.2)'s minus sign gives $(\mathcal{FS})$ verbatim. Thus `turbulentSolPhys` (constructed from a solution `fullA` to $(\mathcal{FS})$) solves $i\partial_t u = -\Delta u + V u$ with the positive-sign potential `potentialPhys` and strictly fails the negated-potential PDE at every $(t, x)$ where both $V(t,x) \ne 0$ and $u(t,x) \ne 0$.
3. **Compiling Lean witnesses**:
   - `Papers.arxiv_2305_15939.classical_schrodinger_neg_potential_ne` (`Papers/arxiv_2305_15939/SchrodingerBridge.lean`)
   - `Papers.arxiv_2305_15939.turbulentSolPhys_neg_potential_witness` (`Papers/arxiv_2305_15939/TurbulentSolution.lean`, exhibiting concrete $(t, x)$ with $t \in [1, 2]$, `potentialPhys t x ≠ 0`, `turbulentSolPhys t x ≠ 0`, and failure of $i\partial_t u = -\Delta_x u - V u$)
4. **Amended theorems**:
   Omitting the leading minus sign in `potentialPhys` and `potentialSobolev` (`Papers/arxiv_2305_15939/PotentialSobolev.lean`) restores exact agreement between $(\mathcal{FS})$ and $i\partial_t u = -\Delta u + V u$:
   - `Papers.arxiv_2305_15939.schrodinger_ode_modalToSobolev`, `Papers.arxiv_2305_15939.classical_schrodinger_modalToPhys` (`SchrodingerBridge.lean`)
   - `Papers.arxiv_2305_15939.schrodinger_ode_turbulentSolSobolev`, `Papers.arxiv_2305_15939.classical_schrodinger_turbulentSolPhys`, and `Papers.arxiv_2305_15939.exists_weakly_turbulent_schrodinger_solution` (`TurbulentSolution.lean`)

---

### 2. Factor-of-2 Coefficient and Time-Shift Discrepancy in Recursive Move 1 Potential (Section 3.3.2, Eq. (3.20) vs. Section 3.3.1, Eq. (3.13) & Section 3.1.1)

1. **Source location**:
   - `main.tex` (`arXiv:2305.15939v2`), Section 3.3.2, Eq. (3.20) (lines 676–682), compared against Section 3.1.1 (Move 1, line 382) and Section 3.3.1, Eq. (3.13) (lines 579–586).
2. **Explanation**:
   Move 1 (Section 3.1.1, line 382) requires total integral $\int \phi = \frac{7\pi}{4\sqrt{2}}$ to propagate $(1/2, -1/\sqrt{2}, 1/2)^T$ to $(1/\sqrt{2}, 0, 1/\sqrt{2})^T$ (annihilating $p_n$). In Stage $0$ (Eq. (3.13)), $r_0$ uses $\frac{7\pi}{4\sqrt{2}\alpha} \beta_0 \phi(t)$, whose integral over $[0, t_0 + 2]$ (with $t_0 = \alpha(\beta_0^{-1} - 2)$) equals $\frac{7\pi}{4\sqrt{2}}$. In the recursive Stage $n$ (Eq. (3.20)), the text prints
   $$
   r_n(t) = \frac{7\pi}{8\sqrt{2}\alpha} \beta_n \phi(t),
   $$
   which both loses a factor of $2$ in the amplitude ($\frac{7\pi}{8\sqrt{2}\alpha}$ instead of $\frac{7\pi}{4\sqrt{2}\alpha}$) and omits the time shift $t - T_n$. With $\frac{7\pi}{8\sqrt{2}\alpha}$, the integral over $[T_n, T_n + 2 + t_n]$ equals $\frac{7\pi}{8\sqrt{2}}$; applying $\exp\bigl(\frac{7\pi}{8\sqrt{2}} A\bigr)$ to `(1/2, -1/√2, 1/2)` produces a strictly nonzero middle coordinate $\frac{1}{2}(\sqrt{2+\sqrt{2}} - \sqrt{2-\sqrt{2}})/2 \ne 0$, failing the Move 1 target (Eq. (3.21)).
3. **Compiling Lean witness**:
   - `Papers.arxiv_2305_15939.transferExpMat_move1_erratum_mismatch` (`Papers/arxiv_2305_15939/MatrixTransfer.lean`, proving `(transferExpMat (7 * Real.pi / (8 * Real.sqrt 2))).mulVec move1Init ≠ move1Target`)
4. **Amended theorems**:
   Define `potR (n + 1)` on `[stageTime (n + 1), midTime1 (n + 1)]` with the time-shifted bump `bumpUnit (stageTime (n + 1)) (midTime1 (n + 1))` and amplitude `(7 * Real.pi / (2 * Real.sqrt 2)) * betaSeq (n + 1)` (matching $\alpha = \frac{1}{2}$ in `(7π / (4√2 α)) β`):
   - `Papers.arxiv_2305_15939.potR_succ_def` and `Papers.arxiv_2305_15939.integral_potR_substep1` (`Papers/arxiv_2305_15939/SmoothProfile.lean`)
   - `Papers.arxiv_2305_15939.transferExpMat_move1` (`MatrixTransfer.lean`) and `Papers.arxiv_2305_15939.res_substep1` (`ResonantSolution.lean`)

---

### 3. Active-Mode Support Leakage in Section 4.2 Localization (Section 4.2, Eqs. (4.6)–(4.7))

1. **Source location**:
   - `main.tex` (`arXiv:2305.15939v2`), Section 4.2, lines 830 and 839 (Eqs. (4.6)–(4.7), and formula on line 813).
2. **Explanation**:
   Line 830 claims that $a_n(s) v_{l_k}(s) = 0$ whenever
   $$
   n \notin E_k := \{m_k,\; m_k - l_k,\; m_{k+1},\; m_{k+1} - l_{k+1},\; m_{k+2}\}.
   $$
   This holds for $k = 0$, but fails for every $k \ge 1$. Indeed, by the recursive construction in Section 3.3.2 (Eqs. (3.22)–(3.23)), $r_k(s) = v_{l_k}(s)$ is already active during Substep 2 of Stage $k - 1$ ($s \in (\mathrm{midTime1}(k-1), \mathrm{midTime2}(k-1))$), in order to perform Move 2 on $(p_k, p_{k-1}, s_{k-1})$ while $s_{k-1}(s) = a_{m_{k-1}-l_{k-1}}(s) = \frac{1}{\sqrt{2}} \ne 0$. Hence at $m = m_{k-1} - l_{k-1} \notin E_k$, the product $a_m(s) r_k(s)$ is strictly nonzero on that open interval (and $m \pm l_k$ contribute to the non-resonant forcing).
   (In addition, line 830 swaps the roles of indices $m, n$ relative to line 813, and Eq. (4.7) on line 839 prints $T_n$ instead of the truncation horizon $T_N$.)
3. **Compiling Lean witness**:
   - `Papers.arxiv_2305_15939.resA_mul_potR_one_erratum_witness` (`Papers/arxiv_2305_15939/ResonantSolution.lean`, proving `∃ σ, resM 0 - resL 0 ∉ finsetE resM resL 1 ∧ resA (resM 0 - resL 0) σ * (potR 1 σ : ℂ) ≠ 0` at `σ = midTime1 0 + 1`)
4. **Amended theorems**:
   Enlarge $E_k$ by the single missed secondary mode from Stage $k - 1$ for $k \ge 1$, defining `activeModeFinset k := finsetE resM resL k ∪ (if k = 0 then ∅ else {resM (k - 1) - resL (k - 1)})` (uniform cardinality $\le 6$):
   - `Papers.arxiv_2305_15939.activeModeFinset`, `Papers.arxiv_2305_15939.card_activeModeFinset_le`, and `Papers.arxiv_2305_15939.resA_mul_potR_eq_zero_of_notMem_activeModeFinset` (`Papers/arxiv_2305_15939/ResonantSolution.lean`)
   - `Papers.arxiv_2305_15939.exists_tsum_sobolevWeight_integral_pertForcing_le` (`Papers/arxiv_2305_15939/Perturbation.lean`)

---

### 4. Stage-Length Misestimate in Section 4.4 Integrability Step (Section 4.4, Eqs. (4.15)–(4.18))

1. **Source location**:
   - `main.tex` (`arXiv:2305.15939v2`), Section 4.4, Eqs. (4.15)–(4.18) (lines 913–928, specifically Eqs. (4.16)–(4.17) on lines 920–925).
2. **Explanation**:
   In Eq. (4.5) / Eq. (4.15), the backward Grönwall bound involves $\int_t^{T_N} \alpha(s) \beta(s) e^{C(k(s)+1)}\,ds$ with $\alpha(s) \le C \beta_{k(s)}$ and $\beta(s) = 4 r_{l(s)}(s)$. Eq. (4.16) bounds $r_{l(s)}(s) \le C \beta_{l(s)} \le C \beta_{k(s)}$ pointwise before integrating, replacing $\beta(s)$ by $\beta_{k(s)}$, and line 923 asserts that $\{s : k(s) = k\}$ has length $l_k$ with "$l_k \beta_k$ constant" to pass to Eq. (4.17), $\sum_{k \ge k(t)} \beta_k e^{C k}$.
   In fact, on $[T_k, T_{k+1}]$, Stage $k$ includes Substep 2 of hold length $t_{k+1} = \alpha(\beta_{k+1}^{-1} - 2)$, so the true stage length satisfies
   $$
   T_{k+1} - T_k = 6 + 2 t_k + t_{k+1} \ge (2 \beta_{k+1})^{-1} \gg \beta_k^{-1}.
   $$
   Because $\beta_{k+1} \le |l_k|^{-1} \beta_k$ (and indeed $\beta_{k+1} \ll \beta_k^p$ for every $p$), multiplying $\beta_k^2$ (or even $\beta_k$) by the true length $T_{k+1} - T_k$ diverges to $+\infty$ as $k \to \infty$, so neither the constancy of $l_k \beta_k$ nor the step from Eq. (4.16) to Eq. (4.17) holds as stated.
3. **Compiling Lean witnesses**:
   - `Papers.arxiv_2305_15939.tendsto_betaSeq_sq_mul_stageTime_sub_atTop` (`Papers/arxiv_2305_15939/PerturbationBounds.lean`)
   - `Papers.arxiv_2305_15939.tendsto_betaSeq_mul_stageTime_sub_atTop` (`Papers/arxiv_2305_15939/PerturbationBounds.lean`)
4. **Amended theorems**:
   Retain the exact amplitude $r_{l(s)}(s)$ (`potR (activePotIdx s) s`) inside the Grönwall integral instead of replacing it pointwise by $\beta_{k(s)}$, and use the uniform constant stage-integral bound $\int_{T_k}^{T_{k+1}} r_{l(s)}(s)\,ds \le \int_{T_k}^{T_{k+1}} (r_k(s) + r_{k+1}(s))\,ds \le \frac{13\pi}{4\sqrt{2}}$:
   - `Papers.arxiv_2305_15939.integral_potR_add_succ_stage` (`SmoothProfile.lean`)
   - `Papers.arxiv_2305_15939.integral_potR_activePotIdx_stage` (`PerturbationBounds.lean`)
   - `Papers.arxiv_2305_15939.exists_norm_pertTruncWeightedLP_le` and `Papers.arxiv_2305_15939.exists_tsum_sobolevWeight_norm_pertTrunc_le` (`PerturbationBounds.lean`)

---

### 5. Divergent Backward-Grönwall Cauchy Bound (Section 5.1, Eqs. (5.1)–(5.2)) and $t > 1$ Domain for $\delta > 1$ (Section 5.3, Eq. (5.12); Section 5.4, Eq. (5.14))

#### 5a. Section 5.1 Cauchy Grönwall Upper Bound (Eqs. (5.1)–(5.2), lines 964–967)

1. **Source location**:
   - `main.tex` (`arXiv:2305.15939v2`), Section 5.1, Eqs. (5.1)–(5.2) (lines 964–967).
2. **Explanation**:
   Applying backward Grönwall (Eq. (5.1)) to $c^M - c^N$ with $\beta(s) = 4 r_{l(s)}(s)$ gives
   $$
   \|(c^M - c^N)(t)\|_{\ell^1} \le C \beta_{N-1} e^{C(N-1)} \left(1 + \int_t^{T_N} r_{l(s)}(s) \exp\left(\int_t^s \beta(\sigma)\,d\sigma\right) ds\right).
   $$
   Just as in Note 4, Eq. (5.2) replaces $r_{l(s)}(s)$ inside the outer integral by $\beta_{k(s)}$ and claims the resulting expression
   $$
   R_N(t) := \beta_{N-1} e^{C(N-1)} \left(1 + \int_t^{T_N} \beta_{k(s)} e^{C k(s)}\,ds\right)
   $$
   decays to $0$ as $N \to \infty$ (line 967). For every fixed $t \in \mathbb{R}$ and $C > 0$, once $T_{N-1} \ge t$, the final stage $[T_{N-1}, T_N]$ alone satisfies $\int_{T_{N-1}}^{T_N} \beta_{N-1} e^{C(N-1)}\,ds \ge \beta_{N-1} (T_N - T_{N-1})$, whence $R_N(t) \ge \beta_{N-1}^2 (T_N - T_{N-1}) \to +\infty$ as $N \to \infty$.
3. **Compiling Lean witness**:
   - `Papers.arxiv_2305_15939.tendsto_erratum_five_gronwall_rhs_atTop` (`Papers/arxiv_2305_15939/TurbulentSolution.lean`, proving `Tendsto ... atTop atTop` for all `t : ℝ` and `C > 0`)
4. **Amended theorems**:
   Retain `potR (activePotIdx s) s` inside the outer Grönwall integral and apply `integral_potR_activePotIdx_stage` / `integral_potR_activePotIdx_le`:
   - `Papers.arxiv_2305_15939.exists_norm_pertTruncWeightedLP_sub_le`, `Papers.arxiv_2305_15939.exists_tsum_sobolevWeight_norm_pertTrunc_sub_le` (`PerturbationBounds.lean`)
   - `Papers.arxiv_2305_15939.exists_norm_pertCWeightedLP_sub_pertTruncWeightedLP_le` and `Papers.arxiv_2305_15939.exists_norm_pertCWeightedLP_le` (`TurbulentSolution.lean`)

#### 5b. Unconditional $t > 1$ Domain for $\delta > 1$ in Quantitative Lower Bounds (Eqs. (5.12) & (5.14))

1. **Source location**:
   - `main.tex` (`arXiv:2305.15939v2`), Section 5.3, Eq. (5.12) (lines 1040–1044, `for t > 1`) and Section 5.4, Eq. (5.14) (lines 1056–1060).
2. **Explanation**:
   While Theorem 1.1 (Eq. (1.3), lines 99–101) correctly states the growth rate as $t \to \infty$, line 1040 / Eq. (5.12) asserts $\|u(t)\|_{H^s} \ge c_{\delta,s} (\log t)^{s(1-\delta)}$ for *all* $\delta > 0$, $s > 0$, and *all* $t > 1$, and Eq. (5.14) similarly omits a $t \ge e$ / $\delta \le 1$ restriction on $|l_{k(t)}| \ge c_\delta (\log t)^{1-\delta}$. Whenever $\delta > 1$ and $s > 0$, $(\log t)^{1-\delta} \to +\infty$ and $(\log t)^{s(1-\delta)} \to +\infty$ as $t \to 1^+$, whereas `t ↦ ‖turbulentSolSobolev s t‖` is continuous (hence bounded on $[1, 2]$) and `activePotIdx t ≤ 1` for $t \in [0, 2]$ (since $T_1 > 2$), so `|l_{k(t)}| ≤ |l_1|` is bounded on $(1, 2]$. No positive constants $c_{\delta,s}$ or $c_\delta$ can make either inequality hold for all $t > 1$ when $\delta > 1$.
3. **Compiling Lean witnesses**:
   - `Papers.arxiv_2305_15939.erratum_five_turbulentSolSobolev_counterexample` (`Papers/arxiv_2305_15939/TurbulentSolution.lean`)
   - `Papers.arxiv_2305_15939.erratum_five_resL_activePotIdx_counterexample` (`Papers/arxiv_2305_15939/TurbulentSolution.lean`)
4. **Amended theorems**:
   The estimates hold unconditionally for *all* $\delta > 0$ on $t \ge e$ (`Real.exp 1`), and on the full domain $t > 1$ under the sharp hypothesis $0 < \delta \le 1$:
   - `Papers.arxiv_2305_15939.exists_norm_turbulentSolSobolev_ge_log_rpow_atTop` (`t ≥ exp 1`, all `δ > 0`) and `Papers.arxiv_2305_15939.exists_norm_turbulentSolSobolev_ge_log_rpow` (`t > 1`, `0 < δ ≤ 1`, `TurbulentSolution.lean`)
   - `Papers.arxiv_2305_15939.exists_normZ_resL_activePotIdx_ge_log_rpow_atTop` (`t ≥ exp 1`, all `δ > 0`) and `Papers.arxiv_2305_15939.exists_normZ_resL_activePotIdx_ge_log_rpow` (`t > 1`, `0 < δ ≤ 1`, `GrowthAsymptotics.lean`)

---

### 6. Minor Typographical and Convention Clarifications

The following items record minor notation slips or implicit quantitative choices in `main.tex` that are resolved directly without weakening any mathematical statement:

1. **Canonical base mode `m_0 = (10, 0)` vs. `(1, 0)` (`main.tex`, ll. 285 & 864)**:
   Line 285 gives `(1, 0)` as an illustrative choice for `m_0`, while line 864 remarks that `|m_0|` should be chosen larger so every oscillating frequency satisfies `|f| < 1/2`. `ResonantLattice.lean` proves `exists_resonantFreqFamilies` for *arbitrary* nonzero `m₀ ≠ 0` and instantiates the canonical cascade on `baseMode = ![10, 0]` (`normZ (resL k) ≥ 20`, ensuring `betaSeq k < 1 / 1000` and `|f| < 1/2` unconditionally).
2. **Lemma 2.3 Case (i) index typo (`main.tex`, l. 264)**:
   Line 264 prints $n - m_k = l_k$ instead of $n - m_k = l_{k'}$ before citing $(P_8)$; `rfsStepZeroOutside` (`ResonantLattice.lean`) proves the exact step using $l_{k'}$.
3. **Factorial step constant $C'$ (`main.tex`, l. 305)**:
   Line 305 writes $C' = \sqrt{C + 1}$ in $|m_{n+1}| \le C' n |m_n|$ (strictly $\sqrt{1 + C^2(n+1)^2} |m_n|$). `ResonantLattice.lean` establishes explicit universal exponential-factorial bounds `18 ^ 2 * normZ m₀` in `exists_resonantFreqFamilies` and `(3240) ^ n` in `normZ_resM_le_factorial`, `normZ_resL_le_factorial`.
4. **Minor formula typos in Sections 3–5 (`main.tex`, ll. 637, 813, 942, 961, 1071)**:
   - Line 637: prints `k ≠ 1` in place of `k ≠ 0` for Substep 3 of Stage 0 (`potR_zero_def` in `SmoothProfile.lean`).
   - Lines 813 & 942: print `e^{+i ω s}` instead of `e^{-i ω s}` matching lines 805–806 (`pertForcing` in `Perturbation.lean`, `pertTrunc_sub_eq_sub_integral` in `PerturbationBounds.lean`).
   - Line 961: prints `∫_s^t` instead of `∫_t^s` (`t ≤ s`).
   - Eq. (5.16) (line 1071): prints an unmatched closing parenthesis `exp( - (log(t))^{1 - δ}) log(log(t)))`, formalized in `exists_norm_iteratedDeriv_potentialSobolev_le_subpoly` (`GrowthAsymptotics.lean`) as `C * Real.exp (-(Real.log t) ^ (1 - δ) * Real.log (Real.log t))` (and likewise in Eq. (5.15) on line 1053 where the exponent uses `M_{m,s} - |l_{k(t)}|`).
