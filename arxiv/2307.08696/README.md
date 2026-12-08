# A Note on Reproducing Kernels for Sobolev Spaces (`arXiv:2307.08696v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Steven Rosenberg, *"A Note on Reproducing Kernels for Sobolev Spaces"* (`arXiv:2307.08696v1`, `dxi.tex`).

## Formalization Notes

The notes below record the statement discrepancies identified in Steven Rosenberg, *"A Note on Reproducing Kernels for Sobolev Spaces"* (`arXiv:2307.08696v1`, `dxi.tex`), together with their compiling Lean 4 counterexamples in [`ErrataCounterexamples.lean`](Papers/arxiv_2307_08696/ErrataCounterexamples.lean) and amended statements in [`ExplicitKernels.lean`](Papers/arxiv_2307_08696/ExplicitKernels.lean).

---

### Summary of Statement Discrepancies

#### 1. Case I Radial Integral (`dxi.tex` line 453)

- **Source statement (`arXiv:2307.08696v1`, `dxi.tex` lines 418–454)**: For odd $n \ge 3$, the paper states
  $$\int_0^\infty (1 + r^2)^{-s} r^{n-2}\, dr = \frac{1}{2s - n + 1} \cdot \frac{(2s-2)!!\,(n-3)!!}{2^{n-3}\,(2s - n + 1)!!}.$$
- **Note**: In the integration by parts at Step 1 (`dxi.tex` lines 419–420), the antiderivative of $(1 + r^2)^{-s} r$ is $\frac{1}{2(-s+1)}(1 + r^2)^{-s+1}$, which divides by $-2(s - 1)$ rather than multiplying by $\frac{-s+1}{2}$. Repeating $\frac{n-3}{2}$ times produces $\frac{((n-3)/2)!\,\Gamma(s - (n-1)/2)}{2\,\Gamma(s)}$ rather than the numerator product of rising even integers.
- **Counterexample (`erratum1_radial_odd_counterexample`)**: For $n = 5$ (odd) and $s = 4$,
  $$\int_0^\infty (1 + r^2)^{-4} r^3\, dr = \frac{1}{12},$$
  whereas the formula in `dxi.tex` line 453 (`paperCaseIRadialIntegral 5 4`) evaluates to $\frac{3}{4}$.
- **Amended formula (`radial_integral_odd_dim`, `radial_integral_odd_dim_nat`)**: For odd $n \ge 3$ and real $s > (n - 1)/2$,
  $$\int_0^\infty (1 + r^2)^{-s} r^{n-2}\, dr = \frac{((n-3)/2)!\,\Gamma(s - (n-1)/2)}{2\,\Gamma(s)} = \frac{((n-3)/2)!\,(s - (n+1)/2)!}{2\,(s-1)!} \quad (s \in \mathbb{Z}_{\ge (n+1)/2}).$$

---

#### 2. Case I Off-Diagonal and Diagonal Kernels (`dxi.tex` Eq. (3), lines 470–474, and line 480)

- **Source statement (`arXiv:2307.08696v1`, `dxi.tex` lines 470–482)**: For odd $n \ge 3$, integer $s \ge (n+1)/2$, and $A = s - (n - 1)/2$, Eq. (3) writes
  $$d_x(y) = \frac{1}{\pi^{\frac{n+1}{2}}} \frac{e^{-|x-y|}|x-y|^{A-1}}{2^A (A-1)!} \sum_{k=0}^{A-1} \frac{(A+k-1)!}{k!\,(A-k-1)!} (2|x-y|)^{-k} \cdot \frac{1}{2s-n+1} \cdot \frac{(2s-2)!!\,(n-3)!!}{2^{2n-4}\,(2s-n+1)!!} \cdot \frac{1}{\left(\frac{n-3}{2}\right)!},$$
  with diagonal value at line 480:
  $$d_x(x) = \frac{1}{\pi^{\frac{n+1}{2}}} \binom{2s - n - 1}{\frac{2s - n - 1}{2}} 2^{-2s + n} \frac{1}{2s-n+1} \cdot \frac{(2s-2)!!\,(n-3)!!}{2^{2n-4}\,(2s-n+1)!!} \cdot \frac{1}{\left(\frac{n-3}{2}\right)!}.$$
