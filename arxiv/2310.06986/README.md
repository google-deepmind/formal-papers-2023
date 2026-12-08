# High Order Biorthogonal Functions in $H(\mathrm{curl})$ (`arXiv:2310.06986`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of:

> Tim Haubold, Sven Beuchler, and Joachim Schöberl, *"High Order Biorthogonal Functions in $H(\mathrm{curl})$"*, `arXiv:2310.06986`, *SIAM Journal on Numerical Analysis* (2024), DOI: `10.1137/23m1606794`.

## Formalization Notes

The notes below record mathematical discrepancies identified in the compiled LaTeX source (`main.tex` of `arXiv:2310.06986`, *High Order Biorthogonal Functions in $H(\mathrm{curl})$*, DOI `10.1137/23m1606794`) during formalization. Each entry cites the exact compiled location in `main.tex`, summarizes the discrepancy, names the compiling counterexample theorem proved in Lean 4 on the paper's actual mathematical objects under all standing assumptions, and points to the amended definition and theorem in the formalization.

---

### Section 2: Preliminaries (`sec:Prem`)

#### 1. Base-case index in integrated Jacobi definition (`main.tex:132`, `def:IntJac`)
- **Printed display**: $\hat{P}_n^\alpha(x) = \int_{-1}^x P_{n-1}^{(\alpha,0)}(t)\,\mathrm{d}t$, $\hat{P}_1^\alpha(x) = 1$.
- **Note**: At $n = 1$ and $x = -1$, the integral definition evaluates to $\int_{-1}^{-1} P_0^{(\alpha, 0)}(t)\,\mathrm{d}t = 0 \neq 1$; the intended constant base case is $\hat{P}_0^\alpha(x) = 1$, matching $\hat{P}_1^\alpha(x) = 1 + x$ (`Quadrature.integratedLegendre` at $\alpha = 0$).
- **Counterexample**: `integral_jacobiPoly_zero_at_neg_one_ne_one` (`OrthogonalPoly.lean`).
- **Formalization**: `integratedJacobiPoly` (`integratedJacobiPoly_zero`, `eval_integratedJacobiPoly_eq_integral`).

#### 2. Unbound denominator `n` in Jacobi representation (`main.tex:162`, `dual:IntLeg`)
- **Printed display**: $\hat{P}_i^\alpha(x) = \frac{1 + x}{n} P_{i-1}^{(\alpha - 1, 1)}(x)$.
- **Note**: The denominator writes an unbound variable $n$ in place of the polynomial index $i$.
- **Counterexample**: `eval_integratedJacobiPoly_ne_unbound_denom` (`OrthogonalPoly.lean`) exhibits $\hat{P}_2^1(1) = 2 \neq 4 = \frac{1+1}{1} P_1^{(0, 1)}(1)$ when $n = 1, i = 2, \alpha = 1, x = 1$.
- **Formalization**: `eval_integratedJacobiPoly_pos` uses $\frac{1 + x}{i} P_{i-1}^{(\alpha - 1, 1)}(x)$ for $1 \le i$.

---

### Section 3: $H^1$ Dual Functions on Simplices (`sec:H1`)

#### 3. Tetrahedral $H^1$ dual basis formula (`main.tex:242`, Lemma 3.1 / `Dual:tet`)
- **Printed display**:
  $$b^\blacktriangle_{lnm}(x,y,z) = P_{l-2}^{(1,1)}\!\left(\frac{4x}{1-2y-z}\right)\left(\frac{1-2y-z}{4}\right)^{l-2} \left(P_n^{(2i-1,1)}\!\left(\frac{2z}{1-y}\right)\right)^{n-1} P_m^{(2i+2j-1,1)}(z).$$
