# Low-SNR Asymptotic Capacity of Two Types of Optical Wireless Channels (`arXiv:2310.15756v5`)

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of Longguang Li, *"On the Low-SNR Asymptotic Capacity of Two Types of Optical Wireless Channels under Average-Intensity Constraints"* (`arXiv:2310.15756v5`), staged at `TwoOpticalChannels.tex`.

## Formalization Notes

Both main theorems of Longguang Li, *"On the Low-SNR Asymptotic Capacity of Two Types of Optical Wireless Channels under Average-Intensity Constraints"* (`arXiv:2310.15756v5`, `TwoOpticalChannels.tex`)—namely Theorem 1 (`\label{thm1}`, formalized as [`gaussianChannelCapacity_tendsto`](Papers/arxiv_2310_15756/GaussianLower.lean)) and Theorem 2 (`\label{thm2}`, formalized as [`poissonChannelCapacity_tendsto`](Papers/arxiv_2310_15756/PoissonLower.lean))—are true and are proved unconditionally under standard Lean axioms.

Four intermediate inequality steps in Section 3.2 of `arXiv:2310.15756v5` do not hold as written. Each is documented below alongside its compiling Lean counterexample in [`ErrataAndWitnesses.lean`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean) and the amended bound used in the formalization.

---

### 1. Poisson PMF Secant Slope and Supremum Claim (Section 3.2.1, eqs. `\eqref{eq:addm1245}` & `\eqref{eq:supachi1}`–`\eqref{eq:supachi2}`, lines 970–975 & 989–995)

- **Source statement (`arXiv:2310.15756v5`)**: For dark current $\lambda > 0$, threshold $\eta$, and $X > 0$, lines 992–994 claim
  $$\sup_{X > 0} \left\{ \frac{\mathrm{Poi}_{\lambda + X}(\eta - 1)}{X} \right\} = \frac{\mathrm{Poi}_{\eta - 2}(\eta - 1)}{\eta - \lambda - 2}$$
  and line 971 (`\eqref{eq:addm1245}`) applies
  $$\mathrm{Poi}_{\lambda + X}(\eta - 1) \le \mathrm{Poi}_{\lambda}(\eta - 1) + \frac{\mathrm{Poi}_{\eta - 2}(\eta - 1)}{\eta - \lambda - 2} X.$$
- **Note**: For any $\lambda > 0$ and $\eta \ge 1$, $\lim_{X \to 0^+} \mathrm{Poi}_{\lambda + X}(\eta - 1) = \mathrm{Poi}_{\lambda}(\eta - 1) > 0$, so $\mathrm{Poi}_{\lambda + X}(\eta - 1) / X \to +\infty$ as $X \to 0^+$. Moreover, the resulting linear inequality itself fails for concrete parameter choices satisfying $\lambda > 0$ and $\lambda < \eta - 2$: at $(\lambda, \eta, X) = (4, 12, 5)$,
  $$\mathrm{Poi}_{9}(11) > \mathrm{Poi}_{4}(11) + \frac{\mathrm{Poi}_{10}(11)}{6} \cdot 5,$$
  which reduces after multiplying by $11!\,e^{10}$ to $e^6 \cdot 4^{11} + \frac{5}{6} \cdot 10^{11} < e \cdot 9^{11}$.
- **Compiling Lean counterexamples ([`ErrataAndWitnesses.lean`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean))**: [`exists_lt_poissonOpticalKernel_real_div`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean), [`not_bddAbove_poissonOpticalKernel_real_div`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean), and [`not_paper_poisson_slope_claim`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean).
- **Amended bound ([`PoissonAsymptotics.lean`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean))**: [`poissonPMF_pred_le_linear`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean) proves via the Mean Value Theorem and Stirling's lower bound (`Stirling.le_factorial_stirling`) that for all $\lambda > 0$, $\eta \ge 3$ with $\lambda < \eta - 1$, and $x \ge 0$,
  $$\mathrm{Poi}_{\lambda + x}(\eta - 1) \le \mathrm{Poi}_{\lambda}(\eta - 1) + \frac{x}{\sqrt{2\pi(\eta - 2)}}.$$

---

### 2. Exponential–Polynomial Secant Slope Claim (Section 3.2.1, eq. `\eqref{eq:firref2}`, lines 1072–1088)

