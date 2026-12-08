# Effective Capacity Analysis of H-ARQ Assisted Cooperative Communication Systems (`arXiv:2304.13503v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of all mathematical definitions, lemmas, theorems, corollaries, and
proofs from:

> Mokhtar Bouteggui, Fatiha Merazka, Gunes Karabulut Kurt,  
> *Effective Capacity Analysis of H-ARQ Assisted Cooperative Communication Systems*,  
> `arXiv:2304.13503v1` (cs.IT / math.IT).

All declarations live in `namespace Papers.arxiv_2304_13503` and are verified with zero `sorry`s
strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

This document logs mathematical discrepancies found in the compiled LaTeX source
`EC_HARQ_Paper_one_colum.tex` of `arXiv:2304.13503v1`
(*Effective Capacity Analysis of H-ARQ Assisted Cooperative Communication Systems*, Mokhtar
Bouteggui, Fatiha Merazka, Gunes Karabulut Kurt) under the paper's standing assumptions
($\Gamma_{uv} > 0$, $\delta_{uv}^2 > 0$, $R > 0$), together with their formal counterexamples
and repairs in `Papers.arxiv_2304_13503`.

---

### 1. Sign discrepancy in the Strategy I Rayleigh outage exponent (Eq. (27))

* **Location**: `EC_HARQ_Paper_one_colum.tex`, line 337, Eq. (27) (Section V-A).
* **Compiled statement**: For $g_{sd,i} \sim \mathrm{Exp}(1/\delta_{sd}^2)$ and
  $\Theta_{sd} = \frac{2^R - 1}{\Gamma_{sd}\delta_{sd}^2}$, the paper writes
  $$Q_{sd} = \mathbb{P}\{\Gamma_{sd}g_{sd,i} \le 2^R - 1\} = 1 - e^{\Theta_{sd}}.$$
* **Note**: For any $\Gamma_{sd} > 0$, $\delta_{sd}^2 > 0$, and $R > 0$, we have
  $\Theta_{sd} > 0$, so $1 - e^{\Theta_{sd}} < 0$, violating $0 \le Q_{sd} \le 1$.
* **Counterexample**:
  `Papers.arxiv_2304_13503.erratum_ou_arq_counterexample` (`ErlangConvolution.lean`) proves that at
  $\Gamma_{sd} = 1$, $\delta_{sd}^2 = 1$, $R = 1$, we have $1 - e^{(2^1 - 1)/(1 \cdot 1)} = 1 - e < 0$,
  whereas `rayleighOutageProb 1 1 1` lies strictly in $(0, 1)$.
* **Formalization**: `Papers.arxiv_2304_13503.rayleighOutageProb` defines
  $Q_{uv} = 1 - \exp\!\left(-\frac{2^R - 1}{\Gamma_{uv}\delta_{uv}^2}\right)$, and
  `rayleighOutageProb_eq` proves this equals $\mathbb{P}\{\log_2(1 + \Gamma_{uv} g_{uv,i}) \le R\}$.

---

### 2. Missing exponential in the symmetric Strategy I outage expression

* **Location**: `EC_HARQ_Paper_one_colum.tex`, line 340 (Section V-A).
* **Compiled statement**: Immediately after Eq. (27), the paper writes:
  "For symmetric channels, we have $Q_{uv} = \frac{2^R - 1}{\Gamma\delta}$ where $1/\delta$ is the
  parameter of all channels."
* **Note**: The expression $\frac{2^R - 1}{\Gamma\delta}$ omits $1 - \exp(-\cdot)$ and is
  only a small-argument first-order approximation; whenever $2^R - 1 > \Gamma\delta$, it strictly
  exceeds $1$ and is not a valid probability.
* **Counterexample**:
  `Papers.arxiv_2304_13503.erratum_ou_arq_symmetric_counterexample` (`ErlangConvolution.lean`) proves
  that at $\Gamma = 1$, $\delta = 1$, $R = 2$, $\frac{2^2 - 1}{1 \cdot 1} = 3 > 1$, whereas
  `rayleighOutageProb 1 1 2` lies strictly in $(0, 1)$.
