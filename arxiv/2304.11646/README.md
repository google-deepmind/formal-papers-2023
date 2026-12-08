# Rough Paths above Weierstrass Functions (`arXiv:2304.11646`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Francesco Cellarosi and Zachary Selk, *Rough Paths above Weierstrass
Functions* (`arXiv:2304.11646`, `DOI: 10.5802/crmath.635`, *Comptes Rendus. Mathématique*, 2024).

## Formalization Notes

The notes below record concrete mathematical discrepancies between the compiled text of Francesco
Cellarosi and Zachary Selk, *Rough Paths above Weierstrass Functions* (`arXiv:2304.11646`,
`DOI: 10.5802/crmath.635`, `main.tex`), and the formally verified
statements in `Papers.arxiv_2304_11646`, together with compiling Lean 4 counterexamples and sharp
amended theorems.

---

### 1. Theorem 2.8 (`main.tex:170–178`)

#### Source statement

`main.tex:170–178` states:

> Let $(X_N, \mathbb{X}_N) \in \mathscr{C}^\beta$ for some $\beta \in (1/3, 1, 2]$ and every $N \ge 1$. Suppose that $\sup_N \|X_N\|_\beta < \infty$ and $\sup_N \|\mathbb{X}_N\|_{2\beta} < \infty$, and that $X_N(t) \to X(t)$ and $\mathbb{X}_N(0, t) \to \mathbb{X}(0, t)$ pointwise for all $t$. Then $(X, \mathbb{X}) \in \mathscr{C}^\beta$ and $(X_N, \mathbb{X}_N) \to (X, \mathbb{X})$ in $\mathscr{C}_g^\alpha$ as $N \to \infty$ for all $1/3 < \alpha < \beta$.

#### Discrepancies

1. **Interval typo (`main.tex:171`)**: `(1/3,1,2]` is a typographical slip for `(1/3,1/2]`.
2. **Omitted Chen's relation on the limit $(X, \mathbb{X})$**: Pointwise convergence of $X_N(t)$ and the single-basepoint evaluations $\mathbb{X}_N(0, t)$ does not constrain $\mathbb{X}(s, t)$ when $s > 0$. Even for constant smooth approximations $(X_N, \mathbb{X}_N) = (0, 0) \in \mathring{\mathscr{C}}_g^\beta \subset \mathscr{C}^\beta$ with vanishing Hölder norms, choosing $X = 0$ and $\mathbb{X}(s, t) = 0$ for $s = 0$ and $\mathbb{X}(s, t) = E_{0,0}$ for $s > 0$ satisfies all stated hypotheses while $(X, \mathbb{X})$ fails to lie in $\mathscr{C}^\beta$ or $\mathscr{C}^\alpha$ for any $0 < \alpha < \beta$.
3. **Omitted geometric assumption $(X_N, \mathbb{X}_N) \in \mathscr{C}_g^\beta$**: Even when $(X, \mathbb{X})$ satisfies Chen's relation, membership $(X_N, \mathbb{X}_N) \in \mathscr{C}^\beta$ does not force the limit $(X, \mathbb{X})$ into the geometric closure $\mathscr{C}_g^\alpha$. Taking the constant non-geometric rough path $X_N(t) = X(t) = 0$ and $\mathbb{X}_N(s, t) = \mathbb{X}(s, t) = (t - s) E_{0,0}$ satisfies all stated hypotheses in $\mathscr{C}^\beta$ (plus Chen's relation), yet $(X, \mathbb{X}) \notin \mathscr{C}_g^\alpha$ because its symmetric part fails the shuffle identity.

#### Compiling counterexamples and adjusted formulations (`RoughPathInterpolation.lean`)

All declarations below are verified in `Papers/arxiv_2304_11646/RoughPathInterpolation.lean` under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Counterexamples**:
  - `Papers.arxiv_2304_11646.not_interpolation_holderRoughPath_without_chen_limit`: refutes the conclusion $(X, \mathbb{X}) \in \mathscr{C}^\beta$ and $(X, \mathbb{X}) \in \mathscr{C}^\alpha$ for every $T > 0$, $d \ge 1$, and $1/3 < \alpha < \beta \le 1/2$, even when $(X_N, \mathbb{X}_N) \in \mathring{\mathscr{C}}_g^\beta$.
  - `Papers.arxiv_2304_11646.not_interpolation_closureSmoothRoughPath_of_holderRoughPath`: refutes $(X, \mathbb{X}) \in \mathscr{C}_g^\alpha$ for every $T > 0$, $d \ge 1$, and $1/3 < \alpha < \beta \le 1/2$ even when $(X, \mathbb{X}) \in \mathscr{C}^\beta$ satisfies Chen's relation.
