# Continuous Biframes in Hilbert Spaces (`arXiv:2312.06905`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Hafida Massit, Roumaissae Eljazzar, and Mohamed Rossafi, *Continuous biframes in Hilbert Spaces* (`arXiv:2312.06905v1`), verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record five mathematical discrepancies observed in the compiled source of Hafida Massit, Roumaissae Eljazzar, and Mohamed Rossafi, *Continuous biframes in Hilbert Spaces* (`arXiv:2312.06905v1`, `main.tex`), together with their compiling Lean 4 counterexamples in [`Papers/arxiv_2312_06905/ExamplesAndErrata.lean`](Papers/arxiv_2312_06905/ExamplesAndErrata.lean) and their amended formulations.

### 1. Example 3.3 (`main.tex:174-190`)

- **Compiled statement**: On $\mathbb{R}^2$ over $\Omega = [0, 1]$ with Lebesgue measure, the pair $\Xi(\omega) = (0, \omega)$ and $\Phi(\omega) = (\omega, 1)$ is claimed to satisfy
  $$\frac{x^2 + y^2}{3} \le \int_0^1 \langle (x, y), (0, \omega) \rangle \langle (\omega, 1), (x, y) \rangle \, d\omega \le \frac{x^2 + y^2}{2}$$
  for all $(x, y) \in \mathbb{R}^2$ and hence to form a continuous biframe with bounds $\frac{1}{3}$ and $\frac{1}{2}$.
- **Note**: Direct evaluation gives
  $$\int_0^1 (\omega y)(\omega x + y) \, d\omega = \frac{1}{3} x y + \frac{1}{2} y^2.$$
  At $(x, y) = (1, 0) \ne (0, 0)$, the integral vanishes ($0 < \frac{1}{3}$), so no positive lower biframe bound exists.
- **Lean disproof & witness**: `Papers.arxiv_2312_06905.example_3_3_counterexample` proves the exact quadratic form $\frac{1}{3} v_0 v_1 + \frac{1}{2} v_1^2$ and `¬ IsContinuousBiframe ℝ μ Ξ Φ`. A genuine non-constant Lebesgue continuous biframe on $[0, 1]$ is constructed in `Papers.arxiv_2312_06905.exists_lebesgue_continuousBiframe`.

### 2. Example 3.6 (`main.tex:266-292`)

- **Compiled statement**: On the Hilbert space of diagonal $2 \times 2$ complex matrices $\mathcal{X} = \{ \mathrm{diag}(a, b) : a, b \in \mathbb{C} \}$ over $\Omega = [0, 1]$, the pair $\Xi(\omega) = \mathrm{diag}(\omega, \omega/2)$ and $\Phi(\omega) = \mathrm{diag}(2\omega, \omega)$ is claimed to form a continuous biframe with bounds $\frac{1}{2}$ and $2$.
- **Note**: Under the Hilbert–Schmidt inner product $\langle M, \Xi(\omega) \rangle = a \omega + b (\omega / 2)$, the nonzero element $M = \mathrm{diag}(1, -2)$ satisfies $\langle M, \Xi(\omega) \rangle = \omega - \omega = 0$ identically on $[0, 1]$, so the biframe integral vanishes at $M \ne 0$.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2312_06905.example_3_6_counterexample` proves `M ≠ 0`, `⟪M, Ξ ω⟫_ℂ * ⟪Φ ω, M⟫_ℂ = 0` for all `ω`, and `¬ IsContinuousBiframe ℂ μ Ξ Φ` on `EuclideanSpace ℂ (Fin 2)` (isometric to diagonal $2 \times 2$ complex matrices).

### 3. Theorem 3.10 (`main.tex:346-348`)

- **Compiled statement**: Weakly measurable families $\{\Xi_\omega\}_{\omega \in \Omega}$ and $\{\Phi_\omega\}_{\omega \in \Omega}$ form a continuous biframe for a complex Hilbert space $\mathcal{X}$ if and only if $\mathcal{T}_{\Xi, \Phi}$ is positive and bounded.
- **Note**: Positivity and boundedness of $\mathcal{T}_{\Xi, \Phi}$ alone do not imply a positive lower biframe bound: for $\Xi_\omega = 0$ and $\Phi_\omega = 0$, $\mathcal{T}_{0, 0} = 0$ is positive and bounded, yet $(0, 0)$ is not a continuous biframe. The paper's own proof (`main.tex:361-364`, eq. `(3.5)`) invokes an additional lower-boundedness hypothesis $a\|\xi\| \le \|\mathcal{T}_{\Xi, \Phi}\xi\|$ ($a > 0$), which for a positive operator on a complex Hilbert space is equivalent to invertibility (`IsUnit` / `IsStrictlyPositive`).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2312_06905.theorem_3_10_counterexample` exhibits `Ξ ≡ 0, Φ ≡ 0` with positive bounded `biframeOperator` and `¬ IsContinuousBiframe`. The repaired characterization with bounded biframe form, positivity, and invertibility (`IsUnit`, equivalently `IsStrictlyPositive`) is proved in `Papers.arxiv_2312_06905.isContinuousBiframe_iff_isPositive_and_isUnit` and `Papers.arxiv_2312_06905.isUnit_of_isPositive_of_lower_bound`.

