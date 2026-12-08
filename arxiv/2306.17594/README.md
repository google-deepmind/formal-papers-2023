# On Numerical Realizations of Shannon's Sampling Theorem (`arXiv:2306.17594v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Melanie Kircheis, Daniel Potts, and Manfred Tasche, *On numerical realizations of Shannon's sampling theorem*, `arXiv:2306.17594v2` (*Sampling Theory, Signal Processing, and Data Analysis* 22 (2024) 13, DOI `10.1007/s43670-024-00087-9`).

## Formalization Notes

Notes on statement discrepancies observed while formalizing Melanie Kircheis, Daniel Potts, and Manfred Tasche, *On numerical realizations of Shannon's sampling theorem*, `arXiv:2306.17594v2` (published in *Sampling Theory, Signal Processing, and Data Analysis* 22 (2024) 13, DOI `10.1007/s43670-024-00087-9`), referencing `Shannonsampl.tex`. Every counterexample and amended statement below is proved under standard Lean axioms.

### 1. Upper Perturbation Bound for Large `T` (Theorem 2.2, eq. (2.10))

- **Source location**: `Shannonsampl.tex`, Section 2, Theorem 2.2, eq. (2.10) and its proof.
- **Source statement**: For arbitrary $f \in \mathcal{B}_{N/2}(\mathbb{R})$, $L \ge N$, $T \in \mathbb{N}$ ($T \ge 1$), $\varepsilon > 0$, and sample errors $|\varepsilon_k| \le \varepsilon$ ($k \in \{-T, \dots, T\}$),
  $$\|\tilde f - f\|_{C_0(\mathbb{R})} < \varepsilon \left(\frac{2}{\pi}\ln T + \frac{5}{4} + \frac{1}{2T}\right).$$
- **Observation**: The proof evaluates $\frac{4}{\pi}\ln 2 + \frac{2\gamma}{\pi} = 1.2500093\ldots$ (eq. (2.12)), which strictly exceeds $\frac{5}{4} = 1.25$. In the inequality
  $$\frac{4}{\pi}\ln 2 + \frac{2\gamma}{\pi} + \frac{T+2}{\pi T(T+1)} \le \frac{5}{4} + \frac{1}{2T},$$
  the $\frac{1}{\pi T}\cdot\frac{T+2}{T+1}$ slack below $\frac{1}{2T}$ compensates for the $\approx 9.306 \times 10^{-6}$ gap when $1 \le T \le 19522$ (proved unconditionally in Lean for $1 \le T \le 19433$), fails for all $T \ge 19523$, and $s_T(1/(2L))$ exceeds the stated upper bound for all $T \ge 19526$.
- **Lean formalization (`ShannonPerturbation.lean`)**:
  - **Counterexample**: `counterexample_thm_errordata_upper_bound` sets $N = 1$, $L = 1$, $T = 60000$, $\varepsilon = 1$, $f = 0 \in \mathcal{B}_{1/2}(\mathbb{R})$, and $\varepsilon_k = \mathrm{sign}(\mathrm{sinc}(\pi/2 - k\pi))$, proving
    $$\frac{2}{\pi}\ln 60000 + \frac{5}{4} + \frac{1}{2 \cdot 60000} \le \big\|(\tilde f - f)\big(\tfrac{1}{2}\big)\big\|.$$
  - **Valid range preserved**: `shannon_perturbation_paper_upper_bound_of_le` proves eq. (2.10) unconditionally for all $1 \le T \le 19433$.
  - **Amended universal bound**: `shannon_perturbation_repaired_upper_bound` proves for all $T \ge 1$ that
    $$\|\tilde f(t) - f(t)\| < \varepsilon \left(\frac{2}{\pi}\big(\ln T + 2\ln 2 + \gamma\big) + \frac{T + 2}{\pi T (T + 1)}\right).$$

### 2. Unadjusted `E₁ + E₂` Bound for General Time Windows (Theorem 4.1)

