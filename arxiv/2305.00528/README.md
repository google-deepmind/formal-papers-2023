# ICQ: A Quantization Scheme for Best-Arm Identification Over Bit-Constrained Channels

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2305.00528v1`, verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record two statement discrepancies identified while formalizing Fathima Zarin Faizal,
Adway Girish, Manjesh Kumar Hanawal, and Nikhil Karamchandani, *"ICQ: A Quantization Scheme for
Best-Arm Identification Over Bit-Constrained Channels"* (`arXiv:2305.00528v1`). Each item cites
the compiled LaTeX location, points to a compiling genuine-carrier counterexample in
`Papers/arxiv_2305_00528/Examples.lean`, and notes the adjusted formulations proved in the formalization.

### 1. Inverted $\delta$-Dependence Inside the Logarithm in Theorems 1 and 6

- **Compiled location**: Theorem 1 (`\label{thm: se_results}`, `sections/analysis.tex:6`),
  Theorem 6 (`\label{thm: sample_complexity}`, `sections/analysis.tex:93,97,101`), and the final
  display of the proof of Theorem 6 (`sections/appendix.tex:171-172`).
- **Note**: In `sections/appendix.tex:156,166,171`, the proof defines
  $a = \Delta_j^2 / (256 c^2 \sigma^2)$ and $b = \ln(4K / \delta) / 2$ (so
  $a e^{-b} = \frac{\Delta_j^2}{256 c^2 \sigma^2} \sqrt{\frac{\delta}{4K}}$) and obtains the upper
  bound $\frac{\alpha e}{e - 1} \frac{256 c^2 \sigma^2}{\Delta_j^2} (b - \ln a) + 1$. Since
  $b = \ln(\sqrt{4K / \delta})$, the difference $b - \ln a$ equals
  $\ln\!\left(\frac{256 c^2 \sigma^2 \sqrt{4K / \delta}}{\Delta_j^2}\right)$, whereas
  `sections/appendix.tex:172` and `sections/analysis.tex:6,93,97,101` print $\sqrt{4K\delta}$ in
  place of $\sqrt{4K / \delta}$. With $\sqrt{4K\delta}$, as $\delta \to 0^+$ on a fixed bandit
  instance, the printed sample-complexity sum and the $\log_\alpha(\cdot)$ arguments for round and
  bit complexity become strictly negative while every execution of `SE` and `ICQ-SE` uses at least
  $\alpha \ge 2$ samples.
- **Counterexample and formalization**: `Papers.arxiv_2305_00528.errata_appendix_log_ratio_correction`
  and `Papers.arxiv_2305_00528.errata_unedited_sqrt_delta_counterexample` (on the $3$-arm
  Bernoulli + $\mathrm{Uniform}([0, 1])$ product bandit `threeArmBernoulliBandit` in
  `Examples.lean`). The amended bounds with $\sqrt{4K / \delta}$ are defined in `seArmTerm` and
  `icqArmTerm` (`WidthBounds.lean`) and proved in `se_terminates_and_sampleComplexity_le`,
  `se_sampleComplexity_isBigO`, `icqSE_terminates_and_complexity_le`, and `icqSE_complexity_isBigO`
  (`Complexity.lean`).

### 2. Omitted Small-$\delta$ Hypothesis in the Statement of Lemma 5 (and $c$ Numerator Shift)

- **Compiled location**: Lemma 5 (`\label{lem: U_ub}`, `sections/analysis.tex:78-87`) vs. its
  proof in `sections/appendix.tex:96,115-122,150`.
- **Note**: The proof of Lemma 5 in `sections/appendix.tex:111-122` bounds the initial
  quantization-range term $(b - a) / 2^{Bi}$ against $c\, U'(i, \delta)$ at $i \ge 1$ by deriving
  the sufficient condition $\delta < 4 K \alpha^2 \exp(-(b - a)^2 / (2 \sigma^2))$
  (`sections/appendix.tex:117`), which is omitted from the statement of Lemma 5 in
  `sections/analysis.tex:78-87`. When reward distributions supported inside $[a, b]$ have a
  subgaussian parameter $\sigma$ substantially smaller than the Hoeffding half-width $(b - a) / 2$,
  this condition can fail even for $\delta \in (0, 1)$, falsifying $U(1, \delta) \le 2c\, U'(1, \delta)$.
  (In addition, `sections/analysis.tex:85,105` defines
  $c = (1 + 2 / 2^B) \frac{2^B}{2^B - \sqrt{\alpha}}$, whereas `sections/appendix.tex:96,121,150`
  writes $(1 + 1 / 2^B) \frac{2^B}{2^B - \sqrt{\alpha}}$.)
- **Counterexample and formalization**: `Papers.arxiv_2305_00528.errata_lemma_U_ub_counterexample` (on
  the genuine $[0, 1]$-bounded $2$-arm `StochasticBandit` `concentratedTwoArmBandit` with
  $\sigma = 1/100$, $B = 1$, $\alpha = 2$, $\delta = 1/2$, and $i = 1$ in `Examples.lean`, together
  with `icqAppendixFactor_lt_icqInflationFactor`). In `WidthBounds.lean`,
  `learnerConfWidth_le_two_mul_icqAppendixFactor` and
  `learnerConfWidth_le_two_mul_icqInflationFactor` prove Lemma 5 for both constants under the
  explicit `appendix.tex:117` condition $\delta \le 4 K \alpha^2 \exp(-(b - a)^2 / (2 \sigma^2))$,
  and `learnerConfWidth_le_two_mul_icqInflationFactor_of_hoeffding` proves that in the canonical
  Hoeffding regime $\sigma \ge (b - a) / 2$ and $\delta \in (0, 1]$, this condition holds
  automatically (`16 e^{-2} > 1 \ge \delta`).

## Source & Attribution

- **Title**: *ICQ: A Quantization Scheme for Best-Arm Identification Over Bit-Constrained Channels*
- **Author(s)**: Fathima Zarin Faizal, Adway Girish, Manjesh Kumar Hanawal, Nikhil Karamchandani
- **Copyright**: Copyright © 2023 Fathima Zarin Faizal, Adway Girish, Manjesh Kumar Hanawal, Nikhil Karamchandani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.00528 (`arXiv:2305.00528v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Foundations

