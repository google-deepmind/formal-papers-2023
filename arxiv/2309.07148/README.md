# An Extension of the Cartwright–McMullen Theorem in Fractional Calculus for the Smooth Stieltjes Case

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The main results of Daniel Cao Labora, *"An extension of the Cartwright-McMullen theorem in fractional calculus for the smooth Stieltjes case"* (`arXiv:2309.07148v1`, `StieltjesInterpolation.tex`), hold in full generality under standard Lean axioms. During formalization we recorded three localized typographical or boundary-case items in Section 1 and in the proof of Theorem 3.1, together with amended statements and formal counterexamples where applicable.

### 1. Theorem 1.4 (`StieltjesInterpolation.tex`, ll. 117–124, `arXiv:2309.07148v1`): Strict Positivity $\lambda, \mu \in \mathbb{R}^+$ when a Factor Vanishes

- **Source text**: Theorem 1.4 (citing Titchmarsh, *Proc. London Math. Soc.* **25** (1926), 283–302) states that for any $f, g \in L^1[a, b]$ with $f * g \equiv 0$, there exist strictly positive $\lambda, \mu \in \mathbb{R}^+$ such that $f \equiv 0$ a.e. on $[a, a + \lambda]$, $g \equiv 0$ a.e. on $[a, a + \mu]$, and $\lambda + \mu \ge b - a$.
- **Observation**: If $f = 0$ and $g = 1$ in $L^1[0, 1]$, then $f * g = 0$, yet $g$ cannot vanish almost everywhere on $[0, \mu]$ (or $[0, \min(1, \mu)]$) for any $\mu > 0$.
- **Formalization**:
  - Counterexample: `Papers.arxiv_2309_07148.exists_counterexample_titchmarsh_pos_unguarded` in `Operators.lean` ($a = 0, b = 1$, $f = 0, g = 1 \in L^1[0, 1]$).
  - Amended statements: `Papers.arxiv_2309_07148.exists_nonneg_ae_eq_zero_of_intervalConvCLM_eq_zero` (allowing $\lambda, \mu \in [0, b - a]$ for arbitrary $f, g \in L^1[a, b]$ with $a \le b$) and `Papers.arxiv_2309_07148.exists_pos_ae_eq_zero_of_intervalConvCLM_eq_zero` (giving strictly positive $\lambda, \mu \in (0, b - a)$ when $a < b$, $f \ne 0$, and $g \ne 0$). Downstream injectivity (`injective_intervalConvCLM_of_forall_pos_not_ae_eq_zero`, `injective_riemannLiouvilleLpCLM`) is completely unaffected.

### 2. Remark 1.6 (`StieltjesInterpolation.tex`, ll. 142–143, `arXiv:2309.07148v1`): Domain Swap in Partial Composition Sections