- **Adjusted formulations**:
  - `Papers.arxiv_2304_11646.interpolation_holderRoughPath`: assuming Chen's relation on $(X, \mathbb{X})$ yields $(X, \mathbb{X}) \in \mathscr{C}^\beta$ and convergence $(X_N, \mathbb{X}_N) \to (X, \mathbb{X})$ in $\|\cdot\|_{\alpha, 2\alpha}$ for all $0 < \alpha < \beta$.
  - `Papers.arxiv_2304_11646.interpolation_closureSmoothRoughPath`: additionally assuming $(X_N, \mathbb{X}_N) \in \mathscr{C}_g^\beta$ for all $N$ yields $(X, \mathbb{X}) \in \mathscr{C}_g^\alpha$ and convergence in $\mathscr{C}_g^\alpha$. (This matches the paper's actual invocation in the proof of Theorem 3.5, where $\mathbf{W}_N \in \mathring{\mathscr{C}}_g^\beta$ and $\mathbf{W}$ satisfies Chen's relation.)

---

### 2. Second-Level Tail Estimate in Theorem 3.5 (Eq. (3.15), `main.tex:415–423`)

#### Source statement

In the proof of Theorem 3.5, lines 417–422 write the tail remainder over
$\mathbb{N}^2 \setminus \{0, \dots, N\}^2$ (starting the border-strip sums at $n = 1, \ell = 1$
rather than $n = 0, \ell = 0$) and state Eq. (3.15) (`main.tex:420–422`):

\[
\sup_{s, t \in [0, 1]} |I_{(b_i, \alpha_i), (b_j, \alpha_j)}(s, t) - I^N_{(b_i, \alpha_i), (b_j, \alpha_j)}(s, t)| \lesssim b_i^{(-\alpha_i + \varepsilon') N} b_j^{(-\alpha_j + \varepsilon') N}
\]

for any $0 < \varepsilon' < \min\{\alpha_i, \alpha_j\}$.

#### Note

The two border strips $\sum_{n=0}^\infty \sum_{\ell=N+1}^\infty$ and
$\sum_{n=N+1}^\infty \sum_{\ell=0}^\infty$ sum over indices where only *one* of $n, \ell$ exceeds
$N$. By geometric series summation, their magnitude is bounded by the **sum**
$b_i^{(-\alpha_i + \varepsilon') N} + b_j^{(-\alpha_j + \varepsilon') N}$, not the **product**
$b_i^{(-\alpha_i + \varepsilon') N} b_j^{(-\alpha_j + \varepsilon') N}$.

For any diagonal pair with $b_1 = b_2 = 3$, $\alpha_1 = \alpha_2 = 1/2$, $\varepsilon' = 1/8$, and
$(s, t) = (0, 1)$, the exact diagonal identity
$I_{(b,\alpha),(b,\alpha)}(s, t) = \frac{1}{2}(W_{b,\alpha}(t) - W_{b,\alpha}(s))^2$ gives
$|I(0, 1) - I^N(0, 1)| \ge 2 \cdot 3^{-N/2}$, whereas the literal right-hand side of
Eq. (3.15) decays as $(3^{-3/8} \cdot 3^{-3/8})^N = 3^{-3N/4}$. Because
$3^{-N/2} / 3^{-3N/4} = 3^{N/4} \to \infty$, no constant $C \in \mathbb{R}$ makes the product bound
hold uniformly in $N$.

#### Compiling counterexamples and adjusted formulations (`IteratedIntegralBounds.lean`, `IteratedIntegralMatrix.lean`, `MainTheorem.lean`)

