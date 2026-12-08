# Achievable Information Rate Analysis in Diffusive Channels with Memory and Markov Source (`arXiv:2308.03042v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Fardad Vakilipoor, Luca Barletta, Stefano Bregni, and Maurizio Magarini's paper *Achievable Information Rate Analysis in Diffusive Channels with Memory and Markov Source*, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) under `namespace Papers.arxiv_2308_03042`.

## Formalization Notes

In `MAIN_double.tex` (`arXiv:2308.03042v1`), two printed closed-form expressions for the ISI-unaware mutual information omit the current-symbol probability factor in the outer sum weighting the $\log_2(\cdot)$ term:

1. **Section 3.1.2, Eq. (53) (`eq:I_ISIU_CRR`, lines 730–740)**:
   In the outer sum over $(s_i, \hat{s}_i)$, the factor multiplying $\log_2\bigl(P_{S_i, \hat{S}_i}(s_i, \hat{s}_i) / P_{\hat{S}_i}(\hat{s}_i)\bigr)$ is printed as
   $$\sum_{s_{i-M+1}^{i-1}} P_{\hat{S}_i \mid S_{i-M+1}^{i-1}, S_i}(\hat{s}_i \mid s_{i-M+1}^{i-1}, s_i)\, \pi_0^{1 - s_{i-M+1}} \pi_1^{s_{i-M+1}} \prod_{j = i - M + 2}^{i - 1} P_{S_j \mid S_{j-1}}(s_j \mid s_{j-1}),$$
   omitting the factor $P_{S_i \mid S_{i-1}}(s_i \mid s_{i-1})$ required by Eq. (50) (`P_{S_i, \hat{S}_i}(s_i, \hat{s}_i)`) and the conditional entropy definition $H(S_i \mid \hat{S}_i) = -\sum_{s_i, \hat{s}_i} P_{S_i, \hat{S}_i}(s_i, \hat{s}_i) \log_2 P_{S_i \mid \hat{S}_i}(s_i \mid \hat{s}_i)$ in Eq. (47). Notice that the numerator inside $\log_2(\cdot)$ in Eq. (53) correctly includes the product up to $j = i$, i.e., includes $P_{S_i \mid S_{i-1}}(s_i \mid s_{i-1})$.
   - **Formalization & Counterexample**: `miISIUCorr` in [`MutualInfoFormulas.lean`](Papers/arxiv_2308_03042/MutualInfoFormulas.lean) formalizes the corrected formula including $P_{S_i \mid S_{i-1}}(s_i \mid s_{i-1})$, proved equivalent to $\{H_2(S_i \mid S_{i-1}) - H_2(S_i \mid \hat{S}_i)\}^+$ in `miISIUCorr_eq_sub_condEntropy`. The literal printed formula is preserved as `rawPrintedMiISIUCorr`, and `rawPrintedMiISIUCorr_lt_miISIUCorr` in [`RateInequalities.lean`](Papers/arxiv_2308_03042/RateInequalities.lean) gives a concrete counterexample ($M = 2$, $p = q = 1/2$, and a binary symmetric channel with crossover probability $1/4$) where the literal printed expression collapses to $0$ while the true mutual information equals $1 - H_2(1/4) > 0$.

2. **Section 3.2, Eq. (58) (`eq:I_ISIU_IND`, lines 790–800)**:
   In the outer sum over $(s_i, \hat{s}_i)$, the factor multiplying $\log_2(\cdot)$ is printed as
   $$\sum_{s_{i-M+1}^{i-1}} \lambda_0^{M - 1 - w_H(s_{i-M+1}^{i-1})} \lambda_1^{w_H(s_{i-M+1}^{i-1})} P_{\hat{S}_i \mid S_{i-M+1}^{i-1}, S_i}(\hat{s}_i \mid s_{i-M+1}^{i-1}, s_i),$$
   omitting the current-symbol factor $\lambda_0^{1 - s_i} \lambda_1^{s_i}$ (whereas the numerator inside $\log_2(\cdot)$ correctly has exponents $M - w_H(s_{i-M+1}^{i-1}) - s_i$ and $w_H(s_{i-M+1}^{i-1}) + s_i$).
   - **Formalization & Counterexample**: `miISIUInd` in [`MutualInfoFormulas.lean`](Papers/arxiv_2308_03042/MutualInfoFormulas.lean) formalizes the corrected formula including $\lambda_0^{1 - s_i} \lambda_1^{s_i}$, proved equivalent to $I_2(S_i; \hat{S}_i)$ in `miISIUInd_eq_mutualInfo`. The literal printed formula is preserved as `rawPrintedMiISIUInd`, and `rawPrintedMiISIUInd_lt_miISIUInd` in [`RateInequalities.lean`](Papers/arxiv_2308_03042/RateInequalities.lean) witnesses that for $M = 2$, $\lambda_0 = 1/2$, and a binary symmetric channel with crossover probability $1/4$, the literal printed expression evaluates to $0$ while `miISIUInd` equals $1 - H_2(1/4) > 0$.

## Source & Attribution

