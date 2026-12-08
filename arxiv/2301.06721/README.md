# Formalization of *On Delay-Doppler Plane Orthogonal Pulse* (`arXiv:2301.06721v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record statement discrepancies identified while formalizing Hai Lin and Jinhong Yuan, *"On Delay-Doppler Plane Orthogonal Pulse"*, `arXiv:2301.06721v1` (`ddop_gc22_arxiv.tex`), together with the corresponding amended Lean statements and compiling counterexamples in `namespace Papers.arxiv_2301_06721`.

### 1. Missing Window-Width Factor $NT$ in Section VI-A, Eq. (21)

- **Source location (`arXiv:2301.06721v1`)**: Section VI-A, `ddop_gc22_arxiv.tex:880` (lines 880–883), Eq. (21):
  $$U(f) = e^{-j 2\pi f \frac{T_a}{2}} A(f)\left(\dot{U}(f) \star e^{-j 2\pi f \frac{(N-1)T}{2}}\mathrm{Sinc}(fNT)\right) = \frac{e^{-j 2\pi f \tilde{T}}}{T} A(f)\sum_{n=-\infty}^{\infty} e^{j 2\pi \frac{n(N-1)}{2}}\mathrm{Sinc}(fNT - nN).$$
- **Note**: The Fourier transform of the unit-amplitude rectangular window $\mathbf{1}_{[0, NT]}(t + T/2)$ of width $NT$ is $NT\,e^{-j 2\pi f \frac{(N-1)T}{2}}\mathrm{Sinc}(fNT)$ (`fourierIntegral_unitRectWindow_shift`), rather than $e^{-j 2\pi f \frac{(N-1)T}{2}}\mathrm{Sinc}(fNT)$. Omitting the factor $NT$ leaves prefactor $1/T$ in place of $\frac{1}{T}\cdot NT = N$. In addition, when $fT \notin \mathbb{Z}$, the bi-infinite sinc series decays as $\frac{(-1)^n}{fT - n}$ and converges conditionally via symmetric partial sums $\sum_{n=-K}^{K}$ rather than absolutely.
- **Formalized statement**: `Papers.arxiv_2301_06721.ddop_sinc_series_tendsto` (and `ddop_fourier_conv_window_tendsto`) in `Papers/arxiv-2301.06721/FrequencyRepresentation.lean`, establishing that the symmetric partial sums with prefactor $N e^{-j 2\pi f \tilde{T}} A(f)$ converge to $U(f) = \mathcal{F}\{u\}(f)$ for every $f \in \mathbb{R}$.
- **Compiling counterexample**: `Papers.arxiv_2301_06721.literal_ufeq_counterexample` in `Papers/arxiv-2301.06721/FrequencyRepresentation.lean`. For even $M = 4$, $N = 2$, $T = 2$, $T_a = 1/2$, $f = 0$ (overcritical $\mathcal{R}_{\mathrm{DD}} = 1/8 < 1$), and the SRN sub-pulse $a_{\mathrm{sym}} = \mathbf{1}_{[-1/4, 1/4]}$ (`IsSrnPulse (symUnitBoxPulse (1 / 2)) (2 / 4) (1 / 2)`), the true DDOP spectrum is $U(0) = N A(0) = 1$, whereas the literal expression `literalPaperUfeq` evaluates to $A(0)/T = 1/4 \ne 1$.

### 2. Unit-Energy vs. Unit-Amplitude Window Notation in Section VI-A, Eq. (20)

- **Source location (`arXiv:2301.06721v1`)**: Section I Notations (`ddop_gc22_arxiv.tex:563`) and Section VI-A, `ddop_gc22_arxiv.tex:876` (lines 876–878), Eq. (20):
  $$u\left(t + \frac{T_a}{2}\right) = \left(\dot{u}(t) \times \Pi_{NT}\left(t + \frac{T}{2}\right)\right) \star a(t).$$
