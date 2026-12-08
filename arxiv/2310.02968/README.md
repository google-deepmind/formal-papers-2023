# Sampling Depth Trade-Off in Function Estimation Under a Two-Level Design (`arXiv:2310.02968v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Akira Horiguchi, Li Ma, and Botond T. Szabó,
*Sampling depth trade-off in function estimation under a two-level design* (`arXiv:2310.02968v3`).

All definitions, propositions, lemmas, theorems, corollaries, and formalization-note counterexamples
and repairs from Sections 2 and S.1–S.13 are formalized inside `namespace Papers.arxiv_2310_02968`
on canonical `L²((0, 1])` (`Lp ℝ 2 (timeMeasure 1)`), Wiener-integral white-noise channels,
Karhunen–Loève Gaussian process series, and Hilbert-basis Sobolev ellipsoids, proved completely
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Sections 3–4
(`bodytext.tex:298-524`) consist of empirical Monte Carlo simulation studies and real-data
pinch-force / orthosis illustrations and contain no additional mathematical theorems.

## Source & Attribution

- **Title:** *Sampling depth trade-off in function estimation under a two-level design*
- **Authors:** Akira Horiguchi, Li Ma, Botond T. Szabó
- **Source:** https://arxiv.org/abs/2310.02968 (`arXiv:2310.02968v3`)
- **Copyright:** Original paper copyright © 2023 the author(s).
- **License:** Creative Commons Attribution 4.0 International (CC BY 4.0),
  https://creativecommons.org/licenses/by/4.0/ (full legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode). Provided without warranties (Section 5 of
  the CC BY 4.0 Legal Code).
- **Adaptation notice:** This directory contains an adapted, AI-generated Lean 4 formalization in
  which the mathematical statements and proofs of the source paper have been translated and
  mechanically verified in Lean 4. No endorsement by the original authors is implied.

## Module Structure

All paper declarations live under `Papers/arxiv_2310_02968/` under
`namespace Papers.arxiv_2310_02968`:

- `Papers/arxiv_2310_02968/Model.lean` — Continuous-time two-level hierarchical Bayesian
  (model `(1)`) and frequentist (model `(2)`) Gaussian white noise
  models on `Lp ℝ 2 (timeMeasure 1)`, Mercer eigenbasis coordinates, exact Gaussian laws and mutual
  independence, and unconditional canonical probability-space existence witnesses
  (`nonempty_hilbertBasis_L2Unit`, `exists_canonical_twoLevelBayesSetup`,
  `exists_canonical_twoLevelFreqSetup`).
- `Papers/arxiv_2310_02968/Estimators.lean` — Posterior means (`postMeanG`, `postMeanF`),
  known-smoothness thresholding estimators (`threshEstG`, `doubleThreshEstF`), and Lepskii adaptive
  estimators (`adaptEstG`, `adaptEstF`), together with measurability, coordinate/norm APIs, and
  algebraic Section S.1–S.2 equivalences.
- `Papers/arxiv_2310_02968/EstimatorMSE.lean` — Exact coordinate Gaussian laws, mutual independence
  of empirical mode summaries, and exact frequentist MSE identities for `threshEstG`,
  `doubleThreshEstF`, `postMeanG`, and `postMeanF`.
- `Papers/arxiv_2310_02968/BayesRisk.lean` — Theorem 1 (`thm:lbbayesriskg`, Section S.2):
  Bayes optimality of `postMeanG` and exact squared Bayes risk rate
  $m^{-1} + (nm)^{-2\alpha/(1+2\alpha)}$.
- `Papers/arxiv_2310_02968/BayesRiskSubj.lean` — Theorem 5 (`thm:lbbayesriskf`, Section
  S.1): Bayes optimality of `postMeanF`, exact squared Bayes risk rate
  $n^{-2\tilde\alpha/(1+2\tilde\alpha)} + (nm)^{-2\alpha/(1+2\alpha)}$, and single- vs.
  multi-subject rate regime comparisons (`bodytext.tex:130`, `bodytext.tex:208-215`).