- **Note**: In addition to inheriting the Case I radial factor from Item 1, substituting Lemma 2.1 (which already includes the factor $\frac{1}{2\pi}$ in front of $\int_{\mathbb{R}} e^{i|x-y|\xi}(1+\xi^2)^{-A}\,d\xi$) directly for the unnormalized 1-dimensional integral in Eq. (2) omits a factor of $2\pi$. Since $\Gamma\!\left(\frac{n-1}{2}\right) = \left(\frac{n-3}{2}\right)!$ for odd $n \ge 3$, the true power of $\pi$ in the denominator is $\pi^{(n-1)/2}$ rather than $\pi^{(n+1)/2}$.
- **Counterexamples (`erratum2_offdiag_counterexample`, `erratum2_diag_counterexample`)**:
  - On $\mathbb{R}^3$ ($n = 3$, $s = 2$) at $x = 0$ and $y = e_1$ ($\|x - y\| = 1$), the true reproducing kernel is $d_x(y) = \frac{e^{-1}}{8\pi}$, whereas `paperCaseIKernelOffDiag 3 2 1` gives $\frac{e^{-1}}{16\pi^2}$.
  - On $\mathbb{R}^3$ ($n = 3$, $s = 3$), the true diagonal value is $d_x(x) = \frac{1}{32\pi}$, whereas `paperCaseIKernelDiag 3 3` gives $\frac{1}{64\pi^2}$.
- **Amended formulas (`reproducingKernel_odd_dim_nat`, `reproducingKernel_odd_dim_nat_of_ne`, `reproducingKernel_odd_dim_nat_self`)**: For odd $n \ge 3$, integer $s \ge (n+1)/2$, and $A = s - (n-1)/2$,
  $$d_x(y) = \frac{e^{-\|x-y\|}\,\|x-y\|^{A-1}}{2^{A+n-1}\,\pi^{(n-1)/2}\,(s-1)!} \sum_{k=0}^{A-1} \frac{(A+k-1)!}{k!\,(A-k-1)!}\,(2\|x-y\|)^{-k} \quad (x \neq y),$$
  $$d_x(x) = \frac{(s - (n+1)/2)!\,\binom{2s - n - 1}{s - (n+1)/2}}{2^{2s-1}\,\pi^{(n-1)/2}\,(s-1)!}.$$

---

#### 3. Case II Radial Beta Integral (`dxi.tex` line 520)

- **Source statement (`arXiv:2307.08696v1`, `dxi.tex` line 520)**: For even $n \ge 2$ and odd $s \ge n + 1$ (in the half-order convention $H_{s/2}(\mathbb{R}^n)$), line 520 states
  $$\int_0^\infty (1 + r^2)^{-s/2} r^{n-2}\, dr = \frac{\sqrt{\pi}\,\Gamma\!\left(s - \frac{n+1}{2}\right)}{\Gamma\!\left(s - \frac{n}{2} + 1\right)} \cdot \frac{(s-1)(s-3)\cdots\left(s - \frac{n}{2} + 1\right)(n-3)!!}{2^{\frac{n}{2}-1}}.$$
- **Note**: As in Case I, repeated integration by parts divides by $2(s/2 - j) = s - 2j$ rather than multiplying by $\frac{s/2 - j}{2}$, and the Beta identity $\int_0^\infty (1+r^2)^{-k}\,dr = \frac{\sqrt{\pi}\,\Gamma(k - 1/2)}{2\,\Gamma(k)}$ (with $k = \frac{s - n}{2} + 1$) carries a factor of $2$ in the denominator that was dropped between lines 518 and 520, alongside unshifted $\Gamma$ arguments in line 520 (and shifted arguments in lines 534–540).
- **Counterexample (`erratum3_radial_even_counterexample`)**: For $n = 2$ (even) and $s = 3$,
  $$\int_0^\infty (1 + r^2)^{-3/2}\, dr = 1,$$
  whereas `paperCaseIIRadialIntegral 2 3` evaluates to $\frac{\pi}{4}$.
- **Amended formula (`radial_integral_even_dim_half_order`)**: For even $n \ge 2$ and odd $s \ge n + 1$,
  $$\int_0^\infty (1 + r^2)^{-s/2} r^{n-2}\, dr = \frac{2^{s-n}\,(n-2)!\,((s-1)/2)!\,((s-n-1)/2)!}{(n/2 - 1)!\,(s-1)!}.$$

---

#### 4. Case II Half-Order Kernel Prefactor (`dxi.tex` Eq. (4), lines 563–570, and line 576)

