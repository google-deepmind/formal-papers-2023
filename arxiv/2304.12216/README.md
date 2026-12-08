# Generalization Error of Multi-Round Federated Learning SGD (`arXiv:2304.12216`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record three mathematical discrepancies identified in Romain Chor, Milad Sefidgaran, and Abdellatif Zaidi, *"More Communication Does Not Result in Smaller Generalization Error in Federated Learning"* (`arXiv:2304.12216v2`, CC BY 4.0), together with compiling Lean 4 counterexamples in `Papers/arxiv_2304_12216/Errata.lean` and amended statements in `Papers/arxiv_2304_12216/TwoRoundsAndOneShot.lean` and `Papers/arxiv_2304_12216/MultiRounds.lean`.

### 1. Missing `1 / K` Aggregation Factor in Lemma 3

- **Source location (`arXiv:2304.12216v2`)**: Section IV-A, Lemma 3, Eq. (14), and Appendix A.2 (Proof of Lemma 3).
- **Note**: In Appendix A.2, replacing a single sample $Z_k^{(i)}$ ($i \in [\tau]$) in round $1$ leaves $W_{j \setminus k, i}^{(1,\tau)} = W_j^{(1,\tau)}$ for all $j \neq k$, so the difference of aggregated models is
  $$\overline{W}_{\setminus k, i}^{(1)} - \overline{W}^{(1)} = \frac{1}{K}\left(W_{k \setminus i}^{(1,\tau)} - W_k^{(1,\tau)}\right),$$
  carrying a factor of $1/K$ from the server average. Lemma 3 and Appendix A.2 omit this factor of $1/K$, stating $\frac{1}{\tau}\sum_{i=1}^\tau \mathbb{E}[\langle g_k^{(i)}, \overline{W}_{\setminus k,i}^{(1)} - \overline{W}^{(1)} \rangle] = \mathbb{E}_{S_{k,1}}[\operatorname{gen}(S_{k,1}, W_k^{(1,\tau)})]$ instead of $\frac{1}{K}\mathbb{E}_{S_{k,1}}[\operatorname{gen}(S_{k,1}, W_k^{(1,\tau)})]$.
- **Lean counterexample**: `Papers.arxiv_2304_12216.erratum_lemma_term_A_counterexample` (`Papers/arxiv_2304_12216/Errata.lean`), instantiated on `EuclideanSpace ℝ (Fin 1)` with potential $F(w) = \frac{1}{2}\|w\|^2$ (`1`-smooth, strictly convex), symmetric Rademacher distribution $\mu = \frac{1}{2}\delta_{-e_0} + \frac{1}{2}\delta_{e_0}$, $K = 2$, $R = 2$, $\tau = 1$, $\eta \equiv 1$, and $w_0 = 0$: the LHS of Lemma 3 evaluates to `1 / 2`, whereas the unscaled RHS evaluates to `1`.
- **Amended formalization**: `Papers.arxiv_2304_12216.round_zero_client_loo_eq` and `Papers.arxiv_2304_12216.termA_eq_div_K` (`Papers/arxiv_2304_12216/TwoRoundsAndOneShot.lean`).

### 2. Untrained Round-1 Reference Model in Theorem 1(i)

- **Source location (`arXiv:2304.12216v2`)**: Section II-B, Theorem 1, item `(i)`.
- **Note**: Item `(i)` defines the reference model $\mathcal{A}'(r-1, S_{k,r}) := \mathbb{E}[\mathrm{SGD}(r-1, S_{k,r})]$ for $r \ge 2$ as the output of centralized SGD on $S_{k,r}$ initialized at $\overline{W}^{(r-1)}$, but sets $\mathrm{SGD}(0, S_{k,1}) := W_k^{(1,0)}$ (the untrained initialization prior to local steps on $S_{k,1}$) for $r = 1$. In Lemma 3 / Appendix A.2 and Corollary 1, the $r = 1$ term is instead the generalization error of the trained round-1 local model $W_k^{(1,\tau)} = \mathrm{SGD}(W_k^{(1,0)}, S_{k,1})$. Setting $\mathrm{SGD}(0, S_{k,1}) := W_k^{(1,0)}$ makes the $r = 1$ term vanish identically since $W_k^{(1,0)}$ is independent of $S_{k,1}$.
- **Lean counterexample**: `Papers.arxiv_2304_12216.erratum_th_multi_rounds_round1_init_counterexample` (`Papers/arxiv_2304_12216/Errata.lean`), instantiated on `EuclideanSpace ℝ (Fin 1)` with $F(w) = \frac{1}{2}\|w\|^2$, Rademacher distribution $\mu$, $K = 1$, $R = 1$, $\tau = 1$, $\eta \equiv 1$, and $w_0 = 0$: the literal Theorem 1 RHS evaluates to `0`, whereas the true expected generalization error is `1 > 0`.
- **Amended formalization**: `Papers.arxiv_2304_12216.avgRoundSgd` (`Papers/arxiv_2304_12216/Defs.lean`) defines $\mathcal{A}'(r-1, S_{k,r})$ uniformly for all $r \in \{1, \dots, R\}$ as $\mathbb{E}[\mathrm{SGD}(W_k^{(r,0)}, S_{k,r})]$ (which equals $W_k^{(1,\tau)}$ at $r = 1$), used in `Papers.arxiv_2304_12216.th_multi_rounds` (`Papers/arxiv_2304_12216/MultiRounds.lean`).