- **Note**: The literal formula mixes primal indices $(i, j)$ into the dual function indexed by $(l, n, m)$, swaps $y$ and $z$ in $2z/(1-y)$, places $n - 1$ as a power on $P_n$ instead of on the Duffy factor $(1 - z)/2$, and shifts the Jacobi degrees $n, m$ by $+1$ relative to $n - 1, m - 1$.
- **Counterexample**: `l2InnerScalar_tetH1Basis_tetH1DualLiteral_ne_zero` (`H1Duals.lean`) evaluates the pairing of `tetH1Basis 2 1 2` with `tetH1DualLiteral 2 1 2 1 1` over `refTetrahedron` and obtains $-\frac{8}{945} \neq 0$ despite $(2, 1, 2) \neq (2, 1, 1)$.
- **Formalization**: `tetH1Dual` and `tetH1Basis_biorthogonal` / `tetH1Basis_biorthogonal_norm` (`H1Duals.lean`).

---

### Section 4.1: Quadrilateral $H(\mathrm{curl})$ Basis (`Dual:CoefQuad`)

#### 4. Sign, scaling, index-order, and type-III index discrepancies (`main.tex:404–406`, `Dual:CoefQuad`)
- **Printed displays**:
  $$b_{ij}^{\square,I} = \alpha_{ij}\tilde{b}_{ij}^{\square,I} - \alpha_{ji}\hat{b}_{ij}^{\square,II}, \qquad b_{ij}^{\square,II} = \alpha_{ij}\tilde{b}_{ij}^{\square,I} + \alpha_{ji}\tilde{b}_{ij}^{\square,II}, \qquad b_i^{\square,III} = \tilde{b}_{1l}^{\square,I},\quad b_{i+p}^{\square,III} = \tilde{b}_{1l}^{\square,II},$$
  with $\alpha_{ij} = \frac{1}{8}i(2i-1)(2j-1)$ (`main.tex:400`).
- **Discrepancies**:
  1. In the proof (`main.tex:414`), $\int_{-1}^1 \frac{y^2-1}{2(j-1)} (P_{j-2}^{(1,1)}(y))^2\,\mathrm{d}y = -\frac{4}{j(2j-1)}$ is negative rather than positive, yielding $-\alpha_{ji}^{-1}$ and $-\alpha_{ij}^{-1}$ instead of $\alpha_{ji}^{-1}$ and $\alpha_{ij}^{-1}$.
  2. Consequently, `main.tex:404–405` omit the $-\frac{1}{2}$ factor from $A^{-1} = \frac{1}{2} A$, invert the relative signs (`-` in $b^{\square,I}$ and `+` in $b^{\square,II}$ instead of `+` and `-`), and swap $\alpha_{ij} \leftrightarrow \alpha_{ji}$ (since $\langle \tilde{v}_{ij}^{\square,I}, \tilde{b}_{ij}^{\square,I} \rangle = -\alpha_{ji}^{-1}$).
  3. `main.tex:406` uses an unbound index $l$ instead of $i$, omits the normalization factors $-\alpha_{i1}$ and $\alpha_{i1}$, and writes $\tilde{b}_{1l}^{\square,II}$ instead of $\tilde{b}_{l1}^{\square,II}$ (the first index controls the polynomial degree in $x$ while the second must be $1$ to match $L_0(y) = 1$).
- **Counterexamples** (`QuadCurl.lean`):
  - `l2InnerVec_quadCurlBasisII_dualILiteral_22` and `l2InnerVec_quadCurlBasisII_dualILiteral_22_ne_zero`: at $(i, j) = (2, 2)$, $\langle v_{2,2}^{\square,II}, b_{2,2}^{\square,I,\mathrm{lit}} \rangle = -2 \neq 0$.
  - `l2InnerVec_quadCurlBasisII_swappedAlpha_23_ne_zero`: at $(2, 3)$, swapping $\alpha_{23} \leftrightarrow \alpha_{32}$ violates $\langle v_{2,3}^{\square,II}, b_{2,3}^{\square,I} \rangle = 0$ even with the corrected $+$ sign.
  - `l2InnerVec_quadCurlBasisIII2_mul_legendrePoly_eq_zero`: $\langle v_{i+p}^{\square,III}, (0, P(x) L_{l-1}(y)) \rangle = 0$ identically for every $l \ge 2$ and every polynomial $P$, so $\tilde{b}_{1l}^{\square,II}$ (which vanishes against $v_{i+p}^{\square,III}$ for all $l \ge 2$) cannot be biorthogonal to $v_{i+p}^{\square,III}$.
