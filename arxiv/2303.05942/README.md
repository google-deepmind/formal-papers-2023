# Probabilistic Aspects of Jacobi Theta Functions (`arXiv:2303.05942v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Paavo Salminen and Christophe Vignat, *"Probabilistic aspects of Jacobi
theta functions"* (`arXiv:2303.05942v1`; *Mathematica Scandinavica* **112** (2024), DOI
`10.7146/math.scand.a-148416`), proved under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero megatheorem axioms.

## Formalization Notes

### Statement Notes and Formalization Repairs (`arXiv:2303.05942v1`)

This document records typographical discrepancies, index conventions, and convergence-domain
sharpenings encountered while formalizing Paavo Salminen and Christophe Vignat, *"Probabilistic
aspects of Jacobi theta functions"* (`main.tex`,
`arXiv:2303.05942v1`; *Mathematica Scandinavica*, 2024, DOI `10.7146/math.scand.a-148416`). Each
note cites the relevant line(s) in `main.tex`, gives the Lean 4 declaration witnessing the literal
discrepancy where applicable, and points to the repaired theorem proved under standard Lean axioms.

---

### 1. Section 3.1: Neumann Eigenvalue Differential Equation Sign (`main.tex:392`)

- **Location**: Section 3.1 (`main.tex:392`).
- **Source statement**: For $u_n(x) = c_n \cos(n\pi(x+1)/2)$ with $\lambda_n = n^2 \pi^2 / 8$, the
  differential equation is typeset without a minus sign as
  $\frac{1}{2}\frac{d^2}{dx^2} u_n(x) = \lambda_n u_n(x)$.
- **Formalization note**: Differentiating twice gives
  $\frac{1}{2} u_n''(x) = -\lambda_n u_n(x)$ (for instance, at $n = 1$ and $x = -1$,
  $u_1(-1) = 1/\sqrt{2} > 0$ whereas $\frac{1}{2} u_1''(-1) = -\pi^2/(8\sqrt{2}) < 0$).
- **Lean witnesses**:
  - Counterexample at $n = 1, x = -1$:
    `Papers.arxiv_2303_05942.erratum_eigenFn_ode_sign_counterexample`
    (`ReflectedBrownianFold.lean`).
  - Repaired eigenvalue differential equation:
    `Papers.arxiv_2303_05942.iteratedDeriv_two_eigenFn` (`ReflectedBrownianFold.lean`).

---

### 2. Section 4.1: Omitted Factors of $2$ in Intermediate Equations `(ss1)` and `(ss2)` (`main.tex:476, 496`)

- **Location**: Section 4.1, Equations `(ss1)` (`main.tex:476`) and `(ss2)` (`main.tex:496`).
- **Source statements**:
  1. Equation `(ss1)` (`main.tex:476`) prints prefactor $2\sqrt{s}$ instead of $4\sqrt{s}$ on the
     right-hand side when evaluating `(KBM)` at $y = 0$ and $t = 8s/\pi$.
  2. Equation `(ss2)` (`main.tex:496`) omits the leading factor $2$ in front of
     $\exp(-z^2/(\pi v)) \sum_{n=0}^\infty (-1)^n \exp(-(n+1/2)^2\pi/v) \sinh((2n+1)z/v)$.
- **Formalization note**: The two omitted factors of $2$ cancel when combining `(ss1)` and `(ss2)`
  into the first modular identity `(eq:1)`.
- **Lean witnesses**:
  - Counterexamples to the literal prefactors in `(ss1)` and `(ss2)`:
    `Papers.arxiv_2303_05942.erratum_ss1_counterexample` and
    `Papers.arxiv_2303_05942.erratum_ss2_counterexample` (`ModularViaBrownian.lean`).
  - Repaired intermediate identities and resulting first modular identity:
    `Papers.arxiv_2303_05942.repaired_ss1`,
    `Papers.arxiv_2303_05942.repaired_ss2`, and
    `Papers.arxiv_2303_05942.first_modular_identity_via_KBM` (`ModularViaBrownian.lean`).