- **Counterexamples**:
  - `Papers.arxiv_2304_11646.abs_weierstrassIteratedIntegral_sub_trunc_three_half_ge` & `Papers.arxiv_2304_11646.not_eq_sup_second_product_bound` (`IteratedIntegralBounds.lean`): constructs the diagonal witness $b_1 = b_2 = 3$, $\alpha_1 = \alpha_2 = 1/2$, $\varepsilon' = 1/8$, $(s, t) = (0, 1)$ satisfying all standing hypotheses of Theorem 3.5 and proves that no $C \in \mathbb{R}$ satisfies Eq. (3.15).
  - `Papers.arxiv_2304_11646.not_eq_sup_second_product_bound_matrix` (`MainTheorem.lean`): specializes to the $2 \times 2$ matrix process with distinct multiplicatively independent bases $b = (3, 2)$ and $\alpha = (1/2, 1/2)$, showing that the $(0, 0)$ entry already refutes Eq. (3.15).
- **Adjusted formulations (Theorem 3.5 preserved)**:
  - `Papers.arxiv_2304_11646.exists_abs_weierstrassIteratedIntegral_sub_trunc_le` (`IteratedIntegralBounds.lean`): proves the sharp border-strip tail estimate
    $|I(s, t) - I^N(s, t)| \le C\,(b_1^{(-\alpha_1 + \varepsilon') N} + b_2^{(-\alpha_2 + \varepsilon') N})$ uniformly in $N \in \mathbb{N}$ and $s, t \in \mathbb{R}$ (and `exists_abs_weierstrassSinIteratedIntegral_sub_trunc_le` for the sine case).
  - `Papers.arxiv_2304_11646.exists_norm_weierstrassIteratedMatrix_sub_trunc_le` (`IteratedIntegralMatrix.lean`) & `Papers.arxiv_2304_11646.exists_roughPathNorm_weierstrass_sub_trunc_le_geom` (`MainTheorem.lean`): deduces $\|\mathbb{A}(s, t) - \mathbb{A}_N(s, t)\| \le C\,(\max_k b_k^{-\alpha_k + \varepsilon'})^N$, confirming that the geometric rate Eq. (3.13) in Theorem 3.5 remains completely valid.

---

### 3. Proof-Step Notes in Proposition 3.2 (Statement Unaffected)

Proposition 3.2 (`main.tex:222–232`) holds verbatim and is
formalized without additional hypotheses in `exists_abs_weierstrassIteratedIntegralTrunc_le`. The
formalization resolves three proof-step discrepancies inside `main.tex:294–329`:

1. **Missing $\pi$ in off-resonance antiderivatives (`main.tex:295`)**: The cosine arguments in line 295 omit $\pi$ (`\cos(t(b_1^n \pm b_2^\ell))` instead of `\cos(\pi t(b_1^n \pm b_2^\ell))`), while retaining the outer $\pi$ factor; the bound at line 304 is unaffected (`weierstrassModeIntegral_eq_of_pow_ne`, `abs_weierstrassModeIntegral_le_div_add_three` in `ModeIntegralBounds.lean`).
2. **Boundary modes $n = 0$ or $\ell = 0$ in Bound (iv), Case 2 (`main.tex:308–313`)**: Fel'dman's lemma (Lemma 3.3, line 235) requires $n, \ell \ge 1$, and the simplification $\lesssim n^P \ell^P$ at line 312 vanishes when $n = 0$ or $\ell = 0$. While Region $\mathbf{IV}$ in Proposition 3.2 has $n \ge N_1 + 1 \ge 1$ and $\ell \ge N_2 + 1 \ge 1$, Corollary 3.4 (line 380) applies Bound (iv) (Eq. (3.11)) starting from $n = 0, \ell = 0$. Handling $n = 0$ or $\ell = 0$ directly gives $b_2^\ell / |b_2^\ell - b_1^n| \le 2$, establishing $|J^{n,\ell}(s, t)| \le (\max(3, n, \ell))^P + 5 \le C\, b_1^{\varepsilon n} b_2^{\varepsilon \ell}$ for all $n, \ell \in \mathbb{N}$ (`exists_abs_weierstrassModeIntegral_le_rpow_max_of_irrational`, `exists_abs_weierstrassModeIntegral_and_sin_le_mul_rpow` in `ModeIntegralBounds.lean`).
3. **Exponent swap and asymmetric branch in Bound (iv), Case 3 (`main.tex:320–328`)**: Line 320 writes $b_1 = b^{q_1}$, $b_2 = b^{q_2}$ and then assumes $\ell q_1 > n q_2$ and $b_2^\ell = b^{\ell q_1}$ (swapping $q_1$ and $q_2$); furthermore, the ratio $b_2^\ell / |b_2^\ell - b_1^n|$ is asymmetric in $b_1^n$ and $b_2^\ell$, so both branches $\ell q_2 > n q_1$ and $n q_1 > \ell q_2$ require checking (`div_abs_pow_sub_pow_le_two_of_not_irrational` in `Feldman.lean`, yielding the uniform bound $\le 2$ in both cases).

## Source & Attribution

- **Title**: *Rough Paths above Weierstrass Functions*
- **Author(s)**: Francesco Cellarosi, Zachary Selk
- **Copyright**: Copyright © 2023 Francesco Cellarosi, Zachary Selk (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.11646 (`arXiv:2304.11646v2`); DOI: https://doi.org/10.5802/crmath.635; Comptes Rendus. Mathématique
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

This repository formalizes all mathematical definitions, lemmas, propositions, theorems, corollaries,
and example constructions in `main.tex` (up to `\end{document}`),
together with the general Banach-space linear rough differential equation (RDE) existence, uniqueness,
smooth equivalence, and Itô–Lyons stability theory in `PaperLib.Probability.RoughPath.*`.

### Formalization Boundaries & Source Notes

- **Discrepancies in the source text**: Literal statements of Theorem 2.8 and the product tail bound Eq. (3.15) in the proof of Theorem 3.5 admit counterexamples under the paper's stated hypotheses; both are formally disproved and amended in Lean, and Proposition 3.2's proof adjustments are documented in `## Formalization Notes`.
- **Numerical captions and plots**: Decimal approximations and plotted trajectories in Figures 1 and 2 are replaced by exact symbolic definitions, strict rational bounds (`figOneExponents_bounds`: $2/5 < \alpha_i < 1/2$), exact $C^1$ ODE equations (`figTwoRDEApprox_ode` for all $N$, instantiated at $N = 4, 8, 12$ in `figTwo_figure2_witness`), and uniform/geometric convergence theorems (`tendstoUniformly_figTwoRDEApprox`, `exists_norm_figTwoRDESolution_sub_approx_le_geom`).

---

## Module Map & Source Correspondence

### Paper Modules (`Papers/arxiv_2304_11646/` & `Papers/arxiv_2304_11646/*.lean`)

| Module | Source Coverage (`main.tex`) | Key Declarations (`Papers.arxiv_2304_11646.*`) |
|:--- |:--- |:--- |
| `RoughPathDefs` | Sec. 2: Defs. 2.1, 2.3; Thm. 2.2; Rem. 2.4 | `euclidOuterProdCLM`, `roughPathNorm`, `IsRoughPathAbove`, `nnHolderNorm_restrict_eq_nnTwoParamHolderNorm`, `tendsto_youngRiemannSum_euclidOuterProd`, `mem_holderRoughPathSet_iff_isRoughPathAbove` |
| `RoughPathGeometric` | Sec. 2: Rems. 2.5, 2.7; Def. 2.6 | `smoothIteratedIntegral`, `uncenteredLevyArea`, `recastRoughPathCLM`, `smoothRoughPathLift`, `smoothRoughPathSet`, `closureSmoothRoughPathSet`, `closureSmoothRoughPathSet_subset_geometricHolderRoughPathSet`, `exists_euclidHolderRoughPath_add_not_mem` |
| `RoughPathInterpolation` | Sec. 2: Thm. 2.8; Sec. 3 interpolation | `nnTwoParamHolderNorm_le_rpow_mul_sup`, `roughPathNorm_le_rpow_mul_sup`, `not_interpolation_closureSmoothRoughPath_of_holderRoughPath`, `not_interpolation_holderRoughPath_without_chen_limit`, `interpolation_holderRoughPath`, `interpolation_closureSmoothRoughPath` |
| `Feldman` | Sec. 3: Lem. 3.3; Case 2–3 prep; Fig. 1–2 bases | `irrational_log_div_iff_pow_ne_pow`, `irrational_log_div_iff_isMulIndepPair`, `irrational_log_two_div_log_three`, `feldman_abs_pow_sub_pow_ge`, `exists_rpow_max_three_le_mul_rpow`, `exists_common_base_of_not_irrational_log_div`, `div_abs_pow_sub_pow_le_two_of_not_irrational` |
| `WeierstrassDefs` | Sec. 1 (scalar lift, Fig. 1 symmetry); Sec. 3 Eqs. (3.1)–(3.2) | `weierstrassCos`, `weierstrassCosAB`, `weierstrassSin`, `weierstrassVec`, `weierstrassVecAB`, `weierstrassSinVec`, `weierstrass_param_equiv`, `weierstrassVec_one_add_eq_one_sub`, `scalarIteratedIntegral`, `isRoughPathAbove_scalarToEuclid` |
| `WeierstrassHolder` | Sec. 3: Prop. 3.1, Eq. (3.14), Prop. 3.7 | `holderWith_weierstrassCos`, `memHolder_weierstrassVec_of_le`, `norm_weierstrassVec_increment_sub_trunc_le`, `nnHolderNorm_weierstrassCos_sub_trunc_ge_of_odd`, `nnHolderNorm_weierstrassCos_sub_trunc_ge_of_even`, `not_tendsto_nnHolderNorm_weierstrassVec_sub_trunc` |
| `ModeIntegralBounds` | Sec. 3: Prop. 3.2 proof, Eq. (3.7), Bounds (i)–(iv) | `weierstrassModeIntegral`, `weierstrassSinModeIntegral`, `abs_weierstrassModeIntegral_le_sq`, `abs_weierstrassModeIntegral_le_mul_abs_sub_right`, `abs_weierstrassModeIntegral_le_mul_abs_sub_left`, `exists_abs_weierstrassModeIntegral_and_sin_le_mul_rpow` |
| `DoubleSumEstimates` | Sec. 3: Four-quadrant decomposition & border-strip tail | `exists_double_sum_abs_weierstrassModeIntegral_le`, `summable_weierstrassModeIntegral`, `tendsto_double_sum_weierstrassModeIntegral`, `exists_tsum_sub_double_sum_weierstrassModeIntegral_le` |
| `IteratedIntegralBounds` | Sec. 3: Prop. 3.2, Cor. 3.4, Rem. 3.6, Eq. (3.15) disproof | `weierstrassIteratedIntegralTrunc`, `weierstrassIteratedIntegral`, `exists_abs_weierstrassIteratedIntegralTrunc_le`, `tendsto_weierstrassIteratedIntegralTrunc`, `tendsto_uncentered_weierstrassCosTrunc_integral`, `exists_abs_weierstrassIteratedIntegral_sub_trunc_le`, `not_eq_sup_second_product_bound` |
| `IteratedIntegralMatrix` | Sec. 1 & 3: Matrix processes $\mathbb{A}_N, \mathbb{A}$, Chen & shuffle | `weierstrassIteratedMatrix`, `weierstrassIteratedMatrixAB`, `weierstrassSinIteratedMatrix`, `weierstrassIteratedMatrix_chen`, `weierstrassIteratedMatrix_shuffle`, `exists_twoParamHolderWith_weierstrassIteratedMatrix`, `exists_norm_weierstrassIteratedMatrix_sub_trunc_le` |
| `MainTheorem` | Sec. 1 Thm. 1.1; Sec. 3 Thm. 3.5 & Eq. (3.13) | `weierstrassRoughPath`, `weierstrassHolderRoughPath`, `weierstrassGeometricRoughPath`, `exists_roughPathNorm_weierstrass_sub_trunc_le_geom`, `weierstrassRoughPath_mem_closureSmoothRoughPathSet`, `weierstrassAB_tendsto_and_geometricRoughPath`, `not_eq_sup_second_product_bound_matrix` |
| `SineAndPlanarWitness` | Sec. 3 Rem. 3.6; Sec. 1 Fig. 1 planar witness | `weierstrassSinRoughPath`, `exists_roughPathNorm_weierstrassSin_sub_trunc_le_geom`, `weierstrassSinRoughPath_mem_closureSmoothRoughPathSet`, `figOneBases`, `figOneAmps`, `figOneExponents`, `figOneExponents_bounds`, `figOneHolderRoughPath`, `figOne_weierstrass_roughPath_witness` |
| `PointwiseSeries` | Sec. 3.1: Prop. 3.8 & positive-frequency sharpness | `posFreqSeriesTrunc`, `posFreqSeries`, `exists_tendsto_integral_posFreqSeriesTrunc_mul_deriv`, `integral_oppositeSignFreq_zero_one`, `not_exists_tendsto_integral_oppositeSignFreq` |
| `ComplexWeierstrass` | Sec. 1 & 3.1: Complex Weierstrass & mixed cosine–sine divergence | `complexWeierstrassPos`, `exists_tendsto_integral_weierstrassCosSinPosTrunc_add`, `tendsto_integral_weierstrassCosPosTrunc_mul_deriv_sin_neg_one_one_atTop`, `integral_centeredMixedWeierstrass_neg_one_one`, `imkeller_weierstrass_example_divergence`, `imkeller_weierstrass_fig1_witness` |
| `ExampleRDE` | Sec. 4: Linear RDE approximation, Eqs. (4.1)–(4.2), Fig. 2 | `euclidRoughContraction`, `tendstoUniformly_linearRDESolution_weierstrass`, `tendstoUniformly_linearRDESolution_weierstrassAB`, `figTwoMatrix`, `figTwoCommutator_ne_zero`, `figTwoVectorField`, `figTwoRDESolution`, `figTwoRDEApprox`, `figTwoRDEApprox_ode`, `figTwo_figure2_witness` |

### Supporting Linear RDE Infrastructure (`PaperLib.Probability.RoughPath.*`)

All four modules prove general Banach-space linear RDE theory (Friz–Hairer, Chapter 8) under
standard Lean axioms:

- `PaperLib.Probability.RoughPath.ControlledGluing`: continuous linear pushforward `ControlledPath.mapCLM`, subinterval restriction `ControlledPath.restrict`, `roughIntegral_restrict`, `roughIntegral_self`, and binary gluing `ControlledPath.glue`.
- `PaperLib.Probability.RoughPath.LinearRDEExistence`: `RoughPath.IsLinearRDESolution`, `isLinearRDESolution_iff_fixedPt`, $\mathbb{R}$-linearity and gluing of solutions, short-interval Picard contraction, and unconditional global existence `exists_isLinearRDESolution`.
- `PaperLib.Probability.RoughPath.LinearRDEStability`: fixed-driver and two-driver Itô–Lyons Lipschitz stability `exists_lipschitz_isLinearRDESolution_on_ball`, global uniqueness `IsLinearRDESolution.unique`, canonical solution map `linearRDESolution`, uniform filter convergence, and geometric rate inheritance `exists_norm_linearRDESolution_path_sub_le_geom`.
- `PaperLib.Probability.RoughPath.LinearRDESmooth`: canonical smooth rough-path lift `RoughPath.smoothRoughPathLift`, `roughIntegral_eq_intervalIntegral_of_contDiff`, and full $C^1$ ODE equivalence `exists_contDiff_ode_extension_linearRDESolution`.

---

## Verification

To build, lint, and audit the formalization and supporting RDE modules:

```bash
lake build \
  PaperLib.Probability.RoughPath.ControlledGluing \
  PaperLib.Probability.RoughPath.LinearRDEExistence \
  PaperLib.Probability.RoughPath.LinearRDESmooth \
  PaperLib.Probability.RoughPath.LinearRDEStability
lake exe runLinter --no-build
lake exe module-system Papers.arxiv_2304_11646 \
  PaperLib.Probability.RoughPath.ControlledGluing \
  PaperLib.Probability.RoughPath.LinearRDEExistence \
  PaperLib.Probability.RoughPath.LinearRDESmooth \
  PaperLib.Probability.RoughPath.LinearRDEStability
lake exe axioms --module Papers.arxiv_2304_11646 \
  PaperLib.Probability.RoughPath.ControlledGluing \
  PaperLib.Probability.RoughPath.LinearRDEExistence \
  PaperLib.Probability.RoughPath.LinearRDESmooth \
  PaperLib.Probability.RoughPath.LinearRDEStability
```
