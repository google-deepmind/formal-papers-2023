# Unveiling the Unseen Potential of Graph Learning through MLPs (`arXiv:2311.11759v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical results of Yong-Min Shin and Won-Yong Shin, *Unveiling the Unseen Potential of Graph Learning through MLPs: Effective Graph Learners Using Propagation-Embracing MLPs* (`arXiv:2311.11759v1`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Source: Yong-Min Shin and Won-Yong Shin, *Unveiling the Unseen Potential of Graph Learning through MLPs: Effective Graph Learners Using Propagation-Embracing MLPs*, `arXiv:2311.11759v1` (`main.tex`).

The notes below record two minor boundary and approximation discrepancies encountered while formalizing Section 7 and Appendices A–B under standard Lean axioms. All referenced counterexamples and amended statements compile in `Papers.arxiv_2311_11759`.

---

### 1. Left-Endpoint Ties in Theorem 2 and Corollary 3

- **Source location**:
  - Section 7, Theorem 2 (`\label{theorem:smoothingcorrectionwitherror}`, Equation (9) `\label{equation:smoothingcorrectionwitherror}`, `main.tex` lines 779–787), and Appendix A proof (Equation (A.10), `main.tex` lines 978–983).
  - Appendix B, Corollary 3 (`\label{corollary:appendix}`, Equation (B.1), `main.tex` lines 995–1002), and proof (Equations (B.3)–(B.4), `main.tex` lines 1010–1021).
- **Standing assumptions in the source**:
  - Finite loopless undirected $d$-regular graph $G$ ($d > 0$, $|\mathcal{Y}| \ge 2$) with uniform node homophily $h \in [0, 1]$ (`main.tex` line 771), teacher true-class confidence $p \in (1/|\mathcal{Y}|, 1]$ (`main.tex` lines 771, 932), target-node true-class probability $q \in (0, 1/|\mathcal{Y}|)$ (`main.tex` line 777), propagation strength $\gamma \in (0, 1)$, and teacher error ratio $\epsilon \in (0, 1)$ in Theorem 2 (or $\epsilon = 0$ in Corollary 3).
- **Note**:
  - Both proofs establish post-propagation correction via the strict inequality $\beta_{q,\epsilon} > \beta'_{q,\epsilon}$ (resp. $\beta_q > \beta'_q$), obtaining strict lower inequalities $q > \frac{1}{|\mathcal{Y}|} - \frac{\gamma}{1-\gamma}(C - b(\epsilon))$ in Equation (A.10) (`main.tex` lines 979–982) and $q > \frac{1}{|\mathcal{Y}|} - \frac{\gamma}{1-\gamma} C$ in Equation (B.4) (`\label{equation:qwithgoodteacher}`, `main.tex` lines 1016–1019) via the conservative approximation $\frac{|\mathcal{Y}|-2}{|\mathcal{Y}|-1} \le 1$, where $C = (1 + \frac{1}{|\mathcal{Y}|})hp - \frac{h+p}{|\mathcal{Y}|}$ and $b(\epsilon) = (C + \frac{hp}{|\mathcal{Y}|})\epsilon$. However, Equation (9) and Equation (B.1) (`main.tex` lines 998–1000) transcribe this condition with a closed left bracket:
    $$q \in \left[\max\!\left(0, \frac{1}{|\mathcal{Y}|} - \frac{\gamma}{1-\gamma}(C - b(\epsilon))\right), \frac{1}{|\mathcal{Y}|}\right].$$
  - By `exact_margin_sub_approx_margin` (`SelfCorrection.lean`), the difference between the exact post-propagation margin $(1 - \frac{|\mathcal{Y}|}{|\mathcal{Y}|-1}\epsilon)\frac{|\mathcal{Y}|}{|\mathcal{Y}|-1}(h - \frac{1}{|\mathcal{Y}|})(p - \frac{1}{|\mathcal{Y}|})$ and the approximate margin $C - b(\epsilon)$ equals
    $$\frac{(|\mathcal{Y}| - 1)(1 - \epsilon)(1 - h)(1 - p) + \epsilon\big((|\mathcal{Y}|p - 1)(1 - h) + (|\mathcal{Y}|h - 1)(1 - p) + (1 - h)(1 - p)\big)}{|\mathcal{Y}|(|\mathcal{Y}| - 1)^2} \ge 0.$$
    Whenever $(1 - h)(1 - p) > 0$ (for $\epsilon = 0$) or $h < 1 \vee p < 1$ (for $0 < \epsilon < 1$), this gap is strictly positive, so the closed left endpoint strictly exceeds the exact threshold and is indeed corrected. At the boundary $p = 1$ (one-hot teacher predictions outside $v_*$) in Corollary 3, or at $h = p = 1$ in Theorem 2, the approximation gap vanishes identically; if $\frac{1}{|\mathcal{Y}|} - \frac{\gamma}{1-\gamma}(C - b(\epsilon)) > 0$, choosing $q$ equal to the left endpoint produces an exact post-propagation tie $\beta_{q,\epsilon} = \beta'_{q,\epsilon}$ across all classes rather than strict argmax correction.