- **Formalization**: `quadCurlDualI`, `quadCurlDualII`, `quadCurlDualIII1`, `quadCurlDualIII2`, and `l2BilinVec_quadCurl_biorthogonal` (`QuadCurl.lean`).

---

### Section 4.2: Triangular $H(\mathrm{curl})$ Basis

#### 5. Confusion between $\nabla f_1$ and $v_{[1,2]}^{\mathcal{N}_0}$ (`main.tex:434`, `eq:DualGrad`)
- **Printed display**: $\nabla(f_1(x, y)) = \frac{1 - y}{4}\begin{pmatrix} 1 \\ \frac{1}{2}\frac{2x}{1-y} \end{pmatrix}$.
- **Note**: Because $f_1(x, y) = \hat{L}_1\!\left(\frac{2x}{1-y}\right)\frac{1-y}{2} = x + \frac{1-y}{2}$, its gradient is $(1, -\frac{1}{2})^\top$. The vector $\frac{1-y}{4}\begin{pmatrix} 1 \\ x/(1-y) \end{pmatrix} = \left(\frac{1-y}{4}, \frac{x}{4}\right)^\top$ is instead the lowest-order Nédélec/Whitney edge function $v_{[1,2]}^{\mathcal{N}_0}$ appearing in the type-III basis function `triCurlBasisIII` (`main.tex:425`).
- **Counterexample**: `gradient_triF_one_ne_triWhitneyEdge` (`TriangleCurl.lean`) shows at $(0, 0) \in \mathrm{openRefTriangle}$ that $\nabla f_1(0, 0) = (1, -1/2) \neq (1/4, 0) = v_{[1,2]}^{\mathcal{N}_0}(0, 0)$.
- **Formalization**: `gradient_triF_one`, `triWhitneyEdge_eq_bary_grad`, and `triCurlBasisIII` (`TriangleCurl.lean`).

#### 6. Spurious leading minus sign in $b_{kl}^{\triangle, I}$ (`main.tex:547`)
- **Printed display**: $b_{kl}^{\triangle, I}(x, y) = -\frac{1}{2}\left(\alpha_1 B_{kl}(x, y) + \alpha_2 C_{kl}(x, y)\right)$.
- **Note**: Both $\langle \tilde{v}_{ij}^{\triangle,I}, B_{ij} \rangle = \alpha_1^{-1} > 0$ and $\langle \tilde{v}_{ij}^{\triangle,II}, C_{ij} \rangle = \alpha_2^{-1} > 0$ are positive, so the leading minus sign inverts the pairing to $-\delta_{ik}\delta_{jl}$ instead of $+\delta_{ik}\delta_{jl}$.
- **Counterexample**: `triCurlDualI_neg_sign_counterexample` (`TriangleCurl.lean`) shows $\langle v_{2,1}^{\triangle,I}, -\frac{1}{2}(\alpha_1 B_{2,1} + \alpha_2 C_{2,1}) \rangle = -1 \neq 1$.
- **Formalization**: `triCurlDualI` (`+\frac{1}{2}(\alpha_1 B_{kl} + \alpha_2 C_{kl})`) and `l2InnerVec_triCurlBasisI_triCurlDualI` (`TriangleCurl.lean`).