- **Source location**: `Shannonsampl.tex`, Section 4, Theorem 4.1 (which cites Theorem 3.2 of the external reference `[KiPoTa22]`, distinct from Theorem 3.2 of `Shannonsampl.tex`).
- **Source statement**: For $f \in \mathcal{B}_{N/2}(\mathbb{R})$, $L > N$, $m \in \mathbb{N} \setminus \{1\}$, and $\varphi \in \Phi_{m/L}$,
  $$\|f - R_{\varphi, m} f\|_{C_0(\mathbb{R})} \le \big(E_1(m, N, L) + E_2(m, L)\big)\|f\|_{L^2(\mathbb{R})},$$
  with $E_1(m, N, L) = \sqrt{N}\max_{v \in [-N/2, N/2]} \big|1 - \int_{v - L/2}^{v + L/2} \hat\varphi(u)\,\mathrm{d}u\big|$ and $E_2(m, L) = \frac{\sqrt{2L}}{\pi m}\varphi\big(\frac{m}{L}\big)$.
- **Observation**: Because $E_2(m, L)$ depends only on the endpoint value $\varphi(m/L)$, any compactly supported window $\varphi \in \Phi_{m/L}$ vanishing at $m/L$ has $E_2(m, L) = 0$. In the Poisson summation expansion of $f(t) - (R_{\varphi, m} f)(t)$, however, the frequency-domain aliasing tail
  $$\sqrt{N} \sum_{j \in \mathbb{Z} \setminus \{0\}} \left|\int_{v - jL - L/2}^{v - jL + L/2} \hat\varphi(u)\,\mathrm{d}u\right|$$
  is not bounded by $\frac{\sqrt{2L}}{\pi m}\varphi(m/L)$ in general.
- **Lean formalization (`TimeWindowErrata.lean`, `TimeWindowError.lean`, `TimeWindowBounds.lean`)**:
  - **Counterexample**: `theorem_error_Rmf_counterexample` (`TimeWindowErrata.lean`) takes the tent window $\varphi(t) = \max(0, 1 - |t|) \in \Phi_{2/2}$ with $N = 1$, $L = 2$, $m = 2$, and the unit-$L^2$ bandlimited signal $f(t) = \mathrm{sinc}(\pi(t - 1/4)) \in \mathcal{B}_{1/2}(\mathbb{R})$. Here $\hat\varphi(v) = \mathrm{sinc}^2(\pi v) \in L^1(\mathbb{R})$, $E_2(2, 2) = 0$, and $E_1 < 0.1705$, whereas at $t = 1/4$,
    $$\big|f\big(\tfrac{1}{4}\big) - (R_{\varphi, 2} f)\big(\tfrac{1}{4}\big)\big| = 1 - \frac{52\sqrt{2}}{9\pi^2} > 0.1720 > \big(E_1(2, 1, 2) + E_2(2, 2)\big)\|f\|_{L^2(\mathbb{R})}.$$
  - **Formalized statement**: `regShannon_error_bound_of_aliasing_le` (`TimeWindowError.lean`) bounds $\|f(t) - (R_{\varphi, m} f)(t)\|$ using the full main-lobe plus $j \neq 0$ aliasing sum; `cKBRegShannon_error_bound` (`TimeWindowBounds.lean`) and `sinhRegShannon_error_bound` (`SinhWindowError.lean`) follow unconditionally from this repaired master estimate.

### 3. Unit Prefactor in the `sinh`-Window Error Bound (Theorem 4.2)

- **Source location**: `Shannonsampl.tex`, Section 4, Theorem 4.2 (which cites Theorem 6.1 of the external reference `[KiPoTa22]`).
- **Source statement**: For $f \in \mathcal{B}_{N/2}(\mathbb{R})$, $L = N(1 + \lambda)$ ($\lambda > 0$), and $m \in \mathbb{N} \setminus \{1\}$,
  $$\|f - R_{\sinh, m} f\|_{C_0(\mathbb{R})} \le \sqrt{N}\,\mathrm{e}^{-m\pi\lambda/(1 + \lambda)}\,\|f\|_{L^2(\mathbb{R})}.$$
