# Super Band Gaps and Periodic Approximants of Generalised Fibonacci Tilings

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of:

> **Title:** *Super band gaps and periodic approximants of generalised Fibonacci tilings*  
> **Authors:** Bryn Davies and Lorenzo Morini  
> **Source:** `arXiv:2302.10063v1` (`arXiv:2302.10063`, source TeX (`main.tex`); published in *Proceedings of the Royal Society A*, 2024, `10.1098/rspa.2023.0663`)

## Source & Attribution

- **Title**: *Super band gaps and periodic approximants of generalised Fibonacci tilings*
- **Author(s)**: Bryn Davies, Lorenzo Morini
- **Copyright**: Copyright © 2023 Bryn Davies, Lorenzo Morini (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.10063 (`arXiv:2302.10063v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Covered compiled text:** All formalizable mathematical definitions, algebraic and analytic lemmas, ODE and difference-equation derivations, super band gap growth theorems, finite quasicrystal transmission identities, periodic approximant persistence results, and parameter-set witnesses from Sections 2–5 of `main.tex` (up to `\end{document}` on `L940`).
- **Excluded items:** Numerical sweep plots and EPS figures (`Figures 1–8`) are not generated in Lean, though concrete parameter sets from Figures 3, 4, 5, 7, and 8 are formally instantiated and verified. Draft TeX lines commented out with `%` in `main.tex` (the draft lemma `lem:alphagrowth` at `L363–391` and the alternative proof at `L459–488`) are excluded from the compiled scope.
- **Discrepancies handled:** Six statement or proof discrepancies identified in the compiled manuscript are documented in [Formalization Notes](#formalization-notes), each paired with a formal counterexample on canonical carriers and a proved repaired formulation.

## Section-to-Module Mapping

| Paper Section | Compiled TeX Lines | Lean Module | Key Results |
| :--- | :--- | :--- | :--- |
| §2 Generalised Fibonacci tilings | `L96–162` | [`TilingsAndTraces.lean`](Papers/arxiv_2302_10063/TilingsAndTraces.lean) | Word counts & limiting ratios (`\sigma(m,l)`), `SL(2, ℝ)` state propagation, Floquet–Bloch dispersion equivalence (`\cos(KL) = \frac{1}{2}\mathrm{tr}(T)`), `\mathcal{S}_N`, `H_n`, coupled Kolář–Ali trace maps |
| §3.3 Properties of Chebyshev polynomials | `L144–150`, `L247–362` | [`ChebyshevLemmas.lean`](Papers/arxiv_2302_10063/ChebyshevLemmas.lean) | `chebD` (`d_k`), complex & real Binet formulas, `d_k(2) = k`, parity, positivity, sharp derivative positivity (`k \ge 2`), `\det M_k(x) = d_{k+1}(x)`, monotonicity & sandwich bounds (Note 1) |
| §3.1, §3.2, §3.4, §3.5 Growth conditions | `L166–244`, `L394–536` | [`GrowthConditions.lean`](Papers/arxiv_2302_10063/GrowthConditions.lean) | Super band gap theorems for golden, silver, precious (`2 \le m`), and metal (`1 \le l`) means, repaired proofs & abstract boundary handling (Notes 2–3), joint `SL(2, ℝ)` witnesses |
| §4.1 Discrete mass-spring systems | `L547–656` | [`MassSpring.lean`](Papers/arxiv_2302_10063/MassSpring.lean) | `massSpringElement` & mass/spring factorization, difference-equation equivalence, single-phase gap threshold, `O(\omega^{-2})` expansion, uniform high-frequency super band gap `\mathcal{S}_0`, Figure 3 witness (Note 4) |
| §4.2 Axial waves in structured rods | `L659–726` | [`StructuredRod.lean`](Papers/arxiv_2302_10063/StructuredRod.lean) | Axial Helmholtz ODE & Grönwall BVP transfer derivation, `\omega \to 0` limit, canonical symmetry & full/half-periodicity, repaired `x_2(\omega)` formula & Figure 5 witness (Note 5) |
| §4.3 Multi-supported flexural beams (ODE & transfer) | `L727–772` | [`FlexuralBeam.lean`](Papers/arxiv_2302_10063/FlexuralBeam.lean) | 4th-order beam ODE, complex-to-real stiffness identities, Grönwall BVP transfer derivation, Floquet–Bloch dispersion & band-gap criterion |
| §4.3 Multi-supported flexural beams (low-frequency gaps) | `L774–879` | [`FlexuralBeamGaps.lean`](Papers/arxiv_2302_10063/FlexuralBeamGaps.lean) | Taylor bounds, `O(\omega^2)` small-`\omega` asymptotic, checkerboard parity (`\Sigma_\pm`), repaired base-`3/2` `\mathcal{S}_0` theorem & Figure 4 witness (Note 6) |
| §5 Periodic approximants | `L882–915` | [`PeriodicApproximants.lean`](Papers/arxiv_2302_10063/PeriodicApproximants.lean) | 32-phase 6-cell global sample (`T_G`) & `T_c = 1/T_{G22}`, persistence across all `T_n^{\mathcal{N}}` (`n \ge N, \mathcal{N} \ge 1`), commensurate rod periodicity, Figures 7–8 witness (`T_c < 10^{-5}`) |
| Umbrella export | `L1–940` | [`Papers/arxiv_2302_10063/`](Papers/arxiv_2302_10063/) | Exports all eight submodules cleanly under `Papers.arxiv_2302_10063` |

Reusable linear-algebraic infrastructure on rescaled Chebyshev polynomials, `SL(2, R)` power expansions, Kolář–Ali two-matrix identities, checkerboard semigroups, and generalised Fibonacci words is exported by `PaperLib.LinearAlgebra.UnimodularTrace`.

## Verification

From the repository root:

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system Papers.arxiv_2302_10063
```

## Formalization Notes

Source: Bryn Davies and Lorenzo Morini, *Super band gaps and periodic approximants of generalised Fibonacci tilings* (`arXiv:2302.10063v1`, `main.tex`).

Six statement or proof discrepancies identified in the compiled LaTeX source are recorded below alongside compiling counterexamples on canonical objects and the repaired theorems proved in Lean.

---

### 1. Derivative Positivity and Tridiagonal Matrix Dimension Shift in Lemma 3.5

- **Source location:** `main.tex`, Lemma 3.5, `L287` and `L296` (`arXiv:2302.10063v1`).
- **Discrepancy:**
  1. At `L287`, the lemma states that `$d_k(x) \ge 0$ and $d_k'(x) \ge 0$ for all $k \ge 0$ and all $x \ge 2$, with equality holding only if $k = 0$`. While $d_k(x) > 0$ holds for every $k \ge 1$ and $x \ge 2$, $d_1(x) = 1$ is constant, so $d_1'(x) = 0$ for all $x \ge 2$ despite $k = 1 \ne 0$.
  2. At `L296` (and in Jacobi's formula at `L304–316`), the proof identifies $d_k(x)$ with $\det M_k(x)$, the determinant of the $k \times k$ tridiagonal Toeplitz matrix with diagonal $x$ and first off-diagonals $1$. In fact, $\det M_k(x) = S_k(x) = d_{k+1}(x)$, whereas $d_k(x) = \det M_{k-1}(x)$ for $k \ge 1$.
- **Compiling counterexamples (`Papers/arxiv_2302_10063/ChebyshevLemmas.lean`):**
  - `Papers.arxiv_2302_10063.erratum_lem_dkpositive_deriv_one`: proves `∀ x : ℝ, 2 ≤ x → (chebD ℝ 1).derivative.eval x = 0`.
  - `Papers.arxiv_2302_10063.erratum_lem_dkpositive_det_shift`: proves `(Matrix.toeplitzTridiag 1 (3 : ℝ)).det = 3`, `(chebD ℝ 1).eval 3 = 1`, and `(Matrix.toeplitzTridiag 1 (3 : ℝ)).det ≠ (chebD ℝ 1).eval 3`.
- **Repaired formulation:**
  - `Papers.arxiv_2302_10063.chebD_eval_pos_of_two_le` (`1 ≤ k` for `d_k(x) > 0`), `Papers.arxiv_2302_10063.chebD_derivative_eval_pos_of_two_le` (`2 ≤ k` for `d_k'(x) > 0`), `Papers.arxiv_2302_10063.chebD_derivative_eval_eq_zero_iff` (`(chebD ℝ k).derivative.eval x = 0 ↔ k ≤ 1` for `2 ≤ x`), and `Papers.arxiv_2302_10063.det_toeplitzTridiag_sub_one_eq_chebD` (`1 ≤ k` for `det M_{k-1}(x) = d_k(x)`).

---

### 2. Auxiliary Trace Inequality (3.4) and `N = 0` Boundary in Theorem 3.2 and Theorem 3.10

- **Source location:** `main.tex`, equation (3.4) at `L222–231` (Theorem 3.2), `L426–428` (Theorem 3.10), and `L207`/`L211`/`L402`/`L406` (`arXiv:2302.10063v1`).
- **Discrepancy:**
  1. In the proofs of Theorem 3.2 and Theorem 3.10, (3.4) asserts that `$t_n = \mathrm{tr}(T_{n-2} T_{n-1}) \le \frac{1}{2}(x_{n-2}^2 + x_{n-1}^2) - 2$` and deduces `$|t_{N+2}| \le x_{N+1}^2 - 2$` for general unimodular transfer matrices $T_n \in \mathrm{SL}(2, \mathbb{R})$. Although the trace inequality holds for symmetric matrices, transfer matrices of physical one-dimensional media (such as discrete mass-spring cells and multi-supported beams) are generally non-symmetric, and both bounds can fail at $N = 0$ even when every growth hypothesis is satisfied.
  2. When read purely for abstract sequences $(x_n, t_n)$ satisfying (3.3) (`L202–207`) or (3.17) (`L397–402`) only for $n \ge 2$, the case $N = 0$ leaves $x_2$ independent of $(x_0, x_1, t_2)$, admitting counterexamples where $2 < |x_0| \le |x_1| \le |x_2|$ yet $|x_3| = 2$.
- **Compiling counterexamples (`Papers/arxiv_2302_10063/GrowthConditions.lean`):**
  - `Papers.arxiv_2302_10063.erratum_silver_eq_tn1_nonSymm`: explicit non-symmetric `SL(2, ℝ)` generators `T_B = Matrix.of ![![-2, 1/2], ![6, -2]]`, `T_A = Matrix.of ![![-2, 1/8], ![24, -2]]` (`m = 2, l = 1, N = 0`) satisfying `2 < |x_0| ≤ |x_1| ≤ |x_2|`, yet `(x_0^2 + x_1^2)/2 - 2 = 14 < 83/4 = t_2` and `x_1^2 - 2 = 14 < |t_2|`.
  - `Papers.arxiv_2302_10063.erratum_precious_eq_tn1_nonSymm`: explicit non-symmetric `SL(2, ℝ)` generators (`m = 3, l = 1, N = 0`) satisfying `2 < |x_0|`, `|d_2(x_0) x_0| ≤ |x_1|`, `|d_2(x_1) x_1| ≤ |x_2|`, yet `(x_0^2 + x_1^2)/2 - 2 < t_2` and `x_1^2 - 2 < |t_2|`.
  - `Papers.arxiv_2302_10063.erratum_silver_abstract_N0`: explicit sequence with `x_0 = x_1 = x_2 = 3`, `t_2 = 26/3` satisfying (3.3) for all $n \ge 2$, yielding `|x_3| = 2 < |x_2|`.
- **Repaired formulation:**
  - Both theorems hold for all $N \in \mathbb{N}$ on `SL(2, ℝ)` transfer-matrix realizations without (3.4), proved directly from $d_m(x_{k+1}) t_{k+2} = x_{k+2} + d_{m-1}(x_{k+1}) x_k$ (`Papers.arxiv_2302_10063.silver_step`, `Papers.arxiv_2302_10063.silver_superBandGap_of_transfer`, `Papers.arxiv_2302_10063.precious_step`, `Papers.arxiv_2302_10063.precious_superBandGap_of_transfer`). On abstract sequences satisfying the $n \ge 2$ recurrences only, they hold for $1 \le N$ (`silver_growth_of_seq`, `precious_growth_of_seq`), and for all $N \in \mathbb{N}$ when the $x_{n+1}$ recurrence holds from $1 \le n$ (`silver_growth_of_seq_from_one`, `precious_growth_of_seq_from_one`).

---

### 3. Intermediate Lower Bound in the Proof of Theorem 3.11

- **Source location:** `main.tex`, Theorem 3.11 proof, `L525–531` (`arXiv:2302.10063v1`).
- **Discrepancy:** For $l \ge 2$, the proof deduces `$|x_{N+3}| \ge |d_{l+1}(x_{N+1})|$` from (3.29) (`$|x_{N+3}| \ge (|x_{N+1}| - 2)|x_{N+2} d_l(x_{N+1})|$`) and `$|x_{N+2} d_l(x_{N+1})| \ge |d_{l+1}(x_{N+1})|$` using `$|x_{N+1}| - 2 > 0$`. Because `$5/2 \le |x_{N+1}| < 3$` allows $|x_{N+1}| - 2 \in [1/2, 1)$, the intermediate product `(|x_{N+1}| - 2)|x_{N+2} d_l(x_{N+1})|` can fall strictly below `$|d_{l+1}(x_{N+1})|$` under all hypotheses of the theorem. (In addition, the `l = 1` note at `L513` omits verifying `|x_{N+3}| \ge |x_{N+2}|` before invoking Theorem 3.1 at `N + 1` when `|x_{N+1}| < |x_N|`.)
- **Compiling counterexample (`Papers/arxiv_2302_10063/GrowthConditions.lean`):**
  - `Papers.arxiv_2302_10063.erratum_metal_proof_step`: realizes `l = 2, N = 0` on `SL(2, ℝ)` transfer matrices with `x_0 = 21/10`, `x_1 = 5/2`, `x_2 = d_3(21/10) = 341/100`, where all hypotheses hold yet `(|x_1| - 2)|x_2 d_2(x_1)| = 1705/400 < 525/100 = |d_3(x_1)|`.
- **Repaired proof (`Papers.arxiv_2302_10063.metal_growth_of_seq`, `Papers.arxiv_2302_10063.metal_superBandGap_of_transfer`):** The statement of Theorem 3.11 holds unconditionally for all `1 ≤ l` and `N : ℕ`: using `2 * |d_{l-1}(x_{N+1})| ≤ |d_l(x_{N+1})|` (`two_mul_abs_chebD_eval_le_succ` at `5/2 ≤ |x_{N+1}|`) tightens the prefactor from `|x_{N+1}| - 2` to `|x_{N+1}| - 3/2 ≥ 1`, and at `l = 1` applying `golden_growth_of_seq` at `N + 1` yields the full conclusion.

---

### 4. High-Frequency Matrix Prefactor Exponents and `n = 0` Lower Bound in Theorem 4.1

- **Source location:** `main.tex`, Theorem 4.1 proof, `L641` and `L652–653` (`arXiv:2302.10063v1`).
- **Discrepancy:**
  1. At `L641` (and `L652`), the leading prefactor for $T_n$ is written as `$(m_A)^{m F_{n-2}} (m_B)^{l F_{n-1}} \omega^{2 F_n}$`, which miscounts the occurrences of $A$ and $B$ in $\mathcal{F}_n$: for $m = l = 1, n = 3$, $\mathcal{F}_3 = ABA$ has two $A$'s and one $B$, whereas $m F_1 = 1$ and $l F_2 = 2$; for $m = 2, l = 1, n = 3$, the exponents sum to $2 F_1 + 1 F_2 = 5 \ne 7 = F_3$.
  2. At `L653`, the proof asserts `$|\mathrm{tr}(T_n)| \ge ((\min\{m_A, m_B\} / \max\{k_A, k_B\}) \omega^2)^{F_n}$` from the fixed-`n` asymptotic expansion `L641`. Aside from non-uniformity of $O(\omega^{-2})$ in $n$, the stated inequality fails at $n = 0$ ($F_0 = 1$) for $m_A = m_B = k_A = k_B = 1$ and every $\omega > 1$, where $|\mathrm{tr}(T_0)| = |2 - \omega^2| < \omega^2$.
- **Compiling counterexamples (`Papers/arxiv_2302_10063/MassSpring.lean`):**
  - `Papers.arxiv_2302_10063.MassSpring.erratum_highfreqgaps_exponents`
  - `Papers.arxiv_2302_10063.MassSpring.erratum_highfreqgaps_lower_bound_n0`
- **Repaired proof (`Papers.arxiv_2302_10063.MassSpring.massSpring_highFreq_superBandGap`, `eleven_halves_lt_abs_massSpringTraceSeq`):** The statement of Theorem 4.1 holds unconditionally for all $m, l \ge 1$ and positive parameters via a uniform-in-$n$ inductive matrix invariant on products of $-T^A$ and $-T^B$ for $\omega > \sqrt{12 \max\{k_A, k_B\} / \min\{m_A, m_B\}}$, giving $11/2 < |\mathrm{tr}(T_n)|$ for all $n \in \mathbb{N}$.

---

### 5. Sign of the Sine-Squared Term in Canonical Structured-Rod Trace `x_2(\omega)`

- **Source location:** `main.tex`, Section 4.2, equation (4.12) (`L723`, `arXiv:2302.10063v1`).
- **Discrepancy:** In the canonical configuration ($E_A = E_B$, $\rho_A = \rho_B$, $l_A = l_B$, $m = l = 1$), (4.12) (`L723`) writes `$x_2(\omega) = 2\cos^2(\sqrt{Q_A}\omega l_A) + (A_A/A_B + A_B/A_A)\sin^2(\sqrt{Q_A}\omega l_A)$`. Direct evaluation of $\mathrm{tr}(T^B(\omega) T^A(\omega))$ from (4.11) yields a minus sign before the sine-squared term because the $(1, 0)$ entry of $T^X(\omega)$ carries a negative sign.
- **Compiling counterexample (`Papers/arxiv_2302_10063/StructuredRod.lean`):**
  - `Papers.arxiv_2302_10063.StructuredRod.erratum_rod_canonical_x2_sign`: at the canonical parameters of Figure 5 (`E = 3.3e9`, `ρ = 1140`, `2 A_A = A_B` with `A_B = 1.963e-3`, `l = 0.07`) and `ω = π / (2 √(ρ / E) l)`, evaluates `rodTraceSeq 1 1 ... 2 ω = -5/2 < 0`, whereas the plus-sign formula gives `5/2 > 0`.
- **Repaired formulation (`Papers.arxiv_2302_10063.StructuredRod.rodTraceSeq_canonical_two`):** Proves `x_2(ω) = 2 cos²(√(ρ/E) ω l) - (A_A / A_B + A_B / A_A) sin²(√(ρ/E) ω l)` for all `ω : ℝ`.

---

### 6. Diagonal Entry Lower Bound (4.25) in Theorem 4.4 (Low-Frequency Beam Theorem)

- **Source location:** `main.tex`, Section 4.3, Theorem 4.4, equation (4.25) at `L856–859` (`arXiv:2302.10063v1`). (Minor proof typos also appear at `L821` writing $\omega \to \infty$ for $\omega \to 0$, `L825` reversing the sign of $k_1^2 l_X / 6$, and `L846` writing $\Sigma_-$ for $\Sigma_+$.)
- **Discrepancy:** The proof of Theorem 4.4 (the low-frequency flexural-beam theorem) asserts `$|(T_n)_{11}| \ge 2^{F_n}$` and `$|(T_n)_{22}| \ge 2^{F_n}$` for small $\omega > 0$, starting at $T_0 = T^B$ and $T_1 = T^A$ ($F_0 = F_1 = 1$). However, for $0 < k_1 l_X \le 1$, Taylor estimates show $-2 < (T^X(\omega))_{11} = (T^X(\omega))_{22} < -3/2 < 0$, so $|(T^X(\omega))_{11}| = 2 - O(\omega^2) < 2$, falsifying (4.25) at $n = 0$ and $n = 1$ below every positive frequency threshold $\omega^* > 0$.
- **Compiling counterexample (`Papers/arxiv_2302_10063/FlexuralBeamGaps.lean`):**
  - `Papers.arxiv_2302_10063.FlexuralBeam.erratum_beam_diag_lt_two_pow`: proves for all `m_fib, l_fib`, positive physical parameters (instantiated at Figure 4 in `beam_fig4_witness`), and every `ω_star > 0`, there exists `ω ∈ (0, ω_star)` with `|(T_0(ω)) 0 0| < 2 ^ F_0` and `|(T_1(ω)) 0 0| < 2 ^ F_1`.
- **Repaired proof (`Papers.arxiv_2302_10063.FlexuralBeam.beam_lowFreq_superBandGap`):** The theorem's conclusion $\omega \in \mathcal{S}_0$ remains true unconditionally: replacing the diagonal base $2$ by $3/2$ yields `(3/2)^{F_n} ≤ |(T_n)_{ii}|` and `2 (3/2)^{F_n} ≤ |\mathrm{tr}(T_n)|` (`3 ≤ |\mathrm{tr}(T_n)|`) for all $n \in \mathbb{N}$ via `Matrix.pow_le_abs_diag_listProd_of_isNegCheckerboard`.
