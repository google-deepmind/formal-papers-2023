# Interpolation Learning With Minimum Description Length (`arXiv:2302.07263v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Naren Sarayu Manoj and Nathan Srebro, *Interpolation Learning With Minimum Description Length* (`arXiv:2302.07263v1`). All theorems, lemmas, corollaries, tightness constructions, non-vacuity witnesses, and formalization notes counterexamples are proved inside `namespace Papers.arxiv_2302_07263` strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Formalization Notes

This file documents literal statement discrepancies encountered while formalizing Naren Sarayu Manoj and Nathan Srebro, *Interpolation Learning With Minimum Description Length* (`arXiv:2302.07263v1`), together with the corresponding Lean 4 counterexamples (proved strictly under standard Lean axioms) and repaired formalizations inside `namespace Papers.arxiv_2302_07263`.

### 1. Conditional Independence vs. Input-Independent Flip Noise

- **Location**: `paper_results.tex`, lines 72–74 ( in `arXiv:2302.07263v1`).
- **Source statement**: After establishing  under `Y | X = h★(X) ⊕ Ber(L★)`, Corollary  writes:
  > *"And moreover, if the noise probability is independent of $X$, i.e. $Y \perp X \mid \mathsf{h}^\star(X)$, then more precisely $\lim_{m \to \infty} \mathbb{E}_{S \sim \mathcal{D}^m}[L(\mathsf{MDL}(S))] = \ell_{\mathrm{samp}}(L^\star) = 2 L^\star (1 - L^\star)$."*
- **Note**: The conditional independence condition $Y \perp X \mid h^\star(X)$ only constrains the conditional distribution of $Y$ given $X$ to depend on $X$ through $h^\star(X)$; it allows the flip probability $\mathbb{P}(Y \neq h^\star(X) \mid X)$ to differ between the two level sets $\{h^\star(X) = 0\}$ and $\{h^\star(X) = 1\}$, whereas $\mathrm{MDL}(S)$ still converges to the level-wise posterior-sampling error rather than $2 L^\star (1 - L^\star)$.
- **Formalized counterexample**: `Papers.arxiv_2302_07263.erratum_cor_limit_disproof` (`Papers/arxiv_2302_07263/ErrataCounterexamples.lean`, supported by `ErratumAsymmetricModel.lean` and `ErratumGatedBounds.lean`). On `asymmetricNoiseSource` (`X` i.i.d. uniform bits, `h★(x) = x 0`, deterministic `Y = false` when `x 0 = false`, and `Y ~ Ber(3/4)` when `x 0 = true`), `erratum_firstBitProg` is Bayes-optimal with `L★ = 1 / 8`, conditional independence `ProbabilityTheory.CondIndepFun` of `X` and `Y` given `h★(X)` holds, all standing consistency and quenched prefix-length hypotheses hold, yet `ruleError asymmetricNoiseSource mdlProgram → 3 / 16` instead of `ellSamp (1 / 8) = 7 / 32`.
- **Amended formalization**: `Papers.arxiv_2302_07263.cor_limit_random_label_noise` (`Papers/arxiv_2302_07263/MainResults.lean`) formalizes the intended hypothesis `HasRandomLabelNoise D (evalProgBool pStar) LStar` matching Theorem , under which `ruleError D mdlProgram → ellSamp LStar`.

### 2. Prefix-Free Additive Overhead in Short Hash Interpolation

- **Location**: `paper_interpolation.tex`, lines 33–47 and 105–112 ( in `arXiv:2302.07263v1`).
- **Source statement**: Claims that for every `m`-sample of distinct `b`-bit strings there exists a prefix-free interpolating program `p` of length
  $$|p| = m \cdot H\!\left(\frac{\sum_i y_i}{m}\right) + 3 \log_2 m + \log_2 b + O(1),$$
  and in the proof (line 111) adds `|GenHash| + |m| + |k| + |seed| + O(1)` without accounting for self-delimiting header bits needed to parse the variable-length seed (of length `r`) and the input length `b`.