- **Source statement (`arXiv:2310.15756v5`)**: For $0 \le X \le \eta - \lambda$, lines 1085–1086 claim
  $$\sup_{0 \le X \le \eta - \lambda} \left\{ \frac{e^{-(\lambda + X)}(\lambda + X)^\eta}{X} \right\} = \frac{e^{-(\eta - 1)}(\eta - 1)^\eta}{\eta - \lambda - 1}$$
  and line 1073 (`\eqref{eq:firref2}`) applies
  $$e^{-(\lambda + X)}(\lambda + X)^\eta \le e^{-\lambda}\lambda^\eta + \frac{e^{-(\eta - 1)}(\eta - 1)^\eta}{\eta - \lambda - 1} X.$$
- **Note**: For any $\lambda > 0$ and $\eta \ge 1$ with $\lambda < \eta$, $e^{-(\lambda + X)}(\lambda + X)^\eta / X \to +\infty$ as $X \to 0^+$. Furthermore, the linear bound fails on $0 < X \le \eta - \lambda$, for instance at $(\lambda, \eta, X) = (4, 11, 5)$ (where $0 < 5 \le 11 - 4 = 7$):
  $$e^{-9} \cdot 9^{11} > e^{-4} \cdot 4^{11} + \frac{e^{-10} \cdot 10^{11}}{6} \cdot 5.$$
- **Compiling Lean counterexamples ([`ErrataAndWitnesses.lean`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean))**: [`exists_lt_exp_neg_mul_pow_div`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean) and [`not_paper_exp_pow_slope_claim`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean).
- **Amended bound ([`PoissonAsymptotics.lean`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean))**: [`exp_neg_mul_pow_le_linear`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean) splits at $x \le \frac{3}{4}\eta - \lambda$ (where the derivative of $t \mapsto e^{-t} t^\eta$ is bounded by $O((3e^{1/4}/4)^{\eta - 1}\eta)$) and $x > \frac{3}{4}\eta - \lambda$ (where $e^{-(\lambda + x)}(\lambda + x)^\eta \le e^{-\eta}\eta^\eta \le \frac{(\eta - 1)!}{\sqrt{\eta}} x$), yielding for all $\lambda > 0$, sufficiently large $\eta$ ($4\lambda \le \eta$, $\eta \ge 16$, and $(3e^{1/4}/4)^{\eta - 1}\eta^{3/2} \le 2e\sqrt{2\pi}$), and all $x \ge 0$,
  $$e^{-(\lambda + x)}(\lambda + x)^\eta \le e^{-\lambda}\lambda^\eta + \frac{(\eta - 1)!}{\sqrt{\eta}} x.$$

---

### 3. Supremum Attainment of $\bigl(1 + \log(1 + X/\lambda)\bigr)\frac{e^{-(\lambda + X)}(\lambda + X)^\eta}{(\eta - 1)!}$ (Section 3.2.1, eqs. `\eqref{eq:supachi}`–`\eqref{eq:m34d}`, lines 1145–1150 & 1158)

- **Source statement (`arXiv:2310.15756v5`)**: Lines 1145–1147 (`\eqref{eq:supachi}`–`\eqref{eq:m34d}`) and line 1158 claim that
  $$f(X) := \left(1 + \log\left(1 + \frac{X}{\lambda}\right)\right)\frac{e^{-(\lambda + X)}(\lambda + X)^\eta}{(\eta - 1)!}$$
  attains its supremum over $X > \eta - \lambda$ at $X = \eta + 1 - \lambda$ (where $u = \lambda + X = \eta + 1$).
- **Note**: Writing $u = \lambda + X > \eta$ and $\Phi(u) = (1 + \log(u/\lambda)) e^{-u} u^\eta$, differentiation at $u = \eta + 1$ yields
  $$\Phi'(\eta + 1) = e^{-(\eta + 1)}(\eta + 1)^{\eta - 1} \left(1 + \left(1 + \log\frac{\eta + 1}{\lambda}\right)(-1)\right) = -e^{-(\eta + 1)}(\eta + 1)^{\eta - 1} \log\frac{\eta + 1}{\lambda} < 0$$
  for $\eta + 1 > \lambda$, so $u = \eta + 1$ lies in the strictly decreasing region and is not a maximizer. For instance, at $(\lambda, \eta) = (1, 3)$, evaluating at $X = 5/2 > \eta - \lambda = 2$ (where $u = 7/2 \in (3, 4)$) gives $f(5/2) > f(3) = f(\eta + 1 - \lambda)$.
