# Formalization of *"$L^2$-growth property for wave equations with higher derivative terms"* (`arXiv:2307.13329`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the Cauchy problem for the wave equation with a higher derivative term,
$$u_{tt} - \Delta u - \Delta u_{tt} = 0, \qquad (t, x) \in (0, \infty) \times \mathbb{R}^n,$$
with initial data $(u_0, u_1) \in H^1(\mathbb{R}^n) \times H^1(\mathbb{R}^n)$, following the paper by Ryo Ikehata and Xiaoyan Li.

## Formalization Notes

The notes below record verified statement discrepancies identified while formalizing Ryo Ikehata and Xiaoyan Li, *"$L^2$-growth property for wave equations with higher derivative terms"* (`arXiv:2307.13329`, publication date `2023-07-25`, `main.tex` prior to `\end{document}`), together with the corresponding compiling Lean counterexamples and amended theorems.

### Verified Statement Discrepancies

#### 1. Contractivity Claim in Lemma 2.1

- **Source location**: `main.tex` (`arXiv:2307.13329`, 2023-07-25), Lemma 2.1 (lines 294–303) and proof (lines 360–362).
- **Note**: Lemma 2.1 states that the first-order matrix operator
  $$\mathcal{A} = \begin{pmatrix} 0 & I \\ -P & 0 \end{pmatrix} : \mathcal{H} \to \mathcal{H}, \qquad \mathcal{H} = H^1(\mathbf{R}^n) \times H^1(\mathbf{R}^n),$$
  generates a strongly continuous **contraction** semigroup $T(t)$ on $\mathcal{H}$. In the proof, having established that $\mathcal{B} := \mathcal{A} - \frac{1}{2}\mathcal{I}$ is $m$-dissipative on $\mathcal{H}$, line 360 writes $\mathcal{A} = \frac{1}{2}\mathcal{I} + \mathcal{B}$ and concludes by bounded perturbation of $m$-dissipative operators that $\mathcal{A}$ generates a contraction semigroup. However, perturbing an $m$-dissipative operator by the positive bounded multiple $+\frac{1}{2}\mathcal{I}$ yields a $C_0$-semigroup with growth bound $\|T(t)\|_{\mathcal{L}(\mathcal{H})} \le e^{t/2}$, not a contraction semigroup ($\|T(t)\| \le 1$). Indeed, for any nonzero $u_0 \in H^1(\mathbf{R}^n)$ and $U = (u_0, u_0) \in \mathcal{H}$,
  $$\langle \mathcal{A} U, U \rangle_{\mathcal{H}} = \|u_0\|_{L^2(\mathbf{R}^n)}^2 > 0,$$
  so $\mathcal{A}$ is not dissipative, cannot generate a contraction semigroup, and $\|T(t)U\|_{\mathcal{H}} > \|U\|_{\mathcal{H}}$ for sufficiently small $t > 0$.
- **Lean counterexamples** (`Papers/arxiv_2307_13329/WellPosedness.lean`, using the Gaussian $u_0(x) = e^{-\|x\|^2/2} \in H^1(\mathbb{R}^n)$ for every $n \ge 1$):
  - `Papers.arxiv_2307_13329.not_isDissipative_waveGeneratorA`
  - `Papers.arxiv_2307_13329.not_exists_contractionSemigroup_waveGeneratorA`
  - `Papers.arxiv_2307_13329.exists_time_norm_waveSemigroup_gt`
- **Repaired formalization** (`Papers/arxiv_2307_13329/WellPosedness.lean`):
  - `Papers.arxiv_2307_13329.waveSemigroup_hasGrowthBound_half` proves `(waveSemigroup n).HasGrowthBound (1 / 2) 1`, i.e., `‖waveSemigroup n t‖ ≤ exp (t / 2)` for all $t \ge 0$.
  - `Papers.arxiv_2307_13329.theorem_2_1_wellPosedness` preserves the full conclusion of Theorem 2.1 (existence and uniqueness of mild/classical solutions, $C^1([0,\infty); H^1(\mathbf{R}^n))$ regularity, and energy conservation $E(t) = E(0)$).

#### 2. Unscaled Plancherel Equality in Lemma 5.1