- **Note**: Section I Notations defines $\Pi_{\mathfrak{T}}(t)$ as the rectangular pulse of *unit energy* on $[0, \mathfrak{T}]$, which has amplitude $1/\sqrt{\mathfrak{T}}$ (`rectPulse`). Using the unit-energy pulse $\Pi_{NT}$ as a multiplicative window on the impulse train $\dot{u}(t)$ weights each impulse by $1/\sqrt{NT}$ instead of $1$, scaling the resulting pulse train by $1/\sqrt{NT}$.
- **Formalized statement**: `Papers.arxiv_2301_06721.ddop_shift_half_eq_tsum_unitRectWindow` and `Papers.arxiv_2301_06721.tsum_unitRectWindow_smul_delta_eq_windowedDiracComb` in `Papers/arxiv-2301.06721/FrequencyRepresentation.lean`, using the unit-amplitude indicator window `unitRectWindow (N * T)`.
- **Compiling counterexample**: `Papers.arxiv_2301_06721.rectPulse_window_normalization_counterexample` in `Papers/arxiv-2301.06721/FrequencyRepresentation.lean`. For $M = 2$, $N = 2$, $T = 1$, $T_a = 1/2$, and the SRN sub-pulse $a_{\mathrm{sym}} = \mathbf{1}_{[-1/4, 1/4]}$ (energy $1/N = 1/2$ for interval $T/M = 1/2$), evaluating at $t = 0$ gives $u(T_a/2) = 1$, whereas weighting by unit-energy `rectPulse (N * T)` gives $1/\sqrt{2} \ne 1$.

### 3. Sub-Pulse vs. Full-Pulse Support Range in Section V, Eq. (18)

- **Source location (`arXiv:2301.06721v1`)**: Section V, proof of Lemma 2, `ddop_gc22_arxiv.tex:847` (lines 847–850), Eq. (18):
  $$u_c(t) = u_c(t + \dot{n}T), \quad 0 \le \dot{n} \le N - 1, \quad \text{for } m\frac{T}{M} \le t \le m\frac{T}{M} + T_u,$$
  where $|m| \le M - 1$ and $T_u = (N - 1)T + T_a$.
- **Note**: In Lemma 2, $u_c(t)$ has period $T$ across $[-(M-1)\frac{T}{M}, (MN-1)\frac{T}{M} + T_a]$. When expanding $u(t - m\frac{T}{M}) = \sum_{\dot{n}=0}^{N-1} a(t - m\frac{T}{M} - \dot{n}T)$ and substituting $s = t - \dot{n}T$, the shifted variable $s$ lies in the *single sub-pulse* support $[m\frac{T}{M}, m\frac{T}{M} + T_a]$ (so that $s + \dot{n}T \in [m\frac{T}{M}, m\frac{T}{M} + T_u]$). Writing $T_u = (N-1)T + T_a$ instead of $T_a$ for the upper bound in Eq. (18) pushes $t + \dot{n}T$ up to $m\frac{T}{M} + 2(N-1)T + T_a$, beyond the cyclic suffix of $u_c$ when $N \ge 2$; the conclusion of Lemma 2 (Eq. (17)) itself is unaffected because only $s \in [m\frac{T}{M}, m\frac{T}{M} + T_a]$ is needed in Eq. (19).
- **Formalized statement**: `Papers.arxiv_2301_06721.cyclicDdop_add_nat_mul_period` (on $[m\frac{T}{M}, m\frac{T}{M} + T_a]$) and `Papers.arxiv_2301_06721.cyclicDdop_periodic_on_Icc` (when both $t$ and $t + qT$ lie in $[-(M-1)\frac{T}{M}, (MN-1)\frac{T}{M} + T_a]$) in `Papers/arxiv-2301.06721/GeneralDDOP.lean`.
- **Compiling counterexample**: `Papers.arxiv_2301_06721.literal_cycforinte_counterexample` in `Papers/arxiv-2301.06721/GeneralDDOP.lean`. On the intended-domain SRN sub-pulse `twoBurstSrnPulse` ($M = 4$, $N = 2$, $T = 1$, $T_a = 3/2$, $D = \lceil T_a/T \rceil = 2$, $T_u = 5/2$), at $m = 3$, $\dot{n} = 1$, and $t = 25/8 \in [3/4, 13/4] = [m\frac{T}{M}, m\frac{T}{M} + T_u]$, we have $u_c(25/8) = 1$ whereas $u_c(25/8 + 1) = 0 \ne 1$.

