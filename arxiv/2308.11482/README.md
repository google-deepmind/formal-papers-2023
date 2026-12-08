# On Polymer Statistical Mechanics: From Gaussian Distribution to Maxwell-Boltzmann Distribution to Fermi-Dirac Distribution (`arXiv:2308.11482v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record minor mathematical/notational discrepancies identified in the compiled LaTeX source `shang_dft.tex` (`arXiv:2308.11482v1`), together with compiling Lean 4 counterexamples and adjusted formulations.

### 1. 1D Gaussian Normalization Prefactor Placement (Eqs. (3.1), (3.2))

- **Source location**: `shang_dft.tex`, Section 3, Eqs. (3.1) and (3.2).
- **Note**: After stating the normalized 1D Gaussian chain density $G(x, N) = (3 / (2\pi N b^2))^{1/2} e^{-3x^2 / (2 N b^2)}$ (Eq. (1.1)), Section 3 rewrites $G(x, N) = e^{-k x^2 / 2} / L$ with $k = 3 / (N b^2)$ and $L = (3 / (2\pi N b^2))^{1/2}$. Placing $(3 / (2\pi N b^2))^{1/2}$ in the denominator instead of the numerator multiplies the Gaussian by $(2\pi N b^2 / 3)$ and breaks unit probability normalization whenever $3 / (2\pi N b^2) \ne 1$.
- **Lean counterexample & repair** (`Papers/arxiv_2308_11482/EntropyElasticity.lean`):
  - Counterexample at $N = 1, b = 1, x = 0$: `Papers.arxiv_2308_11482.gauss1DReciprocalTypo_ne_gaussianChain1DPDF`.
  - Amended identity with $L = (2\pi N b^2 / 3)^{1/2} = (2\pi / k)^{1/2}$: `Papers.arxiv_2308_11482.gaussianChain1DPDF_eq_exp_div_normConst`.

### 2. Canonical Helmholtz Free Energy and Internal Energy Term (Eq. (2.2))

- **Source location**: `shang_dft.tex`, Section 2, Eq. (2.2) (following Eq. (2.1)).
- **Note**: Immediately after introducing Gibbs entropy $S = -k_B \sum_i P_i \ln P_i$ (Eq. (2.1)), Section 2 writes Eq. (2.2) as $F = -k_B T \ln Z$ with $Z = \sum_i e^{-E_i / (k_B T)}$, without explicitly specifying the canonical Boltzmann probabilities $P_i = e^{-E_i / (k_B T)} / Z$ or the internal energy term $U = \sum_i P_i E_i$ from Eq. (1.4) ($F = U - T S$). Substituting $P_i$ into Eq. (2.1) gives $-T S = -U - k_B T \ln Z$, so $-k_B T \ln Z$ agrees with $U - T S$ rather than $-T S$ alone whenever $U \ne 0$.
- **Lean repair** (`Papers/arxiv_2308_11482/EntropyElasticity.lean`):
  - Canonical ensemble definitions and normalization: `Papers.arxiv_2308_11482.canonicalPartitionFunction`, `Papers.arxiv_2308_11482.canonicalBoltzmannProb`, and `Papers.arxiv_2308_11482.sum_canonicalBoltzmannProb_eq_one`.
  - Exact statistical-mechanical bridge restoring $U = \sum_{i \in s} P_i E_i$: `Papers.arxiv_2308_11482.helmholtzFreeEnergy_canonical_eq_neg_mul_log_partitionFunction`, proving $U - T S = -k_B T \ln Z$.

### 3. Central Limit Theorem Limit Notation (Eq. (A.2))