- `Papers/arxiv_2310_02968/MinimaxLower.lean` — Theorem 2 (`thm:lbminimaxg`, Section S.4)
  and Remark (`bodytext.tex:148-150`): Rademacher-hypercube minimax lower bound for $g^*$ over
  constant-radius and $2\sqrt{\log n}$-radius Sobolev balls.
- `Papers/arxiv_2310_02968/MinimaxLowerSubj.lean` — Theorem 6 (`thm:lbminimaxf`, Section
  S.3): minimax lower bound for $f^{(1)}$, refutation of the infinite-mode complement bound in
  display `(S.24)` (`eq: UB:complement`, `proofs_v5.tex:366-369`;
  `refute_eq_S11_complement_bound`), and finite-mode Karhunen–Loève truncation repair
  (`karhunenLoevePartial_notMem_sobolevEllipsoid_le_of_polyDecay`).
- `Papers/arxiv_2310_02968/UpperBounds.lean` — Theorems 3 and 7 (`thm:upperboundg`,
  `thm:upperboundf`, Sections S.5, S.7, S.9, S.11): uniform Sobolev-ball frequentist MSE
  upper bounds for `postMeanG`, `threshEstG`, `postMeanF`, and `doubleThreshEstF`, plus the
  threshold regime characterization of `k₂`.
- `Papers/arxiv_2310_02968/Misspecified.lean` — Supplementary Theorems S.10 (Section S.8,
  misspecified `postMeanG`) and S.12 (Section S.11, misspecified `threshEstG`), plus the
  counterexample to the misprinted denominator in `proofs_v5.tex:846`
  (`refute_thm_S4_misprinted_exponent`).
- `Papers/arxiv_2310_02968/MisspecifiedSubjPost.lean` — Supplementary Theorem S.9 (Section S.6,
  misspecified `postMeanF` lower bounds for $\beta = \alpha$ and $\tilde\beta = \tilde\alpha$).
- `Papers/arxiv_2310_02968/MisspecifiedSubjThresh.lean` — Supplementary Theorem S.11 (Section S.10,
  misspecified `doubleThreshEstF` two-sided rates for $\beta = \alpha$ and
  $\tilde\beta = \tilde\alpha$).
- `Papers/arxiv_2310_02968/AdaptiveOracle.lean` — Lemma 1 (`lem:concent`, Section S.12,
  `proofs_v5.tex:889-894`) and oracle thresholds `oracleThreshF2`, `oracleThreshF1`, and
  `oracleThreshG` with polynomial rate bounds (`proofs_v5.tex:907-933`).
- `Papers/arxiv_2310_02968/AdaptiveOvershoot.lean` — Lemma 2 (`lem:thresholdf`, Section S.12,
  `proofs_v5.tex:942-947`) and its population counterpart: exponential overshoot bounds for
  `adaptThreshF1` ($\tau_1 > 4$), `adaptThreshF2` ($\tau_2 > 6$), and `adaptThreshG` ($\tau > 6$).
- `Papers/arxiv_2310_02968/AdaptiveMoments.lean` — Fourth-moment bounds for `doubleThreshEstF` and
  `threshEstG`, error integrability, main-event norm splitting, and sub-exponential $m$-growth
  domination helpers.
- `Papers/arxiv_2310_02968/AdaptiveCounterexamples.lean` — Sharp counterexamples refuting the
  unrestricted $0 < \alpha < 1/2$ and $0 < \tilde\alpha < 1/2$ regimes of Theorems 4 and 8
  (`refute_thm_adaptiveg_alpha_lt_half`, `refute_thm_adaptivef_alpha_lt_half`,
  `refute_thm_adaptivef_alphaTilde_lt_half`, `refute_thm_adaptivef_of_lt_half`).