#### 7. coefficient $\alpha_3$ and Jacobi parameter in $b_{1l}^{\triangle, III}$ (`main.tex:543, 549`)
- **Printed displays**: $\alpha_3 = \frac{1}{16}(2j+2)(j+2)$ and $b_{1l}^{\triangle, III}(x, y) = \alpha_3 B_{1l}(x, y)$.
- **Note**: $B_{1l}(x, y) = (P_{l-1}^{(1,1)}(y), 0)^\top$ uses $(\alpha, \beta) = (1, 1)$ rather than $(2, 1)$ (which matches the Duffy weight $((1-y)/2)^2 (1+y)$ of $\langle v_{1j}^{\triangle, III}, \cdot \rangle$), and the coefficient $\frac{1}{16}$ in $\alpha_3$ differs from the exact value $\frac{1}{4}$ by a factor of $4$.
- **Counterexample**: `triCurlDualIII_literal_counterexample` (`TriangleCurl.lean`) proves that at $(j, l) = (1, 2)$, $\langle v_{1,1}^{\triangle, III}, \alpha_3^{\mathrm{lit}} B_{1,2} \rangle = -\frac{1}{5} \neq 0$, and at $(j, l) = (1, 1)$, $\langle v_{1,1}^{\triangle, III}, \alpha_3^{\mathrm{lit}} B_{1,1} \rangle = \frac{1}{4} \neq 1$.
- **Formalization**: `triAlpha3` (`\frac{1}{4}(2l+2)(l+2)`), `triCurlDualIII` (`\alpha_3(l) (P_{l-1}^{(2,1)}(y), 0)`), and `l2InnerVec_triCurlBasisIII_triCurlDualIII` (`TriangleCurl.lean`).

#### 8. Sign slip in proof formula for $\alpha_1$ (`main.tex:582`)
- **Printed display**: $\alpha_1 = \frac{1}{8}(2i - 1)(2j - 2i - 1)(j + 2i - 1)$.
- **Note**: The middle factor prints $-2i$ instead of $+2i$ (compare `main.tex:541, 579`).
- **Counterexample**: `triAlpha1_proof_sign_counterexample` (`TriangleCurl.lean`) evaluates the literal expression at $(i, j) = (2, 2)$ to $-15/8 \neq 105/8 = \alpha_1(2, 2)$, giving pairing $-1/7 \neq 1$.
- **Formalization**: `triAlpha1` and `l2InnerVec_triCurlAuxI_triDualB` (`TriangleCurl.lean`).

---

### Section 4.3: Tetrahedral $H(\mathrm{curl})$ Basis

#### 9. Type-IV primal formula $v_{1jk}^{IV}$ (`main.tex:630`, `Dual:TetBasis`, and `main.tex:860`)
- **Printed displays**: `main.tex:630` writes $v_{1jk}^{IV} = v_{[1,2]}^{\mathcal{N}_0} g_{ij} h_{ijk}$ (leaving $i$ unbound and substituting $g_{ij}, h_{ijk}$ with indices $2i, 2i+2j$ instead of $3, 2j+3$); `main.tex:860` writes $v_{1jk}^{IV} = \begin{pmatrix} 1 \\ \eta/2 \\ \eta/4 \end{pmatrix} \left(\frac{1-\chi}{2}\right) \hat{P}_j^1(\chi)\left(\frac{1-z}{2}\right)^{j+1}\hat{P}_k^{2j+3}(z)$ (printing $\hat{P}_j^1(\chi)$ instead of $\hat{P}_j^3(\chi)$).
- **Counterexample**: `tetCurlBasisIV_630_860_counterexample` (`TetrahedronCurl.lean`) tests $(j, k) = (2, 1) \neq (1, 1) = (m, n)$ against the repaired `tetCurlDualIV 1 1` and obtains nonzero pairings $-1/7$ (from `main.tex:630` at $i = 1$), $1/7$ (from `main.tex:630` at $i = 2$), and $-2/7$ (from `main.tex:860`).
- **Formalization**: `tetCurlBasisIV` using $\hat{P}_j^3(2y/(1-z))((1-z)/2)^j \hat{P}_k^{2j+3}(z)\,v_{[1,2]}^{\mathcal{N}_0}$ (`TetrahedronCurlAux.lean`).