- **Source statement (`arXiv:2307.08696v1`, `dxi.tex` lines 563–577)**: For even $n \ge 2$, odd $s \ge n + 3$ (or $s \ge n + 1$), and $A = (s - n + 1)/2$, Eq. (4) defines the prefactor of $H_{s/2}(\mathbb{R}^n)$ as
  $$C_{s,n} = \frac{2^{(s+5)/2} \left[\left(\frac{s-n+3}{2}\right)!\right]^2 (s/2 - 1)(s/2 - 3)\cdots(s/2 - n/2 + 1)(n-1)!}{\pi^{(n/2)+1} (s - n + 3)! \left(\frac{s-n-1}{2}\right)! (2n-2)!}.$$
- **Note**: Combining the Case II radial discrepancy from Item 3 with the omitted $2\pi$ factor from Lemma 2.1 produces an extra factor of $\pi$ in the denominator ($\pi^{n/2 + 1}$ instead of $\pi^{n/2}$) and an incorrect rational/power-of-2 factor.
- **Counterexample (`erratum4_half_order_even_counterexample`)**: On $\mathbb{R}^4$ ($n = 4$ even) at $s = 7$ (the half-order space $H_{7/2}(\mathbb{R}^4)$), the true diagonal kernel is $d_x(x) = \frac{1}{60\pi^2}$, whereas `paperCaseIIHalfOrderConst 4 7` equals $\frac{1}{15\pi^3}$.
- **Amended formulas (`halfOrderReproducingKernel_even_dim`, `halfOrderReproducingKernel_even_dim_of_ne`, `halfOrderReproducingKernel_even_dim_self`)**: For even $n \ge 2$, odd $s \ge n + 1$, and $A = (s - n + 1)/2$, the reproducing kernel of $H_{s/2}(\mathbb{R}^n)$ is
  $$d_x(y) = \frac{2^{(s-n-1)/2}\,((s-1)/2)!}{\pi^{n/2}\,(s-1)!}\, e^{-\|x-y\|}\,\|x-y\|^{A-1} \sum_{k=0}^{A-1} \frac{(A+k-1)!}{k!\,(A-k-1)!}\,(2\|x-y\|)^{-k} \quad (x \neq y),$$
  $$d_x(x) = \frac{(s - n - 1)!\,((s - 1)/2)!}{\pi^{n/2}\,((s - n - 1)/2)!\,(s - 1)!}.$$

---

#### 5. Specializations at $s = n + 3$ (`dxi.tex` Eq. (5), lines 588–605, and Eq. (6), lines 609–616)

- **Case I (`dxi.tex` lines 588–605, Eq. (5))**:
  - **Source statement**: Sets $s = n + 3$ and $A = 2$ for odd $n$, obtaining $d_x(y) = C_n e^{-|x-y|}(1 + |x-y|)$ with $C_n = \frac{(n-1)!}{\pi^{(n+1)/2} 2^{n+4}}$.
  - **Note**: For $s = n + 3$ in Case I, $A = s - (n - 1)/2 = \frac{n + 7}{2}$ rather than $A = 2$ (which corresponds instead to $s = \frac{n + 3}{2}$), and $C_n$ inherits the Case I prefactor discrepancy from Item 2.
  - **Counterexample (`erratum5_caseI_add_three_counterexample`)**: At $n = 3$, `paperCaseIConstAddThree 3` equals $\frac{1}{64\pi^2}$, which differs both from $H_{3+3}(\mathbb{R}^3) = H_6(\mathbb{R}^3)$ (where $d_x(x) = \frac{7}{1024\pi}$) and from $H_3(\mathbb{R}^3)$ (the $A = 2$ space, where $d_x(x) = \frac{1}{32\pi}$).
  - **Amended formulas**: `reproducingKernel_odd_dim_add_three` (for $H_{n+3}(\mathbb{R}^n)$) and `reproducingKernel_odd_dim_half_add_three` (for the $A = 2$ space $H_{(n+3)/2}(\mathbb{R}^n)$, where $d_x(y) = \frac{1}{2^{n+1}\pi^{(n-1)/2}((n+1)/2)!} e^{-\|x-y\|}(1 + \|x-y\|)$).