### 3. Omitted Inter-Round Amplification Factor in `b_{r+1}` of Theorem 1(iii)

- **Source location (`arXiv:2304.12216v2`)**: Section II-B, Theorem 1, item `(iii)`, and Section IV-B, item `(iii)`.
- **Note**: When a sample in round $r$ is perturbed, the resulting perturbation $\Delta^{(r)} := \overline{W}_{\setminus k, i}^{(r)} - \overline{W}^{(r)}$ propagates through each intermediate round $u \in \{r+1, \dots, q-1\}$ via $\tau$ local gradient steps before entering round $q$'s local iterates. By $L$-smoothness, each intermediate round $u$ amplifies the iterate perturbation norm by at most $\prod_{h=1}^{\tau}(1 + L\eta_{u,h})$, yielding the cumulative coefficient
  $$b_{r+1}^{\mathrm{rep}} := \sum_{q=r+1}^{R} \left(\prod_{u=r+1}^{q-1} \prod_{h=1}^{\tau} (1 + L\eta_{u,h})\right) \left(\sum_{t=1}^{\tau} \eta_{q,t} \prod_{h=1}^{t-1} (1 + L\eta_{q,h})\right).$$
  The source omits the inter-round product $\prod_{u=r+1}^{q-1} \prod_{h=1}^{\tau}(1 + L\eta_{u,h})$, writing $b_{r+1} := \sum_{q=r+1}^R \sum_{t=1}^\tau \eta_{q,t}\prod_{h=1}^{t-1}(1 + L\eta_{q,h})$ (`paperUnamplifiedCoeff`), which underestimates the bound whenever $R \ge 3$ and $1 + L\eta_{u,h} > 1$.
- **Lean counterexample**: `Papers.arxiv_2304_12216.erratum_th_multi_rounds_b_factor_counterexample` (`Papers/arxiv_2304_12216/Errata.lean`), instantiated on `EuclideanSpace ℝ (Fin 1)` with $F(w) = \frac{1}{2}\|w\|^2$ ($L = 1$), Rademacher distribution $\mu$, $K = 1$, $R = 3$, $\tau = 1$, $\eta \equiv 7$, and $w_0 = 0$: even with the repaired round-1 SGD output, the Theorem 1 RHS using `paperUnamplifiedCoeff` equals `56`, whereas the true expected generalization error is `217 / 3` (`56 < 217 / 3`).
- **Amended formalization**: `Papers.arxiv_2304_12216.repairedMultiRoundCoeff` and `Papers.arxiv_2304_12216.th_multi_rounds` (`Papers/arxiv_2304_12216/MultiRounds.lean`).

## Source & Attribution