#### 10. Collapsed coordinate $\chi$ in `Tab:DualTet` (`main.tex:750`)
- **Printed display**: $\eta = \frac{4x}{1 - 2y - z}$, $\chi = \frac{1 - 2y - z}{4}$.
- **Note**: $\chi$ is the second Duffy coordinate $\frac{2y}{1 - z}$ (as used on `main.tex:641`), not $\frac{1 - 2y - z}{4}$.
- **Counterexample**: `tet_duffy_chi_main750_counterexample` (`TetrahedronCurl.lean`) shows at $p = \mathrm{duffyTet}(0, \frac{1}{2}, 0) = (0, \frac{1}{4}, 0) \in \mathrm{openRefTetrahedron}$ that $\frac{1 - 2y - z}{4} = \frac{1}{8} \neq \frac{1}{2} = \frac{2y}{1 - z}$.
- **Formalization**: `two_mul_duffyTet_div` (`ReferenceElements.lean`) and `tetDualB`/`C`/`D` (`TetrahedronCurlAux.lean`).

#### 11. Type-IV dual formula $b_{1mn}^{\blacktriangle, IV}$ (`main.tex:776` and `main.tex:877`)
- **Printed displays**: `main.tex:776` prints $b_{1mn}^{\blacktriangle, IV} = \alpha_{lmn}^{(4)} \tilde{b}_{1mn}^{\blacktriangle, I}$ (with unbound index $l$ and referring to $\tilde{b}_{1mn}^{\blacktriangle, I}$ from `main.tex:742`); `main.tex:877` prints $B_{1jk} = \begin{pmatrix} 1 \\ 0 \\ 0 \end{pmatrix} P_{j-1}^{(2,1)}(y) \left(\frac{1-z}{2}\right)^{j-1} P_{k-1}^{(2j+2,1)}(z)$ (evaluating $P_{j-1}^{(2,1)}$ at $y$ rather than $\chi = \frac{2y}{1-z}$).
- **Note**: In `main.tex:776`, $\tilde{b}_{1mn}^{\blacktriangle, I}$ has Jacobi weights $(1, 1)$ in $\chi$ and $(2m+1, 1)$ in $z$, whereas $v_{1jk}^{IV}$ requires $(2, 1)$ in $\chi$ and $(2m+2, 1)$ in $z$; in `main.tex:877`, evaluating $P_{m-1}^{(2,1)}$ at $y$ rather than $2y/(1-z)$ breaks orthogonality in Duffy coordinates.
- **Counterexamples** (`TetrahedronCurl.lean`):
  - `tetCurlDualIV_main776_counterexample`: $\langle v_{1,1,1}^{IV}, \alpha_{2,1}^{(4)} \tilde{b}_{1,2,1}^{\blacktriangle, I} \rangle = -\frac{16}{15} \neq 0$ even though $(1, 1) \neq (2, 1)$.
  - `tetDualBIV_main877_y_counterexample`: $\langle v_{1,1,1}^{IV}, B_{1,2,1}^{\mathrm{lit}}(y) \rangle = \frac{1}{126} \neq 0$ even though $(1, 1) \neq (2, 1)$.
- **Formalization**: `tetDualBIV`, `tetCurlDualIV`, and `l2InnerVec_tetCurlBasisIV_tetCurlDualIV` (`TetrahedronCurl.lean`).