* **Formalization**: `Papers.arxiv_2304_13503.rayleighOutageProb_symmetric` proves that when
  $g_{uv,i} \sim \mathrm{Exp}(1/\delta)$, the exact symmetric outage probability is
  $Q_{uv} = 1 - \exp\!\left(-\frac{2^R - 1}{\Gamma\delta}\right)$.

---

### 3. Unbound variable $t$ instead of $\Theta$ in two-link HARQ-RR outage

* **Location**: `EC_HARQ_Paper_one_colum.tex`, line 418 (Section V-B).
* **Compiled statement**: Evaluating $F_Z(\Theta)$ for $\Theta = 2^R - 1$ using Eq. (32),
  line 418 writes $\gamma(j, t\mu_i)$ with the dummy integration variable $t$ from line 415 instead
  of $\Theta$.
* **Formalization**: `Papers.arxiv_2304_13503.harqRRTwoLinkOutage` and
  `harqRRTwoLinkOutage_eq_prob` evaluate the incomplete gamma terms at $(2^R - 1)\mu_i$.

---

### 4. Shift parameter $(0, 1, \alpha_i \mu_i)$ vs. $(1, 1, \alpha_i \mu_i)$ in Corollary 4 CDFs

* **Location**: `EC_HARQ_Paper_one_colum.tex`, lines 458, 462, 474–475, and 481
  (Corollary 4, Eqs. (40), (41), and (44) in Section V-C).
* **Compiled statement**: In the generalized upper incomplete Fox's $H$ representation of the CDFs
  $F_{Z_i}(z)$ and $F_Z(z)$, the paper specifies the lower parameter triples as
  $\Psi_l = (0, 1, \alpha_i \mu_i)$ and $\Phi_l = (0, 1, \alpha_2 \mu_2)$ (so each upper
  incomplete gamma factor in the Mellin–Barnes integrand has first argument $0 - s = -s$).
* **Note**: Integrating the Mellin transform
  $\mathcal{M}\{f_{Z_i}\}(s) = \mu_i^{k_i(1-s)} e^{k_i\alpha_i\mu_i} \Gamma(1-s, \alpha_i\mu_i)^{k_i}$
  via $\mathcal{M}\{F_{Z_i}\}(s) = -\frac{1}{s}\mathcal{M}\{f_{Z_i}\}(s+1)$ shifts $1 - s$ to
  $1 - (s+1) = -s$, which corresponds to the Fox's $H$ lower parameter triple
  $(a_j, A_j, b_j) = (1, 1, \alpha_i \mu_i)$ (since $a_j - A_j s = 1 - s$ in the CDF Mellin–Barnes
  kernel, or $-s$ after the change of variables $s \mapsto s + 1$ as correctly derived in Appendix B,
  Eq. (68), line 865, and subsequently written as $(1, 1, \frac{1}{\Gamma\delta^2})$ in
  Eqs. (45)–(51), lines 496–533). Using $(0, 1, \alpha_i\mu_i)$ shifts the
  incomplete gamma parameter from $1$ to $0$.
* **Counterexample**:
  `Papers.arxiv_2304_13503.erratum_product_cdf_shift_param` (`HARQIROutage.lean`) proves
  $\Gamma(0, 1) \neq \Gamma(1, 1)$ both in $\mathbb{R}$ (`Real.upperIncompleteGamma 0 1 ≠
  Real.upperIncompleteGamma 1 1`) and in $\mathbb{C}$ (`complexUpperGamma 0 1 ≠
  complexUpperGamma 1 1`).
* **Formalization**: `Papers.arxiv_2304_13503.singleProductCDF`, `twoProductCDF`,
  `corollary4_singleProduct_cdf`, `corollary4_twoProduct_cdf`, `corollary4_singleProduct_cdf_eq_prob`,
  and `corollary4_twoProduct_cdf_eq_prob` use the exact lower parameter triples
  $(1, 1, \alpha_i \mu_i)$ and prove equality with the true product cumulative distribution function
  on any probability space.