### 4. Exact Frequency Period $1/T$ in Section VI-C (Fig. 7)

- **Source location (`arXiv:2301.06721v1`)**: Section VI-C, `ddop_gc22_arxiv.tex:927`:
  > *"For $|m| \ge M$ or $|n| \ge N$, the ambiguity function repeats with time period $T$ and frequency period $\frac{1}{T}$, if we further extend the CP and CS."*
- **Note**: Time-domain repetition with delay period $T$ holds whenever CP and CS satisfy $T_a + |r|T \le D T$ (`crossAmbiguity_cyclicDdop_ddop_periodic_delay`), and zero crossings at Doppler indices $n$ with $N \nmid n$ ($|m| \le M - 1$, including delay-shifted indices $m + rM$ when $T_a + |r|T \le DT$) persist (`crossAmbiguity_cyclicDdop_ddop_freq_mod_zero`, `crossAmbiguity_cyclicDdop_ddop_delay_freq_shift_zero`). However, exact repetition with frequency period $1/T$ fails universally for every valid SRN sub-pulse $a$: writing $\tilde{u}(t) = \sum_{r=-D}^{0} a(t - rT)$, the Doppler shift $k/T$ ($n = kN$) gives
  $$\mathcal{A}_{u_c, u}\left(0, \frac{k}{T}\right) = N \int_0^T |\tilde{u}(t)|^2 e^{-j 2\pi k t / T}\,dt,$$
  whose magnitude is strictly less than $\mathcal{A}_{u_c, u}(0, 0) = 1$ for every integer $k \ne 0$, and nonzero sidelobes can occur at $(m\frac{T}{M}, \frac{k}{T})$ for $m \ne 0$ (consistent with the ridge decay visible along $n = \pm 8$ in Fig. 7).
- **Universal refutation and partial positive results**: In `Papers/arxiv-2301.06721/AmbiguityPeriodicity.lean` (standard Lean axioms only), `Papers.arxiv_2301_06721.norm_crossAmbiguity_cyclicDdop_ddop_freq_shift_lt_one` (and `norm_crossAmbiguity_cyclicDdop_ddop_delay_freq_shift_lt_one`) proves $\bigl\|\mathcal{A}_{u_c, u}(rM\frac{T}{M}, kN\frac{1}{NT})\bigr\| < 1$ for every $k \ne 0$, alongside partial zero repetition `crossAmbiguity_cyclicDdop_ddop_freq_mod_zero`.
- **Compiling counterexample and non-vacuity witness**: `Papers.arxiv_2301_06721.literal_freq_periodicity_counterexample` and `Papers.arxiv_2301_06721.literal_freq_periodicity_nonvacuity` in `Papers/arxiv-2301.06721/AmbiguityPeriodicity.lean`. On the intended-domain SRN sub-pulse `twoBurstSrnPulse` ($M = 4$, $N = 2$, $T = 1$, $T_a = 3/2$, $D = 2$), at $(m, n) = (0, 2)$ ($\nu = 1/T = 1$) we obtain $\mathcal{A}_{u_c, u}(0, 1) = -\frac{2}{\pi}i$ with $\|\mathcal{A}_{u_c, u}(0, 1)\| < 1$, and at $(m, n) = (1, 2)$ ($\tau = 1/4, \nu = 1$) we obtain the nonzero sidelobe $\mathcal{A}_{u_c, u}(1/4, 1) = \frac{\sqrt{2}-1}{\pi}(1 + i) \ne 0 = \mathcal{A}_{u_c, u}(1/4, 0)$.

