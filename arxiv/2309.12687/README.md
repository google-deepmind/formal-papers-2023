# Fixed Confidence Community Mode Estimation (`arXiv:2309.12687v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Meera Pai, Nikhil Karamchandani, and Jayakrishnan Nair, *Fixed confidence community mode estimation* (`arXiv:2309.12687v1`, submitted 2023-09-22).

## Formalization Notes

Source manuscript: Meera Pai, Nikhil Karamchandani, and Jayakrishnan Nair, *Fixed confidence community mode estimation*, `arXiv:2309.12687v1` (submitted 2023-09-22).

The following five items record verified statement discrepancies in the compiled LaTeX source (`revised_identity.tex` and `revised_appendix_identitybased.tex` of `arXiv:2309.12687v1`), each accompanied by a compiling Lean 4 counterexample on canonical model objects satisfying all standing assumptions of the paper and by a proved adjusted formulation.

---

### 1. Continuous integral bound on $T_2$ and $W_{a,b}(t) \ge Y_{a,b}(t)$

- **Compiled location**: Section 4.2 (`revised_identity.tex`, Step 3, eq. (16), lines 365–375; and eq. (17), lines 420–433) of `arXiv:2309.12687v1`.
- **Note**: Step 3 replaces each discrete log-falling-factorial sum $\sum_{l=0}^{S_j(t)-1}\log(d'_j - l)$ by the integral $\int_{-1}^{S_j(t)}\log(d'_j - v)\,dv$ and states that $T_2 \le \sup_{d' \in \mathbb{R}_+^K : d'_a \le d'_b} f_t(d')$ (eq. (16)), from which eq. (17) concludes $W_{a,b}(t) \ge Y_{a,b}(t)$. Because $v \mapsto \log(d'_j - v)$ is negative on $(d'_j - 1, d'_j)$—in particular, when $d'_j = S_j(t)$, the final subinterval $[S_j(t)-1, S_j(t)]$ contributes $\int_0^1 \log u\,du = -1$—the integral $\int_{-1}^{S_j(t)}\log(d'_j - v)\,dv$ can be strictly smaller than $\sum_{l=0}^{S_j(t)-1}\log(d'_j - l)$ by up to $1$ per community (up to $K$ across $K$ communities).
- **Counterexample**: In `IdentityBased/ErrataRelaxation.lean`, for $K = 2$, the strictly ordered partition `relaxPartition` with sizes $d = (2, 1)$, prior `thetaRelaxation` supported strictly on $\mathbb{N}_+$ ($\theta(0) = 0$ and $\theta(n) > 0$ for all $n \ge 1$), $\alpha = 1$, and positive-likelihood length-$12$ observation prefix `relaxPrefix` with $S = (1, 1)$ ($t = 12 > \sum_j S_j + K = 4$):
  - `erratum_eq_Wab_T2` proves $f_{12}(d^{0,1}(\gamma_0)) < T_2$.
  - `erratum_Yabt_lower_bound` proves $W_{0,1}(12) < Y_{0,1}(12)$.
- **Formalization**: For every integer $d'_j \ge S_j \ge 1$, the discrete sum satisfies $\sum_{l=0}^{S_j-1}\log(d'_j - l) \le \int_{-1}^{S_j}\log(d'_j - v)\,dv + 1$, giving an additive slack of at most $K$ across all $K$ communities. In `IdentityBased/Relaxation.lean`, assuming all communities have been observed ($\forall j, 1 \le S_j(t)$) and $t > \sum_j S_j(t) + K$, `idT2_le_paperFt_add` proves $T_2 \le f_t(d^{a,b}(\gamma_0)) + K$ and `idWStat_ge_idYab_sub` proves $W_{a,b}(t) \ge Y_{a,b}(t) - K$.

---

### 2. Unobserved communities ($K^{(t)} < K$) in eq. (11) and Lemma 4.3

- **Compiled location**: Section 4.1 (`revised_identity.tex`, eq. (11), line 175); Section 4.2 (`revised_identity.tex`, Lemma 4.3, lines 408–418); and Appendix B (`revised_appendix_identitybased.tex`, proof of Lemma 4.3, Lemma B.1, and Lemma B.3, lines 122–536) of `arXiv:2309.12687v1`.
- **Note**: Lemma 4.3 states that for all $t > \sum_{j \in \mathcal{K}} S_j(t) + K^{(t)}$, $f_t(d') = \sum_{j \in \mathcal{K}^{(t)}} \int_{-1}^{S_j(t)} \log(d'_j - v)\,dv - t \log(\sum_{i=1}^K d'_i)$ attains its supremum over $\{d' \in \mathbb{R}_+^K : d'_a \le d'_b\}$ at $d^{a,b}(\gamma_0)$, where $\gamma_0 \in (0, 1)$ is the unique zero of $g(\gamma)$ written with numerator term $\gamma(K^{(t)} - 2)$ (eq. (11)). When $K^{(t)} < K$, any unobserved community $j \notin \mathcal{K}^{(t)}$ ($S_j(t) = 0$) is omitted from the integral sum yet remains in $-t \log(\sum_{i=1}^K d'_i)$, so decreasing $d'_j \downarrow 0$ strictly increases $f_t(d')$; in particular $d^{a,b}(\gamma_0)$ (with $d^{a,b}_j(\gamma_0) = \gamma_0 / (1 - \gamma_0) > 0$) is not a maximizer. Furthermore, whenever an unobserved community lies in $\{a, b\}$, $|\mathcal{K}^{(t)} \setminus \{a, b\}| \ne K^{(t)} - 2$, so the literal formula `paperG1` (eq. (11)) disagrees with the actual sum-of-coordinates function `g1Fun`.
- **Counterexample**: In `IdentityBased/ErrataRelaxation.lean`, for $K = 3$, ordered partition `unobservedPartition` with sizes $d = (2, 1, 1)$, and positive-likelihood length-$5$ prefix `unobservedPrefix` with $S = (1, 1, 0)$ ($\sum_j S_j + K^{(t)} = 4 < 5$):
  - `erratum_paperG1_ne_g1Fun` proves `paperG1 S 0 2 (1 / 2) ≠ g1Fun S 0 2 (1 / 2)`.
  - `erratum_sup_pf_ST_Yabt_wi_unobserved` proves that `paperG1 S 0 1 γ = 5` has a unique root $\gamma_0 \in (0, 1)$, yet halving the unobserved coordinate $d'_2$ yields a feasible point $d''$ ($d''_j > S_j$, $d''_0 \le d''_1$) with $f_5(d^{0,1}(\gamma_0)) < f_5(d'')$.
- **Formalization**: Restricting to epochs where every community has been observed ($\forall j, 1 \le S_j(t)$, so $\mathcal{K}^{(t)} = \mathcal{K}$ and $K^{(t)} = K$), `IdentityBased/RelaxationCalculus.lean` proves strict monotonicity (`lemma_g_gamma`) and global optimality (`sup_pf_ST_Yabt_wi_of_all_observed`), `IdentityBased/BorderedHessian.lean` proves the bordered-Hessian alternating-sign criterion (`lemma_prin_minor`), and `IdentityBased/Relaxation.lean` proves the minimax representation (`lemma_Y`).

---

### 3. Non-strict inequality between $Y_{a,b}(t)$ and $Y_{b,a}(t)$ at ties $S_a(t) = S_b(t)$

- **Compiled location**: Appendix B (`revised_appendix_identitybased.tex`, proof of Lemma 4.4, line 559) of `arXiv:2309.12687v1`.
- **Note**: The proof of Lemma 4.4 writes the strict inequality $Y_{a,b}(t) > Y_{b,a}(t)$ under the non-strict condition $S_a(t) \ge S_b(t)$. Whenever $S_a(t) = S_b(t)$, both $Y_{a,b}(t)$ and $Y_{b,a}(t)$ coincide with the unconstrained supremum value, so $Y_{a,b}(t) = Y_{b,a}(t)$.
- **Counterexample**: In `IdentityBased/ErrataRelaxation.lean`, `erratum_Yab_vs_Yba_not_strict` proves for $K = 2$, $S = (1, 1)$, $t = 5$, and every $\alpha \in \mathbb{N}$ and $\theta : \mathrm{PMF}\,\mathbb{N}$ that $Y_{0,1}(5) = Y_{1,0}(5)$, giving a counterexample to $Y_{0,1}(5) > Y_{1,0}(5)$.
- **Formalization**: The non-strict inequality $Y_{b,a}(t) \le Y_{a,b}(t)$ holds for all $S_b(t) \le S_a(t)$ (`idYab_ge_swap` in `IdentityBased/Relaxation.lean`), which suffices to prove the minimax identity `lemma_Y` uniformly across tied and untied counts.

---

### 4. $\delta$-PC soundness of literal unshifted `IB-CME` (Theorem 4.5 / `thm:correctness_identitybased`)

- **Compiled location**: Section 4.1 (`revised_identity.tex`, Algorithm 2, lines 231–261), Section 4.3 (`revised_identity.tex`, Theorem 4.5, lines 468–471), and Appendix B (`revised_appendix_identitybased.tex`, proof of Theorem 4.5, lines 577–617) of `arXiv:2309.12687v1`.
- **Note**: Theorem 4.5 states that Algorithm 2 (`IB-CME`), using the stopping condition $Y(t) > \beta(t, \delta/2)$ whenever $t > \sum_{j \in \mathcal{K}} S_j(t) + K^{(t)}$, is $\delta$-PC for every $\delta \in (0, 1)$, $\alpha \ge 1$, and prior $\theta$ supported on $\mathbb{N}_+$. Because the proof invokes `Yabt_lower_bound` ($W_{a,b}(t) \ge Y_{a,b}(t)$), which fails by up to $K$ (Item 1 above), the unshifted algorithm can terminate on an incorrect community with error probability strictly greater than $\delta$.
- **Counterexample**: In `IdentityBased/ErrataAlgorithmSetup.lean` and `IdentityBased/ErrataAlgorithm.lean`, `erratum_thm_correctness_identitybased` constructs $K = 90$, $\alpha = 1$, the $\mathbb{N}_+$-supported $\mathrm{Geometric}(99/100)$ prior `thetaAlg` ($\theta(0) = 0$ and $\theta(n) > 0$ for all $n \ge 1$), confidence level $\delta = 10^{-19} \in (0, 1)$, and the strictly ordered community partition `algPartition` with sizes $d = (3, 2, 1, \dots, 1)$ ($N = 93$, unique mode $0$). On the measurable event `goodTraj` of probability strictly greater than $10^{-19}$ (`idFullMeasure_goodTraj_gt`), the literal algorithm `ibcmeAlg` stops at epoch $t = 640$ and outputs community $1 \ne 0$, proving `¬ IsDeltaPCIdentityBased 90 (ibcmeAlg hK 1 thetaAlg (1 / 10 ^ 19)) (1 / 10 ^ 19)`.
- **Formalization**: Modifying Algorithm 2 to require all communities to be observed ($\forall j, 1 \le S_j(t)$) and shifting the $Y$-branch threshold to $\beta(t, \delta/2) + K$ yields `ibcmeRepairedAlg` (`IdentityBased/Algorithm.lean`). Using `idWStat_ge_idYab_sub`, `thm_correctness_identitybased_repaired` proves that `ibcmeRepairedAlg` is $\delta$-PC for all $K \ge 2$, $\alpha \ge 1$, priors $\theta$ positive on $\mathbb{N}_+$, and $\delta > 0$. Because the additive threshold shift $+K$ is independent of $\delta$ and all communities are observed almost surely in finite time, `thm_optimality_identitybased_repaired` (`IdentityBased/Optimality.lean`) proves that `ibcmeRepairedAlg` preserves both the almost-sure and expected asymptotic sample complexity upper bounds of Theorem 4.6 (`thm:optimality_identitybased`).

---

### 5. Confidence-parameter range $\delta \in (0, 5/12)$ in Lemma 4.2 (`lemma:comparison_of_LB`)

- **Compiled location**: Section 4 (`revised_identity.tex`, Lemma 4.2, lines 40–45; referencing Lemma 3.1 in `revised_identityless.tex`, lines 22–31, and Lemma 4.1 in `revised_identity.tex`, lines 23–31) of `arXiv:2309.12687v1`.
- **Note**: Lemma 4.2 states that for $\delta$-PC algorithms, the lower bound on the expected stopping time under identityless sampling from Lemma 3.1 ($\frac{\log(1/(2.4\delta))}{g^*(p)}$) is strictly greater than that under identity-based sampling from Lemma 4.1 ($\frac{\log(1/(2.4\delta))}{\log((N - d_2 + d_1 + 1)/N)}$), under the paper's standing confidence-parameter domain $\delta \in (0, 1)$ (`revised_model.tex`, line 125). Both lower-bound expressions share the numerator $\log(1 / (2.4\delta))$, which vanishes at $\delta = 5/12 \in (0, 1)$ and is strictly negative for all $\delta \in (5/12, 1) \subset (0, 1)$; dividing by the positive rates $g^*(p) < \log\frac{N - d_2 + d_1 + 1}{N}$ yields $0 = 0$ at $\delta = 5/12$ and reverses the strict inequality on $(5/12, 1)$.
- **Counterexample**: In `LowerBounds/Comparison.lean`, `comparison_of_LB_bounds_eq_zero` proves that both lower-bound expressions equal $0$ at $\delta = 5/12$, `comparison_of_LB_bounds_reverse` proves that Lemma 3.1's bound is strictly smaller than Lemma 4.1's bound for every ordered partition ($K \ge 2$) and every $\delta \in (5/12, 1)$, and `erratum_comparison_of_LB_bounds` instantiates this on the paper's benchmark partition `examplePartitionI1` ($K = 5$, sizes $(20, 12, 8, 5, 5)$, $N = 50$) at $\delta = 1/2 \in (0, 1)$.
- **Formalization**: Restricting $\delta$ to $(0, 5/12)$ ensures $\log(1 / (2.4\delta)) > 0$, and `comparison_of_LB_bounds` (`LowerBounds/Comparison.lean`) proves the strict sample-complexity lower-bound ordering for all ordered partitions ($K \ge 2$) and $\delta \in (0, 5/12)$ (while the rate inequality `comparison_of_LB_rates` and ratio inequality `comparison_of_LB_ratio` hold unconditionally for all ordered partitions with $K \ge 2$).

## Source & Attribution

- **Title**: *Fixed confidence community mode estimation*
- **Author(s)**: Meera Pai, Nikhil Karamchandani, Jayakrishnan Nair
- **Copyright**: Copyright © 2023 Meera Pai, Nikhil Karamchandani, Jayakrishnan Nair (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.12687 (`arXiv:2309.12687v1`); arXiv math.ST (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Axioms**: Every theorem and counterexample in `Papers.arxiv_2309_12687` is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero additional axioms.
- **Compiled-source coverage**: Every compiled mathematical definition, algorithm, lemma, theorem, and corollary in `ms.tex` (Sections 1–4, 6 and Appendices A–B of `arXiv:2309.12687v1`) is formalized inside `namespace Papers.arxiv_2309_12687`.
  - Section 5 (`revised_results.tex`) presents numerical simulation experiments and plots with no mathematical theorems and is outside the theorem formalization scope.
  - The `\ignore{...}` block in `revised_one_v_one_iless.tex` (lines 109–204) and the unincluded file `revised_plot.tex` are excluded from the compiled manuscript and are not formalized.
- **Statement discrepancies and repairs**: Five statement discrepancies in the compiled Section 4 / Appendix B lower-bound comparison, relaxation analysis, and literal `IB-CME` stopping threshold are documented in `## Formalization Notes`, together with compiling counterexamples (`LowerBounds/Comparison.lean`, `IdentityBased/ErrataRelaxation.lean`, `IdentityBased/ErrataAlgorithmSetup.lean`, `IdentityBased/ErrataAlgorithm.lean`) and proved repairs:
  - Restricting $\delta \in (0, 5/12)$ ensures $\log(1 / (2.4\delta)) > 0$ in Lemma 4.2's expected stopping-time lower-bound comparison (`comparison_of_LB_bounds`), while on $[5/12, 1)$ the inequality collapses or reverses (`comparison_of_LB_bounds_eq_zero`, `comparison_of_LB_bounds_reverse`, `erratum_comparison_of_LB_bounds`).
  - Requiring all communities to be observed ($\forall j, S_j(t) \ge 1$) repairs Lemma 4.3 (`sup_pf_ST_Yabt_wi_of_all_observed`) and Lemma 4.4 (`lemma_Y`).
  - Adding the boundary correction $+K$ to the relaxation upper bound (`idT2_le_paperFt_add`, `idWStat_ge_idYab_sub`) and shifting the `IB-CME` stopping threshold on the $Y$-branch to $\beta(t, \delta/2) + K$ with the guard $\forall j, S_j(t) \ge 1$ defines `ibcmeRepairedAlg`, which is proved $\delta$-PC (`thm_correctness_identitybased_repaired`) and asymptotically optimal (`thm_optimality_identitybased_repaired`). The literal unshifted algorithm `ibcmeAlg` also satisfies the asymptotic sample complexity upper bounds (`thm_optimality_identitybased`), while its literal $\delta$-PC claim is shown not to hold as stated by `erratum_thm_correctness_identitybased`.

## Module Map

All modules live under `Papers/arxiv-2309.12687/` under [`Papers/arxiv_2309_12687/`](Papers/arxiv_2309_12687/):

| Module | Contents |
|:--- |:--- |
| `Model.lean` | `CommunityPartition`, `IsOrdered`, identityless and identity-based product/pushforward measures, filtrations, `δ`-PC sequential algorithms, running counts (`countAt`, `empFreq`, `empMode`, `empRunnerUp`, `distinctCountAt`, `distinctMode`, `distinctRunnerUp`), and `gStar`. |
| `LowerBounds/Common.lean` | Shared prefix-likelihood, log-likelihood-ratio, and change-of-measure lemmas using `PaperLib.Statistics.Sequential.InformationBound`. |
| `LowerBounds/Identityless.lean` | Identityless information-theoretic lower bound (`lb_identityless`, `lb_identityless_ennreal`). |
| `LowerBounds/IdentityBased.lean` | Identity-based information-theoretic lower bound (`lb_identitybased`, `lb_identitybased_ennreal`). |
| `LowerBounds/Comparison.lean` | Comparison of identity-based and identityless lower-bound rates, bounds on $\delta \in (0, 5/12)$ (plus reversal on $(5/12, 1)$ and counterexample `erratum_comparison_of_LB_bounds`), and ratio (`comparison_of_LB_rates`, `comparison_of_LB_bounds`, `comparison_of_LB_ratio`). |
| `Identityless/Basic.lean` | `NI-ME` algorithm (`nimeAlg`), Dirichlet mixture likelihood ratio (`nimeZ`, `nimeZab`), exact representations (`simple_Zabt_iless`, `lemma_Z`), and $\delta$-PC soundness (`thm_correctness_identityless`). |
| `Identityless/Optimality.lean` | Concentration event (`lemma_bound_on_prop_event`) and almost-sure and expected asymptotic optimality of `NI-ME` (`thm_optimality_identityless`). |
| `Identityless/OneVsOne.lean` | `NI-ME-1v1` algorithm (`nime1v1Alg`), $\delta$-PC soundness (`thm_correctness_1v1_identityless`), sample-path dominance over `NI-ME` (`lemma_iless_1v1_versus_nime`), and asymptotic optimality (`cor_optimality_1v1_identityless`). |
| `IdentityBased/Likelihood.lean` | Identity-based prefix likelihood `idLikelihood`, finite-prefix law (`identityBasedMeasure_prefix_singleton`), and Markov chain characterization (`idMarkovKernel`, `hasLaw_distinctState_markovChainLaw`). |
| `IdentityBased/RelaxationCalculus.lean` | Calculus of the continuous relaxation `paperFt`: `lemma_diff`, `lemma_g_gamma`, `gammaZero`, `paperGammaZero`, `dOpt`, and global optimality when all communities are observed (`sup_pf_ST_Yabt_wi_of_all_observed`). |
| `IdentityBased/BorderedHessian.lean` | Bordered Hessian matrix `borderedHessian`, closed-form leading principal minor determinant (`borderedHessian_leadingMinor_eq`), and strict alternating-sign criterion (`lemma_prin_minor`). |
| `IdentityBased/Relaxation.lean` | Prior `priorD`, exact GLR statistic `idWStat`, truncated numerator `truncAvgNum`, relaxation `idYab`/`idY`/`paperIdY`, minimax theorem (`lemma_Y`), and boundary-corrected lower bound (`idT2_le_paperFt_add`, `idWStat_ge_idYab_sub`). |
| `IdentityBased/Algorithm.lean` | Literal `IB-CME` (`ibcmeAlg`), repaired `IB-CME` (`ibcmeRepairedAlg`), sample-path stopping-time dominance, and $\delta$-PC soundness of `ibcmeRepairedAlg` (`thm_correctness_identitybased_repaired`). |
| `IdentityBased/Optimality.lean` | Almost-sure observation of all individuals (`allSeenEventuallyEvent_ae`) and asymptotic optimality of both repaired (`thm_optimality_identitybased_repaired`) and literal (`thm_optimality_identitybased`) `IB-CME`. |
| `IdentityBased/ErrataRelaxation.lean` | Counterexamples refuting eq. (16), eq. (17), `paperG1 = g1Fun` and Lemma 4.3 when $K^{(t)} < K$, and strict $Y_{a,b}(t) > Y_{b,a}(t)$ in the proof of Lemma 4.4. |
| `IdentityBased/ErrataAlgorithmSetup.lean` | Construction of the $K = 90$ $\mathbb{N}_+$-supported prior `thetaAlg`, partition `algPartition`, and measurable event `goodTraj` with probability strictly exceeding $10^{-19}$. |
| `IdentityBased/ErrataAlgorithm.lean` | Pathwise verification that literal `ibcmeAlg` stops at $t = 640$ with wrong mode on `goodTraj`, proving `erratum_thm_correctness_identitybased`. |

## Result Correspondence

All declaration names below are inside `namespace Papers.arxiv_2309_12687`.

| Paper item (`arXiv:2309.12687v1`) | Lean declaration(s) | Status |
|:--- |:--- |:--- |
| Section 2 (Problem formulation) | `CommunityPartition`, `identitylessMeasure`, `identityBasedMeasure`, `IsDeltaPCIdentityless`, `IsDeltaPCIdentityBased` | Formalized |
| Lemma 3.1 (`lemma:lb_indentity-less`) | `lb_identityless`, `lb_identityless_ennreal` | Proved |
| Algorithm 1 (`alg:identityless`, `NI-ME`) | `nimeAlg`, `nimeStop`, `nimeEst` | Formalized |
| Lemma 3.2 (`simple_Zabt_iless`) | `simple_Zabt_iless` | Proved |
| Lemma 3.3 (`Lemma:Z`) | `lemma_Z` | Proved |
| Theorem 3.6 (`thm:correctness_identityless`) | `thm_correctness_identityless` | Proved |
| Theorem 3.7 (`thm:optimality_identityless`) | `thm_optimality_identityless` | Proved |
| Lemma 3.9 (`thm:correctness_1v1_identityless`) | `thm_correctness_1v1_identityless` | Proved |
| Lemma 3.10 (`lemma:iless_1v1_versus_nime`) | `lemma_iless_1v1_versus_nime` | Proved |
| Corollary 3.11 (`NI-ME-1v1` optimality) | `cor_optimality_1v1_identityless` | Proved |
| Lemma 4.1 (`lemma:lb_identitybased`) | `lb_identitybased`, `lb_identitybased_ennreal` | Proved |
| Lemma 4.2 (`lemma:comparison_of_LB`, `eq:lbs_ratio`) | `comparison_of_LB_rates`, `comparison_of_LB_bounds` ($\delta \in (0, 5/12)$), `comparison_of_LB_ratio`; `erratum_comparison_of_LB_bounds` (counterexample) | Repaired (see `## Formalization Notes`) |
| Algorithm 2 (`alg:identitybased`, `IB-CME`) | `ibcmeAlg` (literal), `ibcmeRepairedAlg` (repaired) | Formalized |
| Lemma 4.3 (`lemma:sup_pf_ST_Yabt_wi`) | `sup_pf_ST_Yabt_wi_of_all_observed` (repaired); `erratum_sup_pf_ST_Yabt_wi_unobserved` (counterexample) | Repaired (see `## Formalization Notes`) |
| Lemma 4.4 (`Lemma:Y`) | `lemma_Y` (all observed; non-strict `idYab_ge_swap`); `erratum_Yab_vs_Yba_not_strict` | Repaired (see `## Formalization Notes`) |
| Theorem 4.5 (`thm:correctness_identitybased`) | `thm_correctness_identitybased_repaired` (repaired); `erratum_thm_correctness_identitybased` (counterexample) | Repaired (see `## Formalization Notes`) |
| Theorem 4.6 (`thm:optimality_identitybased`) | `thm_optimality_identitybased`, `thm_optimality_identitybased_repaired` | Proved |
| Lemma A.1 (`lemma_bound_on_prop_event`) | `lemma_bound_on_prop_event` | Proved |
| Lemma B.1 (`lemma_g_gamma`) | `lemma_g_gamma` | Proved |
| Lemma B.2 (`lemma_diff`) | `lemma_diff`, `lemma_diff_le` | Proved |
| Lemma B.3 (`lemma_prin_minor`) | `lemma_prin_minor` | Proved |
| Lemma B.4 (`\mathcal{E}_1` has probability 1) | `allSeenEventuallyEvent_ae` | Proved |