- **Compiling counterexamples (`Examples.lean`)**:
  - `Papers.arxiv_2311_11759.counterexample_corollary3_left_endpoint`: on the connected $4$-regular $3$-class rook graph $K_3 \square K_3$ ($9$ vertices, $h = 1/2 \in (1/3, 1)$, $p = 1$, $\gamma = 1/2$), setting $q = 1/6 \in (0, 1/3)$ equals the left endpoint $\frac{1}{3} - 1 \cdot \frac{1}{6} = \frac{1}{6}$ of $[\max(0, \frac{1}{|\mathcal{Y}|} - \frac{\gamma}{1-\gamma}C), \frac{1}{|\mathcal{Y}|}]$ and yields $\beta_q = \beta'_q = 1/3$ ($\neg \mathrm{IsCorrectedAt}$).
  - `Papers.arxiv_2311_11759.counterexample_theorem2_left_endpoint`: on a $3$-regular $2$-class uniform homophilous graph ($16$ vertices, $h = 1$, $p = 1$, $\epsilon = 1/3 < \mathrm{maxErrorTolerance}(2, 1) = 1/2$, with $5 = \epsilon(|\mathcal{V}| - 1)$ wrong teacher predictions outside $v_*$ and $\gamma = 1/2$), setting $q = 1/3 \in (0, 1/2)$ equals the left endpoint of $[\max(0, \frac{1}{|\mathcal{Y}|} - \frac{\gamma}{1-\gamma}(C - b(\epsilon))), \frac{1}{|\mathcal{Y}|}]$ and yields $\beta_{q,\epsilon} = \beta'_{q,\epsilon} = 1/2$ ($\neg \mathrm{IsCorrectedAt}$).
- **Formalized resolution (`SelfCorrection.lean`)**:
  - Unconditional half-open interval theorems matching Equations (A.10) and (B.4) without extra hypotheses on $h$ or $p$: `self_correction_with_error_open_left`, `self_correction_expected_with_error_open_left`, and `self_correction_single_error_open_left`.
  - Closed-interval theorems under the sharp non-tie condition ($h < 1 \vee p < 1$ or negative threshold for $0 < \epsilon < 1$; $h < 1 \wedge p < 1$ or negative threshold for $\epsilon = 0$): `self_correction_with_error`, `self_correction_expected_with_error`, and `self_correction_single_error`, together with the exact characterization `isCorrectedAt_pdStep_iff_exact`.

---

### 2. Approximate vs. Exact Acceptable Error Bound in Equation (10)

- **Source location**:
  - Section 7, Equation (10) (`main.tex` lines 792–796): *"the acceptable amount of error such that corrections via propagation are possible is upper-bounded by $\epsilon < \frac{|\mathcal{Y}|h - 1}{(|\mathcal{Y}| + 1)h - 1}$, which monotonically increases with $h \in (1/|\mathcal{Y}|, 1]$."*