- **Note**: In any prefix-free language `P : Set (List Bool)` (`IsPrefixFree P`) with any fixed evaluator `eval`, Kraft's inequality rules out a uniform `O(1)` additive bound above `m H(k / m) + 3 log₂ m + log₂ b` over all `m, b ≥ 1`. Indeed, for `m = 2`, `b = 2^n`, and `k = 1`, `m H(1/2) + 3 log₂ m + log₂ b = n + 5`; since an interpolating program must distinguish `2^{2^n}` hypotheses, at least `2^{n - 1}` distinct codewords of length `≤ n + K` would be required for every `n ≥ 1`, violating `∑_{p ∈ P} 2^{-|p|} ≤ 1`.
- **Formalized counterexamples**: `Papers.arxiv_2302_07263.erratum_no_const_overhead_prefix_free` and `Papers.arxiv_2302_07263.erratum_no_const_overhead_validOracleProg` (`Papers/arxiv_2302_07263/ErrataCounterexamples.lean`).
- **Amended formalization**: `Papers.arxiv_2302_07263.short_hash_table_refined` (`HashInterpolation.lean`) establishes the sharp prefix-free length bound with `3 log₂ m + 2 log₂ b + log₂ r + O(log log m + log log b + 1)`, and `Papers.arxiv_2302_07263.short_hash_table` weakens this to `m H(k / m) + C_short (log₂ m + log₂ b + 1)`. Every downstream theorem (`expected_mdlLength_le`, `agnostic_main`, `random_label_noise_main`, `cor_limit_agnostic`, `cor_limit_random_label_noise`) absorbs this `O(log₂ m + log₂ b + 1)` term without change.
- **Related proof typos**: `paper_interpolation.tex:79` writes `(1 - 2^{m H(α)})^{2^r}` (with a missing minus sign, correctly written as `1 - 2^{-m H(α)}` in line 83), and `paper_interpolation.tex:111` writes `H(m/k)` in place of `H(k/m)`.

### 3. Numerator Typo and Omitted Quantifier in Duplicate Removal

- **Location**: `appendix.tex`, lines 134–139 ( in `arXiv:2302.07263v1`).
- **Source statement**: States *"For any $K^-, k^+ \ge 0$ and $m > k^+ + k^-$:"*
  $$\bigl(m - (k^+ + k^-)\bigr) H\!\left(\frac{m - k^+}{m - (k^+ + k^-)}\right) \le m H\!\left(\frac{k}{m}\right).$$
- **Note**: The numerator on the left-hand side prints `m - k^+` instead of `k - k^+` (and `k`, together with `k ≤ m`, `k^+ ≤ k`, `k^- ≤ m - k`, is omitted from the binders; `K^-` is a capitalization typo for `k^-`). When `m = 4`, `k = 2`, `k^+ = 1`, `k^- = 1`, the deduplicated positive fraction is `(k - k^+) / (m - (k^+ + k^-)) = 1 / 2`, whereas the printed numerator `(m - k^+)` gives `3 / 2 ∉ [0, 1]`.
- **Formalized counterexample**: `Papers.arxiv_2302_07263.erratum_removing_duplicates_printed_numerator` (`Papers/arxiv_2302_07263/ErrataCounterexamples.lean`).
- **Amended formalization**: `Papers.arxiv_2302_07263.removing_duplicates_entropy_le` (`Papers/arxiv_2302_07263/InfoTheoryBounds.lean`), which directly supports `expected_mdlLength_le` (`HashInterpolation.lean`).

### 4. Minor Typographical Notes

