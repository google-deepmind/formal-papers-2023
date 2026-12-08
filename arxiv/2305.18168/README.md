# Formalization of `arXiv:2305.18168v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Umpon Jairuk and Sikarin Yoo-Kong, *One-parameter discrete-time Calogero-Moser system* (`arXiv:2305.18168v2`).

All formalized declarations compile without `sorry` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms. Where certain statements of the preprint do not extend to general non-rigid solutions of the one-parameter discrete-time Calogero–Moser equation of motion, this formalization proves the definitions, algebraic/analytic derivations, sharp amended formulations (for minor discrepancies in `\label{OCM27}`, `main.tex:843`, and `\label{OCM160}`, documented with counterexamples where applicable in `## Formalization Notes`), standing-hypothesis non-vacuity witnesses, and explicit standard-Lean-axioms counterexamples, while omitting downstream corollaries that rely on those statements (documented below and in `## Formalization Notes`).

## Formalization Notes

This note documents mathematical discrepancies between the compiled LaTeX source (`main.tex`, `arXiv:2305.18168v2`) of Umpon Jairuk and Sikarin Yoo-Kong, *One-parameter discrete-time Calogero-Moser system*, and the verified Lean 4 statements in `Papers.arxiv_2305_18168`. The preprint `main.tex` states its results as numbered display equations rather than `\begin{proposition}`/`\begin{theorem}` environments. Every counterexample and disproof below is proved without `sorry` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on genuine matrix/real/complex carriers satisfying all standing and local assumptions of the paper.

### 1. Non-Equivalence of Lax Compatibility and Confirmation of Non-Conservation of `Tr(L_λ^2)` (Sections 2 & 4, `main.tex:513–516, 681`)