- **Note**:
  - Solving $C - b(\epsilon) > 0$ at $p = 1$ gives $\epsilon < \frac{|\mathcal{Y}|h - 1}{(|\mathcal{Y}| + 1)h - 1} = \mathrm{maxErrorTolerance}(|\mathcal{Y}|, h)$, which is the sharp upper bound on $\epsilon$ for the *approximate* Theorem 2 margin $C - b(\epsilon)$ to be positive (`approx_margin_pos_at_p_one_iff`, `lt_maxErrorTolerance_of_approx_margin_pos`).
  - However, because $C - b(\epsilon)$ is a conservative lower bound on the exact post-propagation margin $(1 - \frac{|\mathcal{Y}|}{|\mathcal{Y}|-1}\epsilon) C_{\mathrm{exact}}$, actual one-step P&D self-correction from an initially misclassified $q \in (0, 1/|\mathcal{Y}|)$ remains achievable whenever $(1 - \frac{|\mathcal{Y}|}{|\mathcal{Y}|-1}\epsilon) C_{\mathrm{exact}} > 0$, i.e., up to the strictly larger bound $\epsilon < \frac{|\mathcal{Y}| - 1}{|\mathcal{Y}|}$ whenever $1/|\mathcal{Y}| < h < 1$ and $1/|\mathcal{Y}| < p \le 1$.
- **Compiling counterexample (`Examples.lean`)**:
  - `Papers.arxiv_2311_11759.counterexample_eq10_beyond_approx_bound`: on a connected $15$-regular $2$-class uniform homophilous graph ($28$ vertices, $h = 3/5 \in (1/2, 1)$, $p = 9/10$, $\gamma = 1/2$, $q = 99/200 \in (0, 1/2)$) with $9 = \epsilon(|\mathcal{V}| - 1)$ incorrect teacher predictions ($\epsilon = 1/3$), the error rate strictly exceeds Equation (10)'s bound ($\mathrm{maxErrorTolerance}(2, 3/5) = 1/4 < 1/3 = \epsilon$), yet $(0, 0)$ is initially misclassified and becomes strictly corrected after one step of P&D propagation.
- **Formalized resolution (`SelfCorrection.lean`)**:
  - Formalizes both the approximate-margin upper bound and its strict homophily monotonicity on $(1/|\mathcal{Y}|, 1]$ (`maxErrorTolerance`, `approx_margin_pos_at_p_one_iff`, `lt_maxErrorTolerance_of_approx_margin_pos`, `strictMonoOn_maxErrorTolerance`) and the sharp exact-margin upper bound (`exactMaxErrorTolerance`, `maxErrorTolerance_lt_exactMaxErrorTolerance`, `exact_margin_pos_iff_lt_exactMaxErrorTolerance`).

## Source & Attribution