- **Observation**: The unit prefactor $1$ preceding $\sqrt{N}\,\mathrm{e}^{-m\pi\lambda/(1+\lambda)}$ is too small for small truncation parameter $m$ and large oversampling parameter $\lambda$ (where the main-lobe error $\frac{2\mathrm{e}^{-\beta}}{1+\mathrm{e}^{-\beta}}$ alone approaches $2\mathrm{e}^{-\beta}$ and the aliasing contribution adds an $O(\mathrm{e}^{-\beta})$ term).
- **Lean formalization (`TimeWindowErrata.lean`, `SinhWindowError.lean`)**:
  - **Counterexample**: `counterexample_thm_error_sinhregShannon` (`TimeWindowErrata.lean`) sets $N = 1$, $\lambda = 50$, $L = 51$, $m = 2$, and $f = \mathrm{testBandlimitedFn}(1) = \sqrt{4/5}\,\big[\mathrm{sinc}(\pi t) + \frac{1}{2}\mathrm{sinc}(\pi(t - 1))\big] \in \mathcal{B}_{1/2}(\mathbb{R})$ (with $\|f\|_{L^2(\mathbb{R})} = 1$), proving at $t = 1/102$ that
    $$\big|f\big(\tfrac{1}{102}\big) - (R_{\sinh, 2} f)\big(\tfrac{1}{102}\big)\big| > 0.004 > \mathrm{e}^{-100\pi/51} = \sqrt{N}\,\mathrm{e}^{-m\pi\lambda/(1+\lambda)}\,\|f\|_{L^2(\mathbb{R})}.$$
  - **Amended uniform bound**: `sinhRegShannon_error_bound` (`SinhWindowError.lean`) proves under the exact hypotheses $0 < N$, $0 < \lambda$, $L = N(1 + \lambda)$, $2 \le m$, and continuous $f \in \mathcal{B}_{N/2}(\mathbb{R})$ that
    $$\big\|f(t) - (R_{\sinh, m} f)(t)\big\| \le 24\sqrt{N}\,\mathrm{e}^{-m\pi\lambda/(1+\lambda)}\,\|f\|_{L^2(\mathbb{R})}.$$

## Source & Attribution