- **Source text**: Following Lemma 1.5, where $\mathrm{Comp} : \mathcal{B}(X, Y) \times \mathcal{B}(Y, Z) \to \mathcal{B}(X, Z)$ is defined by $\mathrm{Comp}(g, f) = f \circ g$, Remark 1.6 writes *"given a function $g \in \mathcal{B}(Y, Z)$, then the map $\mathrm{Comp}_{(g, \cdot)} : \mathcal{B}(X, Y) \to \mathcal{B}(X, Z)$ defined as $\mathrm{Comp}_{(g, \cdot)}(f) = f \circ g$ is continuous. Analogously, given a function $f \in \mathcal{B}(X, Y)$, then the map $\mathrm{Comp}_{(\cdot, f)} : \mathcal{B}(Y, Z) \to \mathcal{B}(X, Z)$ defined as $\mathrm{Comp}_{(\cdot, f)}(g) = f \circ g$ is continuous."*
- **Observation**: For $f \circ g \in \mathcal{B}(X, Z)$ to be well-typed (matching Lemma 1.5 and the composition display in Section 3, l. 204), the fixed pre-composition map $g$ lies in $\mathcal{B}(X, Y)$ with $\mathrm{Comp}_{(g, \cdot)} : \mathcal{B}(Y, Z) \to \mathcal{B}(X, Z)$, while the fixed post-composition map $f$ lies in $\mathcal{B}(Y, Z)$ with $\mathrm{Comp}_{(\cdot, f)} : \mathcal{B}(X, Y) \to \mathcal{B}(X, Z)$.
- **Formalization**:
  - Counterexample / witness: `Papers.arxiv_2309_07148.exists_counterexample_remark_comp_swap` in `Operators.lean` ($X = \mathbb{R}$, $Y = \mathbb{R} \times \mathbb{R}$, $Z = \mathbb{R}$, $g = \mathrm{fst} \in \mathcal{B}(Y, Z)$, $f = \mathrm{inl} \in \mathcal{B}(X, Y)$, where $g \circ f = \mathrm{id}_{\mathbb{R}} \in \mathcal{B}(X, Z)$ while $f \circ g$ acts on $Y = \mathbb{R} \times \mathbb{R}$ rather than $X = \mathbb{R}$ and is not even well-typed when $Z \ne X$).
  - Amended statements: `Papers.arxiv_2309_07148.compProdRight` ($g \in \mathcal{B}(X, Y) \implies \mathrm{Comp}_{(g, \cdot)} : \mathcal{B}(Y, Z) \to \mathcal{B}(X, Z)$) and `Papers.arxiv_2309_07148.compProdLeft` ($f \in \mathcal{B}(Y, Z) \implies \mathrm{Comp}_{(\cdot, f)} : \mathcal{B}(X, Y) \to \mathcal{B}(X, Z)$) in `Operators.lean`, together with `continuous_compProdRight` and `continuous_compProdLeft`, which compose directly in `StieltjesIntegral.lean` and `StieltjesTheorem.lean`.

### 3. Proof of Theorem 3.1 (`StieltjesInterpolation.tex`, ll. 182–183, `arXiv:2309.07148v1`): $L^p$ Norm Exponent $m^{-1/p}$ vs. $m^{-1}$ for $R_h$