- **Compiling Lean counterexample ([`ErrataAndWitnesses.lean`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean))**: [`not_paper_one_add_log_sup_claim`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean).
- **Amended bound ([`PoissonAsymptotics.lean`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean))**: [`one_add_log_mul_exp_neg_mul_pow_le`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean) bounds $\Phi(u) \le (1 + \log((\eta + 1)/\lambda)) e^{-\eta}\eta^\eta$ on $(\eta, \eta + 1]$ and uses $\Phi'(u) \le 0$ on $[\eta + 1, \infty)$ together with Stirling's lower bound to obtain, for all $\lambda > 0$, $\eta \ge 2$ with $\lambda < \eta + 1$, and $x > \eta - \lambda$,
  $$\left(1 + \log\left(1 + \frac{x}{\lambda}\right)\right)\frac{e^{-(\lambda + x)}(\lambda + x)^\eta}{(\eta - 1)!} \le \left(1 + \log\frac{\eta + 1}{\lambda}\right)\frac{\eta}{\sqrt{2\pi(\eta - 1)}\,e}\left(\frac{\eta}{\eta - 1}\right)^{\eta - 1}.$$

---

### 4. Lower-Tail Poisson Chernoff Substitution (Section 3.2.2, eq. `\eqref{eq:mm444}`, lines 1386–1389)