- `Papers/arxiv_2310_02968/Adaptive.lean` — Theorems 4 and 8 (`thm:adaptiveg`,
  `thm:adaptivef`, Sections S.12–S.13): adaptive minimax risk upper bounds for `adaptEstG`
  ($\alpha \ge 1/2$, $\tilde\alpha > 0$, $\tau > 6$) and `adaptEstF` ($\alpha \ge 1/2$,
  $\tilde\alpha \ge 1/2$, $\tau_1 > 4$, $\tau_2 > 6$).

Reusable paper-independent foundations added in `PaperLib/`:

- `PaperLib/Statistics/Nonparametric/GaussianWhiteNoise/Concentration.lean` — Hilbert-basis
  Sobolev ellipsoids, polynomial eigenvalue decay (`IsPolyDecay`, `stdPolyDecay`), and weighted
  centered chi-squared sub-gamma concentration.
- `PaperLib/Statistics/Nonparametric/GaussianWhiteNoise/SequenceModel.lean` — Gaussian white
  noise Wiener-integral channels, Karhunen–Loève series, and trace-class Mercer covariance
  operators.
- `PaperLib/Statistics/Nonparametric/GaussianWhiteNoise/SobolevMeasure.lean` — Zero-one
  Sobolev-ellipsoid membership law for infinite-mode Gaussian series and exponential tail
  concentration for finite-mode Karhunen–Loève truncations.

## Source-to-Lean Theorem Map

| Paper item | Source location (`arXiv:2310.02968v3`) | Lean declaration (`Papers.arxiv_2310_02968.*`) |
| --- | --- | --- |
| Models `(1)`–`(3)` | `bodytext.tex:49-85` | `TwoLevelBayesSetup`, `TwoLevelFreqSetup`, `exists_canonical_twoLevelBayesSetup`, `exists_canonical_twoLevelFreqSetup` |
| Theorem 1 (`thm:lbbayesriskg`) | `bodytext.tex:105-114`, `proofs_v5.tex:243-328` | `iInf_bayesRisk_popFunc_eq`, `bayesRisk_popFunc_rate`, `iInf_bayesRisk_popFunc_rate` |
| Theorem 2 (`thm:lbminimaxg`) & Remark | `bodytext.tex:139-150`, `proofs_v5.tex:384-408` | `minimax_lower_popFunc_of_radius`, `minimax_lower_popFunc`, `minimax_lower_popFunc_real` |
| Theorem 3 (`thm:upperboundg`) | `bodytext.tex:163-170`, `proofs_v5.tex:627-666,836-884` | `upperBound_postMeanG`, `iSup_upperBound_postMeanG`, `upperBound_threshEstG`, `iSup_upperBound_threshEstG` |
| Theorem 4 (`thm:adaptiveg`) | `bodytext.tex:183-190`, `proofs_v5.tex:1046-1088` | `thm_adaptiveg`, `iSup_thm_adaptiveg`, `refute_thm_adaptiveg_alpha_lt_half` |
| Theorem 5 (`thm:lbbayesriskf`) & rate trade-offs | `bodytext.tex:197-215`, `proofs_v5.tex:9-242` | `iInf_bayesRisk_subjOneFunc_eq`, `bayesRisk_subjOneFunc_rate`, `iInf_bayesRisk_subjOneFunc_rate`, `subjOneFunc_multi_lt_self_iff_delta` |
| Theorem 6 (`thm:lbminimaxf`) | `bodytext.tex:234-241`, `proofs_v5.tex:330-383` | `minimax_lower_subjOneFunc_of_radius`, `minimax_lower_subjOneFunc`, `minimax_lower_subjOneFunc_real` |
| Theorem 7 (`thm:upperboundf`) | `bodytext.tex:255-271`, `proofs_v5.tex:410-520,724-774` | `upperBound_postMeanF`, `iSup_upperBound_postMeanF`, `upperBound_doubleThreshEstF`, `iSup_upperBound_doubleThreshEstF`, `doubleThresh_k2_regime_iff` |
| Theorem 8 (`thm:adaptivef`) | `bodytext.tex:288-295`, `proofs_v5.tex:885-1041` | `thm_adaptivef`, `iSup_thm_adaptivef`, `refute_thm_adaptivef_alpha_lt_half`, `refute_thm_adaptivef_alphaTilde_lt_half`, `refute_thm_adaptivef_of_lt_half` |
| Theorem S.9 (Sec. S.6) | `proofs_v5.tex:525-542` | `misspecified_postMeanF_lower_of_beta_eq_alpha`, `misspecified_postMeanF_lower_of_betaTilde_eq_alphaTilde` |
| Theorem S.10 (Sec. S.8) | `proofs_v5.tex:671-679` | `exists_lowerBound_postMeanG_misspecified`, `iSup_lowerBound_postMeanG_misspecified` |
| Theorem S.11 (Sec. S.10) | `proofs_v5.tex:778-794` | `misspecified_doubleThreshEstF_rate_of_beta_eq_alpha`, `misspecified_doubleThreshEstF_rate_of_betaTilde_eq_alphaTilde` |
| Theorem S.12 (Sec. S.11) | `proofs_v5.tex:840-848` | `exists_lowerBound_threshEstG_misspecified`, `misspecified_threshEstG_rate`, `refute_thm_S4_misprinted_exponent` |
| Lemma 1 (`lem:concent`, Sec. S.12) | `proofs_v5.tex:889-894` | `lemma_S1_concent`, `lemma_S1_concent_gt` |
| Lemma 2 (`lem:thresholdf`, Sec. S.12) | `proofs_v5.tex:942-947` | `lemma_S2_thresholdf_overshoot`, `lemma_S2_thresholdg_overshoot` |