---

### 3. Section 5: Conditional Convergence in Mittag-Leffler Expansion `(ml4)` (`main.tex:660–663`)

- **Location**: Section 5, Theorem `MiLe`, Equation `(ml4)` (`main.tex:660–663`).
- **Source statement**: Expresses $1/\cosh z = 4\pi \sum_{n=0}^\infty (-1)^n \frac{2n+1}{4z^2 + (2n+1)^2\pi^2}$.
- **Formalization note**: Since the summands have magnitude $\Theta(1/n)$, the series is not
  absolutely/unconditionally summable (`Summable` in Lean's `tsum` convention, which returns `0`
  for conditionally convergent series). It converges conditionally as an ordered partial-sum limit
  over `Finset.range N` and absolutely after pairing consecutive $(2k, 2k+1)$ terms.
- **Lean witnesses**:
  - Non-summability in the unconditional sense:
    `Papers.arxiv_2303_05942.erratum_ml4_not_summable` (`MittagLeffler.lean`).
  - Ordered partial-sum limit and paired unconditional `HasSum`:
    `Papers.arxiv_2303_05942.mittagLeffler_sech_via_KBM` and
    `Papers.arxiv_2303_05942.hasSum_ml4_paired` (`MittagLeffler.lean`).

---

### 4. Section 6: Positive-Time Guard $t > 0$ in Exit-Density Modular Identities (`main.tex:716–721, 796–798`)

- **Location**: Section 6, Theorem `prop51` / `(mod4)` (`main.tex:716–721`) and Theorem `prop52` /
  `(CDF)` (`main.tex:796–798`).
- **Source statements**: State the spectral-equals-image exit-density identities for 1D killed
  Brownian motion and 3D Bessel process without explicitly printing $t > 0$ inside the theorem
  environments (whereas $t > 0$ is used throughout their proofs).
- **Formalization note**: At $t = 0$, the spectral series fail to converge while the Gaussian
  prefactors divide by zero; both identities hold for all $t > 0$.
- **Lean witnesses**:
  - Divergence of the spectral series at $t = 0$:
    `Papers.arxiv_2303_05942.not_summable_mod4_lhs_zero` (`KilledExitHitting.lean`) and
    `Papers.arxiv_2303_05942.not_summable_bessel_CDF_lhs_zero` (`BesselExitHitting.lean`).
  - Repaired positive-time theorems for all $t > 0$:
    `Papers.arxiv_2303_05942.theorem_prop51_mod4` (`KilledExitHitting.lean`) and
    `Papers.arxiv_2303_05942.theorem_prop52_CDF` (`BesselExitHitting.lean`).

---

### 5. Section 7.1: Inline Typo $\alpha(1) = 1$ (`main.tex:1127`)

- **Location**: Section 7.1 (`main.tex:1127`).
- **Source statement**: Inline prose writes *"with the famous special case $\alpha(1) = 1$"*,
  whereas Equation `(7.9)` (`main.tex:1132`), $\alpha(r) = \frac{\pi}{4 K(k_r)^2} + \sqrt{r} -
  \sqrt{r}\frac{E(k_r)}{K(k_r)}$, at $k_1 = 1/\sqrt{2}$ and Appendix Table 1 (`main.tex:1736`) both
  give $\alpha(1) = 1/2$.
- **Lean witnesses**:
  - `Papers.arxiv_2303_05942.ellipticAlpha_one` ($\alpha(1) = 1/2$) and
    `Papers.arxiv_2303_05942.ellipticAlpha_one_ne_one` ($\alpha(1) \ne 1$)
    (`DiscreteGaussianElliptic.lean`).

---

### 6. Section 7.2: Remark 7.8 Unshifted Heine Series Divergence (`main.tex:1229–1230`)