- **`paper_generalization.tex:86` (Tightness of Agnostic Generalization Guarantee)**: Writes `log(1 - α)` (which is negative for `0 < α ≤ 1/2`) in place of `-log(1 - α)` in `O(m log(1 - α) + log m)`, in the asymptotic bound `log(1 - α) + o(1)`, and in `1 - 2^{log(1 - α)}`. `Papers.arxiv_2302_07263.agnostic_gen_mi_tight` (`AgnosticTightness.lean`) proves the positive limits `-Real.logb 2 (1 - α)` and `1 - 2 ^ (-(-Real.logb 2 (1 - α))) = α`.
- **`paper_generalization.tex:147`**: Prints `|L̃ - L̃|` instead of `|L̃ - L⋆|` in `(1 - 2 L⋆)|L̃ - L⋆| ≤ |L̃ - L⋆|`; formalized cleanly in `abs_ruleError_sub_ellSamp_le` (`GeneralizationBounds.lean`).
- **`paper_interpolation.tex:166`**: Prints `x_1 = x_2` with `ϕ(x_1) ≠ ϕ(x_2)` instead of `x_1 ≠ x_2` with `ϕ(x_1) = ϕ(x_2)`, and `2^N < 2^b` (`N < b`); formalized cleanly in `exists_pair_no_short_interpolator` (`HashInterpolation.lean`).
- **`appendix.tex:75, 112`**: Line 75 writes `\ln(2) < 0` in the proof of Lemma  (actually `\ln(2) > 0`, making `(1 - a) ln 2 ≤ ln 2` and hence `g'(a) ≥ 0`), and line 112 drops `α + D_KL(α || β)` before `\sqrt{2 α D_KL(α || β)} + 2 D_KL(α || β)`; `ag_uc_bound` and `strong_pinsker` (`InfoTheoryBounds.lean`) formalize the valid proofs.

## Source & Attribution

