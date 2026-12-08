# Integral Representations and Zeros of the Lommel Function and the Hypergeometric `₁F₂` Function (`arXiv:2312.00426v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Federico Zullo's paper *"Integral representations and zeros of the Lommel function and the hypergeometric $_1F_2$ function"* (`arXiv:2312.00426v3`, `math.CA`).

---

## Source & Attribution

- **Title**: *Integral representations and zeros of the Lommel function and the hypergeometric $_1F_2$ function*
- **Author(s)**: Federico Zullo
- **Copyright**: Copyright © 2023 Federico Zullo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.00426 (`arXiv:2312.00426v3`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Formalization Notes

Every compiled definition, identity, proposition, theorem, and corollary in `Lommel.tex` (`arXiv:2312.00426v3`) is formalized. In six places where literal statements in `Lommel.tex` omit closed boundary cases, origin zeros, parameter constraints, or reverse real interval endpoints, both a formal counterexample to the literal text statement and a sharp repaired theorem covering the full mathematical domain (along with all downstream dependents) are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Proposition `\ref{prop1}` and Shifted Monotonicity (`Lommel.tex:371-379`, `456-463`, Figure `\ref{fig1}`, `arXiv:2312.00426v3`):**
   - *Source text:* States that for $\mu > -1/2$, $f_{\mu,\nu}(t)$ is monotonic on $(0, 1)$ iff $(\mu > 1/2 \land |\nu| \in (0, \mu)) \lor (\mu < 1/2 \land |\nu| \in (|\mu|, \mu + 2))$ (and analogously for $f_{\mu+1,\nu}$ with $\mu > -3/2$).
   - *Observation:* Both equivalences omit the closed endpoints $|\nu| \in \{0, \mu, |\mu|, \mu+2\}$ and the entire vertical segment $\mu = 1/2$, $|\nu| \le 5/2$ (resp. $\mu = -1/2$, $|\nu| \le 5/2$), on which $f_{1/2,\nu}$ is strictly decreasing on $[0, 1)$ for $|\nu| < 1/2$, constant $1$ for $|\nu| = 1/2$, strictly increasing for $1/2 < |\nu| < 3/2$, and strictly decreasing for $3/2 < |\nu| \le 5/2$.
   - *Counterexamples & sharp repairs:* `Papers.arxiv_2312_00426.prop1_literal_disproof` refutes the literal open-interval equivalence at $(\mu, \nu) \in \{(1, 0), (1/2, 0), (1, 1), (0, 0)\}$, and `Papers.arxiv_2312_00426.shifted_prop_literal_disproof` refutes the shifted literal statement at $(\mu, \nu) = (0, 0)$. The sharp necessary-and-sufficient characterizations are proved in `Papers.arxiv_2312_00426.lommelKernel_monotonic_iff`, `Papers.arxiv_2312_00426.lommelKernel_strictMonotonic_iff`, and `Papers.arxiv_2312_00426.lommelKernel_add_one_monotonic_iff`.

2. **Corollary `\ref{cor0}` (`Lommel.tex:254-256`, `arXiv:2312.00426v3`):**
   - *Source text:* States that for $|\nu| < 1$, the intervals $(k\pi, (k+1)\pi)$, $k = 0, 1, 2, \ldots$, contain the non-negative zeros of $s_{0,\nu}(z)$, each interval containing just one zero.
   - *Observation:* By eq. `(\ref{iper12})` (`Lommel.tex:188`), $s_{0,\nu}(0) = 0$, while for $|\nu| < 1$ the kernel $f_{0,\nu}(t)$ is strictly positive and increasing on $(0, 1)$, so $\mathrm{Re}(s_{0,\nu}(x)) = \int_0^1 f_{0,\nu}(t)\sin(xt)\,dt > 0$ on $(0, \pi)$. Thus the $k = 0$ open interval $(0, \pi)$ is zero-free and the first non-negative zero lies at $z = 0 \notin (0, \pi)$.
   - *Counterexample & sharp repair:* `Papers.arxiv_2312_00426.cor0_literal_disproof` proves for every $|\nu| < 1$ that $(0, \pi)$ is zero-free and $0$ is a zero outside $\bigcup_{k \in \mathbb{N}} (k\pi, (k+1)\pi)$. The sharp repair `Papers.arxiv_2312_00426.cor0_repaired` proves all zeros are real and simple, $s_{0,\nu}(0) = 0$, $(-\pi, 0)$ and $(0, \pi)$ are zero-free, and each interval $(k\pi, (k+1)\pi)$ and $(-(k+1)\pi, -k\pi)$ for $k \ge 1$ contains a unique simple zero.

3. **Corollary `\ref{corfin}` (`Lommel.tex:504-506`, eq. `\ref{genint}` at `Lommel.tex:500-502`, `arXiv:2312.00426v3`):**
   - *Source text:* States that for $\theta \in [0, \pi]$, $\mu \in (-1/2, 1/2)$, and $|\nu| \in (|\mu|, \mu + 1)$, each interval $I_k(\theta) = \bigl((k - \frac{1}{2})\pi + \theta, (k + \frac{1}{2})\pi + \theta\bigr)$ for $k \in \mathbb{Z}$ contains just one zero of $\Theta_{\theta,\mu,\nu}(z) = z^{-\mu}\bigl(a_{\mu,\nu}\cos(\theta)\,s_{\mu-1,\nu}(z) + \sin(\theta)\,s_{\mu,\nu}(z)\bigr)$.
   - *Observation:* The two adjacent central intervals $I_{-1}(\theta)$ and $I_0(\theta)$ together with their shared endpoint $\theta - \pi/2$ form the open interval $J(\theta) = (-\frac{3}{2}\pi + \theta, \frac{1}{2}\pi + \theta)$ of length $2\pi$, which contains exactly one zero in total (at $0$ when $\theta = \pi/2$, in $I_{-1}(0)$ when $\theta = 0$, and in $I_0(\pi)$ when $\theta = \pi$). Hence for every $\theta \in [0, \pi]$, at least one of $I_{-1}(\theta)$ or $I_0(\theta)$ is zero-free.
   - *Counterexample & sharp repair:* `Papers.arxiv_2312_00426.corfin_literal_disproof` refutes the literal claim for every $\theta \in [0, \pi]$, $\mu \in (-1/2, 1/2)$, $|\mu| < |\nu| < \mu + 1$. The sharp repair `Papers.arxiv_2312_00426.corfin_repaired` proves realness and simplicity of all nonzero complex zeros, a unique zero in each exterior interval $I_k(\theta)$ ($k \le -2$ or $k \ge 1$), and a unique zero in the merged center interval $J(\theta)$.

4. **Corollaries `\ref{corhy1}` and `\ref{corhy4}` (`Lommel.tex:525-531`, `arXiv:2312.00426v3`):**
   - *Source text:* Writes the negative real zero intervals as $\bigl(-\frac{k^2\pi^2}{4}, -\frac{(k+1)^2\pi^2}{4}\bigr)$ ($k \ge 1$) and $\bigl(-\frac{(2k+1)^2\pi^2}{16}, -\frac{(2k+3)^2\pi^2}{16}\bigr)$ ($k \ge 0$).
   - *Observation:* Under $z = -y^2/4$ for $0 < a < b$, the lower endpoint is $-b^2/4 < -a^2/4$, so the printed endpoints are reversed (yielding empty open intervals `Set.Ioo`).
   - *Verification & sharp repairs:* `Papers.arxiv_2312_00426.corhy1_reversed_interval_empty` and `Papers.arxiv_2312_00426.corhy4_reversed_interval_empty` verify the endpoint ordering and emptiness of the reversed open intervals. The sharp results over properly ordered intervals $\bigl(-\frac{(k+1)^2\pi^2}{4}, -\frac{k^2\pi^2}{4}\bigr)$ and $\bigl(-\frac{(2k+3)^2\pi^2}{16}, -\frac{(2k+1)^2\pi^2}{16}\bigr)$ are proved in `Papers.arxiv_2312_00426.corhy1_hypergeometric1F2` and `Papers.arxiv_2312_00426.corhy4_hypergeometric1F2`.

5. **Pólya--Hille Proposition (`Lommel.tex:518-520`, `arXiv:2312.00426v3`):**
   - *Source text:* States that for $\nu = 1/2$ and $\mu < 1/2$, $_1F_2\bigl(1; \frac{\mu-\nu+3}{2}, \frac{\mu+\nu+3}{2}; z\bigr)$ has infinitely many real zeros.
   - *Observation:* At $\mu = -5/2 - k$ ($k \in \mathbb{N}$), one of the lower parameters $\frac{\mu+5/2}{2}$ or $\frac{\mu+7/2}{2}$ is a nonpositive integer, where the $_1F_2$ series has a parameter pole.
   - *Formal statement:* `Papers.arxiv_2312_00426.polya_hille_infinitely_many_real_zeros` proves infinitely many (unbounded-below) negative real zeros for all $\mu < 1/2$ with $\forall k \in \mathbb{N},\, \mu \ne -5/2 - k$.

6. **Proposition `\ref{reg}` and Figure `\ref{fig3}` (`Lommel.tex:533-543`, `arXiv:2312.00426v3`):**
   - *Source text:* With $a_1 = 1$ fixed in the introducing sentence (`Lommel.tex:533`), the displayed proposition prints the diagonal boundary $b_1 + b_2 = \frac{5}{2} + \delta$ for $\delta \in \{0, \frac{1}{2}\}$.
   - *Observation:* Under $b_1 = \frac{\mu-\nu+3}{2}$, $b_2 = \frac{\mu+\nu+3}{2}$, the condition $\mu < 1/2$ of Corollary `\ref{corhy1}` transforms to $b_1 + b_2 < \frac{7}{2} = \frac{5}{2} + 2\delta$ (as drawn in Figure `\ref{fig3}`, `graphiper1.jpg`), rather than $b_1 + b_2 = \frac{5}{2} + \delta = 3$.
   - *Verification & sharp repairs:* `Papers.arxiv_2312_00426.prop_reg_text_formula_strict_subset` exhibits $(b_1, b_2) = (5/4, 2)$ inside Figure `\ref{fig3}` (with $_1F_2(1; 5/4, 2; \cdot) \in LP^+$) but outside the literal text inequality, and `Papers.arxiv_2312_00426.prop_reg_open` and `Papers.arxiv_2312_00426.prop_reg_repaired` prove $LP^+$ membership for $a_1 = 1$ on both the open and closed Figure `\ref{fig3}` trapezoids. Additionally, `Papers.arxiv_2312_00426.prop_reg_a1_eq_one_necessary` confirms that the standing specialization $a_1 = 1$ from `Lommel.tex:533` is essential: at $(a_1, b_1, b_2) = (1/2, 5/4, 13/8)$, $_1F_2(a_1; b_1, b_2; z)$ violates Laguerre's inequality at $z = 0$ ($(16/65)^2 = 256/4225 < 256/4095$).

---

## Architecture & Modules

The package root [Papers/arxiv_2312_00426/](Papers/arxiv_2312_00426/) re-exports 11 modules inside `namespace Papers.arxiv_2312_00426`:

| Module | Summary |
| :--- | :--- |
| [Defs.lean](Papers/arxiv_2312_00426/Defs.lean) | Admissibility `LommelAdmissible`, entire reduced series `lommelSReduced`, `lommelS`, Taylor series `hasSum_lommelSReduced`, inhomogeneous Bessel ODE `lommelS_ode`, finite growth orders `orderLE_hypergeometric1F2` ($\le 1/2$) and `orderLE_lommelSReduced` ($\le 1$), constants `lommelAConst`, integral kernel `lommelKernel`, `lommelVAlt`, `lommelUAlt`, `SteadyGrowth`, and `LaguerrePolyaPlus`. |
| [ContourPositivity.lean](Papers/arxiv_2312_00426/ContourPositivity.lean) | Szegő rotated trigonometric integral `szegoW`, rectangular argument-principle zero counting (`rectBoundary_zero_sum_of_rotPos`, `exists_finset_zero_count_of_rotPos`), vertical and horizontal contour positivity, and interval zero counts (`strip_zero_count`, `interval_zero_count`). |
| [PolyaTheorem.lean](Papers/arxiv_2312_00426/PolyaTheorem.lean) | Self-contained proof of Pólya's 1918 theorem (`Theorem \ref{ThP}`, `polyaV_simple_and_zeros_of_steadyGrowth`, `polyaU_simple_and_zeros_of_steadyGrowth`), Szegő's rotated extension `szegoW_simple_and_zeros_of_steadyGrowth` (including full real-zero grid-endpoint exhaustion), and antitone positivity (`polyaV_pos_of_antitone_pos_of_steadyGrowth`). |
| [HypergeometricIdentities.lean](Papers/arxiv_2312_00426/HypergeometricIdentities.lean) | Gauss summation at $1/2$ (`ordinaryHypergeometric_half_add_nu`), sign analysis of $_2F_1(1/2 + \nu, 1/2 - \nu; \mu + 1/2; 1/2)$, Goursat quadratic transformation (`ordinaryHypergeometric_goursat_quadratic`), and the $\mu = 0$ trigonometric and $\arcsin$ integral representations `lommelS_zero_eq_integral_sin_sin` and `lommelS_zero_eq_integral_arcsin`. |
| [IntegralRepresentations.lean](Papers/arxiv_2312_00426/IntegralRepresentations.lean) | Sine integral representation `lommelS_eq_integral_sin` (`Proposition \ref{prop1,intr}`), Ferrers $P_{\nu-1/2}^{-\mu+1/2}$ representation `lommelS_eq_integral_ferrersP`, kernel derivatives `deriv_lommelKernel_eq` and `deriv_lommelKernel_add_a_mul`, normalized integral $\int_0^1 f_{\mu,\nu} = a_{\mu+1,\nu}^{-1}$, auxiliary function `lommelC`, and cosine integral representation `lommelS_eq_integral_cos`. |
| [MonotonicityReverse.lean](Papers/arxiv_2312_00426/MonotonicityReverse.lean) | Necessary conditions for monotonicity of $f_{\mu,\nu}$ on $(0, 1)$ via Goursat's quadratic identity and sign changes of $f'_{\mu,\nu}$ (`exists_deriv_pos_and_neg_of_outside_sharp_region`, `not_monotonic_lommelKernel_of_outside_sharp_region`). |
| [Monotonicity.lean](Papers/arxiv_2312_00426/Monotonicity.lean) | Sufficient monotonicity and boundary behavior of $f_{\mu,\nu}$ across all regimes (`Proposition \ref{prop1}`, `Proposition \ref{prop2}`, $\mu = 1/2$ segment, shifted kernel $f_{\mu+1,\nu}$, `lommelKernel_monotonic_iff`, `prop1_literal_disproof`, `shifted_prop_literal_disproof`). |
| [LommelZeros.lean](Papers/arxiv_2312_00426/LommelZeros.lean) | Zero distribution, simplicity, and interval localization for $s_{0,\nu}$ (`cor0_repaired`, `cor0_literal_disproof`), $s_{\mu,\nu}$ (`cor1_lommelS`, `cor4_lommelS`), real positivity and non-real zeros (`cor2_lommelS`), $V_{\mu,\nu}$ (`corv1_lommelVAlt`), $U_{\mu,\nu}$ (`corv2_lommelUAlt`), and linear combinations `lommelThetaComb` (`corfin_repaired`, `corfin_literal_disproof`). |
| [Hypergeometric1F2LP.lean](Papers/arxiv_2312_00426/Hypergeometric1F2LP.lean) | Hadamard genus-0 factorization of order $< 1$ functions into `LaguerrePolyaPlus`, non-vanishing on $\{\mathrm{Re}(z) > 0\}$, Laguerre's inequality `laguerre_inequality_of_laguerrePolyaPlus`, locally uniform convergence in $(b_1, b_2)$ (`hypergeometric1F2_lp_of_tendsto`), special cases $_1F_2(1; 1, 3/2; -w^2/4) = \sin(w)/w$ and $_1F_2(1; 1/2, 1; -w^2/4) = \cos w$, and Pólya--Hille shift-down lemmas (`hypergeometric1F2_zeros_real_shift_down`, `exists_neg_zeros_hypergeometric1F2_shift_down`). |
| [Hypergeometric1F2Zeros.lean](Papers/arxiv_2312_00426/Hypergeometric1F2Zeros.lean) | Hypergeometric zero-distribution theorems corresponding to Section 4 corollaries (`corhy1_hypergeometric1F2`, `corhy4_hypergeometric1F2`, `corhy2_hypergeometric1F2`, `corvhy1_zeros`, `corvhy2_zeros`, with removable singularities at $z = 0$ extended analytically in `corvhy1Fun` and `corvhy2Fun`). |
| [PolyaHilleAndLPRegion.lean](Papers/arxiv_2312_00426/PolyaHilleAndLPRegion.lean) | Pólya--Hille Proposition (`polya_hille_proposition` and band lemmas) and Proposition `\ref{reg}` / Figure `\ref{fig3}` (`InLPRegionOpen`, `InLPRegionClosed`, `prop_reg_open`, `prop_reg_repaired`, `prop_reg_text_formula_strict_subset`, `prop_reg_a1_eq_one_necessary`). |

---

## Source-to-Lean Correspondence

| Source Reference (`Lommel.tex`) | Description | Lean 4 Declaration(s) |
| :--- | :--- | :--- |
| Eq. `(\ref{Lom})` (`Lommel.tex:179-181`) | Inhomogeneous Bessel ODE for $s_{\mu,\nu}$ | `lommelS_ode` |
| Eq. `(\ref{sser})` (`Lommel.tex:183-185`) | Power series expansion of $s_{\mu,\nu}$ | `lommelS`, `lommelSReduced`, `hasSum_lommelSReduced` |
| Eq. `(\ref{iper12})` (`Lommel.tex:187-190`) | Relation to $_1F_2$ and growth order | `lommelS_eq_hypergeometric1F2`, `orderLE_hypergeometric1F2`, `orderLE_lommelSReduced` |
| Theorem `\ref{ThP}`, Eq. `(\ref{P})` (`Lommel.tex:200-207`) | Pólya's theorem on $V(z)$, $U(z)$, steady growth | `SteadyGrowth`, `polyaV`, `polyaU`, `polyaV_simple_and_zeros_of_steadyGrowth`, `polyaU_simple_and_zeros_of_steadyGrowth` |
| Eq. `(\ref{int})`, `(\ref{int1})` (`Lommel.tex:245-251`) | Sine and $\arcsin$ representations for $s_{0,\nu}$ | `lommelS_zero_eq_integral_sin_sin`, `lommelS_zero_eq_integral_arcsin` |
| Corollary `\ref{cor0}` (`Lommel.tex:254-256`) | Zeros of $s_{0,\nu}$ for $|\nu| < 1$ | `cor0_repaired`, `cor0_literal_disproof` |
| Proposition `\ref{prop1}`, Eq. `(\ref{intr})` (`Lommel.tex:297-302`) | Sine integral representation for $s_{\mu,\nu}$ ($\mu > -1/2$) | `lommelKernel`, `lommelS_eq_integral_sin` |
| Eq. `(\ref{news})` (`Lommel.tex:308-310`) | Ferrers function representation of $s_{\mu,\nu}$ | `lommelKernel_eq_ferrersP_div`, `lommelS_eq_integral_ferrersP` |
| Eq. `(\ref{deriv})`, `(\ref{deriv1})`, `(\ref{amn})` (`Lommel.tex:320-334`) | Kernel derivative, $a_{\mu,\nu}$, and $\int_0^1 f_{\mu,\nu} = a_{\mu+1,\nu}^{-1}$ | `deriv_lommelKernel_eq`, `deriv_lommelKernel_add_a_mul`, `lommelAConst`, `integral_lommelKernel_eq_inv_a` |
| Eq. `(\ref{funct})` (`Lommel.tex:339`, `367-369`) | Gauss $_2F_1(1/2)$ value and Goursat quadratic identity | `ordinaryHypergeometric_half_add_nu`, `ordinaryHypergeometric_goursat_quadratic` |
| Proposition `\ref{prop1}`, Figure `\ref{fig1}` (`Lommel.tex:371-386`) | Monotonicity region of $f_{\mu,\nu}$ on $(0, 1)$ | `lommelKernel_monotonic_iff`, `lommelKernel_strictMonotonic_iff`, `prop1_literal_disproof` |
| Proposition `\ref{prop2}` (`Lommel.tex:388-397`) | Signed monotonicity and $t \to 1^-$ limits of $f_{\mu,\nu}$ | `strictAntiOn_lommelKernel_of_gt_half`, `strictMonoOn_lommelKernel_of_lt_half`, `strictAntiOn_lommelKernel_of_lt_half_band` |
| Corollary `\ref{cor1}` (`Lommel.tex:399-401`) | Zeros of $s_{\mu,\nu}$ for $\mu \in (-1/2, 1/2)$ | `cor1_lommelS` |
| Corollary `\ref{cor2}` (`Lommel.tex:403-405`) | Positivity on $(0, \infty)$ and non-real zeros for $\mu > 1/2$ | `cor2_lommelS` |
| Corollary `\ref{corv1}` (`Lommel.tex:415-420`) | Zeros of $V_{\mu,\nu}(z) = cz^{\mu-1}(1-\cos z) - s_{\mu,\nu}(z)$ | `lommelVAlt`, `corv1_lommelVAlt` |
| Eq. `(\ref{cmn})`, `(\ref{c1})` (`Lommel.tex:436-441`) | Auxiliary cosine integral $c_{\mu,\nu}$ | `lommelC`, `lommelC_eq_mul_lommelS` |
| Proposition `\ref{prop1}`, Eq. `(\ref{intrcos})` (`Lommel.tex:448-454`) | Cosine integral representation for $s_{\mu,\nu}$ ($\mu > -3/2$) | `lommelS_eq_inv_a_integral_cos`, `lommelS_eq_integral_cos` |
| Shifted Proposition (`Lommel.tex:456-463`) | Monotonicity region of $f_{\mu+1,\nu}$ on $(0, 1)$ | `lommelKernel_add_one_monotonic_iff`, `shifted_prop_literal_disproof` |
| Corollary `\ref{cor4}`, Figure `\ref{fig2}` (`Lommel.tex:473-482`) | Zeros of $s_{\mu,\nu}$ for $\mu \in (-3/2, -1/2)$ | `cor4_lommelS` |
| Corollary `\ref{corv2}`, Eq. `(\ref{Umunu})` (`Lommel.tex:484-490`) | Zeros of $U_{\mu,\nu}(z) = z^\mu(c + a_{\mu+1,\nu}^{-1})\sin z - s_{\mu,\nu}(z)$ | `lommelUAlt`, `corv2_lommelUAlt` |
| Szegő Extension, Eq. `(\ref{genint})` (`Lommel.tex:495-502`) | Zeros of $\cos\theta\,U(z) + \sin\theta\,V(z)$ | `szegoW`, `szegoW_simple_and_zeros_of_steadyGrowth` |
| Corollary `\ref{corfin}` (`Lommel.tex:504-506`) | Zeros of $z^{-\mu}(a_{\mu,\nu}\cos\theta\,s_{\mu-1,\nu} + \sin\theta\,s_{\mu,\nu})$ | `lommelThetaComb`, `corfin_repaired`, `corfin_literal_disproof` |
| Pólya--Hille Proposition (`Lommel.tex:518-520`) | Zeros of $_1F_2(1; \frac{\mu-\nu+3}{2}, \frac{\mu+\nu+3}{2}; z)$ at $\nu = 1/2$ | `polya_hille_proposition`, `polya_hille_only_real_zeros_band1`, `polya_hille_only_real_zeros_band2`, `polya_hille_only_complex_zeros`, `polya_hille_infinitely_many_real_zeros` |
| Corollary `\ref{corhy1}` (`Lommel.tex:525-527`) | Zeros of $_1F_2$ for $\mu \in (-1/2, 1/2)$ | `corhy1_hypergeometric1F2`, `corhy1_reversed_interval_empty` |
| Corollary `\ref{corhy4}` (`Lommel.tex:529-531`) | Zeros of $_1F_2$ for $\mu \in (-3/2, -1/2)$ | `corhy4_hypergeometric1F2`, `corhy4_reversed_interval_empty` |
| Proposition `\ref{reg}`, Figure `\ref{fig3}` (`Lommel.tex:533-543`) | Planar $(b_1, b_2)$ regions for $_1F_2(1; b_1, b_2; z) \in LP^+$ | `LaguerrePolyaPlus`, `InLPRegionOpen`, `InLPRegionClosed`, `prop_reg_open`, `prop_reg_repaired`, `prop_reg_text_formula_strict_subset`, `prop_reg_a1_eq_one_necessary` |
| Corollary `\ref{corhy2}` (`Lommel.tex:549-551`) | Positivity on $\mathbb{R}$ and non-real zeros of $_1F_2$ ($\mu > 1/2$) | `corhy2_hypergeometric1F2` |
| Corollary `\ref{corvhy1}` (`Lommel.tex:553-559`) | Zeros of $c((\mu+1)^2-\nu^2)\frac{1-\cos z}{z^2} - {}_1F_2(\dots; -z^2/4)$ | `corvhy1Fun`, `corvhy1_zeros` |
| Corollary `\ref{corvhy2}` (`Lommel.tex:563-569`) | Zeros of $a_{\mu+2,\nu}(ca_{\mu+1,\nu}+1)\frac{\sin z}{z} - {}_1F_2(\dots; -z^2/4)$ | `corvhy2Fun`, `corvhy2_zeros` |