### 4. Corollary 3.14 (`main.tex:450-457`)

- **Compiled statement**: Given $S, U \in B(\mathcal{X})$ and sequences $\{\Xi_\omega\}, \{\Phi_\omega\}$, the pair $(\{S\Xi_\omega\}, \{U\Phi_\omega\})$ forms a Parseval continuous biframe if and only if $U S^* = I$, followed by two items: (i) $\{\Xi_\omega\}, \{\Phi_\omega\}$ constitute dual frames in $\mathcal{X}$; (ii) $\{\Xi_\omega\}, \{\Phi_\omega\}$ are biorthogonal frames for $\mathcal{X}$.
- **Note**:
  1. Without assuming that $(\Xi, \Phi)$ are dual frames, taking $\Xi \equiv 0, \Phi \equiv 0$ and $S = U = I$ satisfies $U S^* = I$, while $(S\Xi, U\Phi) = (0, 0)$ is not a Parseval continuous biframe.
  2. Dual frames (even self-dual Parseval frames) need not be biorthogonal: in $\mathbb{C}$ over $\mathrm{Fin}\,3$, the Parseval frame $\Xi = (1/\sqrt{2}, 1/2, 1/2)$ is self-dual (`IsDualContinuousFrame`), yet $\langle \Xi_0, \Xi_0 \rangle = 1/2 \ne 1$. Conversely, every discrete continuous frame $\Xi$ paired with a biorthogonal continuous Bessel sequence $\Phi$ forms a pair of dual continuous frames (`isDualContinuousFrame_of_isBiorthogonal`), which is the direction used in the source proof (`main.tex:462-470`).
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2312_06905.corollary_3_14_missing_duality_counterexample` and `Papers.arxiv_2312_06905.corollary_3_14_dual_not_biorthogonal_counterexample` formalize both counterexamples. The amended results are proved in `Papers.arxiv_2312_06905.comp_isParsevalContinuousBiframe_of_dual_iff` (for dual continuous frames) and `Papers.arxiv_2312_06905.isDualContinuousFrame_of_isBiorthogonal` (biorthogonal discrete frame/Bessel pair implies duality).

### 5. Example 3.26 (`main.tex:681-687`)

- **Compiled statement**: On $\mathbb{R}^2$, for the Riesz basis $\Xi = \{(1, -2), (-1, 0)\}$ and orthonormal basis $e = \{(\frac{1}{2}, \frac{\sqrt{3}}{2}), (-\frac{\sqrt{3}}{2}, \frac{1}{2})\}$, $(\{e_\omega\}, \{\Xi_\omega\})$ is claimed to form a continuous biframe for $\mathbb{R}^2$.
- **Note**: For $v = (x, y) \in \mathbb{R}^2$, the full two-term sum is
  $$\sum_{\omega=0}^{1} \langle (x, y), e_\omega \rangle \langle \Xi_\omega, (x, y) \rangle = \left(\frac{1}{2} + \frac{\sqrt{3}}{2}\right) x^2 + \left(\frac{\sqrt{3}}{2} - \frac{3}{2}\right) x y - \sqrt{3} y^2.$$
  At $v = (0, 1)$, this evaluates to $-\sqrt{3} < 0$, so no positive lower biframe bound $C > 0$ can exist.
- **Lean 4 counterexample and formalization**: `Papers.arxiv_2312_06905.example_3_26_counterexample` proves `Orthonormal ℝ e`, the exact inner-product sum `-Real.sqrt 3` at `(0, 1)`, and `¬ IsContinuousBiframe ℝ (Measure.count : Measure (Fin 2)) e Ξ`.

## Source & Attribution

- **Title**: *Continuous biframes in Hilbert Spaces*
- **Author(s)**: Hafida Massit, Roumaissae Eljazzar, Mohamed Rossafi
- **Copyright**: Copyright © 2023 Hafida Massit, Roumaissae Eljazzar, Mohamed Rossafi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.06905 (`arXiv:2312.06905v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, propositions, theorems, corollaries, remarks, and valid examples in Sections 2 and 3 of `arXiv:2312.06905v1` (`main.tex`) are formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with all declarations scoped inside `namespace Papers.arxiv_2312_06905`.