- **Source location**: `main.tex` (`arXiv:2307.13329`, 2023-07-25), Lemma 5.1 (lines 656–658) and Remark 5.1 (lines 659–661), under the Fourier convention at line 131.
- **Note**: The paper defines the Fourier transform without $(2\pi)^{-n/2}$ normalization as $\hat{f}(\xi) := \int_{\mathbf{R}^n} e^{-ix\cdot\xi} f(x)\,dx$ (line 131). Under this normalization, Plancherel's identity is
  $$\|w(t, \cdot)\|_{L^2(\mathbf{R}^n)}^2 = \|\hat{u}(t, \cdot)\|_{L^2(\mathbf{R}^n)}^2 = (2\pi)^n \|u(t, \cdot)\|_{L^2(\mathbf{R}^n)}^2.$$
  Lemma 5.1 (line 657) writes $\|u(t, \cdot)\|^2 = \|w(t, \cdot)\|^2 \le C(\|u_1\|^2 + \|u_1\|_1^2)$, omitting the factor $(2\pi)^n$ (and Remark 5.1, line 660, similarly writes $\int_{\mathbf{R}^n} |\hat{u}_0(\xi)|^2\,d\xi = \|u_0\|^2$). Since $(2\pi)^n > 1$ for every $n \ge 1$, the unscaled equality $\|u(t, \cdot)\|^2 = \|w(t, \cdot)\|^2$ fails whenever $u(t, \cdot) \neq 0$ (for instance, when $u_0 = 0$, $u_1(x) = e^{-\|x\|^2/2} \in H^1(\mathbf{R}^n) \cap L^{1,\gamma}(\mathbf{R}^n)$, and $t > 0$).
- **Lean counterexamples** (`Papers/arxiv_2307_13329/MainTheorems.lean`, using `Papers.arxiv_2307_13329.gaussianH1 n` for every $n \ge 1$ and all $t > 0$):
  - `Papers.arxiv_2307_13329.lemma_5_1_plancherel_equality_counterexample`
  - `Papers.arxiv_2307_13329.not_forall_lemma_5_1_equality`
- **Amended formalization**:
  - `Papers.arxiv_2307_13329.norm_value_waveSolution_zero_sq_eq` (`WellPosedness.lean`) and `Papers.arxiv_2307_13329.lemma_5_1_highDim_bound` (`MainTheorems.lean`) establish the exact Plancherel relation `(2 * Real.pi) ^ n * ‖TauCeti.W1p.value (waveSolution n 0 u₁ t)‖ ^ 2 = ∫ ξ, ‖wWave n t (TauCeti.W1p.value u₁) ξ‖ ^ 2` and absorb $(2\pi)^{-n}$ into the constant `C` for the uniform-in-time $L^2$ upper bound in dimensions $n \ge 3$ (likewise in `Papers.arxiv_2307_13329.remark_5_1_highDim_nonzero_u0`).

### Minor Typographical Notes

The following minor notation typos in `main.tex` (`arXiv:2307.13329`, 2023-07-25) do not affect the theorem statements and are handled directly in the formalization:

- Line 212 writes $H^1({\bf R})^n$ for $H^1({\bf R}^n)$.
- Line 225 writes $P = -(I + A)^{-1}A$ when summarizing the operator $P = (I + A)^{-1}A$ defined in equations (2.2)–(2.9) (matching the $-P$ entry in $\mathcal{A}$ and $\hat{y}_u = \frac{|\xi|^2}{1+|\xi|^2}\hat{u}$).
- Equation (5.4) (line 653) prints $C_{2,n}\|u_1\|$ in place of $C_{2,n}\|u_1\|^2$ (the quadratic norm appears in Lemma 5.1, line 657).
- Line 656 writes $L^1({\bf R}) \cap L^2({\bf R})$ for $L^1({\bf R}^n) \cap L^2({\bf R}^n)$ ($n \ge 3$).

## Source & Attribution