- **Title**: *More Communication Does Not Result in Smaller Generalization Error in Federated Learning*
- **Author(s)**: Romain Chor, Milad Sefidgaran, Abdellatif Zaidi
- **Copyright**: Copyright © 2023 Romain Chor, Milad Sefidgaran, Abdellatif Zaidi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.12216 (`arXiv:2304.12216v2`); arXiv stat.ML (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview

This formalization establishes the theoretical results of Chor, Sefidgaran, and Zaidi (`arXiv:2304.12216v2`) in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Leave-One-Out Bregman Generalization Identity** (`LeaveOneOut.lean`): proves the classical Leave-One-Out expansion (`expected_sampleGenError_eq_leaveOneOut`), its Bregman gradient inner-product form (`expected_sampleGenError_eq_leaveOneOut_bregman`), and its three-level `(K, R, τ)` federated product-space lift (`expected_threeLevel_bregman_gen_eq`).
- **General-`R` & Two-Round Decompositions, Repaired Round-0 Identity, and One-Shot Corollary** (`TwoRoundsAndOneShot.lean`): proves the general-`R` and `R = 2` Leave-One-Out decompositions (`flGenError_eq_decomp`, `flGenError_twoRounds_eq_decomp`), the repaired round-0 Leave-One-Out identity restoring the missing `1 / K` factor (`round_zero_client_loo_eq`, `termA_eq_div_K`), the one-shot (`R = 1`) specialization (`oneShot_flGenError_eq`), and the Fubini reductions for rounds `q ≤ r` (`round_q_lt_r_eq_zero`, `round_r_diag_eq_avgRoundSgd`, `lemma_term_B2`).
- **Multi-Round Coupling Bound and Generalization Upper Bound** (`MultiRounds.lean`): proves the Lipschitz propagation of single-sample perturbations across local SGD steps and subsequent communication rounds, the two-round and general-`R` cross-round coupling bounds (`lemma_term_B1`, `multiRound_coupling_bound`), and the repaired multi-round generalization error bound (`th_multi_rounds` and its `EuclideanSpace ℝ (Fin d)` specialization `th_multi_rounds_euclidean`).
- **Formalization Notes Counterexamples** (`Errata.lean`): constructs explicit, verified counterexamples on `EuclideanSpace ℝ (Fin 1)` for three mathematical discrepancies in `arXiv:2304.12216v2` (see `## Formalization Notes`).
- **Intended-Domain Witnesses & Communication Comparison** (`Witnesses.lean`): verifies joint satisfiability of all hypotheses of `th_multi_rounds` on non-degenerate `EuclideanSpace ℝ (Fin 2)` and quadratic OLS regression models, and proves strict positivity of the cross-round coupling term for `R ≥ 2` versus its vanishing at `R = 1`.

## Scope & Standing Assumptions

- All analytical results are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), assuming explicit Bochner integrability of the relevant loss, potential, and gradient inner-product expectations (matching the standard expectation hypotheses of the paper's proof).
- Empirical Monte-Carlo plots (Section III, Figure 3, and Appendix B hardware/runtime notes) are not formalized as numerical simulations, though the quadratic ordinary least squares (OLS) Bregman loss setup (Section III) and the qualitative `R = 1` vs. `R ≥ 2` communication comparison (Section II-C) are formally verified in `Witnesses.lean`.

## Module Map

| Module | Source Reference (`arXiv:2304.12216v2`) | Main Declarations |
|---|---|---|
| `Papers/arxiv_2304_12216/Defs.lean` | Section I, Section II-A (Assumptions 1–2), Section IV | `flEmpiricalRisk`, `IsBregmanLoss`, `IsLSmoothGradient`, `sgdStep`, `localSgdIter`, `localSgdRun`, `flSgdRoundInit`, `flSgdClientIter`, `flSgdClientModel`, `flSgdRoundAgg`, `flSgdOutput`, `flSgdInnovation`, `replaceSample`, `avgRoundSgd` |
| `Papers/arxiv_2304_12216/LeaveOneOut.lean` | Section II-A (Lemma 1), Appendix A.1 | `sampleEmpiricalRisk`, `samplePopulationRisk`, `sampleGenError`, `expected_sampleGenError_eq_leaveOneOut`, `expected_sampleGenError_eq_leaveOneOut_bregman`, `expected_threeLevel_bregman_gen_eq` |
| `Papers/arxiv_2304_12216/TwoRoundsAndOneShot.lean` | Section II-B (Corollary 1), Section IV-A (Lemmas 2, 3, and 4), Section IV-B (Eq. (19)) | `flGenError_eq_decomp`, `flGenError_twoRounds_eq_decomp`, `round_zero_client_loo_eq`, `termA_eq_div_K`, `oneShot_flGenError_eq`, `round_q_lt_r_eq_zero`, `round_r_diag_eq_avgRoundSgd`, `lemma_term_B2` |
| `Papers/arxiv_2304_12216/MultiRounds.lean` | Section II-B (Theorem 1, Eq. (9)), Section IV-A (Lemma 5), Section IV-B(iii) | `repairedMultiRoundCoeff`, `sgdStep_bregman_sub_norm_le`, `localSgdIter_sub_norm_le`, `localSgdRun_sub_norm_le`, `lemma_term_B1`, `multiRound_coupling_bound`, `th_multi_rounds`, `th_multi_rounds_euclidean` |
| `Papers/arxiv_2304_12216/Errata.lean` | Section II-B (Theorem 1), Section IV-A (Lemma 3), Section IV-B(iii) | `paperUnamplifiedCoeff`, `erratum_lemma_term_A_counterexample`, `erratum_th_multi_rounds_round1_init_counterexample`, `erratum_th_multi_rounds_b_factor_counterexample` |
| `Papers/arxiv_2304_12216/Witnesses.lean` | Section II-C, Section III | Non-degenerate `EuclideanSpace ℝ (Fin 2)` and OLS quadratic loss witnesses, `R = 1` vs. `R ≥ 2` coupling comparison |
| `Papers/arxiv_2304_12216/` | Root re-export | Publicly re-exports all formalization modules |