- **Title**: *Achievable Information Rate Analysis in Diffusive Channels with Memory and Markov Source*
- **Author(s)**: Fardad Vakilipoor, Luca Barletta, Stefano Bregni, Maurizio Magarini
- **Copyright**: Copyright © 2023 Fardad Vakilipoor, Luca Barletta, Stefano Bregni, Maurizio Magarini (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.03042 (`arXiv:2308.03042v1`, preprint dated 2023-08-06; compiled TeX source `MAIN_double.tex`); arXiv cs.IT, math.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all mathematical definitions, physical channel impulse response (CIR) equations, effective memory duration criteria, Gaussian approximation conditions, threshold detector transition probabilities, information-theoretic chain rules and lower bounds, first-order binary Markov source laws, closed-form mutual information and memoryless capacity expressions, and structural rate inequalities in the compiled TeX source (`MAIN_double.tex`, ending at `\end{document}`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s or external axioms. Section 4 (*Numerical Evaluation and Results*) additionally reports empirical plots and numerical grid evaluations (`regula-falsi` root-finding and brute-force threshold searches over `Table I` parameters); its qualitative analytical properties (capacity ordering across scenarios, equiprobable symmetry at $p = q$, and zero-ISI collapse for large symbol time intervals) are formalized directly.

The formalization builds on canonical shared representations—Mathlib's `Real.binEntropy`, `ProbabilityTheory.gaussianQ`, and `ProbabilityTheory.gaussianReal`, TauCeti's `TauCeti.Real.erfc` and `TauCeti.Probability.markovChainLaw`, and PaperLib's `InformationTheory.shannonEntropyRVReal`, `InformationTheory.condEntropyRVReal`, and `InformationTheory.condMutualInfoRVReal`—connecting every closed-form rate formula directly to conditional and unconditional mutual information on finite joint window laws.

## Module & Section Mapping

| Module | Paper Section / Content | Key Declarations |
|:--- |:--- |:--- |
| [`Papers/arxiv_2308_03042/`](Papers/arxiv_2308_03042/) | Top-level export module | Re-exports all four submodules |
| [`ChannelModel.lean`](Papers/arxiv_2308_03042/ChannelModel.lean) | §§1.4, 2.1–2.3 (Eqs. 1–23): CIR, memory duration, Gaussian approx., threshold detector | `binEntropy2`, `hammingWeight`, `posPart`, `cumulativeAbsorbed`, `cirCoeff`, `sum_cirCoeff_eq`, `residualBinProb`, `absorptionIncrement`, `IsEffectiveMemoryTime`, `effectiveMemoryLength`, `exists_effectiveMemoryTime`, `multinomialVar`, `multinomialCov`, `diagonalDominance_ratio`, `gaussianValidApprox_iff`, `isiMean`, `isiVar`, `receivedMean`, `receivedVar`, `channelDetectProbOne`, `channelTransProb`, `channelDetectProbOne_eq_gaussianReal_Ici` |
| [`MutualInfoFormulas.lean`](Papers/arxiv_2308_03042/MutualInfoFormulas.lean) | §3 & App. A (Eqs. 24–38, 44–46, 53, 56–59): Bayes identity, MI bounds, Markov source, closed-form MI & capacity | `condProb`, `condProb_three_events`, `shannonEntropyBits`, `condEntropyBits`, `mutualInfoBits`, `condMutualInfoBits`, `finiteHorizonMI`, `finiteHorizonMI_eq_sum_condEntropy`, `causal_lower_bound_finiteHorizonMI`, `finiteMemory_condEntropy_le`, `isiUnaware_condEntropy_le`, `achievableInfoRate`, `memorylessCapacity`, `markovTransProb`, `markovStatProbZero`, `markovStatProbOne`, `markovEntropyRate`, `markovSourceLaw`, `miISIACorr`, `miISIUCorr`, `miISIAInd`, `miISIUInd`, `capISIACorr`, `capISIUCorr`, `capISIAInd`, `capISIUInd` |
| [`JointWindowLaws.lean`](Papers/arxiv_2308_03042/JointWindowLaws.lean) | §§3.1–3.2 (Eqs. 39–45, 48–53, 56–58): single-letter window measures & conditional entropy identities | `windowJointProb`, `windowJointProb_sum_one`, `jointWindowPMF`, `jointWindowMeasure`, `markovSeqProb_sum_one`, `indSeqProb_sum_one`, `condEntropyBits_jointWindowMeasure_past_hat`, `condEntropyBits_jointWindowMeasure_hat`, `condEntropyBits_curr_given_past_corr`, `condEntropyBits_curr_given_past_ind` |
| [`RateInequalities.lean`](Papers/arxiv_2308_03042/RateInequalities.lean) | §§3.1–3.2, 4 (Eqs. 45–46, 53, 57–58): MI equivalences, dominance, specialization, zero-ISI collapse & formalization notes witnesses | `miISIACorr_eq_condMutualInfo`, `miISIUCorr_eq_sub_condEntropy`, `miISIAInd_eq_condMutualInfo`, `miISIUInd_eq_mutualInfo`, `miISIU_le_miISIA_corr`, `miISIU_le_miISIA_ind`, `miISIACorr_eq_miISIAInd`, `miISIUCorr_eq_miISIUInd`, `capISIUCorr_le_capISIACorr`, `capISIAInd_le_capISIACorr`, `capISIUInd_le_capISIUCorr`, `capISIUInd_le_capISIAInd`, `miISIAInd_eq_miISIUInd_of_no_isi`, `miISIACorr_eq_miISIUCorr_of_no_isi_ind`, `rawPrintedMiISIUInd_lt_miISIUInd`, `rawPrintedMiISIUCorr_lt_miISIUCorr` |