Five mathematical discrepancies in the source preprint (in Examples 3.3, 3.6, and 3.26, Theorem 3.10, and Corollary 3.14) are documented with compiling counterexamples and amended statements in `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2312_06905/`](Papers/arxiv_2312_06905/) — Root module re-exporting the formalization.
- [`Papers/arxiv_2312_06905/Basic.lean`](Papers/arxiv_2312_06905/Basic.lean) — Continuous frames (Definition 2.1, eq. `(2.1)`), controlled and bi-controlled continuous frames, continuous biframes (Definition 3.1, eq. `(3.1)`), Parseval continuous biframes, the weak (Pettis) biframe operator `biframeOperator`, pair frames, dual and `g`-dual frames, biorthogonality, Riesz bases, orthonormal biframe orbits `[e]`, continuous biframe-Riesz (`b`-Riesz) bases, and Neumann-series invertibility (Theorem 2.4).
- [`Papers/arxiv_2312_06905/OperatorCalculus.lean`](Papers/arxiv_2312_06905/OperatorCalculus.lean) — Complex sesquilinear polarization for continuous biframes, positive-operator norm inequality (eq. `(3.4)`), strict positivity of `biframeOperator`, converse biframe construction from strictly positive biframe operators, and the Musazadeh–Khandani operator factorization (Proposition 2.5).
- [`Papers/arxiv_2312_06905/BiframeOperator.lean`](Papers/arxiv_2312_06905/BiframeOperator.lean) — Specializations to continuous and controlled frames (Remark 3.2), positivity, invertibility, and symmetry of continuous biframes (Theorem 3.5, Corollary 3.7), weak and Bochner reconstruction formulas (Theorem 3.8), repaired operator characterization of continuous biframes (Theorem 3.10), Riesz-basis invariance (Theorem 3.11), and operator-action characterizations (Theorem 3.13, Corollary 3.14, Remark 3.15).
- [`Papers/arxiv_2312_06905/BiframeRiesz.lean`](Papers/arxiv_2312_06905/BiframeRiesz.lean) — Characterizations of continuous and Parseval biframes built from Bessel sequences, frames, and Riesz bases (Theorem 3.16, Corollary 3.17, Theorem 3.19, Theorem 3.20), orthonormal biframe orbit characterizations and disjointness (Propositions 3.22 and 3.23), and structure and duality of continuous biframe-Riesz bases (Theorem 3.25, Proposition 3.27, Theorem 3.28, Corollaries 3.29 and 3.30).
- [`Papers/arxiv_2312_06905/ExamplesAndErrata.lean`](Papers/arxiv_2312_06905/ExamplesAndErrata.lean) — Infinite-dimensional `ℓ²(ℕ; ℂ)` and Lebesgue `[0, 1]` non-vacuity witnesses, Example 3.9, and compiling counterexamples for the source statement discrepancies in `## Formalization Notes`.

## Source Correspondence