### Minor Typographical and Convention Notes

- **Section IV-A, Eqs. (9)–(10)**: The range $m, \dot{m} \in \mathbb{Z}_m$ uses a lowercase subscript $m$ immediately before Eq. (11) defines $\mathbb{Z}_M = \{0, 1, \dots, M - 1\}$; this is formalized using `indexSet M`.
- **Sub-pulse support origin (Section I Notations vs. Figs. 1, 3, 4 and Section V)**: Section I Notations writes $[-T_a/2, T_a/2]$ for the support of $a(t)$, whereas Figs. 1, 3, and 4 and Section V Eqs. (18)–(19) place the support of $a(t)$ on $[0, T_a]$ (and Section VI-A shifts $u(t)$ by $T_a/2$ via $u(t + T_a/2)$ to align with a symmetric sub-pulse $a_{\mathrm{sym}}$ on $[-T_a/2, T_a/2]$). Both support conventions are formalized (`crossAmbiguity_cyclicDdop_ddop`, `crossAmbiguity_cyclicDdop_ddop_of_symm_support`, `crossAmbiguity_ddop_self_of_le_div`, and `crossAmbiguity_ddop_self_of_le_div_symm_support`).

## Source & Attribution

- **Title**: *On Delay-Doppler Plane Orthogonal Pulse*
- **Author(s)**: Hai Lin, Jinhong Yuan
- **Copyright**: Copyright © 2023 Hai Lin, Jinhong Yuan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.06721 (`arXiv:2301.06721v1`); DOI: https://doi.org/10.1109/GLOBECOM48099.2022.10001406; arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations in `Papers/arxiv-2301.06721/` reside inside `namespace Papers.arxiv_2301_06721` and are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero additional megatheorem axioms or unproved conjectures. Upfront source note: one remark in Section VI-C (`ddop_gc22_arxiv.tex:927`, `arXiv:2301.06721v1`) claiming exact ambiguity-function repetition with frequency period $1/T$ has a counterexample formalized in general (see the Refuted Source Remark section below and `## Formalization Notes`), and three further source discrepancies in Section V (Eq. (18)) and Section VI-A (Eq. (20), Eq. (21)) are repaired with counterexamples in `## Formalization Notes`.