#### 12. Power-of-two factor $2^7$ vs. $2^5$ in $\alpha_{lmn}^{(1)}$ and $\langle \tilde{v}_{ijk}^I, \tilde{b}_{ijk}^I \rangle$ (`main.tex:780, 841`)
- **Printed displays**: $\alpha_{lmn}^{(1)} = \frac{1}{2^7}(2l-1)\cdots$ (`main.tex:780`) and $\langle \tilde{v}_{ijk}^I, \tilde{b}_{ijk}^I \rangle = \frac{2^7}{(2i-1)\cdots}$ (`main.tex:841`).
- **Note**: Multiplying the 1D integrals $\frac{2}{2i-1}$, $\frac{4}{(2j+2i-1)(j+2i-1)}$, and $\frac{4}{(2k+2i+2j-1)(k+2i+2j-1)}$ gives numerator $2 \cdot 4 \cdot 4 = 32 = 2^5$, not $2^7 = 128$.
- **Counterexample**: `tetAlpha1_power_of_two_counterexample` (`TetrahedronCurl.lean`) shows at $(2, 1, 1)$ that $\langle \tilde{v}_{2,1,1}^{\blacktriangle, I}, \tilde{b}_{2,1,1}^{\blacktriangle, I} \rangle = \frac{4}{315}$ and multiplying by $\alpha_{2,1,1}^{(1,\mathrm{lit})}$ gives $\frac{1}{4} \neq 1$.
- **Formalization**: `tetAlpha1` ($\frac{1}{2^5}\cdots$) and `l2InnerVec_tetCurlAuxI_tetDualB` (`TetrahedronCurlAux.lean`).

#### 13. Sign and constant $+2^6$ in proof of $\langle \tilde{v}_{ijk}^{III}, \tilde{b}_{ijk}^{III} \rangle$ (`main.tex:844`)
- **Printed display**: $\langle \tilde{v}_{ijk}^{III}, \tilde{b}_{ijk}^{III} \rangle = +\frac{2^6}{(2i-1)\,i\,(2i+2j-1)(j+2i-1)(2k+2i+2j-1)}$.
- **Note**: The literal value omits the minus sign and uses $+2^6$ instead of $-2^5$ (whereas `main.tex:782` states the reciprocal constant $\alpha_{lmn}^{(3)}$ with $-1/2^5$ correctly).
- **Counterexample**: `tetCurlAuxIII_tetDualD_sign_counterexample` (`TetrahedronCurl.lean`) proves $\langle \tilde{v}_{2,1,1}^{\blacktriangle, III}, \tilde{b}_{2,1,1}^{\blacktriangle, III} \rangle = -\frac{4}{105} \neq \frac{8}{105}$.
- **Formalization**: `l2InnerVec_tetCurlAuxIII_tetDualD` (`TetrahedronCurlAux.lean`).

#### 14. Integration-by-parts boundary term in `main.tex:871`
- **Printed display**: $2\int_{-1}^1 x \frac{\mathrm{d}}{\mathrm{d}x} L_{i-1}(x)\,\mathrm{d}x = 2[x L_i(x)]_{-1}^1 - \int_{-1}^1 L_{-1}(x)\,\mathrm{d}x$.
- **Note**: Integrating $2x L'_{i-1}(x)$ by parts gives boundary term $2[x L_{i-1}(x)]_{-1}^1$ and remaining integral $2\int_{-1}^1 L_{i-1}(x)\,\mathrm{d}x$ (not $L_i$ and $L_{-1}$).
- **Counterexample**: `ibp_nedelec_main871_counterexample` (`TetrahedronCurl.lean`) verifies at $i = 3$ that $2\int_{-1}^1 x L'_2(x)\,\mathrm{d}x = 4 \neq 0 = 2[x L_3(x)]_{-1}^1$.
- **Formalization**: `integral_nedelec_cancel_jacobi_one_one` (`PetrovGalerkin.lean`).

#### 15. Sign in Remark 4.14 reduction divisor (`main.tex:887`)
- **Printed display**: $(2l + 2m - 1)(2l - 1)(2n - 2l - 2m - 1)$.
- **Note**: The third factor prints $-2l - 2m$ instead of $+2l + 2m$; the common factor shared by $\alpha_{lmn}^{(1)}$, $\alpha_{lmn}^{(2)}$, and $\alpha_{lmn}^{(3)}$ is $(2l + 2m - 1)(2l - 1)(2n + 2l + 2m - 1)$.
- **Counterexample**: `remark_414_divisor_counterexample` (`TetrahedronCurl.lean`) shows at $(l, m, n) = (2, 1, 1)$ that $2n - 2l - 2m - 1 = -5 \neq 7 = 2n + 2l + 2m - 1$, leaving $-21/20 \notin \mathbb{Z}$ instead of clearing the integer denominator.
- **Formalization**: `tetRedDivisor`, `remark_414_reduced_coefficients`, and `remark_414_reduced_biorthogonal` (`TetrahedronCurl.lean`) using `tetAlpha1_def`, `tetAlpha2_def`, and `tetAlpha3_def` (`TetrahedronCurlAux.lean`).