- **Title**: *Interpolation Learning With Minimum Description Length*
- **Author(s)**: Naren Sarayu Manoj, Nathan Srebro
- **Copyright**: Copyright © 2023 Naren Sarayu Manoj, Nathan Srebro (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.07263 (`arXiv:2302.07263v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Source Notes

- **Formalized scope**: Every compiled definition, lemma, theorem, and corollary of `arXiv:2302.07263v1` (Sections 2–4 and Appendix A), together with the disambiguation prefix-length lower bound (`paper_interpolation.tex:166`), the agnostic generalization tightness construction (`paper_generalization.tex:86`), the two-regime mixture tightness construction (`paper_tightness.tex:12`), the uniform bit-sequence quenched prefix-length bound (`paper_results.tex:90`), and concrete intended-domain non-vacuity witnesses (`MainResults.lean`).
- **Formalization notes (counterexamples & repairs)**: Three literal discrepancies in `arXiv:2302.07263v1`—namely (1) `Y ⟂ X | h*(X)` vs. independent random label noise in  (`paper_results.tex:72-74`), (2) `O(1)` additive prefix-free coding overhead over `3 log₂ m + log₂ b` in  (`paper_interpolation.tex:44, 105-112`), and (3) the printed numerator `m - k⁺` in  (`appendix.tex:134-139`)—have formal counterexamples in `ErrataCounterexamples.lean` and amended formulations in `MainResults.lean`, `HashInterpolation.lean`, and `InfoTheoryBounds.lean`. See `## Formalization Notes` for exact citations, statements, and minor typographical notes.
- **Informal discussion outside formal claims**: The informal min-entropy rate remarks for general sub-linear rates in Section 2 (`paper_results.tex:91-96`), the empirical/illustrative curve figure (`paper_results.tex:2-16`, whose plotted functions `1/2`, `ellAg`, `ellSamp`, and identity `p` are formally compared in `InfoTheoryBounds.lean`), and the open questions/conjectures in Section 5 (`paper_tightness.tex:14-30`, such as computable-posterior KL convergence and `MinRuntime`/`MinNetwork`) are not formalized as standalone claims beyond the exact theorems above.

## Module Map

- [`Papers/arxiv_2302_07263/`](Papers/arxiv_2302_07263/) — Root export module re-exporting all 12 submodules.
- [`InfoTheoryBounds.lean`](Papers/arxiv_2302_07263/InfoTheoryBounds.lean) — Base-2 binary entropy `binEntropyBits`, error curves `ellAg` and `ellSamp`, curve ordering (`lt_ellSamp_lt_ellAg_lt_half`), `ag_uc_bound`, `strong_pinsker`, repaired `removing_duplicates_entropy_le`, `mutual_info_chain`, `kl_conditional_bound`, `mutual_info_add`, `sum_mutualInfoRV_coord_le`, and Shannon source coding (`shannonEntropy_div_log_two_le_expected_length`).
- [`OracleLanguage.lean`](Papers/arxiv_2302_07263/OracleLanguage.lean) — Prefix-free universal oracle language `ValidOracleProg` built on `Nat.Partrec.Code` and `List Bool`, prefix-bounded evaluation `evalOracleProg` / `evalProgBool`, cylinder-set measurability, `xorProg`, `ComputableIn` / `TauCeti.Oracle.Single.Code` simulation bridges, and measurable shortest interpolating selector `mdlProgram` / `mdlLength`.
- [`LearningSetup.lean`](Papers/arxiv_2302_07263/LearningSetup.lean) — `iidSampleMeasure`, `trainError`, `Interpolates`, `IsInterpolatingRule`, `popError`, `ruleError`, `LabelConsistent`, `NonAtomicMarginal`, `SampleConsistent`, `disambigPrefixLen`, `quenchedPrefixLen`, `HasRandomLabelNoise`, and `IsBayesPredictor`.
- [`HashInterpolation.lean`](Papers/arxiv_2302_07263/HashInterpolation.lean) — Probabilistic-method seeded hash families (`hash_table_exists`), computable lexicographic evaluator `genHashEval`, repaired prefix-free bounds (`short_hash_table_refined`, `short_hash_table`), `expected_mdlLength_le`, and disambiguation prefix-length tightness (`exists_pair_no_short_interpolator`).
- [`GeneralizationBounds.lean`](Papers/arxiv_2302_07263/GeneralizationBounds.lean) — Strict sub-unity error (`ruleError_lt_one_of_isInterpolatingRule`), `agnostic_gen_mi`, `ruleError_le_one_sub_two_rpow`, `condMutualInfoRV_label_eq_binEntropy`, `binaryKL_le_mutualInfoRV_input`, `mutual_info_uc_kl`, `abs_ruleError_sub_ellSamp_le`, and `mutual_info_uc_error`.
- [`MainResults.lean`](Papers/arxiv_2302_07263/MainResults.lean) — `agnostic_main`, `agnostic_main_nonAtomic`, `random_label_noise_main`, `random_label_noise_main_nonAtomic`, `bayesError`, `cor_limit_agnostic`, repaired `cor_limit_random_label_noise`, `exists_two_regime_error_params`, `uniformBitSeqMeasure` / `noisyUniformSource` prefix-length limits, and intended-domain non-vacuity witness `joint_nonvacuity_noisyUniform`.
- [`ErratumAsymmetricModel.lean`](Papers/arxiv_2302_07263/ErratumAsymmetricModel.lean) — Asymmetric-noise distribution `asymmetricNoiseSource` and `erratum_firstBitProg` satisfying `Y ⟂ X | h★(X)` while violating uniform label-flip independence.
- [`ErratumGatedBounds.lean`](Papers/arxiv_2302_07263/ErratumGatedBounds.lean) — Gated oracle wrapper and `erratum_limsup_expected_mdlLength_div` upper bound on `E[mdlLength S] / m` under `asymmetricNoiseSource`.
- [`ErrataCounterexamples.lean`](Papers/arxiv_2302_07263/ErrataCounterexamples.lean) — Standard-Lean-axioms counterexamples `erratum_cor_limit_disproof`, `erratum_no_const_overhead_prefix_free`, `erratum_no_const_overhead_validOracleProg`, and `erratum_removing_duplicates_printed_numerator`.
- [`TwoRegimeModel.lean`](Papers/arxiv_2302_07263/TwoRegimeModel.lean) — Two-regime mixture source `twoRegimeSource α β` (`paper_tightness.tex:12`) with `X 0 ~ Ber(α)`, uniform remaining bits, deterministic `Y = X 1` on `X 0 = false`, `Y ~ Ber(β)` on `X 0 = true`, and Bayes error `α * β`.
- [`TwoRegimeTightness.lean`](Papers/arxiv_2302_07263/TwoRegimeTightness.lean) — KL lower bound, gated description-length upper bound, and asymptotic convergence `tendsto_ruleError_twoRegimeSource` and `exists_two_regime_source_tendsto` establishing tightness across `[LStar, ellSamp LStar]`.
- [`AgnosticTightness.lean`](Papers/arxiv_2302_07263/AgnosticTightness.lean) — Probabilistic-method biased hash-table rule `biasedHashRule` on `zeroUniformSource` establishing tightness of `agnostic_gen_mi` (`agnostic_gen_mi_tight`, `paper_generalization.tex:86`).

## Source Correspondence

| Source item (`arXiv:2302.07263v1`) | Lean declaration(s) |
|:--- |:--- |
|  (`paper_results.tex:24-26`) | `LabelConsistent`, `NonAtomicMarginal`, `NonAtomicMarginal.labelConsistent` |
|  (`paper_results.tex:29-37`) | `Disambiguates`, `disambigPrefixLen`, `quenchedPrefixLen`, `logb_quenchedPrefixLen_le_logb_expectation` |
|  (`paper_results.tex:41-49`) | `agnostic_main_for_prog`, `agnostic_main`, `agnostic_main_nonAtomic` |
|  (`paper_results.tex:53-65`) | `random_label_noise_main`, `random_label_noise_main_nonAtomic` |
|  (`paper_results.tex:69-75`) | `cor_limit_agnostic`, `cor_limit_random_label_noise` (repaired), `erratum_cor_limit_disproof` |
| Uniform min-entropy quenched bound (`paper_results.tex:90`) | `measure_disambigPrefixLen_gt_le`, `tendsto_logb_quenchedPrefixLen_div_of_fst_uniform` |
|  (`paper_interpolation.tex:33-47`) | `short_hash_table_refined`, `short_hash_table`, `erratum_no_const_overhead_validOracleProg` |
|  (`paper_interpolation.tex:51-62`) | `mdlLength_le_of_sampleConsistent`, `expected_mdlLength_le`, `expected_mdlLength_le_ciInf` |
|  (`paper_interpolation.tex:66-75`) | `hashSeedLen`, `hash_table_exists` |
| Prefix-length tightness (`paper_interpolation.tex:166`) | `exists_pair_no_short_interpolator` |
|  (`paper_generalization.tex:7-13`) | `agnostic_gen_mi`, `ruleError_le_one_sub_two_rpow` |
| Tightness of agnostic guarantee (`paper_generalization.tex:86`) | `biasedHashRule`, `tendsto_ruleError_biasedHashRule`, `agnostic_gen_mi_tight` |
|  (`paper_generalization.tex:91-101`) | `mutual_info_uc_kl`, `abs_ruleError_sub_ellSamp_le`, `mutual_info_uc_error` |
| Two-regime mixture tightness (`paper_tightness.tex:12`) | `twoRegimeSource`, `bayesError_twoRegimeSource`, `tendsto_ruleError_twoRegimeSource`, `exists_two_regime_source_tendsto` |
|  (`appendix.tex:6-12`) | `mutual_info_chain` |
|  (`appendix.tex:14-20`) | `kl_conditional_bound`, `kl_conditional_bound_toReal` |
|  (`appendix.tex:45-50`) | `mutual_info_add`, `sum_mutualInfoRV_coord_le` |
|  (`appendix.tex:61-67`) | `ag_uc_bound`, `ag_uc_bound_of_le` |
|  (`appendix.tex:87-90`) | `strong_pinsker`, `strong_pinsker_ennreal` |
|  (`appendix.tex:134-139`) | `removing_duplicates_entropy_le` (repaired), `erratum_removing_duplicates_printed_numerator` |
| Source coding bound (`paper_generalization.tex:20`) | `shannonEntropy_le_expected_length`, `shannonEntropy_div_log_two_le_expected_length` |