- **Source text**: To show that $R_h : L^p[h(a), h(b)] \to L^p[a, b]$, $R_h(f) = f \circ h$, is bounded for $p \in [1, \infty]$, the proof writes $\|f\|_{L^p[h(a), h(b)]} = \int_{h(a)}^{h(b)} |f(t)|\,\mathrm{d}t \ge m \int_a^b |f(h(t))|\,\mathrm{d}t$ (where $m = \min_{t \in [a, b]} h'(t) > 0$) and concludes $\|R_h(f)\|_{L^p[a, b]} \le \frac{1}{m} \|f\|_{L^p[h(a), h(b)]}$.
- **Observation**: The displayed integral norm is the $L^1$ norm; for general $p \in [1, \infty]$, raising $|f|^p$ to the power $1/p$ after changing variables yields the sharp constant $m^{-1/p}$ (interpreted as $1$ for $p = \infty$), whereas $m^{-1}$ fails when $p > 1$ and $m > 1$. The statement of Theorem 3.1 itself only uses boundedness of $R_h$ and is completely unaffected.
- **Formalization**:
  - Counterexample at $p = 2$: `Papers.arxiv_2309_07148.exists_counterexample_stieltjesPullbackLpCLE_l1_bound_at_two` in `Pullback.lean` ($a = 0, b = 1$, $h(t) = 4t$ with $h' \equiv 4 = m > 0$, $f = 1 \in L^2[0, 4]$, where $\|R_h f\|_{L^2[0, 1]} = 1 > \frac{1}{4}\|f\|_{L^2[0, 4]} = \frac{1}{2}$).
  - General $L^p$ and $L^1$ bounds: `Papers.arxiv_2309_07148.norm_stieltjesPullbackLpCLE_apply_le` ($\|R_h f\|_{L^p[a, b]} \le m^{-1/p} \|f\|_{L^p[h(a), h(b)]}$ for all $1 \le p \le \infty$) and `Papers.arxiv_2309_07148.norm_stieltjesPullbackLpCLE_one_apply_le` ($\|R_h f\|_{L^1[a, b]} \le m^{-1} \|f\|_{L^1[h(a), h(b)]}$ at $p = 1$).

## Source & Attribution

- **Title**: *An extension of the Cartwright-McMullen theorem in fractional calculus for the smooth Stieltjes case*
- **Author(s)**: Daniel Cao Labora
- **Copyright**: Copyright © 2023 Daniel Cao Labora (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.07148 (`arXiv:2309.07148v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This directory provides a complete, `sorry`-free Lean 4 formalization of `arXiv:2309.07148v1` (`StieltjesInterpolation.tex`, compiled lines 1–230) inside `namespace Papers.arxiv_2309_07148`, exported via `Papers/arxiv_2309_07148/`.

Every definition, proposition, lemma, remark, theorem, and proof argument in the compiled paper — including both the $L^p[a, b]$ ($1 \le p \le \infty$) development and the Section 1 continuous-function space $\mathcal{C}([a, b])$ analogues — is proved unconditionally under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with **zero megatheorems** and zero unproved external hypotheses.

## Canonical Shared Carriers

- **$L^p[a, b]$ ($1 \le p \le \infty$)**: `MeasureTheory.Lp ℝ p (volume.restrict (Set.Icc a b))` (`p : ℝ≥0∞`, `[Fact (1 ≤ p)]`)
- **$\mathcal{C}([a, b])$**: `C(Set.Icc a b, ℝ)` (`ContinuousMap`)
- **Bounded linear operators & isomorphisms**: `X →L[ℝ] Y` (`ContinuousLinearMap`), `X ≃L[ℝ] Y` (`ContinuousLinearEquiv`)
- **Lebesgue–Stieltjes integrators & measures**: `StieltjesFunction ℝ`, `StieltjesFunction.measure` (`Mathlib.MeasureTheory.Measure.Stieltjes`)
- **Riemann–Liouville fractional integral**: `MeasureTheory.riemannLiouvilleIntegral` (`PaperLib.Analysis.SpecialFunctions.RiemannLiouville`)
- **Titchmarsh & Phragmén convolution foundations**: `PaperLib.Analysis.Convolution.Titchmarsh.{InitialZero,Phragmen,Uniqueness}`

## Module Map

| Module | Lines | Summary |
|:--- | ---: |:--- |
| `Papers/arxiv-2309.07148/KernelConv.lean` | 633 | Def. 1.1, fractional kernel $g_{a,\alpha} \in L^1[a, b]$ (Eq. (1.1)), exact $L^1$ norm, continuity on $(0, \infty)$, and shifted causal convolution $C_a : L^1[a, b] \to \mathcal{B}(L^p[a, b])$ |
| `Papers/arxiv-2309.07148/SmoothInverse.lean` | 375 | $C^1([a, b])$ positive-derivative integrator calculus, tangent-line extension `smoothStieltjesExt`, and global $C^1$ inverse diffeomorphism `smoothStieltjesInv` |
| `Papers/arxiv-2309.07148/Operators.lean` | 480 | Prop. 1.2, Thm. 1.4 Titchmarsh on $L^1[a, b]$ (+ zero-factor counterexample), injectivity of $C_a(g)$ and $I_{a^+}^\alpha$, Lem. 1.5, and Rem. 1.6 |
| `Papers/arxiv-2309.07148/Pullback.lean` | 398 | Pullback isomorphism $R_h : L^p[h(a), h(b)] \simeq_L L^p[a, b]$, $R_h^{-1} = R_{h^{-1}}$, sharp $m^{-1/p}$ norm bound, and $p = 2$ counterexample to $m^{-1}$ |
| `Papers/arxiv-2309.07148/StieltjesIntegral.lean` | 601 | Def. 1.3 (`stieltjesRiemannLiouvilleIntegral`), `StieltjesFunction` measure bridge (`stieltjesIntegrator`, `stieltjesRiemannLiouvilleIntegral_one_eq_stieltjesMeasure`), `stieltjesRiemannLiouvilleLpCLM`, conjugation $I_{h,a^+}^\alpha = R_h \circ I_{h(a)^+}^\alpha \circ R_h^{-1}$ (Eq. (3.1)), Stieltjes Index Law, continuity, and $h = \exp$ witness |
| `Papers/arxiv-2309.07148/PhragmenPairs.lean` | 608 | Sum-of-squares Phragmén half-interval vanishing ($f * f + g * g = 0 \implies f = g = 0$ on half the interval) on $[0, 2a]$ and $L^1[a, b]$ |
| `Papers/arxiv-2309.07148/TitchmarshRoots.lean` | 751 | Convolution powers $u^{*m}$, real factorization of $X^m - 1$ via `Unitization`, and real $m$-th root uniqueness $u^{*m} = v^{*m} \implies u = \pm v$ in $L^1[a, b]$ |
| `Papers/arxiv-2309.07148/CartwrightMcMullen.lean` | 611 | Shifted monomials, Weierstrass $L^1[a, b]$ density, commutation with $C_a(g)$, convolution reduction of $I_{a^+}^1 \circ J(\alpha)$, and Thm. 2.1 on $L^p[a, b]$ |
| `Papers/arxiv-2309.07148/StieltjesTheorem.lean` | 241 | Integer-order conjugation, conjugated family $K(\alpha) = R_h^{-1} \circ J(\alpha) \circ R_h$ (Eq. (3.2)), Thm. 3.1 on $L^p[a, b]$, and $h = \exp$ joint non-vacuity witness on $L^2[0, 1]$ |
| `Papers/arxiv-2309.07148/ContinuousOperators.lean` | 665 | $\mathcal{C}([a, b])$ Riemann–Liouville operator `riemannLiouvilleContCLM` (Prop. 1.2), causal convolution `convContCLM`, and Weierstrass sup-norm density |
| `Papers/arxiv-2309.07148/ContinuousSpace.lean` | 771 | $\mathcal{C}([a, b])$ Cartwright–McMullen theorem (Thm. 2.1), pullback isometry `stieltjesPullbackContCLE`, Stieltjes operator `stieltjesRiemannLiouvilleContCLM`, and smooth Stieltjes Cartwright–McMullen theorem (Thm. 3.1) |

## Source-to-Lean Correspondence

| Source Item (`StieltjesInterpolation.tex`, `arXiv:2309.07148v1`) | Lean Declarations (`namespace Papers.arxiv_2309_07148`) |
|:--- |:--- |
| Section 1 $\mathcal{C}([a, b])$ remark (l. 90) | `riemannLiouvilleContCLM`, `riemannLiouvilleContCLM_one_apply`, `cartwright_mcmullen_unique_cont`, `existsUnique_cartwright_mcmullen_cont`, `stieltjesPullbackContCLE`, `stieltjesRiemannLiouvilleContCLM`, `stieltjesRiemannLiouvilleContCLM_one_apply`, `stieltjes_cartwright_mcmullen_unique_cont`, `existsUnique_stieltjes_cartwright_mcmullen_cont`, `exists_witness_stieltjes_cartwright_mcmullen_cont_exp` |
| Definition 1.1 (l. 92) | `MeasureTheory.riemannLiouvilleIntegral` (reused), `riemannLiouvilleIntegral_eq_intervalIntegral`, `riemannLiouvilleIntegral_eq_intervalIntegral_shift` |
| Proposition 1.2 (ll. 97–104) | `riemannLiouvilleLpCLM`, `coeFn_riemannLiouvilleLpCLM`, `norm_riemannLiouvilleLpCLM_le`, `coeFn_riemannLiouvilleLpCLM_one`, `riemannLiouvilleLpCLM_add`, `continuous_riemannLiouvilleLpCLM`, `continuousOn_riemannLiouvilleLpCLM` |
| Definition 1.3 & order-$1$ / boundedness properties (ll. 108–111) | `stieltjesRiemannLiouvilleIntegral`, `stieltjesRiemannLiouvilleIntegral_one`, `stieltjesIntegrator`, `stieltjesMeasure_restrict_Ioc_eq_withDensity`, `stieltjesRiemannLiouvilleIntegral_one_eq_stieltjesMeasure`, `memLp_stieltjesRiemannLiouvilleIntegral`, `stieltjesRiemannLiouvilleLpCLM`, `coeFn_stieltjesRiemannLiouvilleLpCLM`, `coeFn_stieltjesRiemannLiouvilleLpCLM_one`, `coeFn_stieltjesRiemannLiouvilleLpCLM_one_eq_stieltjesMeasure` |
| Convolution operator $C_a : L^1[a, b] \to \mathcal{B}(L^p[a, b])$ (ll. 113–115) | `intervalConv`, `intervalConvCLM`, `coeFn_intervalConvCLM`, `norm_intervalConvCLM_apply_le`, `norm_intervalConvCLM_le`, `intervalConvCLM_one_comm`, `intervalConvCLM_comp`, `intervalConvCLM_one_assoc`, `intervalConvCLM_comm_comp` |
| Theorem 1.4 (Titchmarsh, ll. 117–124) & injectivity (l. 126) | `exists_nonneg_ae_eq_zero_of_intervalConvCLM_eq_zero`, `exists_pos_ae_eq_zero_of_intervalConvCLM_eq_zero`, `exists_counterexample_titchmarsh_pos_unguarded`, `injective_intervalConvCLM_of_forall_pos_not_ae_eq_zero`, `injective_riemannLiouvilleLpCLM` |
| Equation (1.1) (ll. 128–131) | `riemannLiouvilleKernel`, `memLp_one_riemannLiouvilleKernel`, `riemannLiouvilleKernelL1`, `norm_riemannLiouvilleKernelL1`, `continuous_riemannLiouvilleKernelL1`, `intervalConvCLM_riemannLiouvilleKernelL1` |
| Lemma 1.5 (ll. 134–140) & Remark 1.6 (ll. 142–143) | `compProd`, `continuous_compProd`, `compProdRight`, `continuous_compProdRight`, `compProdLeft`, `continuous_compProdLeft`, `exists_counterexample_remark_comp_swap` |
| Theorem 2.1 (Cartwright–McMullen, real version, ll. 151–165) | `eq_or_eq_neg_of_intervalConvPow_eq`, `exists_polyToLp_norm_sub_lt`, `commute_intervalConvCLM_of_commute_riemannLiouville_one`, `cartwright_mcmullen_unique`, `existsUnique_cartwright_mcmullen` |
| Pullback $R_h$ & Eq. (3.1) (ll. 182–196) | `stieltjesPullbackLpCLE`, `stieltjesPullbackLpCLE_symm_eq`, `norm_stieltjesPullbackLpCLE_apply_le`, `norm_stieltjesPullbackLpCLE_one_apply_le`, `exists_counterexample_stieltjesPullbackLpCLE_l1_bound_at_two`, `stieltjesRiemannLiouvilleLpCLM_eq_conj`, `stieltjesRiemannLiouvilleLpCLM_one_eq_conj`, `stieltjesRiemannLiouvilleLpCLM_pow_eq_conj` |
| Theorem 3.1 (Smooth Stieltjes Cartwright–McMullen, ll. 171–207) | `stieltjes_cartwright_mcmullen_unique`, `existsUnique_stieltjes_cartwright_mcmullen`, `exists_witness_stieltjes_cartwright_mcmullen_exp` |

See `## Formalization Notes` for the three minor typographical/hypothesis adjustments documented during formalization.