- **Location**: Section 7.2, Remark 7.8 (`main.tex:1229–1230`).
- **Source statement**: Identifies the two independent Heine components in Kemp's representation
  $X_{\theta_3(c)} = X_A - X_B$ directly with $X_A = \sum_{n \ge 1} Z_n^+$ and
  $X_B = -\sum_{n \ge 1} Z_n^-$, where $Z_n^\pm \in \{\pm 1/2\}$.
- **Formalization note**: Since $\mathbb{P}(Z_n^+ = +1/2) \to 1$ and
  $\mathbb{P}(Z_n^- = -1/2) \to 1$ exponentially fast, Borel--Cantelli implies that almost surely
  $Z_n^+ = +1/2$ and $-Z_n^- = +1/2$ for all sufficiently large $n$, so both unshifted series
  diverge to $+\infty$ almost surely. Shifting each summand by $1/2$ (`1/2 + Z_n^- \in \{0, 1\}` and
  `1/2 - Z_n^+ \in \{0, 1\}`) cancels in the difference $X_A - X_B = \sum_{n \ge 1} (Z_n^+ + Z_n^-)$
  and yields genuinely $\mathbb{N}$-valued independent Heine random variables.
- **Lean witnesses**:
  - Almost-sure divergence of the unshifted $\pm 1/2$ series:
    `Papers.arxiv_2303_05942.heine_naive_series_ae_diverge` (`StochasticRepresentations.lean`).
  - Repaired Kemp--Heine difference decomposition:
    `Papers.arxiv_2303_05942.kemp_heine_decomposition` (`StochasticRepresentations.lean`).

---

### 7. Section 7.2: First Cumulant of $\theta_2(c)$, Remark 7.9 Sign, and $n = 1$ Eisenstein Convergence (`main.tex:1073–1089, 1252`)

- **Location**: Section 7.1–7.2, Theorem 7.5 (`main.tex:1073–1089`) and Remark 7.9 (`main.tex:1252`).
- **Source statements**:
  1. Theorem 7.5 (`main.tex:1073–1089`): states $\kappa_1(\theta_2(c)) = +\frac{1}{2}$ (whereas Section 7.1 defines the
     support via $\mathbb{P}(X_{\theta_2(c)} = n) \propto e^{-\pi c (n + 1/2)^2}$, which has mean
     $-1/2$, matching `(MOM1)` `e^{-z/2} \theta_2(z/(2i), q)/\theta_2(0, q)` at `main.tex:1166`).
  2. Remark 7.9 (`main.tex:1252`): writes $2 \sum_{l \ge 0} (-q^{2l+1}) \frac{A_{2m-1}(-q^{2l+1})}{(1 + q^{2l+1})^{2m}}$
     with a leading minus sign inside $(-q^{2l+1})$, making the $m = 1$ expression strictly
     negative whereas $\kappa_2(\theta_3(c)) = \mathrm{Var}(X_{\theta_3(c)}) > 0$; also indexes
     Eulerian polynomials so that $A_1(x) = 1$ (`Polynomial.hirzebruchEulerianPoly ℝ (2*m - 1)`).
  3. Theorem 7.5 (`main.tex:1073–1089`): states the double lattice Eisenstein series over $(n_1, n_2) \in \mathbb{Z}^2$ for
     all $n \ge 1$. At $n = 1$ (weight $2$), the 2D series is not absolutely summable on
     $\mathbb{Z} \times \mathbb{Z}$, requiring iterated summation $\sum_{n_2 \in \mathbb{Z}}
     \sum_{n_1 \in \mathbb{Z}}$ at $n = 1$ while converging unconditionally on
     $\mathbb{Z} \times \mathbb{Z}$ for all $n \ge 2$.