- **Source location**: `shang_dft.tex`, Appendix A, Eq. (A.2).
- **Note**: The Central Limit Theorem is printed as $Z_n = \lim_{n \to \infty} P(Z_n \le z) = P(Z \le z)$, equating the random variable $Z_n$ on the left-hand side to the scalar cumulative distribution limit. For any non-degenerate random variable $Z_n$, the random variable cannot equal a deterministic scalar almost surely.
- **Lean counterexample & repair** (`Papers/arxiv_2308_11482/CentralLimitAndBayes.lean`):
  - Counterexample showing that the single-step standardized sum `standardizedMonomerSum (fun _ ω ↦ ω) 0 1 1` on `TauCeti.Probability.rademacherMeasure` (mean $0$, variance $1$) takes values $\pm 1$ with probability $1/2$ each and cannot equal any constant $c \in \mathbb{R}$ almost surely: `Papers.arxiv_2308_11482.cltLiteralRandomVarTypo_ne_cdf`.
  - Repaired convergence-in-distribution and pointwise CDF limit statements: `Papers.arxiv_2308_11482.tendstoInDistribution_standardizedMonomerSum` and `Papers.arxiv_2308_11482.tendsto_cdf_standardizedMonomerSum`.

### 4. Super-Soft Chain / High-Temperature Posterior Limit (Section 3)

- **Source location**: `shang_dft.tex`, Section 3, prose following Eq. (3.8) (and Eqs. (3.11)–(3.13)).
- **Note**: In discussing the super-soft regime where the variance $\bar{\sigma}^2 = k_B T / k_0 \to \infty$, the prose states that the probability of finding input displacement $K = 1/2$ given any measured output length $y$ is $0$. Under the Mixed Bayes posterior of Eqs. (3.11)–(3.13), however, as thermal variance grows without bound ($T \to +\infty$ at fixed $k_0 > 0, k_B > 0$), the exponent $(\varepsilon - \mu)/(k_B T) = k_0 (y - \bar{\nu})/(k_B T)$ tends to $0$, so both the electron posterior $P_{K|Y}(-1/2 \mid y) = (e^{(\varepsilon - \mu)/(k_B T)} + 1)^{-1}$ and the hole posterior $P_{K|Y}(1/2 \mid y) = 1 - P_{K|Y}(-1/2 \mid y)$ converge to $1/2$ (while the Gaussian density $f_{Y|K}(y \mid k)$ vanishes pointwise, the normalized posterior ratio approaches equipartition).
- **Lean formulation** (`Papers/arxiv_2308_11482/FermiDiracDerivation.lean`):
  - Proven high-temperature limit $f_{\mathrm{FD}}(\varepsilon, \mu, k_B, T) \to 1/2$ as $T \to +\infty$: `Papers.arxiv_2308_11482.tendsto_fermiDiracDist_highTemp` (complemented by `Papers.arxiv_2308_11482.fermiDiracDist_eq_one_sub_fermiDiracHoleDist`).

## Source & Attribution