- **Formalized scope**: All sound mathematical definitions, numbered equations, lemmas, conditions, and derivations in Sections I–VI of `arXiv:2301.06721v1` (`ddop_gc22_arxiv.tex`), including:
  - Weyl-Heisenberg (WH) shift operators, WH sets, $L^2(\mathbb{R})$ inner products, cross-ambiguity functions, and canonical Hilbert-space bridges to `Gabor.gaborSystemLp`, `Gabor.stft`, `Gabor.Euclidean.ambiguity`, `Gabor.IsBiorthogonalGabor`, and `Gabor.zakTransformLp`;
  - Critical ($\mathcal{R} = 1$) rectangular-pulse orthogonality and Gabor-frame bounds together with both Wiener amalgam ($W_0(\mathbb{R})$) and classical second-moment Balian-Low obstructions (`not_memWienerAmalgamCont_of_isGloballyOrthogonal_critical`, `not_integrable_secondMoment_of_isGloballyOrthogonal_critical`);
  - Undercritical ($\mathcal{R} > 1$) rectangular-pulse orthogonality and smooth well-localized Schwartz WH pulses (`exists_wellLocalized_isGloballyOrthogonal_of_one_lt_mul`) belonging to $W_0(\mathbb{R})$ in time and frequency with finite second moments around every center;
  - Overcritical ($\mathcal{R} < 1$) global orthogonality impossibility for arbitrary real $\mathcal{R} < 1$ (`not_isGloballyOrthogonal_of_mul_lt_one`), unconditional global biorthogonality impossibility for all rational $\mathcal{R} = p/q < 1$ (`not_isGloballyBiorthogonal_of_mul_eq_rat_lt`, covering every ODDM grid $\mathcal{R}_{\mathrm{DD}} = \frac{1}{MN}$), and arbitrary real $\mathcal{R} < 1$ global biorthogonality impossibility under Gabor Bessel regularity (`not_isGloballyBiorthogonal_of_mul_lt_one_of_isGaborBessel`);
  - Equivalent delay-Doppler channel spreading distributions in `𝓢'(ℝ × ℝ, ℂ)`, multi-carrier and ODDM waveform matched-filter demodulation and Parseval energy (`mcWaveform`, `oddmWaveform`), DDOP $u(t)$, cyclically extended DDOP $u_c(t)$, and time-bandwidth degrees-of-freedom identity $W_0 T_0 = M N$;
  - Equivalence of local (bi)orthogonality on $\mathbb{Z}_M \times \mathbb{Z}_N$ with bounded-grid cross-ambiguity Kronecker-delta conditions (Eqs. (9)–(10), Eq. (13));
  - Frequency-resolution orthogonality Conditions (F1)–(F2), Lemma 1 (Eqs. (14)–(16)), $L^2$ modulus and real-nonnegative rectangular-pulse uniqueness for unbounded $n \in \mathbb{Z}$, fixed-symbol `whShift` orthogonality, and continuum-many sub-period periodic pulses for bounded $|n| \le N - 1$;
  - Time-resolution orthogonality Conditions (T1)–(T4) for isolated pulses, isolated sub-pulse trains, single SRN pulses, and overlapped SRN sub-pulse trains of unrestricted duration, fixed-subcarrier `whShift` orthogonality, and the Section IV-C `(T4)`-to-`(F2)` periodization bridge (`ddop_subpulse_train_periodizes_on_subperiod`);
  - General DDOP design: Section V segment decomposition (`ddop_eq_on_Ioo_of_le`, `ddop_eq_ae_sum_segments_of_le`), Lemma 2 (Eqs. (17)–(19)) under both causal $[0, T_a]$ and symmetric $[-T_a/2, T_a/2]$ sub-pulse support conventions, unextended $D = 0$ self-orthogonality (Eq. (8), causal and symmetric), resolution of the overcritical sampling question at $\mathcal{R}_{\mathrm{DD}} = \frac{1}{MN} < 1$, extended-CP/CS delay periodicity ($T$), partial Doppler-grid zero repetition ($N \nmid n$), and an explicit $D = 2$ overlapping-sub-pulse SRN witness (`twoBurstSrnPulse`);
  - Frequency-domain representation of the DDOP (Eq. (21)): Dirac comb in `𝓢'(ℝ, ℂ)` and distributional Poisson summation, windowed impulse-train representation, closed-form Dirichlet-kernel spectrum $U(f)$, and symmetric partial-sum convergence of the normalized sinc series via Mittag-Leffler cosecant expansion.
- **Qualitative / numerical discussion notes**: Schematic time-frequency comparison diagrams and root-raised-cosine numerical surface plots in Sections VI-B and VI-C are represented through their exact analytical counterparts (`oddm_dof_eq`, `crossAmbiguity_cyclicDdop_ddop_periodic_delay`, `crossAmbiguity_cyclicDdop_ddop_freq_mod_zero`, and `twoBurstSrnPulse`). For global biorthogonality at arbitrary real $\mathcal{R} < 1$, `not_isGloballyBiorthogonal_of_mul_lt_one_of_isGaborBessel` assumes Gabor Bessel families as in standard WH frame density theory, whereas rational $\mathcal{R} = p/q < 1$ and arbitrary-real orthogonal $\mathcal{R} < 1$ hold without Bessel hypotheses.

## Refuted Source Remark