- **Case II (`dxi.tex` lines 609–616, Eq. (6))**:
  - **Source statement**: For even $n$ and $s = n + 3$ (half-order space $H_{(n+3)/2}(\mathbb{R}^n)$, where $A = 2$), Eq. (6) prints
    $$d_x(y) = \frac{2^{(n/2)+5} (3!)^2 \left(\frac{n+1}{2}\right)\left(\frac{n-3}{2}\right)\left(\frac{n-7}{2}\right)\cdots\left(\frac{5}{2}\right) (n-1)!}{\pi^{(n/2)+1} 6! (2n-2)!} e^{-|x-y|}(1 + |x-y|).$$
  - **Note**: In addition to inheriting the Case II prefactor error from Item 4, the printed descending product contains the factor $\frac{n - 7}{2}$ (which is $-\frac{1}{2}$ at $n = 6$), yielding a negative constant at $n = 6$ even though $d_x(x) = \|d_x\|_{H_{9/2}}^2 > 0$.
  - **Counterexamples (`erratum5_caseII_add_three_counterexamples`)**:
    - At $n = 4$ ($H_{7/2}(\mathbb{R}^4)$), the true diagonal kernel is $\frac{1}{60\pi^2}$, whereas `paperCaseIIConstAddThreeDim4` equals $\frac{2}{15\pi^3}$.
    - At $n = 6$ ($H_{9/2}(\mathbb{R}^6)$), the true diagonal kernel is $\frac{1}{840\pi^3} > 0$, whereas `paperCaseIIConstAddThreeDim6Printed` equals $-\frac{1}{900\pi^4} < 0$.
  - **Amended formula (`halfOrderReproducingKernel_even_dim_add_three`)**: For even $n \ge 2$ and $s = n + 3$ ($H_{(n+3)/2}(\mathbb{R}^n)$),
    $$d_x(y) = \frac{2\,((n/2 + 1)!)}{\pi^{n/2}\,(n+2)!}\, e^{-\|x-y\|}\,(1 + \|x-y\|).$$

---

### Routine Typographical & Standing-Convention Notes

- **Typographical `x - x` / `x \neq x` / `x = x` in `dxi.tex`**: In `dxi.tex` lines 278–280, 374, 545, and 575, the second point $y$ is occasionally printed as $x$ (`e^{i(x-x)\cdot\xi}`, `Assume x \neq x`, `x = x` for the diagonal). The formalization uses distinct points $x, y \in \mathbb{R}^n$ (`x ≠ y` off-diagonal, `x = y` on the diagonal) as required by the surrounding equations.
- **Sobolev order bound**: In `dxi.tex` line 250, $s > \dim(M)/2$ is stated for integers; in `dxi.tex` lines 259–278, `s > (n/2) + 1` is commented out, and Case II considers half-integer orders $s/2$ with $s$ odd and $s \ge n + 1$ (so $s/2 > n/2$). Our formalization states all general RKHS theorems under the sharp Sobolev embedding condition `Module.finrank ℝ E / 2 < s` (and `Module.finrank ℝ E < s` for half-order spaces `H_{s/2}(E)`).

## Source & Attribution