- **Title**: *Unveiling the Unseen Potential of Graph Learning through MLPs: Effective Graph Learners Using Propagation-Embracing MLPs*
- **Author(s)**: Yong-Min Shin, Won-Yong Shin
- **Copyright**: Copyright © 2023 Yong-Min Shin, Won-Yong Shin (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.11759 (`arXiv:2311.11759v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: All declarations reside in `namespace Papers.arxiv_2311_11759`.
- **Canonical shared carriers**: Built on `SimpleGraph V`, `SimpleGraph.adjMatrix`, `SimpleGraph.IsRegularOfDegree`, `SimpleGraph.Connected`, `SimpleGraph.normSymmAdjMatrix`, `SimpleGraph.normLapMatrix`, `Finset.softmax`, `Finset.IsSimplexWeightOn`, `InformationTheory.discreteKLDiv`, and Mathlib's `Matrix.Norms.Frobenius` and `Matrix.PosDef`.
- **Formalized vs. empirical sections**: Formalizes all mathematical definitions, propagation recurrences, distillation losses, optimization theorems, homophily propagation derivations, and self-correction theorems across Sections 3.1–3.2, 4.1–4.2, 6.2, 6.4, 7, Appendix A, and Appendix B of `arXiv:2311.11759v1`. Empirical node-classification accuracy tables, hyperparameter sweeps, and training curves on benchmark datasets in Sections 5, 6.1, 6.3, and 6.5 are experimental evaluations rather than mathematical propositions.
- **Formalization notes**: Two minor boundary and approximation discrepancies in Section 7 and Appendix B (left-endpoint ties when $p = 1$ or $h = p = 1$, and approximate vs. exact error tolerance in Equation (10)) are documented with compiling genuine-graph counterexamples and sharp companion theorems in `## Formalization Notes`.

## Module Map

| Module | Source Coverage (`arXiv:2311.11759v1`) | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2311_11759/Defs.lean` | Sections 3.1–3.2 (Eq. (1) `\label{eq:distillloss}`), 4.1 (Eqs. (2)–(3) `\label{eq:originalppr}`), 4.2 (Eqs. (4)–(6) `\label{equation:labelpropagation}`), 6.4 | `oneHotLabelMatrix`, `softmaxRows`, `crossEntropyVec`, `klDivRows`, `distillLoss`, `ppnpOperator`, `ppnpProp`, `invKdOperator`, `invKdProp`, `invKdLoss`, `pdStepMatrix`, `pdStep`, `pdProp`, `pdProp_eq_pow`, `pdLoss`, `pdFixStep`, `pdFixProp`, `pdFixLoss`, `convLoss` |
| `Papers/arxiv_2311_11759/GraphSignalDenoising.lean` | Section 6.2, Theorem 1 (`\label{theorem:originalgraphsignaldenoising}`, Eq. (7) `\label{ep:graphsignaldenoisingobjective}`) | `gsdObjective`, `gsdObjective_sub_min`, `ppnpProp_minimizes_gsdObjective`, `ppnpProp_unique_minimizer_gsdObjective`, `setOf_isMin_gsdObjective`, `posDef_invKdOperator`, `trace_normLap_eq_half_sum_edges` |
| `Papers/arxiv_2311_11759/HomophilyPropagation.lean` | Section 7 setup & Appendix A (`\label{section:SupplHomophily}`, Eqs. (A.2)–(A.9) `\label{eq:naivelp}`) | `uniformSoftLabelMatrix`, `IsUniformHomophilousGraph`, `adjAddOne_mul_oneHotLabel_apply`, `unnormProp_mul_oneHotLabel_apply`, `pdStep_oneHotLabel_apply`, `cleanBeta`, `cleanBetaPrime`, `pdStep_uniformSoftLabel_apply`, `betaQEps`, `betaPrimeQEps`, `HasGroupPredictionDecomposition`, `expectedImperfectSoftLabelMatrix`, `IsImperfectTeacherAt`, `pdStep_imperfect_true_apply`, `pdStep_imperfect_other_apply` |
| `Papers/arxiv_2311_11759/SelfCorrection.lean` | Section 7 Theorem 2 (`\label{theorem:smoothingcorrectionwitherror}`, Eq. (9) `\label{equation:smoothingcorrectionwitherror}`), Eq. (10), Appendix A Eq. (A.10), Appendix B Corollary 3 (`\label{corollary:appendix}`, Eqs. (B.1), (B.3)–(B.4)) | `IsCorrectedAt`, `isCorrectedAt_pdStep_iff_exact`, `exact_margin_sub_approx_margin`, `self_correction_with_error_open_left`, `self_correction_with_error`, `self_correction_expected_with_error_open_left`, `self_correction_expected_with_error`, `self_correction_single_error_open_left`, `self_correction_single_error`, `strictMono_exact_threshold_eps`, `strictMono_approx_threshold_eps`, `maxErrorTolerance`, `approx_margin_pos_at_p_one_iff`, `lt_maxErrorTolerance_of_approx_margin_pos`, `strictMonoOn_maxErrorTolerance`, `exactMaxErrorTolerance`, `exact_margin_pos_iff_lt_exactMaxErrorTolerance` |
| `Papers/arxiv_2311_11759/Examples.lean` | Non-vacuity witnesses & `## Formalization Notes` boundary counterexamples | `exists_k3_gsd_strict_smoothing`, `circulantBlockGraph`, `rookHomophilousGraph`, `exists_connected_single_error_self_correction`, `exists_connected_imperfect_teacher_self_correction`, `counterexample_corollary3_left_endpoint`, `counterexample_theorem2_left_endpoint`, `counterexample_eq10_beyond_approx_bound` |
| `Papers/arxiv_2311_11759/` | Umbrella export module | Re-exports all five modules above |