| Source Item | Lean Declaration(s) |
|:--- |:--- |
| Definition 2.1 (eq. `(2.1)`) | `IsWeaklyMeasurable`, `IsContinuousBessel`, `IsContinuousFrame`, `IsContinuousFrame.toPaperLib` |
| Definitions 2.2, 2.3 | `IsControlledContinuousFrame`, `IsBiControlledContinuousFrame` |
| Theorem 2.4 | `isUnit_of_norm_one_sub_lt_one` |
| Proposition 2.5 | `musazadeh_factorization_iff` |
| Definition 3.1 (eq. `(3.1)`) | `IsContinuousBiframe`, `IsParsevalContinuousBiframe` |
| Remark 3.2 | `IsContinuousBiframe.isContinuousFrame_self`, `isControlledContinuousFrame_of_comp`, `isBiControlledContinuousFrame_of_comp` |
| Example 3.3 | `example_3_3_counterexample` (disproof; see `## Formalization Notes`), `exists_lebesgue_continuousBiframe` (repaired witness) |
| Definition 3.4 | `biframeOperator`, `inner_biframeOperator_apply`, `biframeOperator_apply_eq_integral` |
| Theorem 3.5 | `IsContinuousBiframe.biframeOperator_isPositive`, `biframeOperator_isUnit`, `isStrictlyPositive_biframeOperator`, `isContinuousBiframe_swap_iff` |
| Example 3.6 | `example_3_6_counterexample` (disproof; see `## Formalization Notes`) |
| Corollary 3.7 | `IsContinuousBiframe.isPairFrame` |
| Theorem 3.8 (eq. `(3.3)`) | `biframe_weak_reconstruction_right`, `biframe_weak_reconstruction_left`, `biframe_reconstruction_right`, `biframe_reconstruction_left` |
| Example 3.9 | `example_3_9_positive_non_selfAdjoint` |
| Theorem 3.10 | `isUnit_of_isPositive_of_lower_bound`, `isContinuousBiframe_iff_isPositive_and_isUnit` (repaired), `theorem_3_10_counterexample` |
| Theorem 3.11 | `isContinuousBiframe_isRieszBasis_iff` |
| Theorem 3.13 | `comp_isContinuousBiframe_iff`, `comp_isParsevalContinuousBiframe_iff`, `comp_isParsevalContinuousBiframe_of_parseval_iff` |
| Corollary 3.14 | `comp_isParsevalContinuousBiframe_of_dual_iff`, `isDualContinuousFrame_of_isBiorthogonal` (repaired; see `## Formalization Notes`) |
| Remark 3.15 | `hilbertBasis_comp_isParsevalContinuousBiframe_iff` |
| Theorem 3.16 | `bessel_isContinuousBiframe_iff` |
| Corollary 3.17 | `bessel_isParsevalContinuousBiframe_iff`, `bessel_isParsevalContinuousBiframe_isDual` |
| Definition 3.18 | `IsGDualContinuousFrame` |
| Theorem 3.19 | `IsContinuousBiframe.isGDualContinuousFrame_of_isContinuousBessel`, `frame_isContinuousBiframe_tfae` |
| Theorem 3.20 | `rieszBasis_isContinuousBiframe_iff`, `IsRieszBasis.isRieszBasis_of_isContinuousBiframe` |
| Definition 3.21 | `biframeOrthonormalOrbit` |
| Proposition 3.22 | `mem_biframeOrthonormalOrbit_iff` |
| Proposition 3.23 | `hilbertBasis_eq_of_mem_biframeOrthonormalOrbit` |
| Definition 3.24 | `IsContinuousBiframeRieszBasis` |
| Theorem 3.25 | `isContinuousBiframeRieszBasis_iff`, `HilbertBasis.isContinuousBiframeRieszBasis`, `IsContinuousBiframeRieszBasis.isRieszBasis` |
| Example 3.26 | `example_3_26_counterexample` (disproof; see `## Formalization Notes`) |
| Proposition 3.27 | `isContinuousBiframe_of_mem_biframeOrthonormalOrbit` |
| Theorem 3.28 | `isContinuousBiframeRieszBasis_pair_iff` |
| Corollary 3.29 | `isContinuousBiframeRieszBasis_parseval_iff` |
| Corollary 3.30 | `IsContinuousBiframeRieszBasis.canonicalDual_isContinuousBiframeRieszBasis`, `isContinuousBiframeRieszBasis_of_isDual`, `isContinuousBiframeRieszBasis_of_isBiorthogonal` |