- **Title**: $L^2$-growth property for wave equations with higher derivative terms
- **Authors / Creators**: Ryo Ikehata, Xiaoyan Li
- **Source**: [https://arxiv.org/abs/2307.13329](https://arxiv.org/abs/2307.13329) (`arXiv:2307.13329v1`, publication date `2023-07-25`; local source `main.tex`)
- **Copyright**: Copyright © 2023 Ryo Ikehata and Xiaoyan Li (retained under the Creative Commons Attribution 4.0 International license).
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: Distributed without warranties (Section 5 of `CC BY 4.0`).
- **Modification / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv-2307.13329/` (together with `Papers/arxiv_2307_13329/`, this `README.md`, and the supporting Sobolev Fourier–Plancherel module `PaperLib/Analysis/Sobolev/FourierPlancherel.lean`) are an AI-generated formalization adapted from the source preprint.
- **Non-Endorsement Notice**: No endorsement of this adaptation or formalization by the original authors is implied.

## Mathematical Scope

- **Compiled TeX coverage**: The formalization covers every formalizable theorem, proposition, lemma, and mathematical remark in the compiled body of `main.tex` prior to `\end{document}` (lines 1–761). Historical literature remarks in Section 1 (`Remarks 1.1–1.2`) concerning external results on the generalized IMBq equation are prose commentary rather than formal claims of the paper.
- **Verified repairs**: Two mathematical statement discrepancies identified in the source text—the semigroup contractivity claim in Lemma 2.1 and the omitted $(2\pi)^n$ Plancherel factor in Lemma 5.1—are documented with compiling Gaussian counterexamples and proved adjusted formulations in `## Formalization Notes`.
- **Canonical carriers**: Whole-space Sobolev data $u_0, u_1 \in H^1(\mathbb{R}^n)$ are modeled on `TauCeti.W1p (volume : Measure (EuclideanSpace ℝ (Fin n))) ⊤ 2` (`Papers.arxiv_2307_13329.H1Space n`), phase space is the $\ell^2$-Hilbert product `WithLp 2 (H1Space n × H1Space n)` (`Papers.arxiv_2307_13329.EnergySpace n`), and Fourier/Plancherel identities are grounded in `PaperLib.Analysis.Sobolev.FourierPlancherel`.

## Module Overview

| Module | Contents | Source correspondence (`main.tex`) |
|:--- |:--- |:--- |
| `PaperLib/Analysis/Sobolev/FourierPlancherel.lean` | $H^1(E)$ inner product, distributional derivatives, Bochner–Plancherel multiplier `i⟪ξ, v⟫`, Helmholtz–Riesz symbol | Whole-space $H^1$ Fourier–Plancherel theory |
| [`Preliminaries.lean`](Papers/arxiv_2307_13329/Preliminaries.lean) | `H1Space`, `EnergySpace`, `totalEnergy`, `MemWeightedL1Gamma`, `initialVelocityNorm`, `sphereArea`, `paperFourier`, `paperFourierL2`, `dispersionSymbol`, `waveKernel`, `waveFreqMultiplier`, trigonometric & remainder bounds, cutoff sets | Section 1 ((1.3), lines 126–135, (1.8)–(1.12)), Section 3 ((3.1), (3.3), (3.4)), Section 5 ($M_0$ in (5.2)) |
| [`WellPosedness.lean`](Papers/arxiv_2307_13329/WellPosedness.lean) | Riesz operator `ellipticOpP`, matrix generator `waveGeneratorA`, m-dissipativity of `dissipativeShiftB`, amended Lemma 2.1 + contraction counterexamples, Theorem 2.1 well-posedness & energy conservation, exact Fourier formula `paperFourierL2_waveSolution_ae` | Section 1 ((1.6)–(1.8)), Section 2 ((2.2)–(2.15), Lemma 2.1, Theorem 2.1) |
| [`LowerBounds.lean`](Papers/arxiv_2307_13329/LowerBounds.lean) | Low-frequency lower bound for $n = 1$ ($\gamma \in (\frac{1}{2}, 1]$); Gaussian-weighted integration-by-parts lower bound for $n = 2$ ($\gamma \in (0, 1]$) | Section 3 ((3.2)–(3.6), Lemma 3.1, (3.7)–(3.19), Lemma 3.2) |
| [`UpperBounds.lean`](Papers/arxiv_2307_13329/UpperBounds.lean) | Upper bounds in Fourier space for $n = 1$, $n = 2$ (three-region splitting with `lowFreqRadius`, `radiusB`, `radiusC`), and $n \ge 3$ (uniform in $t \ge 0$) | Section 4 ((4.1)–(4.10), Lemma 4.1, Lemma 4.2), Section 5 ((5.1)–(5.4)) |
| [`MainTheorems.lean`](Papers/arxiv_2307_13329/MainTheorems.lean) | Theorem 1.1 ($n = 1$), Theorem 1.2 ($n = 2$), Lemma 5.1 ($n \ge 3$) + Plancherel counterexample, Remark 5.1 ($u_0 \neq 0$), and concrete Gaussian witnesses in dimensions $n = 1, 2, 3$ | Theorem 1.1, Theorem 1.2, Lemma 5.1, Remark 5.1 |

## Non-Vacuity Witnesses

In [`MainTheorems.lean`](Papers/arxiv_2307_13329/MainTheorems.lean), the standard Gaussian $x \mapsto \exp(-\|x\|^2 / 2)$ (`Papers.arxiv_2307_13329.gaussianH1 n`) is proved to lie in $H^1(\mathbb{R}^n) \cap L^{1,\gamma}(\mathbb{R}^n)$ for all $\gamma \in (0, 1]$ with strictly positive spatial mean $\int_{\mathbb{R}^n} u_1(x)\,dx > 0$ and strictly positive solution $L^2$-norm for all $t > 0$. Joint witnesses `witness_dim1_gaussian`, `witness_dim2_gaussian`, and `witness_dim3_gaussian` instantiate Theorems 1.1, 1.2, and Remark 5.1 on this non-degenerate datum.