## Source & Attribution

- **Title**: *High Order Biorthogonal Functions in \({H}\)(curl)*
- **Author(s)**: Tim Haubold, Sven Beuchler, Joachim Schöberl
- **Copyright**: Copyright © 2024 Tim Haubold, Sven Beuchler, Joachim Schöberl (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.06986 (`arXiv:2310.06986v1`); DOI: https://doi.org/10.1137/23m1606794; SIAM Journal on Numerical Analysis
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: All mathematical definitions, derivations, biorthogonality lemmas, corollaries, remarks, and Petrov–Galerkin projection theorems in Sections 2–5 of `main.tex` are formalized inside `namespace Papers.arxiv_2310_06986`. Introductory motivational commentary in Section 1 and illustrative PDF sparsity plots (not included in the LaTeX source bundle and not used in definitions or proofs) are outside the mathematical statement scope.
- **Statement adjustments**: Where printed formulas in `main.tex` contain sign, index, scaling, or coordinate discrepancies on their intended domains, the formalization proves the amended statement and pairs it with genuine-carrier counterexamples to the literal printed expressions (documented in `## Formalization Notes`).

## Module Map

| Module | Source Section | Content |
|:--- |:--- |:--- |
| `Papers/arxiv_2310_06986/` | All | Public umbrella re-exporting all 10 leaf modules |
| `OrthogonalPoly.lean` | Section 2 (`sec:Prem`) | Rodrigues formula, integrated Legendre/Jacobi polynomials, Gamma/$\beta \in \{0, 1\}$ weighted orthogonality, 1D Duffy integrals, `def:IntJac`/`dual:IntLeg` counterexamples |
| `PetrovGalerkin.lean` | Sections 4–5 | Unweighted Legendre–Jacobi pairing (`lemma:IntJacLeg`), cancellation integrals, block-diagonal matrix biorthogonalization (`modBi`), abstract Petrov–Galerkin projection `biorthogonalProj` |
| `EuclideanL2.lean` | Sections 3–5 | `Vec2`/`Vec3`, componentwise inner products, `l2InnerScalar`/`l2InnerVec`, bundled continuous function space `contOnSubmodule`, `l2BilinScalar`/`l2BilinVec` |
| `ReferenceElements.lean` | Sections 3–4 | `refQuad`, `refTriangle`, `refTetrahedron` (`convexHull`, compactness, `a.e.` open-interior equality), `duffyTri`, `duffyTet`, Fubini–Duffy integration |
| `DuffyCalculus.lean` | Sections 3–4 | Homogenized polynomial evaluation `homogPolyEval`, global `ContinuousOn` across Duffy singularities, classical `HasGradientAt`/`gradient` chain rules |
| `H1Duals.lean` | Sections 3, 5 | Quadrilateral, hexahedral, triangular, and tetrahedral $H^1$ bubbles (`TauCeti.W1p` regularity, vanishing boundary traces), duals (`Dual:LemTrig`, `Dual:trig`, `Dual:tet`), Section 5 instantiations, `main.tex:242` counterexample |
| `QuadCurl.lean` | Sections 4.1, 5 | Quadrilateral $H(\mathrm{curl})$ primal/dual bases, tangential traces, amended signs/factors (`Dual:CoefQuad`), biorthogonality, `quadCurlProj`, `main.tex:404-406` counterexamples |
| `TriangleCurl.lean` | Sections 4.2, 5 | Triangular Duffy factors/gradients (`eq:DualGrad`), primal/auxiliary/normalized dual $H(\mathrm{curl})$ bases (`Tab:DualTrig`, `Dual:TrigCor`, `dual:nedcor`), tangential traces, `triCurlProj`, `main.tex:434, 543, 547, 549, 582` counterexamples |
| `TetrahedronCurlAux.lean` | Section 4.3 | Tetrahedral Duffy factors/gradients, Whitney edge vector, primal basis `tetCurlBasisI`–`IV` (`Dual:TetBasis`), vanishing face tangential traces, auxiliary polynomials `tetQ1`/`tetQ2`, auxiliary duals `tetDualB`/`C`/`D` (`Tab:DualTet`), Lemma 4.11 (`Dual:tetcor`) |
| `TetrahedronCurl.lean` | Sections 4.3, 5 | Repaired `tetDualBIV`, normalized duals `tetCurlDualI`–`IV`, all 16 pairings of Lemma 4.12, `tetCurlProj`, Remarks 4.13–4.14, `main.tex:630, 750, 776, 780, 841, 844, 860, 871, 877, 887` counterexamples |

## Main Declarations

All declarations live strictly in `namespace Papers.arxiv_2310_06986` and are built on canonical `Mathlib` (`Polynomial.jacobiPoly`, `EuclideanSpace`, `convexHull`, `gradient`), `TauCeti` (`TauCeti.W1p`), and `PaperLib` (`Polynomial.legendre`, `Quadrature.integratedLegendre`, Jacobi recurrence/quadrature/shift) carriers.

- **Polynomials & 1D Pairings**: `jacobiPoly_rodrigues`, `integratedJacobiPoly`, `legendrePoly`, `integratedLegendrePoly`, `jacobiWeightIntegral_eq_gamma`, `jacobiWeightIntegral_beta_zero`, `jacobiWeightIntegral_beta_one`, `integral_legendrePoly_mul_jacobi_one_one`, `integral_gradF_cancel_jacobi_one_one`, `integral_nedelec_cancel_jacobi_one_one`, `biorthogonal_linear_comb`, `biorthogonalProj`.
- **Reference Geometry & Duffy Calculus**: `openRefQuad`, `refQuad`, `openRefTriangle`, `refTriangle`, `duffyTri`, `openRefTetrahedron`, `refTetrahedron`, `duffyTet`, `integral_refTriangle_duffy_mul`, `integral_refTetrahedron_duffy_mul`, `homogPolyEval`.
- **$H^1$ Biorthogonal Bases**: `quadH1Basis_biorthogonal`, `hexH1Basis_biorthogonal`, `triH1Basis_biorthogonal_norm`, `tetH1Basis_biorthogonal_norm`, `quadH1_petrovGalerkin`, `triH1_petrovGalerkin`, `tetH1_petrovGalerkin` (plus `TauCeti.W1p` membership `quadH1Basis_mem_W1p`, `triH1Basis_mem_W1p`, `tetH1Basis_mem_W1p`).
- **$H(\mathrm{curl})$ Biorthogonal Bases**:
  - Quadrilateral: `quadCurlPrimalFamily_tangential_trace`, `l2BilinVec_quadCurl_biorthogonal`, `quadCurlProj_idem`, `quadCurlProj_petrovGalerkin`, `quadCurl_linearIndependent`.
  - Triangle: `triCurlPrimal_tangential_trace`, `l2BilinVec_triCurlPrimal_triCurlDual`, `triCurlProj_idem`, `triCurlProj_petrovGalerkin`, `triCurl_linearIndependent`.
  - Tetrahedron: `tetCurlPrimal_tangential_trace`, `l2BilinVec_tetCurlPrimal_tetCurlDual`, `tetCurlProj_idem`, `tetCurlProj_petrovGalerkin`, `tetCurl_linearIndependent`, `remark_minimal_jacobi_index_threshold`, `remark_minimal_jacobi_index_singularity`, `remark_414_reduced_coefficients`, `remark_414_reduced_biorthogonal`.