- **Title**: *On numerical realizations of Shannon's sampling theorem*
- **Author(s)**: Melanie Kircheis, Daniel Potts, Manfred Tasche
- **Copyright**: Copyright © 2023 Melanie Kircheis, Daniel Potts, Manfred Tasche (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.17594v2 (`arXiv:2306.17594v2`); DOI: https://doi.org/10.1007/s43670-024-00087-9; Sampling Theory, Signal Processing, and Data Analysis 22 (2024) 13
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical coverage**: All formal definitions, lemmas, theorems, examples, and analytical remarks in Sections 1–4 of `Shannonsampl.tex` (and the Section 5 benchmark signal) are formalized inside `namespace Papers.arxiv_2306_17594` using canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers (including `MeasureTheory.IsPaleyWiener`, `ZeroAtInftyContinuousMap`, `harmonic`, `Gabor.centeredBSpline`, `Real.sinhWindow`, `Real.sinc`, `Real.sineIntegral`, `Real.besselI`, `Real.besselJ`, `Real.modStruveL 0`, `Real.eulerMascheroniConstant`, and Fourier series on `AddCircle`).
- **Statement discrepancies & repairs**: Three source-statement discrepancies in `Shannonsampl.tex` are documented in `## Formalization Notes`, together with verified counterexamples and amended theorems (Theorem 2.2 / eq. (2.10) for `T ≥ 19526`, Theorem 4.1 unadjusted `E₁ + E₂`, and Theorem 4.2 unit prefactor).
- **Out-of-scope numerical illustrations**: Empirical `S = 10^5`-point numerical evaluation plots and summary table (the figures and summary table in Sections 2–5, and Section 5 numerical experiments) are not formal theorems; the underlying test functions (`sinc_normalized_isBandlimited_and_norm`, `testBandlimitedFn`) and all theoretical convergence and robustness estimates are proved.

## Module Map

| File | Content |
|:--- |:--- |
| [`Papers/arxiv_2306_17594/`](Papers/arxiv_2306_17594/) | Top-level module re-exporting all 16 submodules |
| [`Defs.lean`](Papers/arxiv_2306_17594/Defs.lean) | `𝓑_{N/2}(ℝ)`, `shannonSamplingSum`, frequency/time window predicates, and explicit window kernels |
| [`ClassicalShannon.lean`](Papers/arxiv_2306_17594/ClassicalShannon.lean) | Paley–Wiener smooth representatives, WKS series, Parseval identity, and `‖S_T‖ = max s_T` (Lemma 1) |
| [`ShannonPerturbation.lean`](Papers/arxiv_2306_17594/ShannonPerturbation.lean) | Logarithmic norm bounds (Theorem 2.1), Banach–Steinhaus divergence, Theorem 2.2 bounds + `T = 60000` counterexample, stochastic analysis (Section 2 average-case remark) |
| [`FrequencyWindow.lean`](Papers/arxiv_2306_17594/FrequencyWindow.lean) | General frequency-window series (Theorem 3.1), linear window (Section 3 linear window example, Theorem 3.2), and `sinc` test signal |
| [`FrequencyWindowFrame.lean`](Papers/arxiv_2306_17594/FrequencyWindowFrame.lean) | Bessel sequence bound (`1 / L`), non-Riesz-sequence proof, and non-orthonormality of translated linear window kernels (Section 3 remark) |
| [`SmoothFreqWindows.lean`](Papers/arxiv_2306_17594/SmoothFreqWindows.lean) | Cubic Hermite (Theorem 3.3) and raised cosine (Section 3 raised cosine window example) frequency windows |
| [`ConvFreqWindows.lean`](Papers/arxiv_2306_17594/ConvFreqWindows.lean) | Convolution construction (Lemma 2, `C^n`/`C^∞` smoothing), centered cardinal B-splines for all `n ≥ 1` (Section 3 B-spline convolution example), and Natterer mollifier (Section 3 Natterer example) |
| [`TimeWindow.lean`](Papers/arxiv_2306_17594/TimeWindow.lean) | `Φ_{m/L}` admissibility (`φ_sinh`, `φ_cKB`), interpolation, localized sampling (Section 4), Poisson summation, and `testBandlimitedFn` (Section 5) |
| [`TimeWindowFT.lean`](Papers/arxiv_2306_17594/TimeWindowFT.lean) | Modified Struve series (`Real.modStruveL 0`), Poisson-type integrals, and Fourier transforms of `φ_sinh` and `φ_cKB` (Section 4) |
| [`TimeWindowError.lean`](Papers/arxiv_2306_17594/TimeWindowError.lean) | Aliasing-and-truncation error framework (Theorem 4.1) and analytical `cKB` auxiliary estimates |
| [`TimeWindowBounds.lean`](Papers/arxiv_2306_17594/TimeWindowBounds.lean) | Unconditional exponential error decay bound for `φ_cKB` (Theorem 4.3) |
| [`SinhWindowIntegrals.lean`](Papers/arxiv_2306_17594/SinhWindowIntegrals.lean) | Bessel `J_0`/`J_1` decay bounds, integrability of `φ̂_sinh`, and exact main-lobe integral |
| [`SinhWindowAliasing.lean`](Papers/arxiv_2306_17594/SinhWindowAliasing.lean) | Integration-by-parts outer-lobe bounds and half-line aliasing estimate for `φ̂_sinh` |
| [`SinhWindowError.lean`](Papers/arxiv_2306_17594/SinhWindowError.lean) | Repaired uniform exponential error bound (`24 √N exp(-m π λ / (1 + λ))`) for `φ_sinh` (Theorem 4.2) |
| [`TimeWindowErrata.lean`](Papers/arxiv_2306_17594/TimeWindowErrata.lean) | Explicit counterexamples for Theorem 4.1 (`tentWindow`) and Theorem 4.2 (`testBandlimitedFn 1` at `λ = 50, m = 2`) |
| [`TimeWindowRobustness.lean`](Papers/arxiv_2306_17594/TimeWindowRobustness.lean) | General worst-case robustness (Theorem 4.4) and `O(√m)` bounds for `φ_sinh` (Theorem 4.5) and `φ_cKB` (Theorem 4.6) |

## Build Verification

```bash
lake build
```
