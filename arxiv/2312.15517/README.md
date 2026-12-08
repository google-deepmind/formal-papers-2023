# On the Mixed Monotonicity of Polynomial Functions (`arXiv:2312.15517v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Adam M. Tahir, *On the mixed monotonicity of polynomial functions* (`arXiv:2312.15517v2`, `autosam.tex`).

## Source & Attribution

- **Title**: *On the mixed monotonicity of polynomial functions*
- **Author(s)**: Adam M Tahir
- **Copyright**: Copyright © 2023 Adam M Tahir (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.15517 (`arXiv:2312.15517v2`); arXiv math.OC (2026)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

Source: Adam M. Tahir, *On the mixed monotonicity of polynomial functions*, `arXiv:2312.15517v2` (`autosam.tex`).

### 1. Proposition 1 (`autosam.tex:225-227`): Tacit Interval / Convexity Assumption on $\mathcal{X} \subseteq \mathbb{R}$

- **Compiled statement**: In Section III (`autosam.tex:225-227`), Proposition 1 states that if $f : \mathcal{X} \to \mathcal{T}$ is differentiable everywhere in $\mathcal{X} \subseteq \mathbb{R}$ and $\|f'(x)\| \le L$ for all $x \in \mathcal{X}$, then $g(x, y) = f(x) + L(x - y)$ is a mixed monotone decomposition function for $f$ on $\mathcal{X}$.
- **Note**: Unlike the hyperrectangle/interval domain assumption in `[SuffMixMonotone]` Theorem 2, `autosam.tex:225-227` omits convexity/connectedness on $\mathcal{X}$. On a disconnected domain such as $\mathcal{X} = (-2, -1) \cup (1, 2)$, the locally constant function $f(x) = 10$ for $x < 0$ and $f(x) = 0$ for $x > 0$ satisfies $|f'(x)| = 0 \le 1$ everywhere on $\mathcal{X}$, yet $g(-3/2, 3/2) = 7 > 0 = g(3/2, 3/2)$, failing monotonicity in the first argument.
- **Formalization**:
  - Disproof without convexity on $\mathcal{X}$: `Papers.arxiv_2312_15517.not_isMixedMonotoneDecomp_of_deriv_abs_le_nonconvex` (proved under standard Lean axioms).
  - Sharp repair assuming `Convex ℝ X`: `Papers.arxiv_2312_15517.isMixedMonotoneDecomp_of_deriv_abs_le` (instantiated in Example 1 via `Papers.arxiv_2312_15517.isMixedMonotoneDecomp_ex1Lin`).

### 2. Lemma 4, Remark 2, and Theorem 2 Proof (`autosam.tex:423-448, 460`)

- **Compiled statement**: In Section V (`autosam.tex:426-428` Eq. (21), `autosam.tex:438-439` Eq. (22), `autosam.tex:447`, and `autosam.tex:460`), the product decomposition formula is printed with factor $\frac{1}{2}$:
  $$g_{1\times 2}(x, y) = \frac{1}{2} g_{\mathrm{sq}}(g_1(x, y) + g_2(x, y), g_1(y, x) + g_2(y, x)) - \frac{1}{2} g_{\mathrm{sq}}(-g_1(x, y) + g_2(y, x), -g_1(y, x) + g_2(x, y)).$$
- **Note**: The symmetric matrix $\begin{bmatrix} 0 & 1/2 \\ 1/2 & 0 \end{bmatrix}$ has eigenvalues $\pm \frac{1}{2}$ with unit eigenvectors $\frac{1}{\sqrt{2}}[1, 1]^\top$ and $\frac{1}{\sqrt{2}}[-1, 1]^\top$, so the polarization identity is $a b = \frac{1}{4}\big((a + b)^2 - (-a + b)^2\big)$ rather than $\frac{1}{2}\big((a + b)^2 - (-a + b)^2\big)$ (note that Example 4 in `autosam.tex:581` uses the correct $\frac{1}{4}$ factor, producing coefficients $0.25$). With the printed $\frac{1}{2}$ factor, $g_{1\times 2}(x, x) = 2 f_1(x) f_2(x)$, failing condition (1) of Definition 2 whenever $f_1(x) f_2(x) \neq 0$. Additionally, in Lemma 3 (`autosam.tex:279`), the domain/codomain sentence swaps the function labels ($f_1 : \mathcal{X}_1 \to \mathcal{T}_1$, $f_2 : \mathcal{X}_2 \to \mathcal{T}_2$ while forming $f_1 \circ f_2 : \mathcal{X}_1 \to \mathcal{T}_2$ and $g_1(g_2(x, y), g_2(y, x))$; the proof at `autosam.tex:288-319` applies $f_2$ on $\mathcal{X}_1$ first and $f_1$ on $\mathcal{X}_2$ second).
- **Formalization**:
  - Refutation of the literal $\frac{1}{2}$ formula: `Papers.arxiv_2312_15517.not_isMixedMonotoneDecomp_productDecompPrinted` (for $f_1 = f_2 = 1$ and any $g_{\mathrm{sq}}$ embedding $z \mapsto z^2$).
  - Sharp repair with factor $\frac{1}{4}$ and full downstream proofs (Remark 2 finite products and Theorem 2 multivariate polynomials): `Papers.arxiv_2312_15517.isMixedMonotoneDecomp_productDecomp`, `Papers.arxiv_2312_15517.isMixedMonotoneOn_finset_prod`, `Papers.arxiv_2312_15517.mvPolynomial_isMixedMonotone`, and `Papers.arxiv_2312_15517.mvPolynomial_isMixedMonotone_fin`.
  - Lemma 3 with corrected composition order and Definition 2 range condition $g_2(\mathcal{X}_1 \times \mathcal{X}_1) \subseteq \mathcal{X}_2$: `Papers.arxiv_2312_15517.IsMixedMonotoneDecomp.comp`.

### 3. Example 4 (`autosam.tex:573-605`): Rounded Polynomial Coefficients and Printed SOS Typos in Eq. (31)

- **Compiled statement**: In Section VI (Example 4, `autosam.tex:580-585`, Eq. (31)), for $p_m(x) = x_1 x_2$, the printed decomposition polynomial includes $+0.058934 x_1^3$ alongside $-0.05893 y_1^3$, $+0.05893 x_2^3$, and $-0.05893 y_2^3$, and lines `autosam.tex:595-603` write four 4-digit decimal SOS identities for its partial derivatives.
- **Note**:
  1. Because the $x_1^3$ coefficient `0.058934` differs by `0.000004` from `0.05893`, the literal printed expression evaluates on the diagonal to $g_m^{\text{printed}}(x, x) = x_1 x_2 + \frac{1}{250000} x_1^3 \neq x_1 x_2$, failing condition (1) of Definition 2 (e.g., at $x = (1, 0)$), even though both global monotonicity in $x$ and antitonicity in $y$ hold everywhere on $\mathbb{R}^2$.
  2. The printed decimal values `0.3536`, `0.08839`, and `0.05893` correspond to the exact $\sqrt{2}$-parameterized quadratic decomposition $g_{\mathrm{sq}}(u, v) = \frac{u^3 - v^3}{6\sqrt{2}} + \frac{u^2 + v^2}{2} + \frac{u - v}{\sqrt{2}}$ (giving $\frac{\sqrt{2}}{4} \approx 0.35355$, $\frac{\sqrt{2}}{16} \approx 0.088388$, $\frac{\sqrt{2}}{24} \approx 0.058926$), whereas `autosam.tex:587` cites $g_{\mathrm{sq}} = g_1 - 1$ (which yields exact rational coefficients $\frac{1}{4}, \frac{1}{8}, \frac{1}{12}$). Additionally, the printed decimal SOS formulas in `autosam.tex:595-603` contain minor typographical errors (in item 2a at `autosam.tex:595`, the second squared term prints $-0.2102 x_2$ instead of $+0.2102 x_2$ relative to $-0.2102 y_2$ and $-0.4204 x_1$, i.e., $(0.2102(y_2 - x_2 - 2 x_1))^2$; in item 3a at `autosam.tex:600`, $-0.2102 x_1$ replaces $-0.2102 x_2$ alongside a trailing `_2`; and in item 3b at `autosam.tex:601`, `0.4204y_2 - 0.2102y_2 + 0.2102_1x_1` replaces `0.4204y_2 + 0.2102y_1 - 0.2102x_1`).
- **Formalization**:
  - Diagonal failure and global monotonicity/antitonicity of the literal printed polynomial: `Papers.arxiv_2312_15517.not_isMixedMonotoneDecomp_ex4PrintedMultivar`, `Papers.arxiv_2312_15517.ex4PrintedMultivar_monotone_fst`, and `Papers.arxiv_2312_15517.ex4PrintedMultivar_antitone_snd`.
  - Both exact global mixed monotone decomposition functions and corrected exact SOS partial derivatives: `Papers.arxiv_2312_15517.isMixedMonotoneDecomp_ex4FromG1`, `Papers.arxiv_2312_15517.isMixedMonotoneDecomp_ex4ExactSqrt2`, and `Papers.arxiv_2312_15517.ex4ExactSqrt2Decomp_deriv_x0_sos` (and `_x1_sos`, `_y0_sos`, `_y1_sos`).

### 4. Example 5 (`autosam.tex:647-652`; Example 4 in `v1`): 4-Significant-Digit Rounding of Numerical SDP Output in Eq. (35c)

- **Compiled statement**: In Section VI (Example 5, `autosam.tex:647-652`, Eq. (35c)), for $f(x) = 0.7x + 0.32x^2$, the paper reports the following polynomial decomposition function from solving the SDP numerically with `Convex.jl`/`SCS`:
  $$g(x, y) = 0.7163x + 0.2781x^2 + 0.03599x^3 - 0.0163y + 0.0419y^2 - 0.03599y^3.$$
- **Note**: The exact unrounded spectral PSD decomposition of $G_4 = \begin{bmatrix} 0.7 & 0.32 \\ 0.32 & 0 \end{bmatrix}$ yields coefficients $q(x) \approx 0.716273x + 0.278085x^2 + 0.035988x^3$ and $r(y) \approx 0.016273y - 0.041915y^2 + 0.035988y^3$. Because the quadratic coefficient $0.278085\dots$ is rounded upward to $0.2781$, the partial derivative $\frac{\partial g}{\partial x}(x, y) = 0.7163 + 0.5562x + 0.10797x^2$ has positive discriminant $0.5562^2 - 4(0.7163)(0.10797) \approx 2.796 \times 10^{-6} > 0$ and dips slightly below $0$ (minimum $\approx -6.47 \times 10^{-6}$ near $x \approx -2.576$). Consequently, the literal rounded polynomial fails condition (2) of Definition 2 on $\mathbb{R}$, witnessed at $x_2 = -2.58 < -2.57 = x_1$, $y = 0$.
- **Formalization**:
  - Disproof of global mixed monotonicity for the literal 4-digit rounded expression: `Papers.arxiv_2312_15517.not_isMixedMonotoneDecomp_ex4Printed` (proved under standard Lean axioms).
  - Exact global repair (unrounded spectral decomposition `(ex4U, ex4V)` of `ex4Gram`, whose coefficients agree with Eq. (35c) to 4 significant digits) and full reachable set over-approximation: `Papers.arxiv_2312_15517.isMixedMonotoneDecomp_ex4Exact` and `Papers.arxiv_2312_15517.ex4_reachableSet_overApprox`.
  - Restricted domain validity of the printed rounded expression on $[-2.5, \infty)$: `Papers.arxiv_2312_15517.isMixedMonotoneDecomp_ex4Printed_Ici`.

## Scope and Coverage

This formalization covers every mathematical definition, lemma, remark, proposition, theorem, corollary, tightness bound, and worked example in the compiled `v2` source (`autosam.tex`), exported through `Papers/arxiv_2312_15517/` inside `namespace Papers.arxiv_2312_15517`:

- **Section II (`Defs.lean`, `MixedMonotonicity.lean`, `MultivariatePoly.lean`)**: Multivariate polynomials as finite linear combinations of monomials and total degree (**Definition 1**, cf. Definition 2.2 in [Parrilo:2003aa], formalized on `MvPolynomial (Fin n) ℝ`), univariate Gram degree `σ = ⌈d / 2⌉`, monomial vectors `x^{σ}`, quadratic forms `(x^{σ})ᵀ M x^{σ}`, the zero-form subspace `ℒ` (Eq. (1)), existence of symmetric Gram matrix representations for all real univariate polynomials, formal polynomial antiderivatives, **Lemma 1** (spectral PSD difference decomposition `A = U - V` of every real symmetric matrix), and **Remark 1** (non-uniqueness of PSD difference decompositions).
- **Section III (`Defs.lean`, `MixedMonotonicity.lean`)**: **Definition 2** (mixed monotonicity and mixed monotone decomposition functions on a domain `X`, polymorphic for univariate/multivariate and scalar/vector orderings), the interval bounding property (Eq. (2)), the tight decomposition function `opt_ξ^{(x, y)} f(ξ)` (Eq. (3)) with its mixed monotonicity and optimality, **Proposition 1** (Jacobian-bound decomposition `g(x, y) = f(x) + L(x - y)` on convex subsets of `ℝ`), **Lemma 2** (linear combinations of mixed monotone functions), and **Lemma 3** (compositions of mixed monotone functions).
- **Section IV (`PolynomialDecomp.lean`)**: **Theorem 1** (constructive and existential global univariate polynomial mixed monotone decomposition `g(x, y) = q(x) - r(y)` from any Gram representation of `p'`, plus the global corollary that every univariate polynomial is mixed monotone on `ℝ` with a polynomial decomposition function), **Corollary 1** (Gram-matrix positivity/negativity criteria for global monotonicity/antitonicity), and the **Section IV.A** mean-value / Frobenius-norm interval-width bound motivating `J(α, U, V) = ‖U‖_F + ‖V‖_F`.
- **Section V (`MultivariatePoly.lean`)**: **Lemma 4** (products of mixed monotone functions, including refutation of the literal printed `1/2` factor and proof of the sharp `1/4` polarization decomposition), **Remark 2** (finite products by induction), and **Theorem 2** (every multivariate real polynomial on `ℝⁿ` is globally mixed monotone and admits a multivariate polynomial decomposition function).
- **Section VI (`Examples.lean`, `MultivariateExample.lean`)**:
  - **Example 1**: `p₁(x) = x² + 1`, proof that `ℒ = {0}` for `σ = 1`, derivation of `g₁` via Theorem 1, bounding property, Jacobian-bound `g₂` on `[-2, 2]` via Proposition 1, and strict tightness comparison on `z ∈ [-1, 1]`.
  - **Example 2**: Fourth Legendre polynomial `p₂(x) = (35/8)x⁴ - (15/4)x² + 3/8`, parameterized Gram matrix for `p₂'`, verification that both `g₃` (Eq. (26)) and `g₄` (Eq. (28)) are global mixed monotone decomposition functions on `ℝ`, and proof that `g₃` is strictly tighter than `g₄` on every non-degenerate interval `[a, b]`.
  - **Example 3**: `p₃(x) = x⁵/5 - 2x² + 3x`, parameterized Gram matrix, PSD verification at `α = 1`, and global monotonicity via Corollary 1.
  - **Example 4**: Multivariate monomial `p_m(x) = x₁ x₂`, exact decompositions via both `g_sq = g₁ - 1` and the `√2`-parameterized SDP factor, exact corrected SOS partial derivatives, and analysis of the printed polynomial in Eq. (31).
  - **Example 5** (Example 4 in `v1`): General discrete-time reachable set over-approximation theorem `ℛ_N ⊆ [x_lo[N], x_hi[N]]` (Eq. (32)–Eq. (35)) and instantiation to `f(x) = 0.7x + 0.32x²` with exact spectral PSD decomposition `(ex4U, ex4V)`, plus analysis of the 4-significant-digit rounded polynomial printed in Eq. (35c).

Figures 1–5 and external `Convex.jl`/`SCS`/`SumOfSquares.jl` numerical plots are illustrative visualizations; all mathematical properties they depict (bounding inequalities, tightness comparisons, monotonicity, and reachable set containment) are formally proved.

## Module Map

| Module | Contents | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2312_15517/Defs.lean` | Gram matrix representations, formal polynomial antiderivative, Definition 2 | `gramDegree`, `monomialVec`, `gramEval`, `gramPoly`, `gramZeroSet`, `IsGramRep`, `exists_isGramRep`, `polyIntegral`, `IsMixedMonotoneDecomp`, `IsMixedMonotoneOn` |
| `Papers/arxiv_2312_15517/MixedMonotonicity.lean` | Lemma 1, Remark 1, bounding property, tight decomposition, Proposition 1, Lemmas 2–3 | `exists_posSemidef_sub_of_isSymm`, `posSemidef_sub_add_right`, `not_unique_posSemidef_sub`, `IsMixedMonotoneDecomp.bounding`, `tightDecomp`, `isMixedMonotoneDecomp_tightDecomp`, `tightDecomp_tight`, `isMixedMonotoneDecomp_of_deriv_abs_le`, `not_isMixedMonotoneDecomp_of_deriv_abs_le_nonconvex`, `IsMixedMonotoneDecomp.linearCombo`, `IsMixedMonotoneDecomp.linearCombo_real`, `IsMixedMonotoneDecomp.comp` |
| `Papers/arxiv_2312_15517/PolynomialDecomp.lean` | Theorem 1, Corollary 1, Section IV.A Frobenius tightness bound | `decompUp`, `decompDown`, `polyDecompFun`, `isMixedMonotoneDecomp_polyDecompFun`, `theorem_mixedMonotone_of_gramRep`, `every_polynomial_isMixedMonotone`, `monotone_of_exists_gramZero_posSemidef`, `antitone_of_exists_gramZero_negSemidef`, `tightness_frobenius_bound` |
| `Papers/arxiv_2312_15517/MultivariatePoly.lean` | Definition 1 (`MvPolynomial`), Lemma 4, Remark 2, Theorem 2 | `mvPolynomial_eval_eq_sum`, `productDecompPrinted`, `not_isMixedMonotoneDecomp_productDecompPrinted`, `productDecomp`, `isMixedMonotoneDecomp_productDecomp`, `isMixedMonotoneOn_mul`, `isMixedMonotoneOn_finset_prod`, `mvPolynomial_isMixedMonotone`, `mvPolynomial_isMixedMonotone_fin`, `isMixedMonotoneOn_mvPolynomial` |
| `Papers/arxiv_2312_15517/Examples.lean` | Examples 1–3 and Example 5 (reachable set over-approximation) | `gramZeroSet_one_eq_singleton`, `isMixedMonotoneDecomp_ex1`, `isMixedMonotoneDecomp_ex1Lin`, `ex1_tighter_than_lin`, `isMixedMonotoneDecomp_ex2Frob`, `isMixedMonotoneDecomp_ex2L1`, `ex2_frob_tighter_than_l1`, `ex3_monotone`, `reachableSet_subset_overApprox`, `isMixedMonotoneDecomp_ex4Exact`, `ex4_reachableSet_overApprox`, `not_isMixedMonotoneDecomp_ex4Printed`, `isMixedMonotoneDecomp_ex4Printed_Ici` |
| `Papers/arxiv_2312_15517/MultivariateExample.lean` | Example 4 (`p_m(x) = x₁ x₂`) | `ex4MultivarPoly`, `ex4FromG1Decomp`, `isMixedMonotoneDecomp_ex4FromG1`, `ex4ExactSqrt2Decomp`, `isMixedMonotoneDecomp_ex4ExactSqrt2`, `ex4ExactSqrt2Decomp_deriv_x0_sos`, `ex4PrintedMultivarDecomp`, `not_isMixedMonotoneDecomp_ex4PrintedMultivar`, `ex4PrintedMultivar_monotone_fst`, `ex4PrintedMultivar_antitone_snd` |
| `Papers/arxiv_2312_15517/` | Top-level re-export umbrella | Re-exports all six modules above |

## Building

```bash
lake build
```