All mathematical definitions, algorithms, lemmas, theorems, and formalizable remarks of
`arXiv:2305.00528v1` (Sections 3–5 and the Appendix) are formalized inside
`namespace Papers.arxiv_2305_00528` and proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with no external megatheorems or unproved conjecture
hypotheses:

- **Stochastic bandit model (`sections/setup.tex`)**: `StochasticBandit` models a $K$-arm
  stochastic bandit on a probability space `(Ω, P)` with independent arm-pull rewards supported in
  `[a, b]` and centered $\sigma^2$-subgaussian moment-generating-function bounds
  (`ProbabilityTheory.HasSubgaussianMGF`, matching Definition 5.2 of Lattimore and Szepesvári
  (2020) cited at `sections/algo.tex:60` and implying the two-sided tail bound of Footnote 1 via
  `StochasticBandit.measureReal_abs_reward_sub_armMean_gt_le`).
- **Midpoint interval quantizer & `ICQ-SE` / `SE` algorithms (`sections/algo.tex`)**: explicit
  $B$-bit binary codewords (`BitWord B := Fin B → Bool`), uniform $2^B$-bin midpoint encoder and
  decoder (`icqEnc`, `icqDec`), global nearest-midpoint optimality
  (`abs_icqDec_icqEnc_le_binMidpoint`), quantization error bound $(\beta - \alpha) / 2^{B + 1}$
  on $[\alpha, \beta]$ (`abs_icqDec_icqEnc_le_two_pow_succ`), recursive inflated confidence widths
  $U(i, \delta)$ (`learnerConfWidth`), and batched round-by-round learner/agent execution of
  `ICQ-SE` (Algorithms 1 and 2) and unquantized Successive Elimination (`SE`).