- **Source statement**: Section 2 (`\label{OCM21}`, `main.tex:513–514`, which carries `\nn` on both lines; Eq. `(2.2a)` is `\label{OCM22}` at `main.tex:516`) derives the one-parameter discrete-time equation of motion `\label{OCM27}` from `L̃_λ M = M L_λ` (via equal separation constants `p` in Eqs. `(2.2d)` `\label{OCM25}` and `(2.2e)` `\label{OCM26}`), without asserting the converse. In Section 4 (`main.tex:681`), the authors explicitly note that `L_λ` is a fake Lax matrix that fails to generate conserved quantities `(1 / n!) Tr(L_λ^n)`.
- **Formalized checks**:
  - `Papers.arxiv_2305_18168.oneParamDiscreteCM_nonvacuous` exhibits the valid non-rigid `N = 2`, `λ = 3` trajectory `x(-1) = ![-2, 3]`, `x(0) = ![0, 1]`, `x(1) = ![-3, 4]` satisfying `oneParamDiscreteCMEq`, distinct particle positions, nonzero denominators, and invertible `temporalLaxMatrix`.
  - `Papers.arxiv_2305_18168.oneParamDiscreteCM_lax_compat_false` establishes non-equivalence (failure of the unasserted converse of Section 2's forward derivation) by showing `L̃_λ * M ≠ M * L_λ` on this trajectory.
  - `Papers.arxiv_2305_18168.oneParamDiscreteCM_trace_sq_not_conserved` and `Papers.arxiv_2305_18168.fakeLax_trace_sq_nonconserved_corollary` confirm `main.tex:681` at `n = 2`, showing `(L_λ^2).trace` takes distinct values (`7/72`, `17/36`, `31/180`) at `n = -1, 0, 1`.

### 2. Sign Discrepancies in Equations `\label{OCM27}` and `\label{OCM37}` (Section 2, `main.tex:541, 581`)

- **Source statement**: Eqs. `(2.2f)` (`\label{OCM27}`, `main.tex:541`) and `(2.3f)` (`\label{OCM37}`, `main.tex:581`) print a minus sign between the two `λ`-shifted terms: `(x_i - x_k + λ)⁻¹ - (x_i - x_k - λ)⁻¹`.
- **Note**: Subtracting `(2.2d)` from `(2.2e)` (or `\label{OCM35}` from `\label{OCM36}`) produces `+`: `(x_i - x_k + λ)⁻¹ + (x_i - x_k - λ)⁻¹`. With the printed `-` sign, the diagonal `k = i` term equals `2 / λ ≠ 0` instead of cancelling, and the `λ → 0` limit fails to converge to `standardDiscreteCMEq`.
- **Repair & Counterexample**:
  - `oneParamDiscreteCMEq` uses `+` (matching the derivation `lax_compat_twoStep_imp_oneParamDiscreteCM`, the Euler–Lagrange equivalence `discreteEulerLagrange_iff_oneParamDiscreteCM`, and the `λ → 0` limit `tendsto_oneParamDiscreteCM_zero`).
  - `Papers.arxiv_2305_18168.ocm27_literal_counterexample` proves that on the valid `N = 2`, `λ = 3` trajectory `x(0) = ![0, 1]`, `x(1) = ![-3, 4]`, `x(-1) = ![-2, 3]` of `oneParamDiscreteCM_nonvacuous`, `oneParamDiscreteCMEq` holds while the literal `-` expression evaluates to `-7 / 6 ≠ 0` at `i = 0`.
  - Note also minor typographical slips in Section 2: `main.tex:516, 558` print `E_{k\ell}` instead of `E_{i\ell}` on the RHS, and `main.tex:556` prints `M` instead of `N` in `\wh{L_λ} M = M L_λ`.

### 3. Sign Discrepancies in Corner Equations `\label{OCM42}` and `\label{OCM43}` (Section 2, `main.tex:602, 607`)

- **Source statement**: Eq. `(2.4c)` (`\label{OCM42}`, `main.tex:602`) writes `p - q = ∑_k ((x_i - xut_k)⁻¹ - (x_i - xuh_k)⁻¹)`, and Eq. `(2.4d)` (`\label{OCM43}`, `main.tex:607`) writes `∑_k ((x_i - xt_k)⁻¹ + (x_i - xut_k)⁻¹) = ∑_k ((x_i - xh_k)⁻¹ - (x_i - xuh_k)⁻¹)`.
- **Note**: Subtracting `\label{OCM35}` (`= q`) from `\label{OCM25}` (`= p`) yields `q - p`, not `p - q`; adding `\label{OCM41}` (`= p - q`) and the repaired `\label{OCM42}` (`= q - p`) yields `+` on the RHS of `\label{OCM43}`, matching the difference of `\label{OCM27}` and `\label{OCM37}`. The literal pair `\label{OCM41}` and `\label{OCM42}` together with the two equations of motion forces `p = q` (`literal_corner_eqs_force_param_eq`).
- **Repair & Counterexample**:
  - `backwardCornerEq_of_separationParams`, `repaired_corner_compat`, and `oneParamDiscreteCMEq_compat` formalize the amended identities.
  - `Papers.arxiv_2305_18168.ocm42_ocm43_literal_counterexample` provides an explicit `N = 2`, `λ = 3` configuration `x = ![0, 1]`, `xt = ![-2, -3]`, `xut = ![3, 4]` (`p = 17 / 12`) and `xh = ![3, 4]`, `xuh = ![-2, -3]` (`q = 0`) satisfying all four step equations `\label{OCM25}`, `\label{OCM36}` and both equations of motion, for which literal `\label{OCM42}` and literal `\label{OCM43}` both fail at `i = 0`.

### 4. Unscaled `λ → 0` Behavior and Print Typos of Rational RS Equations `(1.2)` and `(1.4)` (Section 1, `main.tex:403–405, 416–418`)

- **Source statement**: Eq. `(1.2)` (`main.tex:403`) states the continuous-time RS expression without `= 0` and without `j ≠ i`, and states that `\lambda → 0` recovers Eq. `(1.1)`; Eq. `(1.4)` (`main.tex:416`) states the discrete-time RS equation (printing `jk ≠ i` under `\prod` instead of `j ≠ i`) and states that `\lambda → 0` recovers Eq. `(1.3)` (`main.tex:418`).
- **Discrepancy & Scaling Confirmation**:
  - Besides the print typos (missing `= 0` and `j ≠ i` in Eq. `(1.2)`, and `jk ≠ i` in Eq. `(1.4)`), holding particle velocities/positions unrescaled as `λ → 0` does not recover CM interaction terms: `tendsto_continuousRationalRS_zero` and `continuousRationalRS_unscaled_limit_free` confirm that holding fixed `(x, dx, ddx)` in `continuousRationalRSEq` forces `ddx i = 0` as `λ → 0` along `𝓝[≠] 0`.
  - Similarly, `Papers.arxiv_2305_18168.tendsto_discreteRationalRS_unscaled_zero` confirms that on the fixed non-colliding `N = 2` trajectory `x = ![0, 1]`, `xt = ![-10, 9/2]`, `xut = ![15/26, 90/13]` of `standardDiscreteCMEq` (Eq. `(1.3)`), the Eq. `(1.4)` LHS tends to `1` along `𝓝[≠] 0` while its RHS tends to `10 / 11 ≠ 1` at `i = 0` and `-2 / 3 ≠ 1` at `i = 1`, confirming that `(xt, xut)` must be rescaled with `λ` as `λ → 0`.

### 5. `M̂_RS N_RS = Ñ_RS M_RS` and Universal Closure (Section 3, `main.tex:445–448, 649–655`)

- **Source statement**: Section 3 asserts that `M_RS` and `N_RS` satisfy Eq. `(3.7)` (`\label{OCM77}`, `M̂_RS N_RS = Ñ_RS M_RS`, `main.tex:649` — formatted as display Eq. `(3.7)` rather than a `\begin{prop}` environment, referenced as Proposition 3.7 at `main.tex:649`) and deduces Eq. `(3.8)` (`main.tex:653`) and the Lagrangian closure relation Eq. `(1.10)` (`\label{OCM78}`, `main.tex:655`, `main.tex:445–448`).
- **Note**:
  1. Appendix A's auxiliary squares `h_i^2, h̃_i^2` depend on each directed edge `(x, x̃)` rather than solely on vertices, cannot all be real positive at `N = 2` (`rsAuxSq_rsAuxNextSq_not_all_pos_fin_two`; in general for `N ≥ 1` via `∑_i h_i^2 + ∑_i h̃_i^2 = 0`, Section 9), and even over `ℂ` allowing arbitrary edge-weight functions `(h_edge, ht_edge)` solving all eight `rsAuxSq` / `rsAuxNextSq` plaquette equations, Eq. `(3.7)` fails on genuine `OCM4`-compatible non-rigid `oneParamDiscreteCMEq` plaquettes (`rsTemporalMatrix_OCM77_false`).
  2. Universal Lagrangian closure Eq. `(1.10)` fails on genuine `OCM4`-compatible non-rigid plaquettes satisfying `oneParamDiscreteCMEq` in both directions, and `\label{OCM43}` (and even exact standard CM `λ = 0` closure), for every choice of separation parameters `p, q : ℝ`.
  3. Moreover, the Appendix A relation `ln |det M_RS| = L_n` omits a discrete-time boundary difference term; however, that boundary term telescopes identically around any closed 2D plaquette over `ℂ` (`plaquetteClosureResidual_logNormDetRS_eq`), so Eq. `(1.10)` for `discreteLagrangian N lam 0` DOES follow conditionally whenever four invertible complex `M_RS` matrices satisfy Eq. `(3.7)` (`plaquetteClosureResidual_of_commuting_rsNormDet`).
- **Formalization & Disproofs**:
  - `Papers.arxiv_2305_18168.ocm78_nonrigid_plaquette_nonvacuous` certifies the genuine `OCM4`-compatible non-rigid `N = 2`, `λ = 3` plaquette `x = ![0, 1]`, `xt = ![-6, 7/13]`, `xh = ![4/9, 5]`, `xth = ![-58/13, 31/9]`, verifying `M̂ N = Ñ M`, `oneParamDiscreteCMEq` at `x` with real backward partners at `xt` and `xh`, distinct particles, nonzero denominators, invertible `temporalLaxMatrix` edge matrices, non-rigidity, and vanishing standard CM (`λ = 0`) closure.
  - `Papers.arxiv_2305_18168.ocm78_closure_false` proves that on this plaquette `plaquetteClosureResidual` equals `Real.log (859775 / 1198553) ≠ 0` for all `p, q : ℝ`.
  - `Papers.arxiv_2305_18168.rsTemporalMatrix_OCM77_false` proves both existence of complex edge weights `(h_edge, ht_edge)` satisfying all eight plaquette `rsAuxSq` / `rsAuxNextSq` equations and universal failure (`IsUnit` on all four `M_RS` matrices, `M̂_RS * N_RS ≠ Ñ_RS * M_RS`, and `Real.log ‖M̂_RS.det‖ + Real.log ‖N_RS.det‖ ≠ Real.log ‖Ñ_RS.det‖ + Real.log ‖M_RS.det‖`) for *every* choice of `(h_edge, ht_edge)` satisfying those eight equations.
  - **Downstream results not formalized** (depend on Eq. `(3.7)` `\label{OCM77}` and Eq. `(1.10)` `\label{OCM78}`): unconditional discrete Lagrangian 1-form closure on general non-rigid solutions.

### 6. Classical r-Matrix Discrepancies (Section 4, `main.tex:667–680`)

- **Source statement** (`main.tex:87` sets `\numberwithin{equation}{section}`, resetting the equation counter to `1` at each section):
  - Eq. `(4.1)` (`\label{OCM143}`, `main.tex:667`) writes `L_λ = ∑_i (1/λ) E_{ii} - ∑_{i ≠ j} (x_i - x_j + λ)⁻¹ E_{ij}`.
  - Eq. `(4.3)` (`\label{OCM142}`, `main.tex:675`) writes `{L ⊗, L} = [r_{12}, L ⊗ 1] - [r_{12}, 1 ⊗ L]`.
  - Eq. `(4.4)` (`\label{OCM}`, `main.tex:679`) writes `{L_λ ⊗, L_λ} = [r_{12}^λ, L_λ ⊗ 1] - [r_{12}^λ, 1 ⊗ L_λ]`.
- **Note**:
  1. Eq. `(4.1)` reverses the sign of off-diagonal entries relative to Eq. `(2.1a)` (`\label{OCM111}`, `+` vs `-`).
  2. Eq. `(4.3)` prints `r_{12}` instead of `r_{21} = P_{12} r_{12} P_{12}` in the second commutator (and Eq. `(4.2)` `\label{OCM141}`, `main.tex:671`, prints `k ≠ i` under `i, j`). Because `r_{12}` is not skew-symmetric, literal Eq. `(4.3)` fails for all `N ≥ 2` and all momenta `P`.
  3. Because `L_λ` does not depend on momenta `P`, `{L_λ ⊗, L_λ} = 0` identically, whereas the deformed commutator RHS in Eq. `(4.4)` is nonzero.
- **Repair & Disproofs**:
  - `standardCMLax_rMatrix_identity` proves `{L ⊗, L} = [r_{12}, L ⊗ 1] - [r_{21}, 1 ⊗ L]` for all `N`.
  - `Papers.arxiv_2305_18168.spatialLaxAlt_ne_spatialLaxMatrix` separates `\label{OCM143}` from `\label{OCM111}`.
  - `Papers.arxiv_2305_18168.literal_ocm142_fails_for_nonSkew` and `Papers.arxiv_2305_18168.literal_ocm142_fails_all_N` refute literal Eq. `(4.3)` for all `N ≥ 2` and all `P`.
  - `Papers.arxiv_2305_18168.poissonTensor_spatialLax_eq_zero`, `Papers.arxiv_2305_18168.poissonTensor_spatialLaxAlt_eq_zero`, and `Papers.arxiv_2305_18168.deformedRMatrix_ocm_fails` negate Eq. `(4.4)` for both `r_{21}^λ` and `r_{12}^λ` and for both `\label{OCM111}` and `\label{OCM143}`.
  - **Downstream results not formalized** (depend on Eq. `(4.4)` `\label{OCM}`): Poisson-integrability via `r_{12}^λ`.

### 7. Exact-Solution Equations `\label{OCM85}`, Symmetry `U⁻¹ E Ũ = Ũ⁻¹ E U`, and `\label{OCM13}` (Section 5, `main.tex:702–785`)

- **Source statement**: Under `\numberwithin{equation}{section}`, Eqs. `(5.1c)`–`(5.1d)` (`\label{OCM85}`–`\label{OCM86}`, `main.tex:702, 706`) assert `(L̃_λ - M) E = 0` and `E (L_λ - M) = 0`; line 745 asserts `U⁻¹ E Ũ = Ũ⁻¹ E U`; and Eq. `(5.7)` (`\label{OCM13}`, `main.tex:780`) asserts `Y(n, m) = (p + Λ)⁻ⁿ (q + Λ)⁻ᵐ Y(0, 0) (q + Λ)ᵐ (p + Λ)ⁿ + (n + m) λ`. (Also `main.tex:699` prints `\sum_{i=1}^N E_{ij}` for the all-ones matrix `E`, and `main.tex:761` omits `-` in `\wt{Y} Y`.)
- **Note**:
  1. From `\label{OCM25}` and `\label{OCM26}`, `(L̃_λ - M) E = p E` and `E (L_λ - M) = p E`; the RHS vanishes only when `p = 0`.
  2. The identity `U⁻¹ E Ũ = Ũ⁻¹ E U` (`main.tex:745`) does not hold in general and can fail for every invertible factorization `M = Ũ U⁻¹` of a valid temporal Lax matrix `M`.
  3. The general-`p` conjugation derived from `(L̃_λ - M) E = p E` uses `Λ - p • 1` and shifts `λ • 1` to `λ ((Λ - p • 1)⁻¹ Λ)`, not `p + Λ` and `λ • 1`. Along valid non-rigid solutions of `oneParamDiscreteCMEq`, `Y(n, m)` cannot satisfy Eq. `(5.7)`: the trace of `X(1)` equals `Tr(X(0))`, whereas `Tr(P⁻¹ Y₀ P + λ • 1) = Tr(Y₀) + N λ`.
- **Repair & Disproofs**:
  - `repaired_ocm85_eq`, `repaired_ocm86_eq`, `repaired_ocm89_of_ocm85`, `repaired_ocm811_of_ocm86`, `repaired_conjugation_step`, `ocm11_step`, `ocm11_iter`, `ocm13_shifted_iter`, and `charpoly_rigid_spectrum_of_ocm13` formalize the exact amended identities and conjugation recursions.
  - `Papers.arxiv_2305_18168.ocm85_ocm86_nonzero_p_counterexample`, `Papers.arxiv_2305_18168.ocm812_transpose_assumption_false`, and `Papers.arxiv_2305_18168.ocm13_nonrigid_trajectory_false` negate the literal Section 5 claims.
  - **Downstream results not formalized** (depend on Eqs. `(5.1c)`–`(5.1d)`, `main.tex:745`, and Eq. `(5.7)` `\label{OCM13}`): unconditional extraction of general non-rigid trajectories as eigenvalues of `\label{OCM13}`.

### 8. Continuum Limit, Continuous Lagrangian, and Hamiltonian (Section 6, `main.tex:794–848`)

- **Source statement**:
  - Eq. `(6.2)` (`\label{OCM151}`, `main.tex:799`; note duplicate `\label{OCM151}` also labels Eq. `(6.1)` at `main.tex:794` with stray index `i`) prints `-` before the off-diagonal sum and stray index `i` under `\sum`.
  - Eq. `(6.6)` (`\label{OCM154}`, `main.tex:814`) prints `ε² (dZ_k / dt)` instead of `ε² (dZ_k / dt)²`, and Eqs. `(6.8)–(6.9)` (`\label{OCM156}`–`\label{OCM157}`, `main.tex:822, 828`) print stray index `i` under `\sum`.
  - Eq. `(6.10)` (`\label{OCM158}`, `main.tex:834`) writes `L_λ = ∑ dZ_i - (1/2) ∑ g / (Z_i - Z_k)² - g' ∑ (ln |Z_i - Z_k + λ| + ln |Z_i - Z_k|)`; Eq. `(6.12)` (`main.tex:843`) writes `lim_{λ → 0} L_λ = ∑ dZ_i + ∑ g / (Z_i - Z_k)²`; Eq. `(6.13)` (`\label{OCM160}`, `main.tex:848`) writes `H_λ = ∑ P_i² + (1/2) ∑ g / (Z_i - Z_k)² + g' ∑ (ln |Z_i - Z_k + λ| + ln |Z_i - Z_k|)`.
- **Note**:
  1. `\label{OCM151}` (`main.tex:799`) requires `+` before the off-diagonal sum to match `\label{OCM27}`.
  2. The literal `\label{OCM158}` Lagrangian uses linear `dZ_i` instead of `(1/2) (dZ_i)²`, flips the sign of the potential terms, and writes `+ ln |Z_i - Z_k|` instead of `- ln |Z_i - Z_k|` (so its `λ → 0` limit diverges from the `1/r²` Lagrangian by `4 ln |Z_i - Z_k|`, and it fails the Euler–Lagrange equation for `\label{OCM156}`). Similarly, `main.tex:843` omits the `1/2` factor on both kinetic and potential terms, and `\label{OCM160}` omits `1/2` on `P_i²` and flips the sign of the logarithmic term.
- **Repair & Counterexamples**:
  - `repairedOCM151Residual`, `continuousOneParamCMLagrangian`, `continuousCMLimitLagrangian`, and `continuousOneParamCMHamiltonian` implement the repaired expressions and satisfy `oneParamDiscreteCM_movingFrame_iff`, `tendsto_ocm156_continuumLimit`, `repaired_ocm158_eulerLagrange`, `tendsto_continuousOneParamCMLagrangian_zero`, and `repaired_ocm160_legendre_and_hamilton`.
  - `Papers.arxiv_2305_18168.ocm151_literal_counterexample`, `Papers.arxiv_2305_18168.ocm158_literal_counterexample`, and `Papers.arxiv_2305_18168.ocm160_literal_counterexample` negate the literal printed expressions.

### 9. Appendix A Determinant, Real Positivity, and Boundary Term (Appendix A, `main.tex:971–1001`)

- **Source statement**: Appendix A defines `h_i^2`, `h̃_i^2` (Eqs. `(A.4)–(A.5)`, `main.tex:971–972`), takes real logarithms `ln |h_i|`, `ln |h̃_i|` (Eqs. `(A.10)–(A.13)`, `main.tex:983–990`), and concludes `\det M_RS = ∑ ln |x_i - x_j + λ| - ∑ ln |x_i - x̃_j|` (Eqs. `(A.14)–(A.15)`, `main.tex:997, 1001`).
- **Note**:
  1. At `N = 2`, no non-degenerate real `(x, x̃, λ)` makes all four `h_i^2, h̃_i^2 > 0` simultaneously (`rsAuxSq_rsAuxNextSq_not_all_pos_fin_two`), and in general for `N ≥ 1` on distinct coordinates no real `h_i, h̃_i` exist since the residue sum satisfies `∑_i h_i^2 + ∑_i h̃_i^2 = 0` (though complex `h_i, h̃_i` always exist).
  2. `main.tex:977, 979` drop the leading `-` sign in `h̃_i^2` (and print `x̂` in one factor); `main.tex:986` prints `- ln |x̃_1 - x̃_2 - λ|` instead of `+`; `main.tex:994, 997, 1001` omit `ln |·|` on `\det M_RS`; `main.tex:996` drops off-diagonal `x` and `x̃` factors and fails to cancel `∑ ln |x̃_i - x_j + λ|`; and the final identity `main.tex:997, 1001` omits the exact discrete-time boundary difference `(1/2) ∑ ln |x̃_i - x̃_j + λ| - (1/2) ∑ ln |x_i - x_j + λ|`.
- **Repair & Counterexamples**:
  - `det_rsTemporalMatrix`, `det_rsTemporalMatrix_sq_eq`, `log_norm_det_rsTemporalMatrix_eq`, `log_norm_det_rsTemporalMatrix_eq_sub_add_boundary`, and `log_abs_cauchySubMatrix_plus_half_log_rsAuxSq_eq` prove the exact general-`N` formulas and boundary-term identities over `ℂ` (and `ℝ` via `cauchySubMatrix` + `rsAuxSq` / `rsAuxNextSq`).
  - `Papers.arxiv_2305_18168.rsAuxSq_rsAuxNextSq_not_all_pos_fin_two`, `Papers.arxiv_2305_18168.appendixA_literal_det_eq_false`, `Papers.arxiv_2305_18168.appendixA_log_missing_boundary_false`, and `Papers.arxiv_2305_18168.appendixA_literal_line_typos_false` establish the obstruction and negate the literal Appendix A equations.
  - **Downstream results not formalized** (depend on Appendix A real positivity and omitted boundary term): real-valued `M_RS` logarithmic factorization at `N ≥ 2` without boundary terms (repaired over `ℂ` with explicit boundary terms in `Papers/arxiv_2305_18168/AppendixRSDet.lean`).

## Source & Attribution

- **Title**: *One-parameter discrete-time Calogero-Moser system*
- **Author(s)**: Umpon Jairuk, Sikarin Yoo-Kong
- **Copyright**: Copyright © 2023 Umpon Jairuk, Sikarin Yoo-Kong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.18168 (`arXiv:2305.18168v2`); arXiv nlin.SI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

- **`Papers/arxiv_2305_18168/`**: Root import module exporting all six sections under `namespace Papers.arxiv_2305_18168`.
- **`Papers/arxiv_2305_18168/LaxSystem.lean`**:
  - Definitions: `spatialLaxMatrix`, `temporalLaxMatrix`, `oneParamDiscreteCMEq`, `standardDiscreteCMEq`, `continuousRationalCMEq`, `continuousRationalRSEq`, `discreteRationalRSEq`, `forwardSeparationParam`, `backwardSeparationParam`.
  - Theorems: `lax_compat_iff_separation`, `lax_compat_imp_separationParam`, `lax_compat_twoStep_imp_oneParamDiscreteCM`, `rigidShift_lax_compat_of_nonvanishing`, `temporal_commutativity_iff_separation`, `forwardCornerEq_of_separationParams`, `backwardCornerEq_of_separationParams`, `repaired_corner_compat`, `oneParamDiscreteCMEq_compat`, `literal_corner_eqs_force_param_eq`, `rs_interaction_kernel_eq`, `tendsto_oneParamDiscreteCM_zero`, `tendsto_continuousRationalRS_zero`, `continuousRationalRS_unscaled_limit_free`.
  - Non-vacuity, converse check, `main.tex:681` confirmation, and literal formalization notes counterexamples: `oneParamDiscreteCM_nonvacuous`, `oneParamDiscreteCM_lax_compat_false` (failure of the unasserted converse of `\label{OCM21}` on non-rigid flows), `oneParamDiscreteCM_trace_sq_not_conserved` (confirming `main.tex:681` at `n = 2`), `ocm27_literal_counterexample`, `ocm42_ocm43_literal_counterexample`.
- **`Papers/arxiv_2305_18168/AppendixRSDet.lean`**:
  - Definitions: `rsTemporalMatrix`, `rsAuxSq`, `rsAuxNextSq`.
  - Theorems: `rsTemporalMatrix_eq_diagonal_mul_cauchySubMatrix` (via `Matrix.cauchySubMatrix`), `det_rsTemporalMatrix_fin_two_unfactored`, `det_rsTemporalMatrix_fin_two`, `det_rsTemporalMatrix` (via `Matrix.det_cauchySubMatrix`), `det_rsTemporalMatrix_ne_zero_iff`, `isUnit_rsTemporalMatrix_iff`, `det_rsTemporalMatrix_sq_eq`, `log_norm_det_rsTemporalMatrix_eq`, `log_abs_cauchySubMatrix_plus_half_log_rsAuxSq_eq`, `log_norm_det_rsTemporalMatrix_eq_sub_add_boundary`.
  - Obstructions and counterexamples: `rsAuxSq_rsAuxNextSq_not_all_pos_fin_two`, `appendixA_literal_det_eq_false`, `appendixA_log_missing_boundary_false`, `appendixA_literal_line_typos_false`.
- **`Papers/arxiv_2305_18168/LagrangianClosure.lean`**:
  - Definitions: `centerOfMass`, `discreteLagrangian`, `plaquetteClosureResidual`, `latticeAction2D`.
  - Theorems: `latticeAction2D_cornerSwap`, `latticeAction2D_cornerSwap_iff` (Figs. `\ref{F0}`, `\ref{F1}`), `hasDerivAt_discreteLagrangian_curr`, `hasDerivAt_discreteLagrangian_next`, `discreteEulerLagrange_add_eq`, `discreteEulerLagrange_iff_oneParamDiscreteCM`, `discreteEulerLagrange_forward_iff_oneParamDiscreteCM`, `plaquetteClosureResidual_boundary_eq_zero`, `plaquetteClosureResidual_rigidShift_eq_zero`, `plaquetteClosureResidual_logNormDetRS_eq`, `plaquetteClosureResidual_of_commuting_det`, `plaquetteClosureResidual_of_commuting_normDet`, `plaquetteClosureResidual_of_commuting_rsNormDet`, `tendsto_discreteRationalRS_unscaled_zero` (confirming unscaled Eq. 1.4 trajectories fail along `𝓝[≠] 0`, so rescaling is needed for `main.tex:418`).
  - Non-vacuity and Case-2 disproofs: `ocm78_nonrigid_plaquette_nonvacuous`, `ocm78_closure_false`, `rsTemporalMatrix_OCM77_false`.
- **`Papers/arxiv_2305_18168/RMatrix.lean`**:
  - Definitions: `kronLeft`, `kronRight`, `commutator`, `tensorSwap`, `standardCMLaxMatrix`, `spatialLaxAlt`, `canonicalPoissonBracket`, `matrixPoissonTensor`, `avanTalonRMatrix`, `deformedRMatrix`.
  - Theorems: `standardCMLax_rMatrix_identity` (exact Avan–Talon dynamical r-matrix identity for all `N`), `literal_ocm142_entry_discrepancy`, `literal_ocm142_swap_discrepancy`, `spatialLaxAlt_sq_trace`, `spatialLaxAlt_ne_spatialLaxMatrix`, `fakeLax_trace_sq_nonconserved_corollary` (confirming `main.tex:681`).
  - Disproofs: `literal_ocm142_fails_for_nonSkew`, `literal_ocm142_fails_all_N`, `poissonTensor_spatialLax_eq_zero`, `poissonTensor_spatialLaxAlt_eq_zero`, `deformedRMatrix_ocm_fails`.
- **`Papers/arxiv_2305_18168/ExactSolution.lean`**:
  - Definitions: `diagPosMatrix`, `allOnesMatrix`.
  - Theorems: `ocm82_spatial_commutator`, `ocm84_temporal_commutator`, `repaired_ocm85_eq`, `repaired_ocm86_eq`, `ocm85_of_zero_param`, `ocm86_of_zero_param`, `ocm87_of_ocm84`, `ocm88_of_ocm82`, `repaired_ocm89_of_ocm85`, `repaired_ocm811_of_ocm86`, `repaired_ocm812_of_sym`, `repaired_ocm9_of_sym`, `repaired_conjugation_step`, `ocm11_step`, `ocm11_iter`, `ocm13_commuting_iter`, `ocm13_shifted_iter`, `ocm13_limit_zero`, `tendsto_ocm13_zero`, `charpoly_rigid_spectrum_of_ocm13`.
  - Disproofs: `ocm85_ocm86_nonzero_p_counterexample`, `ocm812_transpose_assumption_false`, `ocm13_nonrigid_trajectory_false`.
- **`Papers/arxiv_2305_18168/ContinuumLimit.lean`**:
  - Definitions: `movingFramePositions`, `repairedOCM151Residual`, `continuousOneParamCMEq`, `continuousStandardCMEq`, `continuousOneParamCMLagrangian`, `continuousCMLimitLagrangian`, `continuousOneParamCMHamiltonian`.
  - Theorems: `oneParamDiscreteCM_movingFrame_iff`, `tendsto_diag_ocm153`, `tendsto_offDiag_ocm155`, `tendsto_ocm156_continuumLimit`, `tendsto_ocm156_residual_zero`, `tendsto_continuousOneParamCM_zero`, `repaired_ocm158_eulerLagrange`, `tendsto_continuousOneParamCMLagrangian_zero`, `continuousOneParamCM_legendre`, `repaired_ocm160_legendre_and_hamilton`.
  - Counterexamples: `ocm151_literal_counterexample`, `ocm158_literal_counterexample`, `ocm160_literal_counterexample`.
- **Section 7 (`Summary` and Fig. `\ref{F2}`, `main.tex:854–884`)**: All `λ → 0` Calogero–Moser reduction arrows of Fig. `\ref{F2}` (`OP → CM` and `RS → CM`) are covered across `LaxSystem.lean` (`rs_interaction_kernel_eq`, `tendsto_oneParamDiscreteCM_zero`, `tendsto_continuousRationalRS_zero`, `continuousRationalRS_unscaled_limit_free`), `LagrangianClosure.lean` (`tendsto_discreteRationalRS_unscaled_zero`), `ExactSolution.lean` (`ocm13_limit_zero`, `tendsto_ocm13_zero`), and `ContinuumLimit.lean` (`tendsto_continuousOneParamCM_zero`, `tendsto_continuousOneParamCMLagrangian_zero`); the `RS → Goldfish` (`λ → ∞`) arrow has no equations in compiled `main.tex`.

## Verification

Build, lint, module-system, and axiom checks:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2305_18168'
lake exe axioms --module 'Papers.arxiv_2305_18168'
```