## Source & Attribution

* **Title**: Effective Capacity Analysis of H-ARQ Assisted Cooperative Communication Systems
* **Authors / Creators**: Mokhtar Bouteggui, Fatiha Merazka, Gunes Karabulut Kurt
* **Source Identifier & URL**: `arXiv:2304.13503v1` (<https://arxiv.org/abs/2304.13503>)
* **License**: CC0 1.0 Universal (Public Domain Dedication) —
  <https://creativecommons.org/publicdomain/zero/1.0/> (legal code:
  <https://creativecommons.org/publicdomain/zero/1.0/legalcode>)
* **Dedication & Warranty Disclaimer**: The source LaTeX work is dedicated to the public domain
  under CC0 1.0 and is provided as-is without warranties of any kind (see CC0 1.0 §4).
* **Adaptation & Non-Endorsement Notice**: This directory contains an AI-generated Lean 4
  formalization and accompanying mathematical documentation adapted from `arXiv:2304.13503v1`.
  No endorsement by the original authors is implied.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2304_13503/` | Top-level module re-exporting all five formalization files |
| `Papers/arxiv-2304.13503/EffectiveCapacity.lean` | Markov-reward effective capacity (Theorem 1), Strategy I transition matrix (Corollary 1), Strategy II transition matrix (Corollary 2), and explicit small-$(M, N)$ matrix examples |
| `Papers/arxiv-2304.13503/ErlangConvolution.lean` | Rayleigh Strategy I outage (Eq. (27)), Erlang PDF/CDF (Corollary 3), sum of two independent Erlang variables (Eq. (32), Appendix A), and Strategy II HARQ-RR outage (Eqs. (33)–(37)) |
| `Papers/arxiv-2304.13503/ShiftedExponentialProduct.lean` | Shifted exponential distribution $ShE(\mu, \alpha)$, complex upper incomplete gamma function, and Mellin transforms of $k$-fold and two-group products (Corollary 4 Mellin lemmas, Eqs. (58)–(59)) |
| `Papers/arxiv-2304.13503/HARQIROutage.lean` | Generalized upper incomplete Fox's $H$ contour integrals, single-group and two-group product PDFs and CDFs (Corollary 4, Eqs. (39)–(44), Appendix B), and Strategy II HARQ-IR outage (Eqs. (45)–(51)) |
| `Papers/arxiv-2304.13503/RayleighEffectiveCapacity.lean` | End-to-end non-degeneracy, spectral-radius bounds, strict positivity, and $k \to \infty$ convergence of effective capacity over Rayleigh fading channels for Strategy I ARQ, Strategy II HARQ-RR, and Strategy II HARQ-IR |

## Source-to-Lean Correspondence

| Paper Reference (`EC_HARQ_Paper_one_colum.tex`) | Lean Declaration(s) in `Papers.arxiv_2304_13503` |
|:--- |:--- |
| Eqs. (5)–(7) (Effective capacity) | `transitionMGFMatrix`, `cumulativeMGF`, `cumulativeMGF_eq_mulVec`, `effectiveCapacity`, `finiteEffectiveCapacity` |
| Theorem 1 (Perron–Frobenius limit) | `theorem1_effectiveCapacity_tendsto` |
| Corollary 1, Eq. (12) (Strategy I) | `strategyIMatrix`, `corollary1_strategyI_matrix`, `strategyIMatrix_isIrreducible`, `corollary1_strategyI_effectiveCapacity_pos`, `corollary1_strategyI_tendsto` |
| Corollary 2 (Strategy II) | `strategyIIMatrix`, `corollary2_strategyII_matrix`, `strategyIIMatrix_isIrreducible`, `corollary2_strategyII_effectiveCapacity_pos`, `corollary2_strategyII_tendsto` |
| Eqs. (23)–(26) (Small-$(M, N)$ examples) | `strategyIIMatrix_example1`, `strategyIIMatrix_example1_eq_strategyIMatrix`, `strategyIIMatrix_example2`, `strategyIIMatrix_example3`, `strategyIIMatrix_example4` |
| Eq. (27) (Strategy I Rayleigh outage) | `rayleighOutageProb`, `rayleighOutageProb_eq`, `rayleighOutageProb_symmetric` |
| Corollary 3, Eqs. (28)–(32), Appendix A | `erlangPDF`, `erlangCDF`, `hasLaw_sum_iid_exp_gammaMeasure`, `erlangPDF_eq_gammaPDFReal`, `erlangCDF_eq_cdf_gammaMeasure`, `twoErlangSumPDF`, `twoErlangSumCDF`, `twoErlangSumPDF_eq_convolution`, `twoErlangSumCDF_eq_cdf_conv`, `hasLaw_add_erlang` |
| Eqs. (33)–(37) (HARQ-RR outage) | `harqRRSingleLinkOutage`, `harqRRSingleLinkOutage_eq_prob`, `harqRRTwoLinkOutage`, `harqRRTwoLinkOutage_eq_prob`, `harqRRSingleLinkOutage_symmetric`, `harqRRTwoLinkOutage_symmetric_prob` |
| Mellin transforms of shifted exponentials (Eqs. (58)–(59)) | `shiftedExpMeasure`, `complexUpperGamma`, `mellin_shiftedExpPDF`, `mellin_mellinPowPDF_shiftedExp`, `mellin_twoGroupProduct_shiftedExp`, `hasLaw_prod_shiftedExp`, `hasLaw_twoGroupProd_shiftedExp` |
| Corollary 4, Eqs. (39)–(44), Appendix B | `incompleteFoxH`, `singleProductPDF`, `singleProductCDF`, `twoProductPDF`, `twoProductCDF`, `corollary4_singleProduct_pdf`, `corollary4_singleProduct_cdf`, `corollary4_twoProduct_pdf`, `corollary4_twoProduct_cdf`, `corollary4_singleProduct_cdf_eq_prob`, `corollary4_twoProduct_cdf_eq_prob` |
| Eqs. (45)–(51) (HARQ-IR outage) | `harqIRSingleLinkOutage`, `harqIRSingleLinkOutage_eq_prob`, `harqIRTwoLinkOutage`, `harqIRTwoLinkOutage_eq_prob`, `harqIRSingleLinkOutage_symmetric_eq_prob`, `harqIRTwoLinkOutage_symmetric_eq_prob` |
| End-to-end Rayleigh effective capacity bounds & limits | `strategyI_rayleigh_effectiveCapacity_pos`, `strategyI_rayleigh_tendsto`, `strategyII_harqRR_rayleigh_effectiveCapacity_pos`, `strategyII_harqRR_rayleigh_tendsto`, `strategyII_harqIR_rayleigh_effectiveCapacity_pos`, `strategyII_harqIR_rayleigh_tendsto` |

## Formalization Context

* **Scope**: Formalizes all mathematical definitions, propositions, theorems, corollaries, and
  appendix derivations in `EC_HARQ_Paper_one_colum.tex` up to `\end{document}` strictly under
  standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Section V consists solely of
  numerical/Monte Carlo simulation plots without mathematical theorem statements.
* **Formalization notes**: Four minor formula typos in `arXiv:2304.13503v1` (an unnegated exponent in
  Eq. (27), a linearized symmetric approximation without $1 - \exp(-\cdot)$, an unbound
  variable $t$ in line 418, and a $0$-vs.-$1$ shift parameter in the Corollary 4 CDF Fox's $H$
  triples) are formally shown not to hold as stated via counterexample (`erratum_ou_arq_counterexample`,
  `erratum_ou_arq_symmetric_counterexample`, `erratum_product_cdf_shift_param`) and repaired in
  the main theorem statements; see `## Formalization Notes`.