- **Concentration, optimal-arm retention & soundness (`sections/analysis.tex`,
  `sections/appendix.tex`)**: general confidence-inflation event reduction covering Remarks 1 and 2
  (`icq_deviation_subset_init_union_empirical`), per-arm bad-event inclusion (Lemma 2,
  `icq_badEvent_arm_subset_empirical`), empirical and learner union concentration bounds
  (eq. `(2)` and Lemma 3, `measureReal_empiricalBadEvent_le`, `measureReal_icqBadEvent_le`),
  high-probability retention of the unique optimal arm across all rounds (Theorem 4,
  `measureReal_bestArm_mem_icqActiveSet_ge`), and fixed-confidence best-arm identification
  soundness (`icqSE_isSoundBAIStrategy`, `se_isSoundBAIStrategy`).
- **Width-ratio inequality & sample/round/bit complexity (`sections/analysis.tex`,
  `sections/appendix.tex`)**: geometric width-ratio bound $U(i, \delta) \le 2 c\, U'(i, \delta)$
  (Lemma 5, `learnerConfWidth_le_two_mul_icqAppendixFactor`,
  `learnerConfWidth_le_two_mul_icqInflationFactor`, and unconditional Hoeffding specialization
  `learnerConfWidth_le_two_mul_icqInflationFactor_of_hoeffding`), Lambert $W_{-1}$ quantile
  inversion via `Real.lambertWLower`, and both explicit finite-$\delta$ and asymptotic
  $\delta \to 0^+$ (`Asymptotics.IsBigO`) complexity bounds for `SE` (Theorem 1,
  `se_terminates_and_sampleComplexity_le`, `se_sampleComplexity_isBigO`) and `ICQ-SE` (Theorem 6,
  `icqSE_terminates_and_complexity_le`, `icqSE_complexity_isBigO`).
- **Numerical simulation plots (`sections/simulations.tex`)**: Section 6 reports empirical Monte
  Carlo curves comparing `ICQ-SE`, `QuBan`, and `Fed-SEL` and contains no mathematical theorem
  statements. See `## Formalization Notes` for two statement discrepancies in Lemma 5 and Theorems 1 and 6
  repaired with concrete counterexamples in `Examples.lean`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2305_00528/Defs.lean` | `StochasticBandit`, `IsSoundBAIStrategy`, batch pull schedules (`cumPulls`, `expBatch`), $B$-bit codewords (`BitWord`), and midpoint quantizer (`icqEnc`, `icqDec`) |
| `Papers/arxiv_2305_00528/Algorithms.lean` | `empiricalMean`, `agentConfWidth`, `learnerConfWidth`, inflation factors (`icqInflationFactor`, `icqAppendixFactor`), and `ICQ-SE` / `SE` execution dynamics |
| `Papers/arxiv_2305_00528/Quantization.lean` | Nearest-midpoint optimality, $(\beta - \alpha) / 2^{B+1}$ error bound, Remarks 1–2, Lemma 2, and Lemma 3 |
| `Papers/arxiv_2305_00528/Soundness.lean` | Active-set nonemptiness, stopping-round API, Theorem 4, and `IsSoundBAIStrategy` for `ICQ-SE` and `SE` |
| `Papers/arxiv_2305_00528/WidthBounds.lean` | Closed-form expansion of $U(i, \delta)$, Lemma 5, Hoeffding corollary, and Lambert $W_{-1}$ threshold inversion |
| `Papers/arxiv_2305_00528/Complexity.lean` | Per-arm elimination accounting and explicit + asymptotic (`=O`) complexity bounds for `SE` (Theorem 1) and `ICQ-SE` (Theorem 6) |
| `Papers/arxiv_2305_00528/Examples.lean` | Concrete $3$-arm Bernoulli + $\mathrm{Uniform}([0, 1])$ product-measure bandit instantiating all main results, plus counterexamples for `## Formalization Notes` |
| `Papers/arxiv_2305_00528/` | Top-level umbrella re-exporting all modules above |