- **Lean witnesses**:
  - First-cumulant sign: `Papers.arxiv_2303_05942.cumulant_odd_theta2` and
    `Papers.arxiv_2303_05942.erratum_cumulant_one_theta2_counterexample`
    (`DiscreteGaussianCumulants.lean`).
  - Remark 7.9 Eulerian cumulant formula and sign witness:
    `Papers.arxiv_2303_05942.repaired_remark_7_8_eulerian_cumulant` and
    `Papers.arxiv_2303_05942.erratum_remark_7_8_eulerian_sign_counterexample`
    (`DiscreteGaussianCumulants.lean`).
  - Eisenstein cumulants ($n \ge 1$ iterated and $n \ge 2$ unconditional $\mathbb{Z} \times \mathbb{Z}$,
    plus non-summability on $\mathbb{Z} \times \mathbb{Z}$ at $n = 1$):
    `Papers.arxiv_2303_05942.cumulants_theta_3_Eisenstein_iterated`,
    `Papers.arxiv_2303_05942.cumulants_theta_2_Eisenstein_iterated`,
    `Papers.arxiv_2303_05942.cumulants_theta_3_Eisenstein`,
    `Papers.arxiv_2303_05942.cumulants_theta_2_Eisenstein`,
    `Papers.arxiv_2303_05942.not_summable_theta3_eisenstein_one`, and
    `Papers.arxiv_2303_05942.not_summable_theta2_eisenstein_one`
    (`DiscreteGaussianEisenstein.lean`).

---

### 8. Section 7.3: Kolmogorov Density Closed Form in Theorem `KOL` (`main.tex:1441`)

- **Location**: Section 7.3, second display of Theorem `KOL` (`main.tex:1441`).
- **Source statement**: With $c = K(k')/K(k)$ and $h = \sqrt{\pi c / 2}$, the first equality
  $F'(h) = -4\sqrt{K(k')}\,\mathbb{E}[(-1)^{X_k} X_k^2]$ holds, whereas the second printed closed
  form
  $$\frac{1}{\pi^2}\frac{K(k)}{K(k')}\frac{1}{\sqrt{K(k')}}
  \left(\frac{1}{2}\sqrt{k' K(k')} - \frac{1}{\sqrt{2\pi}} E(k') K(k)\right)$$
  is strictly negative at the lemniscatic point $k = k' = 1/\sqrt{2}$ (where $F'(h) > 0$).