*(Note: `mainarxiv.tex` formats supplementary theorems as `S.\arabic{theorem}` without resetting the `theorem` counter after Theorem 8, so the four supplementary theorems in `proofs_v5.tex` compile as Theorems `S.9`–`S.12`, while the two lemmas compile as Lemmas `1`–`2`.)*

## Formalization Notes

1. **Sobolev-ellipsoid complement bound display `(S.24)` (`eq: UB:complement` in
   `mainarxiv.tex`, `proofs_v5.tex:366-369`, `arXiv:2310.02968v3`):**
   In Section S.3 (proof of Theorem 6, and by reference Theorem 2, `proofs_v5.tex:397-402`),
   display `(S.24)` (`eq: UB:complement`) bounds the complement probability
   $\pi_\Lambda(g \notin \mathcal{S}(\alpha, 2^{r/2} R_n))$ of the infinite-mode Gaussian process
   prior $g \sim \pi_\Lambda$ ($\lambda_k \asymp k^{-1-2\alpha}$) by $\exp(-2^{r-2} R_n^2)$.
   Because $\sum_{k=1}^\infty k^{2\alpha} \lambda_k = \infty$, the infinite-mode Gaussian prior
   actually assigns probability $1$ to the complement of every matching-regularity Sobolev
   ellipsoid $\mathcal{S}(\alpha, R)$
   (`Papers.arxiv_2310_02968.bayesian_popFunc_notMem_sobolevEllipsoid_prob_eq_one`,
   `Papers.arxiv_2310_02968.refute_eq_S11_complement_bound`). Both minimax lower bounds
   (Theorems 2 and 6) remain true—and hold already on constant-radius Sobolev balls
   $\mathcal{S}(\alpha, R)$, matching the Remark at `bodytext.tex:148-150`—and are proved via a
   Rademacher hypercube prior (`Papers.arxiv_2310_02968.minimax_lower_popFunc`,
   `Papers.arxiv_2310_02968.minimax_lower_subjOneFunc`). Moreover, truncating the Gaussian prior
   to its $K$-mode Karhunen–Loève partial sum restores exponential sub-gamma concentration outside
   $\mathcal{S}(\alpha, \sqrt{c_2(1 + \log K) + t})$
   (`Papers.arxiv_2310_02968.karhunenLoevePartial_notMem_sobolevEllipsoid_le_of_polyDecay`).