- **Title**: *A Note on Reproducing Kernels for Sobolev Spaces*
- **Author(s)**: Steven Rosenberg
- **Copyright**: Copyright © 2023 Steven Rosenberg (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.08696 (`arXiv:2307.08696v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint `arXiv:2307.08696v1`. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, lemmas, and theorems in [`Papers/arxiv_2307_08696/`](Papers/arxiv_2307_08696/) and its five submodules are proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and no additional axioms.

- **Formalized content**: Every formal construction, lemma, remark, and explicit kernel computation in Sections 1 and 2 of `dxi.tex` (`arXiv:2307.08696v1`):
  - The reproducing kernel Hilbert space $H_s(\mathbb{R}^n)$ for $s > n/2$, point-evaluation functionals $\delta_x$, reproducing elements $d_x \in H_s(\mathbb{R}^n)$, and two-point kernel $d_x(y) = \langle d_x, d_y \rangle_{H_s}$.
  - The multivariate normal approximate-identity limit $\lim_{\sigma \to 0^+} \int_{\mathbb{R}^n} N(x,\sigma)(y) f(y)\,dy = f(x)$ for $f \in H_s(\mathbb{R}^n)$ and $f = d_x$, together with the Fourier inversion representation $d_x(y) = (2\pi)^{-n} \int_{\mathbb{R}^n} e^{i(x-y)\cdot\xi} (1 + |\xi|^2)^{-s}\,d\xi$ and modified Bessel representation.
  - The 1-dimensional contour-residue evaluation (Lemma 2.1) and the alternative derivation via Watson's cosine integral and half-integer modified Bessel functions (Remark 2.1).
  - The $SO(n)$ alignment, Fubini-rescaling factorization of the $n$-dimensional Fourier integral into a 1-dimensional Fourier integral and the $(n-1)$-dimensional radial Beta integral (Eq. (2)), and the closed-form evaluation of the radial Beta integral.
  - The unified half-integer kernel formula for $s = (n-1)/2 + A$ ($n \ge 1$, $A \ge 1$) and the repaired explicit formulas for odd $n$ (Case I, integer $s \ge (n+1)/2$), even $n$ (Case II, integer $s \ge n/2 + 1$ and half-integer $s/2$ with odd $s \ge n+1$), and the $s = n + 3$ specializations.
  - Formal counterexamples to the five printed numerical/sign discrepancies in Section 2 of `arXiv:2307.08696v1`.
- **Informal background prose**: Section 1's qualitative remark that partitions of unity yield non-explicit reproducing kernels on general closed manifolds is background motivation in the source text and has no formal theorem in the paper.

## Module Overview

| Source section (`dxi.tex`, `arXiv:2307.08696v1`) | Lean module | Main declarations |
|:--- |:--- |:--- |
| Sec. 2, Remark 2.1 (Watson half-integer Bessel & cosine integral) | [`HalfIntegerBessel.lean`](Papers/arxiv_2307_08696/HalfIntegerBessel.lean) | `halfIntegerBesselPoly`, `halfIntegerBesselDesingPoly`, `besselK_nat_add_half`, `besselK_eq_cos_integral` |
| Sec. 1–2, Eq. (1) ($H_s$ RKHS, $N(x,\sigma) \to \delta_x$, Fourier & Bessel formulas) | [`SobolevRKHS.lean`](Papers/arxiv_2307_08696/SobolevRKHS.lean) | `SobolevRKHS`, `reproducingKernel`, `kernelElem`, `instRKHS`, `tendsto_integral_multivariateNormal_mul`, `halfOrderSobolevRKHS` |
| Sec. 2, Lemma 2.1, Remark 2.1, Eq. (2) | [`OneDimAndReduction.lean`](Papers/arxiv_2307_08696/OneDimAndReduction.lean) | `integral_cexp_mul_one_add_sq_pow_contour`, `reproducingKernel_fin1`, `bessel_remark_integral_eq`, `exists_specialOrthogonal_mulVec_eq`, `reproducingKernel_eq_factorization`, `integral_Ioi_one_add_sq_rpow_mul_pow` |
| Sec. 2, Cases I & II and $s = n + 3$ (repaired Eqs. (3)–(6)) | [`ExplicitKernels.lean`](Papers/arxiv_2307_08696/ExplicitKernels.lean) | `reproducingKernel_euclideanSpace_half_integer`, `radial_integral_odd_dim_nat`, `reproducingKernel_odd_dim_nat`, `radial_integral_even_dim_half_order`, `halfOrderReproducingKernel_even_dim`, `reproducingKernel_odd_dim_add_three`, `halfOrderReproducingKernel_even_dim_add_three` |
| Sec. 2, lines 453–616 (formal disproofs of `arXiv:2307.08696v1` discrepancies) | [`ErrataCounterexamples.lean`](Papers/arxiv_2307_08696/ErrataCounterexamples.lean) | `erratum1_radial_odd_counterexample`, `erratum2_offdiag_counterexample`, `erratum2_diag_counterexample`, `erratum3_radial_even_counterexample`, `erratum4_half_order_even_counterexample`, `erratum5_caseI_add_three_counterexample`, `erratum5_caseII_add_three_counterexamples` |
| Umbrella export | [`Papers/arxiv_2307_08696/`](Papers/arxiv_2307_08696/) | Exports all five modules under `Papers.arxiv_2307_08696` |

## Formalization Notes in `arXiv:2307.08696v1`

During formalization, five constant and radial-integral discrepancies were identified in Section 2 of `arXiv:2307.08696v1` (`dxi.tex`, lines 418–616), arising from inverting the $1/(-2s + 2j)$ factor during repeated integration by parts, omitting a $2\pi$ factor when substituting Lemma 2.1 into Eq. (2), and indexing/sign slips in the Beta and $s = n + 3$ specializations (including a negative constant at $n = 6$ in Eq. (6)). See `## Formalization Notes` for mathematical details and [`ErrataCounterexamples.lean`](Papers/arxiv_2307_08696/ErrataCounterexamples.lean) for compiling Lean counterexamples.