- **Formalization note**: Differentiating $F(h) = \sqrt{\frac{2}{\pi} k' K(k)}$ with respect to
  $h = \sqrt{\frac{\pi}{2}\frac{K(k')}{K(k)}}$ gives
  $$F'(h) = \frac{4}{\pi^2} K(k)\sqrt{\frac{k'}{K(k')}}\left(E(k') K(k) - \frac{\pi}{2}\right)
  = \frac{4}{\pi^2} K(k)\sqrt{k' K(k')}\,\big(K(k) - E(k)\big) > 0.$$
- **Lean witnesses**:
  - Lemniscatic sign counterexample ($k = 1/\sqrt{2}$):
    `Papers.arxiv_2303_05942.erratum_kolmogorov_density_counterexample`
    (`DiscreteGaussianEntropyKolmogorov.lean`).
  - Alternating second-moment identity and both sharp repaired elliptic closed forms:
    `Papers.arxiv_2303_05942.deriv_kolmogorovSmirnovCdf_eq_moment_theta3` and
    `Papers.arxiv_2303_05942.repaired_kolmogorov_density`
    (`DiscreteGaussianEntropyKolmogorov.lean`).

---

### 9. Section 7.4: Odd Cumulant at $n = 0$ and Half-Lattice Typo in Third/Fourth Proofs (`main.tex:1553, 1563`)

- **Location**: Section 7.4 (`main.tex:1553, 1563`).
- **Source statements**:
  1. Line `1553` writes $\kappa_{2n+1}(\theta_2(c) + \theta_3(c)) = 0$ for $n \ge 0$. At $n = 0$,
     $\kappa_1(\theta_2(c) + \theta_3(c)) = \mathbb{E}[X_{\theta_2(c)}] + \mathbb{E}[X_{\theta_3(c)}]
     = -1/2 + 0 = -1/2 = \kappa_1(\theta_2(c/2)) \ne 0$, while $\kappa_{2n+1} = 0$ holds for all
     $n \ge 1$.
  2. Line `1563` restricts the $\theta_3(c)$ Eisenstein summation index to $n_1 \ge 1, n_2 \in
     \mathbb{Z}$ instead of $n_1, n_2 \in \mathbb{Z}$. Under the involution
     $(n_1, n_2) \mapsto (1 - n_1, 1 - n_2)$, the $n_1 \ge 1$ half-lattice sum equals exactly half
     of $\kappa_{2n}(\theta_3(c))$ for all $n \ge 2$.
- **Lean witnesses**:
  - Repaired odd-cumulant addition and $n = 0$ counterexample:
    `Papers.arxiv_2303_05942.cumulant_odd_add_theta2_theta3` and
    `Papers.arxiv_2303_05942.erratum_convolution_first_cumulant_counterexample`
    (`DiscreteGaussianConvolution.lean`).
  - Repaired 2D Eisenstein parity-splitting proof, factor-$1/2$ half-lattice identity, and
    $c = 4, n = 2$ counterexample:
    `Papers.arxiv_2303_05942.eisenstein_lattice_add_eq_half`,
    `Papers.arxiv_2303_05942.cumulant_even_add_via_eisenstein`,
    `Papers.arxiv_2303_05942.eisenstein_theta3_half_lattice_eq_half`, and
    `Papers.arxiv_2303_05942.erratum_eisenstein_half_lattice_counterexample`
    (`DiscreteGaussianConvolution.lean`).

---

### 10. Section 7.5: Descending Landen Expression for Mixture Weights $p_c$ and $1 - p_c$ (`main.tex:1651, 1656`)

- **Location**: Section 7.5, Equations `(p_c)` and `(1-p_c)` (`main.tex:1651, 1656`).
- **Source statement**: States
  $$p_c = \frac{\theta_3^2(0, q^2)}{\theta_3^2(0, q)} = \frac{1 + \sqrt{1 - k^2}}{2}
  = 1 - k(q^2), \qquad
  1 - p_c = \frac{\theta_2^2(0, q^2)}{\theta_3^2(0, q)} = \frac{1 - \sqrt{1 - k^2}}{2}
  = k(q^2).$$
- **Formalization note**: The theta-ratio and $(1 \pm \sqrt{1 - k^2})/2$ expressions agree, whereas
  the descending Landen modulus $k_1 = k(q^2) = \frac{1 - k'}{1 + k'}$ ($k' = \sqrt{1 - k^2}$)
  satisfies $K(k) = (1 + k_1) K(k_1)$, giving
  $$p_c = \frac{K(k_1)}{K(k)} = \frac{1}{1 + k(q^2)} \qquad\text{and}\qquad
  1 - p_c = \frac{k(q^2)}{1 + k(q^2)}.$$
  For every $k \in (0, 1)$, $0 < k_1 < 1$, so $\frac{1}{1 + k_1} - (1 - k_1) =
  \frac{k_1^2}{1 + k_1} > 0$, showing $p_c > 1 - k(q^2)$ and $1 - p_c < k(q^2)$ across the entire
  parameter interval $(0, 1)$.
- **Lean witnesses**:
  - Verified $(1 \pm k')/2$ formulas:
    `Papers.arxiv_2303_05942.theta3MixtureWeight_ellipticRatio`
    (`DiscreteGaussianStability.lean`).
  - Repaired $1/(1 + k(q^2))$ and $k(q^2)/(1 + k(q^2))$ formulas:
    `Papers.arxiv_2303_05942.repaired_pc_landen_modulus` (`DiscreteGaussianStability.lean`).
  - Universal strict inequality on $(0, 1)$ refuting $1 - k(q^2)$ and $k(q^2)$:
    `Papers.arxiv_2303_05942.erratum_pc_landen_modulus_counterexample`
    (`DiscreteGaussianStability.lean`).

## Source & Attribution

- **Title**: *Probabilistic aspects of Jacobi theta functions*
- **Author(s)**: Paavo Salminen, Christophe Vignat
- **Copyright**: Copyright © 2023 Paavo Salminen, Christophe Vignat (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.05942 (`arXiv:2303.05942v1`; published in *Mathematica
  Scandinavica* (2024), DOI: https://doi.org/10.7146/math.scand.a-148416)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`/`README.md` (`## Formalization Notes`)
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers Sections 2–7 of `arXiv:2303.05942v1` together with the singular-modulus
variance framework of the Appendix (`r = 1, 2, 4`):

1. **Analytic foundations of Jacobi theta functions (Section 2)**: Fourier and Laurent series for
   $\theta_1, \theta_2, \theta_3, \theta_4$, Jacobi triple products, hyperbolic-cosine infinite
   products for normalized theta quotients, Poisson summation, all four Jacobi modular identities,
   shifted-lattice modular transformation, Lawden's product identity, and Landen's nome-squaring
   identity.
2. **Reflected and killed Brownian motions and Green functions on $[-1, 1]$ (Section 3)**:
   reflection-folding map onto $[-1, 1]$ with Neumann Sturm--Liouville eigenfunctions, Dirichlet
   killed Brownian motion on $(-1, 1)$, spectral and method-of-images transition densities (`ee1`,
   `ee11`, `RBM`, `KBM`), and hyperbolic/spectral Green function identities (`RBMG2`, `KBMG2`,
   and zero-discount limit $G_0^Y$).
3. **Probabilistic proofs of modular identities and Mittag-Leffler series (Sections 4–5)**: direct
   derivations of all four Jacobi theta modular identities from `spectral_rep_KBM` and
   `spectral_rep_RBM`, and probabilistic Green-function derivations of the Mittag-Leffler
   partial-fraction series for $\coth, \mathrm{csch}, \tanh, \mathrm{sech}$ (`ml1`–`ml4`).
4. **First exit/hitting times of 1D Brownian motion and 3D Bessel process (Section 6)**: boundary
   flux, heat PDE, Laplace transforms via Doob $h$-transform, cumulative distribution functions,
   spectral/image densities, and modular identities (`prop51` / `mod4` and `prop52` / `CDF`).
5. **Discrete Gaussian $\theta_2$- and $\theta_3$-distributions (Section 7 & Appendix)**:
   elliptic-integral parametrization $c = K(k')/K(k)$, Jacobi normalizations, variances and
   singular-modulus evaluations via $\alpha(r)$ at $r = 1, 2, 4$; infinite-product Bernoulli and
   repaired Kemp--Heine stochastic representations; Lambert, Eulerian, and 2D Eisenstein cumulant
   series; even-moment modular duality (`DU1`–`DU4`), parity expectations (`PR0`, `OE`), and
   $\theta_2$ alternating first-moment duality (`PR1`); discrete Shannon entropy duality, strict
   convexity, and unique global minimum at the lemniscatic modulus $k = 1/\sqrt{2}$; Kolmogorov
   distribution (`Br2`, `KOL`); all four proofs of the Landen addition law
   $X_{\theta_2(c)} + X_{\theta_3(c)} \stackrel{(d)}{=} X_{\theta_2(c/2)}$; and the
   Bernoulli-mixture linear-combination theorem (`eq:theta3conv`) with its $a = b = 1$ corollary.

Where `main.tex` contains minor typographical sign/prefactor slips or implicit convergence guards,
`README.md` (`## Formalization Notes`) documents both the formal counterexample to the literal display and the repaired
theorem proved in Lean.

## Upstream `PaperLib` Extractions

Two general, paper-neutral analytical modules were extracted into `PaperLib`:

- `PaperLib.Analysis.Fourier.DirichletSineDensity`: $L^2$ completeness of the Dirichlet sine
  basis $\{\sin(n\pi(x+1)/2)\}_{n \ge 1}$ on $(-1, 1)$ and equality of continuous integrable
  densities sharing all Dirichlet sine moments.
- `PaperLib.Analysis.SpecialFunctions.HyperbolicPartialFraction`: uniform-on-compacts
  Mittag-Leffler partial-fraction series for $\coth, \tanh, \mathrm{csch}, \mathrm{sech}$ on
  $\mathbb{C}$ away from imaginary poles, derived from logarithmic derivatives of Euler's sine and
  cosine infinite products.

## Module and Theorem Correspondence

All paper-specific declarations reside in `namespace Papers.arxiv_2303_05942` and are
re-exported by `Papers/arxiv_2303_05942/`:

| Module | `main.tex` Section | Principal Lean Declarations |
| :--- | :--- | :--- |
| `ThetaDefs.lean` | Sec. 2, 7.4–7.5 | `theta1`, `theta2`, `theta3`, `theta4`, `theta1_eq_two_tsum_sin`, `theta2_eq_two_tsum_cos`, `theta3_eq_one_add_two_tsum_cos`, `theta4_eq_one_add_two_tsum_cos`, `theta3_mul_theta3_eq_lawden`, `theta2_sq_mul_theta3_sq_landen` |
| `InfiniteProducts.lean` | Sec. 2, 7.2 | `theta1_eq_tprod`, `theta2_eq_tprod`, `theta3_eq_tprod`, `theta4_eq_tprod`, `theta3_div_theta3_zero_eq_tprod_cosh`, `theta2_div_theta2_zero_eq_tprod_cosh` |
| `ModularIdentities.lean` | Sec. 2, 7.3 | `first_modular_identity`, `second_modular_identity_eq1`, `third_modular_identity_eq1`, `fourth_modular_identity_eq1`, `modular_shifted_lattice` |
| `FourierSineDensity.lean` | Sec. 3 | Re-export bridge to `PaperLib.Analysis.Fourier.DirichletSineDensity` |
| `ReflectedBrownianFold.lean` | Sec. 3.1 | `eigenVal`, `eigenFn`, `iteratedDeriv_two_eigenFn`, `integral_eigenFn_mul_eigenFn`, `foldInterval`, `hasDensity_foldInterval_brownian` (`ee1`) |
| `KilledBrownianDensity.lean` | Sec. 3.1 | `killedBrownianLaw`, `killedBrownian_eq_withDensity`, `killedBrownian_eq_withDensity_of_isBrownianReal` (`ee11`) |
| `BrownianKernelSpectral.lean` | Sec. 3.1 | `pX`, `pY`, `spectral_rep_RBM` (`RBM`), `spectral_rep_KBM` (`KBM`) |
| `GreenFunctions.lean` | Sec. 3.2 | `greenX`, `greenY`, `greenX_eq_hyperbolic`, `greenY_eq_hyperbolic`, `greenY_zero_eq`, `theorem_t11_RBMG2` (`RBMG2`), `theorem_t11_KBMG2` (`KBMG2`) |
| `ModularViaBrownian.lean` | Sec. 4 | `repaired_ss1`, `repaired_ss2`, `first_modular_identity_via_KBM`, `second_modular_identity_via_KBM`, `third_modular_identity_via_RBM`, `fourth_modular_identity_via_RBM` |
| `MittagLeffler.lean` | Sec. 5 | `killedExitTime`, `probReal_killedExitTime_gt_eq_setIntegral`, `cosh1_eq_cosh2`, `mittagLeffler_coth_via_RBM`, `mittagLeffler_csch_via_RBM`, `mittagLeffler_tanh_via_KBM`, `mittagLeffler_sech_via_KBM`, `hasSum_ml4_paired` |
| `KilledExitHitting.lean` | Sec. 6.1 | `killedExitDensitySpectral`, `killedExitDensityImage`, `killedExitDensitySpectral_eq_boundary_flux`, `killedExitDensitySpectral_eq_image`, `theorem_prop51_mod4` (`mod4`), `probReal_killedExitTime_gt_zero_eq_setIntegral_density` |
| `BesselExitLaplace.lean` | Sec. 6.2 | `bessel3DExitTime`, `besselExpMartingale`, `martingale_besselExpMartingale`, `bessel3D_exitTime_laplace`, `bessel3D_exitTime_laplace_of_indepPreBrownian` |
| `BesselExitHitting.lean` | Sec. 6.2 | `besselExitDensitySpectral`, `besselExitDensityImage`, `remark_RMK_CDF3`, `theorem_prop52_CDF` (`CDF`), `bessel_laplace_eq_mittagLeffler`, `probReal_bessel3DExitTime_le_eq` |
| `DiscreteGaussianElliptic.lean` | Sec. 7.1, App. | `discreteGaussianTheta2Measure`, `discreteGaussianTheta3Measure`, `ellipticRatio`, `ellipticModulusOfLattice`, `variance_discreteGaussianTheta2Measure_elliptic`, `variance_discreteGaussianTheta3Measure_elliptic`, `singularModulus`, `ellipticAlpha_one`, `ellipticAlpha_two`, `ellipticAlpha_four` |
| `DiscreteGaussianCharFun.lean` | Sec. 7.2 | `integral_cexp_mul_discreteGaussianTheta3Measure`, `integral_cexp_mul_discreteGaussianTheta2Measure` (`MOM1`), `charFun_discreteGaussianTheta3Measure_eq_tprod_cosh`, `charFun_discreteGaussianTheta2Measure_eq_tprod_cosh` |
| `StochasticRepresentations.lean` | Sec. 7.2 | `hasLaw_theta3SeriesRV` (`eq:theta3`), `hasLaw_theta2SeriesRV` (`eq:theta2`), `heineMeasure`, `heine_naive_series_ae_diverge`, `kemp_heine_decomposition` |
| `DiscreteGaussianCumulants.lean` | Sec. 7.2 | `cumulants_theta_3`, `cumulants_theta_2`, `cumulant_odd_theta3`, `cumulant_odd_theta2`, `repaired_remark_7_8_eulerian_cumulant` |
| `DiscreteGaussianEisenstein.lean` | Sec. 7.2 | `cumulants_theta_3_Eisenstein_iterated`, `cumulants_theta_2_Eisenstein_iterated`, `cumulants_theta_3_Eisenstein`, `cumulants_theta_2_Eisenstein` |
| `DiscreteGaussianDuality.lean` | Sec. 7.3 | `theorem_DU1_REC` (`DU1`), `corollary_DU2_REC1` (`DU2`), `remark_variance_duality_lattice`, `corollary_DU3_REC2` (`DU3`), `corollary_DU4_REC3` (`DU4`), `theorem_PR0_ODD` (`PR0`), `corollary_OE` (`OE`), `corollary_OE_lemniscate`, `theorem_PR1` (`PR1`) |
| `DiscreteGaussianEntropyKolmogorov.lean` | Sec. 7.3 | `shannonEntropy_discreteGaussianTheta3Measure_elliptic`, `shannonEntropy_add_complementary`, `strictConvexOn_theta3DualEntropySum`, `theta3DualEntropySum_min_iff`, `brownianBridge_sup_Ico_lt_eq_kolmogorovSmirnovCdf` (`Br2`), `kolmogorovSmirnovCdf_elliptic`, `repaired_kolmogorov_density` (`KOL`) |
| `DiscreteGaussianConvolution.lean` | Sec. 7.4 | `ellipticRatio_ascending_landen`, `ellipticRatio_descending_landen`, `discreteGaussian_convolution_via_pmf`, `hasLaw_add_discreteGaussianTheta2_theta3`, `cumulant_even_add_theta2_theta3`, `cumulant_even_add_via_eisenstein` |
| `DiscreteGaussianStability.lean` | Sec. 7.5 | `theta3MixtureWeight`, `theta3MixtureWeight_ellipticRatio`, `repaired_pc_landen_modulus`, `theta3_linear_conv_measure_eq`, `identDistrib_theta3_linear_conv` (`eq:theta3conv`), `theta3_sum_conv_measure_eq`, `hasLaw_add_theta3_eq_mixture` |