- Section VI-C frequency-periodicity remark (`ddop_gc22_arxiv.tex:927`, `arXiv:2301.06721v1`): the remark stating that for $|m| \ge M$ or $|n| \ge N$ the ambiguity function $\mathcal{A}_{u_c, u}(m\frac{T}{M}, n\frac{1}{NT})$ repeats with frequency period $1/T$ under further extension of CP and CS is refuted under standard Lean axioms by `Papers.arxiv_2301_06721.norm_crossAmbiguity_cyclicDdop_ddop_freq_shift_lt_one`, `Papers.arxiv_2301_06721.norm_crossAmbiguity_cyclicDdop_ddop_delay_freq_shift_lt_one`, `Papers.arxiv_2301_06721.literal_freq_periodicity_counterexample`, and `Papers.arxiv_2301_06721.literal_freq_periodicity_nonvacuity` (see `## Formalization Notes`, Item 4). While delay periodicity with period $T$ (`Papers.arxiv_2301_06721.crossAmbiguity_cyclicDdop_ddop_periodic_delay`) and off-grid zeros at $N \nmid n$ (`Papers.arxiv_2301_06721.crossAmbiguity_cyclicDdop_ddop_freq_mod_zero`) hold, exact frequency periodicity $1/T$ fails universally ($\|\mathcal{A}_{u_c, u}(0, k N \frac{1}{NT})\| < 1$ for every $k \ne 0$) and produces nonzero sidelobes on `twoBurstSrnPulse` ($\mathcal{A}_{u_c, u}(0, 1) = -(2/\pi)i \ne 1$, $\mathcal{A}_{u_c, u}(1/4, 1) = \frac{\sqrt{2}-1}{\pi}(1+i) \ne 0$).

Downstream results not formalized (depend on refuted Section VI-C frequency-periodicity remark): None.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv-2301.06721/Basic.lean` | Core pulse, shift, inner-product, cross-ambiguity, SRN, DDOP, and ODDM definitions; `Gabor`/`L²` bridges; demodulation & Parseval energy; Section IV-A equivalences; root-of-unity sum. |
| `Papers/arxiv-2301.06721/WHRegimes.lean` | Section II WH regimes: critical ($\mathcal{R} = 1$) Balian-Low theorems (`W₀` and second moments), undercritical ($\mathcal{R} > 1$) Schwartz pulse, and overcritical ($\mathcal{R} < 1$) impossibilities. |
| `Papers/arxiv-2301.06721/FrequencyTimeOrthogonality.lean` | Section IV-B Conditions (F1)–(F2), Lemma 1, modulus & nonnegative uniqueness, fixed-`m` `whShift` orthogonality, infinite periodic family; Section IV-C Conditions (T1)–(T4) & `(T4)`-to-`(F2)` periodization bridge. |
| `Papers/arxiv-2301.06721/GeneralDDOP.lean` | Section V segment decomposition, Lemma 2 (`cyclicDdop` periodicity and cross-ambiguity evaluation), local biorthogonality, `D = 0` cases, overcritical coexistence theorem, delay-periodicity, and `D = 2` witness. |
| `Papers/arxiv-2301.06721/AmbiguityPeriodicity.lean` | Section VI-C frequency-periodicity analysis: mod-$N$ zero persistence, universal strict `< 1` peak decay at $k/T$, and `twoBurstSrnPulse` counterexample & non-vacuity witness. |
| `Papers/arxiv-2301.06721/FrequencyRepresentation.lean` | Section III-A channel model; Section VI-A `diracComb` and Poisson summation in `𝓢'(ℝ, ℂ)`, windowed Dirac comb, closed-form $U(f)$, repaired sinc-series convergence, and counterexamples. |
| `Papers/arxiv_2301_06721/` | Top-level umbrella exporting all modules of the formalization. |

See `## Formalization Notes` for formalization notes and statement discrepancies recorded for `arXiv:2301.06721v1`.