- **Source statement (`arXiv:2310.15756v5`)**: For $\rho = \lambda + \eta_0$ and $\eta = \lfloor \eta' \rfloor$ satisfying $\eta' - 1 < \eta \le \eta' < \rho$, lines 1387–1388 write
  $$\sum_{y=0}^{\eta-1}\mathrm{Poi}_{\lambda + \eta_0}(y) \le e^{-\eta\log\frac{\eta}{\lambda + \eta_0} + \eta - \eta_0 - \lambda} \le e^{-(\eta' - 1)\log\frac{\eta' - 1}{\lambda + \eta_0} + \eta' - \eta_0 - \lambda}.$$
- **Note**: For fixed $\rho > 0$, the lower-tail Chernoff exponent $g(\xi) := -\xi\log(\xi/\rho) + \xi - \rho$ has derivative $g'(\xi) = -\log(\xi/\rho) > 0$ on $(0, \rho)$, so $g$ is strictly increasing on $(0, \rho)$. Since $\eta' - 1 < \eta$, one has $g(\eta' - 1) < g(\eta)$ rather than $g(\eta) \le g(\eta' - 1)$ (for example, $g(39/10) < g(4)$ when $\rho = 11$, and likewise without parenthesizing the linear term at $(\lambda, \eta_0, \eta', \eta) = (1, 20, 41/10, 4)$).
- **Compiling Lean counterexamples ([`ErrataAndWitnesses.lean`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean))**: [`strictMonoOn_lowerTailChernoffExp`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean), [`not_paper_lower_tail_chernoff_mono_claim`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean), and [`not_paper_lower_tail_line1388_literal_claim`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean).
- **Amended bound ([`ErrataAndWitnesses.lean`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean) & [`PoissonLower.lean`](Papers/arxiv_2310_15756/PoissonLower.lean))**: [`repaired_poisson_lower_tail_bound`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean) applies the lower-tail Poisson Chernoff bound ([`poissonMeasure_real_le_le`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean)) directly to $\sum_{y=0}^{\eta-1}\mathrm{Poi}_{\lambda + \eta_0}(y) = \Pr(W \le \eta - 1)$ at $\xi = \eta - 1$, where $(\eta : \mathbb{R}) - 1 \le \eta' - 1 < \lambda + \eta_0$ and monotonicity of $g$ on $[0, \lambda + \eta_0)$ gives $\Pr(W \le \eta - 1) \le e^{g(\eta - 1)} \le e^{g(\eta' - 1)}$.

## Source & Attribution

- **Title**: *On the Low-SNR Asymptotic Capacity of Two Types of Optical Wireless Channels under Average-Intensity Constraints*
- **Author(s)**: Longguang Li
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2310.15756 (`arXiv:2310.15756v5`); arXiv cs.IT (2025)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Main Results

All theorems, lemmas, and definitions in the compiled source text (`arXiv:2310.15756v5`) are formalized unconditionally under standard Lean axioms inside `namespace Papers.arxiv_2310_15756` using genuine measure-theoretic probability kernels (`ProbabilityTheory.gaussianReal` and `ProbabilityTheory.poissonMeasure`), Kullback–Leibler divergence, and Shannon/binary entropy:

1. **Channel Models & Auxiliary Lemmas (Section 2 & Appendices A–C)**:
   - Admissible input distributions [`IsAdmissibleInput`](Papers/arxiv_2310_15756/ChannelModel.lean), Gaussian optical intensity kernel [`gaussianOpticalKernel`](Papers/arxiv_2310_15756/ChannelModel.lean) (`x ↦ 𝒩(x, 1)`), Poisson optical intensity kernel [`poissonOpticalKernel`](Papers/arxiv_2310_15756/ChannelModel.lean) (`x ↦ Poi(max(λ + x, 0))`), and single-letter capacities [`gaussianChannelCapacity`](Papers/arxiv_2310_15756/ChannelModel.lean) and [`poissonChannelCapacity`](Papers/arxiv_2310_15756/ChannelModel.lean).
   - Equivalence of `channelMutualInfo _ gaussianOpticalKernel` with `InformationTheory.mutualInfoRV X (X + Z) P` for independent standard Gaussian noise `Z ~ 𝒩(0, 1)` ([`channelMutualInfo_gaussianOpticalKernel_eq_mutualInfoRV`](Papers/arxiv_2310_15756/ChannelModel.lean)).
   - Auxiliary Gaussian density shift inequality ([`gaussianPDFReal_sub_le`](Papers/arxiv_2310_15756/ChannelModel.lean), Lemma 2), binary-input data-processing plus Fano lower bound ([`binary_fano_lower_bound`](Papers/arxiv_2310_15756/ChannelModel.lean)), transcendental threshold asymptotics (Lemma 5 in [`PoissonAsymptotics.lean`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean)), and two-sided Poisson Chernoff bounds ([`poissonMeasure_real_ge_le`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean) and [`poissonMeasure_real_le_le`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean), Lemma 1).

2. **Gaussian Optical Intensity Channel — Theorem 1 (Section 3.1)**:
   - Duality upper bound via a piecewise Gaussian–exponential output distribution [`gaussianAuxMeasure`](Papers/arxiv_2310_15756/GaussianUpper.lean), establishing capacity finiteness ([`bddAbove_gaussianChannelCapacity`](Papers/arxiv_2310_15756/GaussianUpper.lean)), an explicit non-asymptotic bound ([`gaussianChannelCapacity_le_of_pos`](Papers/arxiv_2310_15756/GaussianUpper.lean)), and
     $$\limsup_{\mathcal{E} \to 0^+} \frac{\mathsf{C}_{\mathrm{G}}(\mathcal{E})}{\mathcal{E}\sqrt{\log(1/\mathcal{E})}} \le \frac{1}{\sqrt{2}}$$
     ([`limsup_gaussianChannelCapacity_div_le`](Papers/arxiv_2310_15756/GaussianUpper.lean)).
   - Binary-input MAP likelihood-ratio threshold and Fano lower bound ([`le_liminf_gaussianChannelCapacity_div`](Papers/arxiv_2310_15756/GaussianLower.lean)) matching the upper bound, establishing **Theorem 1** ([`gaussianChannelCapacity_tendsto`](Papers/arxiv_2310_15756/GaussianLower.lean)):
     $$\lim_{\mathcal{E} \to 0^+} \frac{\mathsf{C}_{\mathrm{G}}(\mathcal{E})}{\mathcal{E}\sqrt{\log(1/\mathcal{E})}} = \frac{1}{\sqrt{2}}.$$

3. **Poisson Optical Intensity Channel — Theorem 2 (Section 3.2)**:
   - Duality upper bound via a piecewise Poisson–geometric output distribution [`poissonAuxMeasure`](Papers/arxiv_2310_15756/PoissonUpper.lean) and heavy-tailed capacity finiteness ([`bddAbove_poissonChannelCapacity`](Papers/arxiv_2310_15756/PoissonUpper.lean)), establishing
     $$\limsup_{\mathcal{E} \to 0^+} \frac{\mathsf{C}_{\mathrm{P}}(\lambda, \mathcal{E})}{\mathcal{E}\log\log(1/\mathcal{E})} \le 1$$
     ([`limsup_poissonChannelCapacity_div_le`](Papers/arxiv_2310_15756/PoissonUpper.lean)) for every dark current $\lambda > 0$.
   - Binary-input MAP Fano lower bound ([`le_liminf_poissonChannelCapacity_div`](Papers/arxiv_2310_15756/PoissonLower.lean)) matching the upper bound, establishing **Theorem 2** ([`poissonChannelCapacity_tendsto`](Papers/arxiv_2310_15756/PoissonLower.lean)):
     $$\lim_{\mathcal{E} \to 0^+} \frac{\mathsf{C}_{\mathrm{P}}(\lambda, \mathcal{E})}{\mathcal{E}\log\log(1/\mathcal{E})} = 1.$$

4. **Repaired Intermediate Inequalities & Witnesses**:
   - Four intermediate inequalities in Section 3.2 of `arXiv:2310.15756v5` fail as written and are refuted by compiling Lean counterexamples in [`ErrataAndWitnesses.lean`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean) and replaced by amended bounds in [`PoissonAsymptotics.lean`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean) and [`ErrataAndWitnesses.lean`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean); see `## Formalization Notes` for full details.

## Section-to-Module Mapping

| Source Section (`TwoOpticalChannels.tex`, `arXiv:2310.15756v5`) | Formalization Module | Key Declarations |
|:--- |:--- |:--- |
| Top-level export | [`Papers/arxiv_2310_15756/`](Papers/arxiv_2310_15756/) | Re-exports all seven submodules |
| Section 2, Lemma 2, eqs. `eq:dpi`–`eq:fi` | [`ChannelModel.lean`](Papers/arxiv_2310_15756/ChannelModel.lean) | `IsAdmissibleInput`, `binaryInputMeasure`, `gaussianOpticalKernel`, `poissonOpticalKernel`, `gaussianChannelCapacity`, `poissonChannelCapacity`, `gaussianPDFReal_sub_le`, `binary_fano_lower_bound` |
| Section 3.2 Lemma 5, Lemma 1, Appendices B–C, repaired slope/tail bounds | [`PoissonAsymptotics.lean`](Papers/arxiv_2310_15756/PoissonAsymptotics.lean) | `transcendentalLogRoot`, `poissonEtaReal`, `poissonEta`, `poissonLowerEta0`, `poissonMeasure_real_ge_le`, `poissonMeasure_real_le_le`, `poissonPMF_pred_le_linear`, `exp_neg_mul_pow_le_linear`, `one_add_log_mul_exp_neg_mul_pow_le` |
| Section 3.1.1, eq. `eq:11` | [`GaussianUpper.lean`](Papers/arxiv_2310_15756/GaussianUpper.lean) | `gaussianAuxDensity`, `gaussianAuxMeasure`, `bddAbove_gaussianChannelCapacity`, `gaussianChannelCapacity_le_of_pos`, `limsup_gaussianChannelCapacity_div_le` |
| Section 3.1.2, eq. `eq:12`, Theorem 1 | [`GaussianLower.lean`](Papers/arxiv_2310_15756/GaussianLower.lean) | `gaussianLowerAmp`, `gaussianLowerThreshold`, `gaussianLowerErrorProb`, `le_liminf_gaussianChannelCapacity_div`, `gaussianChannelCapacity_tendsto` |
| Section 3.2.1, eq. `eq:111` | [`PoissonUpper.lean`](Papers/arxiv_2310_15756/PoissonUpper.lean) | `telescopingNatMeasure`, `poissonAuxPMF`, `poissonAuxMeasure`, `bddAbove_poissonChannelCapacity`, `limsup_poissonChannelCapacity_div_le` |
| Section 3.2.2, eq. `eq:122`, Theorem 2 | [`PoissonLower.lean`](Papers/arxiv_2310_15756/PoissonLower.lean) | `poissonLowerThresholdReal`, `poissonLowerThreshold`, `poissonLowerErrorProb`, `le_liminf_poissonChannelCapacity_div`, `poissonChannelCapacity_tendsto` |
| Section 3.2 counterexamples & non-vacuity checks | [`ErrataAndWitnesses.lean`](Papers/arxiv_2310_15756/ErrataAndWitnesses.lean) | `not_paper_poisson_slope_claim`, `not_paper_exp_pow_slope_claim`, `not_paper_one_add_log_sup_claim`, `not_paper_lower_tail_chernoff_mono_claim`, `repaired_poisson_lower_tail_bound`, `exists_nontrivial_gaussian_and_poisson_admissible_witness`, `exists_additive_gaussian_channel_coupling` |