2. **Misprinted exponent denominator in Supplementary Theorem S.12 (`proofs_v5.tex:846`,
   `arXiv:2310.02968v3`):**
   The statement of Theorem S.12 (compiled as `Theorem S.12` in `mainarxiv.tex` since the theorem
   counter is not reset after Theorem 8; `proofs_v5.tex:840-848`) prints the misspecified
   thresholding rate for $g^*$ as $m^{-1} + (nm)^{-2(\beta \wedge \alpha)/(1+2\alpha)}$
   (denominator $1 + 2\alpha$), whereas the proof immediately following (`proofs_v5.tex:853-882`)
   establishes the exact rate $m^{-1} + (nm)^{-2(\beta \wedge \alpha)/(1+2\beta)}$ (denominator
   $1 + 2\beta$). For every $0 < \alpha < \beta$ and $R > 0$, the printed denominator $1 + 2\alpha$
   fails along $m = n^p$ with $p > 2\alpha / (1 + 2(\beta - \alpha))$
   (`Papers.arxiv_2310_02968.refute_thm_S4_misprinted_exponent`), while the corrected two-sided
   rate holds with denominator $1 + 2\beta$ (`Papers.arxiv_2310_02968.misspecified_threshEstG_rate`).

3. **Sharp regularity lower bound $\ge 1/2$ in adaptive Theorems 4 and 8 (`bodytext.tex:183-190`,
   `bodytext.tex:288-295`, `arXiv:2310.02968v3`):**
   Theorems 4 and 8 are stated for all $\alpha > 0$ (and $\tilde\alpha > 0$), while the data-driven
   Lepskii thresholds in display `(5)` (`eq:thresholdadaptg`, `bodytext.tex:176-178`) and
   display `(7)` (`eq:thresholdadaptf`, `bodytext.tex:277-282`) are capped by the search grids
   $\hat k, \hat k_2 \le \lfloor\sqrt{nm}\rfloor$ and $\hat k_1^{(1)} \le \lfloor\sqrt{n}\rfloor$.
   Whenever $\alpha < 1/2$ or $\tilde\alpha < 1/2$, the oracle cutoffs
   $k_2^* \asymp (nm)^{1/(1+2\alpha)}$ or $k_1^* \asymp n^{1/(1+2\tilde\alpha)}$ exceed these upper
   grid endpoints polynomially, causing the stated uniform minimax bounds to fail:
   - For every $0 < \alpha < 1/2$ and $R > 0$, `adaptEstG` fails Theorem 4 along $m = n$
     (`Papers.arxiv_2310_02968.refute_thm_adaptiveg_alpha_lt_half`).
   - For every $0 < \alpha < 1/2$ (with $\tilde\alpha \ge 1/2$, $R > 0$) or $0 < \tilde\alpha < 1/2$
     (with any $\alpha > 0$, $R \ge 0$, even at $g^* = 0$), `adaptEstF` fails Theorem 8
     (`Papers.arxiv_2310_02968.refute_thm_adaptivef_alpha_lt_half`,
     `Papers.arxiv_2310_02968.refute_thm_adaptivef_alphaTilde_lt_half`,
     `Papers.arxiv_2310_02968.refute_thm_adaptivef_of_lt_half`).
   Under the sharp complementary regime $1/2 \le \alpha$ (Theorem 4, any $\tilde\alpha > 0$,
   $\tau > 6$) and $1/2 \le \alpha$, $1/2 \le \tilde\alpha$ (Theorem 8, $\tau_1 > 4$, $\tau_2 > 6$),
   both adaptive minimax upper bounds hold (`Papers.arxiv_2310_02968.thm_adaptiveg`,
   `Papers.arxiv_2310_02968.thm_adaptivef`).