- **Title**: *On Polymer Statistical Mechanics: From Gaussian Distribution to Maxwell-Boltzmann Distribution to Fermi-Dirac Distribution*
- **Author(s)**: Lixiang Yang
- **Copyright**: Copyright © 2023 Lixiang Yang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.11482 (`arXiv:2308.11482v1`); arXiv cond-mat.stat-mech (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Mathematical Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of the mathematical definitions, probability-theoretic derivations, and thermodynamic identities in Lixiang Yang's preprint `arXiv:2308.11482v1` (`shang_dft.tex`), verified strictly **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero custom axioms.

Specifically, the formalization covers:
1. **Entropy Elasticity & Canonical Thermodynamics** (`EntropyElasticity.lean`): 1D and 3D Gaussian end-to-end chain probability densities, Boltzmann entropy $S = k_B \ln \Omega$, Helmholtz free energy $F = U - T S$ and its purely entropic form $F = -T S = -k_B T \ln \Omega$, two-state $N$-segment chain macro-state multiplicities $\sum_{k=0}^N \binom{N}{k} = 2^N$, and the exact bridge $F = U - T S = -k_B T \ln Z$ between Gibbs entropy $S = -k_B \sum_i P_i \ln P_i$ and the canonical partition function $Z = \sum_i e^{-E_i / (k_B T)}$.
2. **Central Limit Theorem, Temperature-Dependent Gaussians, and Mixed Bayes Rule** (`CentralLimitAndBayes.lean`): weak convergence and pointwise CDF convergence of standardized i.i.d. monomer displacement sums $Z_n = (S_n - n\nu)/(\sqrt{n}\sigma)$ to $\mathcal{N}(0, 1)$, identification of temperature-dependent Gaussian densities with the 1D Cartesian Maxwell-Boltzmann velocity density in the zero-drift limit together with the 1D equipartition theorem $\mathbb{E}[\frac{1}{2} m V_x^2] = \frac{1}{2} k_B T$, and a general measure-theoretic small-interval limit proof of Mixed Bayes Rule for discrete-continuous mixtures $Y = K + S$.
3. **Derivation of the Fermi-Dirac Distribution & Asymptotic Regimes** (`FermiDiracDerivation.lean`): coupling a symmetric two-point displacement prior $K \in \{-1/2, 1/2\}$ with independent Maxwell-Boltzmann chain fluctuations $S_n \sim \mathcal{N}(\bar{\nu}, k_B T / k_0)$ to prove that the Mixed Bayes posterior $\mathbb{P}(K = -1/2 \mid y \le Y \le y + \delta)$ converges as $\delta \to 0^+$ to the Fermi-Dirac electron occupancy distribution $f_{\mathrm{FD}}(\varepsilon, \mu, k_B, T) = (e^{(\varepsilon - \mu)/(k_B T)} + 1)^{-1}$ ($\varepsilon = k_0 y$, $\mu = k_0 \bar{\nu}$), while $\mathbb{P}(K = 1/2 \mid y \le Y \le y + \delta)$ converges to the hole distribution $(e^{-(\varepsilon - \mu)/(k_B T)} + 1)^{-1}$, together with particle-hole duality, non-vacuous product-space instantiation, and low-temperature/stiff-chain ($T \to 0^+$, $k_0 \to +\infty$ for arbitrary $\bar{\nu} < y$ and the Section 3 example $y = 10.5, \bar{\nu} = 10$) and high-temperature/soft-chain ($T \to +\infty$) asymptotic limits.

Qualitative physical commentary and references to phenomenological viscoelasticity/viscoplasticity engineering models in Sections 2–3 do not state mathematical theorems and lie outside the formal theorem inventory; four minor mathematical and notational discrepancies in the source TeX are documented with counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

| Module | Source Coverage | Main Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2308_11482/` | Top-level barrel | Re-exports all modules in `namespace Papers.arxiv_2308_11482` |
| `Papers/arxiv_2308_11482/EntropyElasticity.lean` | Sections 1–3 (Eqs. (1.1)–(1.6), (2.1)–(2.2), (3.1)–(3.4)) | `gaussianChain1DPDF`, `gaussianChain3DPDF`, `gaussianChain3DPDF_eq_prod`, `integral_gaussianChain3DPDF_eq_one`, `boltzmannEntropy`, `helmholtzFreeEnergy`, `gibbsEntropy`, `helmholtzFreeEnergy_canonical_eq_neg_mul_log_partitionFunction`, `twoStateChain_macroState_sum_and_entropy` |
| `Papers/arxiv_2308_11482/CentralLimitAndBayes.lean` | Section 3 & Appendix A (Eqs. (3.5)–(3.7), (A.1)–(A.7)) | `standardizedMonomerSum`, `tendstoInDistribution_standardizedMonomerSum`, `tendsto_cdf_standardizedMonomerSum`, `cltLiteralRandomVarTypo_ne_cdf`, `tempGaussianPDF`, `maxwellBoltzmann1DPDF`, `equipartition_kineticEnergy_1D`, `mixedBayes_smallInterval_limit`, `additive_cond_withDensity` |
| `Papers/arxiv_2308_11482/FermiDiracDerivation.lean` | Section 3 (Eqs. (3.8)–(3.14), stiff/soft limits) | `symmetricHalfStepPMF`, `condMaxwellBoltzmannPDF`, `marginalChainLengthPDF`, `fermiDiracDist`, `fermiDiracHoleDist`, `mixedBayes_neg_half_eq_fermiDirac`, `mixedBayes_pos_half_eq_fermiDiracHole`, `polymerChain_mixedBayes_fermiDirac`, `canonicalPolymerChainMeasure_satisfies_hypotheses`, `tendsto_fermiDiracDist_zeroTemp_below`, `tendsto_fermiDiracDist_zeroTemp_above`, `tendsto_fermiDiracHoleDist_stiffLimit_of_lt`, `tendsto_fermiDiracHoleDist_stiffLimit`, `tendsto_fermiDiracDist_highTemp` |
