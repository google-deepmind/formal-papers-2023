# Achieving Optimum Received Power with Elementwise Updates in the Least Number of Steps (`arXiv:2311.07686v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Achieving Optimum Received Power with Elementwise Updates in the Least Number of Steps for Discrete-Phase RISs*
- **Author(s)**: Dogan Kutay Pekcan, Ender Ayanoglu
- **Copyright**: Copyright © 2023 Dogan Kutay Pekcan, Ender Ayanoglu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.07686 (`arXiv:2311.07686v2`); DOI: https://doi.org/10.1109/OJCOMS.2024.3386559; IEEE Open Journal of the Communications Society, vol. 5, pp. 2706-2722, 2024
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

*(Note: `ms.tex:34` uses the slightly reordered phrasing "Achieving Optimum Received Power for Discrete-Phase RISs with Elementwise Updates in the Least Number of Steps".)*

---

## Scope

This formalization covers all compiled mathematical definitions, system and channel models, optimality criteria, uniform polar quantization (UPQ) efficiency theory, boundary-angle periodicity proofs, Algorithms 1–3, average linear-time bucket-sort complexity, deterministic step counts, multiuser multicast max-min SNR extension, and four local source discrepancies and sharp repairs in `ms.tex` and its 17 `\input` files (`arXiv:2311.07686v2`).

All declarations live in `namespace Papers.arxiv_2311_07686` and are proved with zero `sorry`s strictly **under standard Lean axioms**. Uncompiled orphan TeX drafts (`MISOwithKtoInfty.tex`, `results.tex`, `statements.tex`) and post-`\end{document}` biography blocks in `ms.tex` are excluded from scope. Empirical Monte-Carlo CDF/percentile simulation plots (`algorithm.tex`, `EffectOfRicianFactor.tex`, `PerfectCSIAssumption.tex`), simulation channel/link parameters (`ChannelModel.tex:31-40`), and MATLAB wall-clock execution tables (`computationalcomplexity.tex:4-62`) are non-theorem experimental evaluations; the analytical quantities underlying them (`ergodicRate`, `upqEfficiency`, `upqEfficiencyInf` table bounds, `multicastMinSNR`, and `exists_boundaryAngle_optimal`) are formalized.

*(Notation note on `problem.tex:191`, Table I: the second row label reads $1/E_\infty(2)$, whereas the entries `2.27 dB`, `3.01 dB`, `3.52 dB`, `3.70 dB` report $10\log_{10}(E_\infty(K)/E_\infty(2))$ relative to $K = 2$; exact ratios `upqEfficiencyInf_four_div_two = 2` and `upqEfficiencyInf_six_div_two = 9 / 4` are proved in `UPQ.lean`.)*

---

## Module Map

| Module | Mathematical Content | Key Declarations (`Papers.arxiv_2311_07686.*`) |
| :--- | :--- | :--- |
| [`Papers/arxiv_2311_07686/`](Papers/arxiv_2311_07686/) | Public umbrella re-exporting all submodules | — |
| [`Defs.lean`](Papers/arxiv_2311_07686/Defs.lean) | Discrete phase grid $\Phi_K$, received gain/power `(P1)`, nonnegative `realMod`, boundary points $s_{nk}$, open circular arcs, left-limit quantization | `phaseStep`, `discretePhase`, `phiSet`, `phiSetAlt`, `unitPhasor_phiSetAlt_eq_phiSet`, `cascadedGain`, `receivedGain`, `receivedPower`, `IsOptimalPhaseConfig`, `exists_isOptimalPhaseConfig`, `realMod`, `chanPhase`, `boundaryAngle`, `boundaryCircle`, `openArc`, `leftStepIdx`, `leftPhaseIdx` |
| [`SystemModel.lean`](Papers/arxiv_2311_07686/SystemModel.lean) | SISO cascaded channel, rank-$1$ `(P2)` equivalence, UPA Kronecker steering vector, MISO Hadamard rank-$1$ PSD reduction | `cascadedChannel`, `siso_receivedGain_eq`, `p2Vec`, `rankOneMatrix`, `p2Objective`, `p2Objective_conj_eq_receivedPower`, `p2_max_eq_p1_max`, `ulaSteeringY`, `ulaSteeringZ`, `upaSteering`, `upaSteering_norm_sq`, `misoPMatrix`, `misoRMatrix`, `misoQMatrix`, `misoQMatrix_posSemidef`, `miso_power_eq_quadForm`, `miso_quadForm_eq_eigenvector_norm_sq` |
| [`OptimalityConditions.lean`](Papers/arxiv_2311_07686/OptimalityConditions.lean) | Polar decomposition, Lemma necessity, Proposition 1, boundary-tie analysis, no-boundary theorem, unit-circle arc partition | `optUnitDir`, `optUnitPhase`, `optUnitDirCircle`, `norm_receivedGain_eq_cos_sum`, `receivedGain_sin_sum_eq_zero`, `lemma_necessity`, `cos_discretePhase_strict_max_of_mem_Ioo`, `prop1_unique_cos_max`, `optimal_eq_of_mem_openArc`, `boundary_two_cos_maximizers`, `optimal_mu_ne_boundary`, `circle_mem_openArc_or_eq_boundary`, `optimal_eq_leftPhaseIdx` |
| [`UPQ.lean`](Papers/arxiv_2311_07686/UPQ.lean) | Continuous relaxation bound, symmetric rounding, UPQ rule & error bound, $\mu$-quantization compatibility, cosine expansion, $\mathrm{sinc}^2(1/K)$ expectation & asymptotic efficiency $E_N(K) \to E_\infty(K)$ | `contOptPhase`, `receivedPower_contOptPhase`, `symmRound`, `upqPhase`, `upqConfig`, `abs_upqPhaseError_le`, `upqPhaseIdx_eq_leftPhaseIdx_of_mem_openArc`, `norm_cascadedGain_upq_sq_eq`, `prob_expect_cos_sub_uniform`, `expect_upq_cascadedPower_ident`, `upqEfficiency`, `upqEfficiencyInf`, `tendsto_upqEfficiency_atTop`, `tendsto_upqEfficiencyInf_atTop`, `upqEfficiencyInf_{two,three,four,six,eight}`, `upqEfficiencyInf_{two,three,four,six,eight}_bounds` |
| [`Periodicity.lean`](Papers/arxiv_2311_07686/Periodicity.lean) | Claim 2 modular reduction, equivalence classes $\mathcal{R}_m$, Claim 1 $D$-periodicity of $\mathcal{N}(\lambda_l)$, $D$-periodicity of $\lvert g_{c,l}\rvert$, Appendix update-offset ordering | `reducedPhase`, `boundaryCircle_reducedPhase_eq`, `sortedLambdas`, `activeElements`, `activeAtLambda`, `sortedGammas`, `equivClassR`, `activeAtLambda_block_eq`, `activeAtLambda_case_zero`, `activeAtLambda_periodicity`, `activeAtLambda_periodicity_distinct`, `arcPhaseAt`, `cycLambda`, `arcSampleAngle`, `cascadedGain_norm_period_D`, `updateOffset`, `firstBoundaryAfter`, `sortedUpdateOffsets`, `appendixb_order_eq` |
| [`Algorithms.lean`](Papers/arxiv_2311_07686/Algorithms.lean) | Incremental boundary-sweep engine, cone bound $\lvert\arg(g^* e^{-j\alpha_0})\rvert < \pi/K$, Algorithms 1–3 & global optimality, no-sort boundary sweep | `updateOffset_zero_eq_sub_pi_div_K`, `AlgState`, `algInitState`, `algStep`, `algRunState`, `algRunState_arcWalk`, `exists_angle_optUnitDir_mem_Ioo`, `alg1Config`, `alg1Config_optimal`, `alg3Config`, `alg3Config_optimal`, `alg3ConfigFull`, `alg3ConfigFull_optimal`, `alg2Order`, `alg2Candidates`, `alg2Config`, `alg2Config_eq_alg3Config_of_distinct`, `alg2Config_optimal`, `alg2Config_optimal_of_card_le_one`, `arcPhaseAt_boundaryAngle_range_eq`, `noSort_boundary_sweep_optimal`, `exists_boundaryAngle_optimal` |
| [`Complexity.lean`](Papers/arxiv_2311_07686/Complexity.lean) | Ergodic rate monotonicity, uniform modular pushforward, $\mathcal{O}(N)$ $N$-bucket sort expected comparisons, deterministic step counts, multicast max-min SNR extension | `ergodicRate`, `ergodicRate_mono_of_receivedPower_le`, `ergodicRate_le_of_isOptimalPhaseConfig`, `isUniform_realMod_phaseStep`, `iIndepFun_updateOffset`, `bucketIdx`, `bucketComparisons`, `bucketSqSum`, `expect_bucketComparisons`, `expect_bucketSqSum`, `expect_bucketSortTotalOps`, `alg3DistinctClassCount_lt_of_collision`, `alg3LoopSteps_le_N`, `sum_card_equivClassR`, `sum_card_activeAtLambda_window`, `multicastUserSNR`, `multicastMinSNR`, `IsMulticastOptimal`, `multicastAlg2Config`, `multicastAlg2Config_ge`, `multicastAlg2_eval_count` |
| [`Errata.lean`](Papers/arxiv_2311_07686/Errata.lean) | Joint standing-hypothesis non-vacuity witness together with counterexamples and sharp repairs for four local source discrepancies | `standing_hypotheses_nonvacuous`, `advanceSubset`, `algUpdateFold_mem_and_max`, `errata_lemma_sufficiency_{counterexample,repair}`, `errata_alg2_alg3_tiebreak_counterexample`, `errata_alg1_tiebreak_counterexample`, `errata_p2_unconjugated_counterexample`, `errata_p2_repair`, `errata_gamma_range_{counterexample,repair}` |

---

## Formalization Notes

During formalization of `arXiv:2311.07686v2`, four local statement discrepancies were identified in the compiled LaTeX source. In each case, a constructive counterexample under all standing hypotheses ($h_0 \ne 0$, $h_n \ne 0$, and distinct reduced channel phases where applicable) and a sharp mathematical repair are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in [`Papers/arxiv-2311.07686/Errata.lean`](Papers/arxiv_2311_07686/Errata.lean), with all downstream results proved in full under the repairs. Joint satisfiability of all standing assumptions is witnessed by `Papers.arxiv_2311_07686.standing_hypotheses_nonvacuous`.

1. **Self-referential sufficiency in the cosine-maximization lemma (`problem.tex:69-77, 97`, equation `eqn:lemma2`, `arXiv:2311.07686v2`)**:
   - *Source statement*: Claims that for an optimal solution $(\theta_1^*, \ldots, \theta_N^*)$, it is necessary and sufficient that each $\theta_n^*$ satisfy $\theta_n^* = \arg\max_{\theta_n \in \Phi_K} \cos(\theta_n + \alpha_n - \angle\mu)$, where $\mu = g/|g|$ and $g = h_0 + \sum_{n=1}^N h_n e^{j\theta_n^*}$ is evaluated at the candidate configuration itself.
   - *Counterexample*: Necessity holds whenever $g \ne 0$ and $h_n \ne 0$ (`Papers.arxiv_2311_07686.lemma_necessity`), whereas self-referential satisfaction is insufficient. For $N = 1, K = 2, h_0 = 1, \mathbf{h} = [2], k = [1]$ ($\theta_1 = \pi$), we have $h_0 \ne 0$, $h_1 \ne 0$, $g = -1 \ne 0$, and $\angle\mu = \pi$, so $\cos(\theta_1 + 0 - \pi) = 1 > -1 = \cos(0 + 0 - \pi)$ strictly maximizes the cosine criterion, yet $f_{\mathrm{rx}}([1]) = 1 < 9 = f_{\mathrm{rx}}([0])$ (`Papers.arxiv_2311_07686.errata_lemma_sufficiency_counterexample`).
   - *Repair*: Fixing $\mu^*$ from an optimal configuration `k_opt` with nonzero gain and $h_n \ne 0$, any configuration maximizing $\cos(\theta_n + \alpha_n - \angle\mu^*)$ uniquely coincides with `k_opt` and `leftPhaseIdx` (`Papers.arxiv_2311_07686.errata_lemma_sufficiency_repair`).

2. **Boundary tie-breaking in initialization of Algorithms 1, 2, and 3 (`algorithm.tex:17-18`, `Nsteps.tex:7-10`, `fewerthanNsteps.tex:75-79`, `arXiv:2311.07686v2`)**:
   - *Source statement*: Algorithm 1 initializes at $\angle\mu = 0$ (Step 4) and Algorithms 2 and 3 initialize at $\angle\mu = \alpha_0 - \pi/K$ (Steps 1 and 4/5) with $\theta_n = \arg\max_{\theta_n' \in \Phi_K} \cos(\theta_n' + \alpha_n - \angle\mu)$ before sweeping $L - 1$ or $N$ (resp. $M/K$) forward boundary-crossing steps.
   - *Counterexamples*: As noted in `problem.tex:135` (`Papers.arxiv_2311_07686.boundary_two_cos_maximizers`), whenever $\mu$ hits a boundary point $s_{nk}$, the cosine objective attains an exact two-way tie between $(k - 1)\omega$ and $k\omega$. Breaking this tie in favor of the right-hand arc rather than the left-limit maximizer (`leftPhaseIdx`) misses the optimal configuration:
     - For Algorithms 2 and 3 (`Nsteps.tex:7-10`, `fewerthanNsteps.tex:75-79`), on $N = 2, K = 2, h_0 = 1, \mathbf{h} = [1, e^{j\pi/3}]$ (distinct reduced phases), `k_bad = ![0, 1]` satisfies the $\arg\max$ criterion at $\phi_0 = -\pi/2$, yet all three visited configurations have received power $\le 3 < 7 = f_{\mathrm{rx}}([0, 0])$ (`Papers.arxiv_2311_07686.errata_alg2_alg3_tiebreak_counterexample`).
     - For Algorithm 1 (`algorithm.tex:17-18`), on $N = 2, K = 3, h_0 = 10 e^{-j\pi/6}, \mathbf{h} = [e^{j\pi/3}, 1]$ (distinct reduced phases, $L = 6$ with $\lambda_1 = 0$), `k_bad = ![0, 0]` satisfies Step 4 at $\angle\mu = 0$, yet all six visited configurations have received power strictly below $(10 + \sqrt{3})^2 = f_{\mathrm{rx}}([2, 0])$ (`Papers.arxiv_2311_07686.errata_alg1_tiebreak_counterexample`).
   - *Repair*: Initializing with the left-limit maximizer `leftPhaseIdx` (`alg1InitConfig`, `alg3InitConfig`, `alg2Candidates`), under which global optimality (`alg1Config_optimal`, `alg2Config_optimal`, `alg3Config_optimal`) holds unconditionally across all phases including boundaries (`Papers/arxiv-2311.07686/Algorithms.lean`).

3. **Unconjugated `(P2)` formulation / phase extraction (`SystemModel.tex:25-27`, `arXiv:2311.07686v2`)**:
   - *Source statement*: States `(P2)` as $\max_{\angle \bar{w}_1, \ldots, \angle \bar{w}_{N+1} \in \Phi_K} |\tilde{\mathbf{g}}^H \bar{\mathbf{w}}|^2$ where $\tilde{\mathbf{g}}$ is the dominant eigenvector of $\tilde{\mathbf{Q}} = [\mathbf{h}, h_0][\mathbf{h}, h_0]^H$, and extracts the `(P1)` solution as $\hat{\mathbf{w}} = \bar{\mathbf{w}}(1:N)/\bar{\mathbf{w}}(N+1)$.
   - *Counterexample*: With $\tilde{\mathbf{g}} = [\mathbf{h}^T, h_0]^T$, $|\tilde{\mathbf{g}}^H \bar{\mathbf{w}}|^2 = |h_0 + \mathbf{h}^T (\bar{\mathbf{w}}(1:N)/\bar{w}_{N+1})^*|^2$ matches `(P1)` with the conjugated phase ratio. On $N = 1, K = 4, h_0 = 1, \mathbf{h} = [j]$, and $\bar{\mathbf{w}} = [j, 1]^T$ (`k_p2 = ![1, 0]`), $\bar{\mathbf{w}}$ globally maximizes $|\tilde{\mathbf{g}}^H \bar{\mathbf{w}}|^2$ (value $4$), while unconjugated extraction yields `k_extract = ![1]` with $f_{\mathrm{rx}}([1]) = 0 < 4 = f_{\mathrm{rx}}([3])$ (`Papers.arxiv_2311_07686.errata_p2_unconjugated_counterexample`).
   - *Repair*: Conjugating either the eigenvector (`star (p2Vec h h₀)`) or the extracted discrete phase ratio (`Papers.arxiv_2311_07686.errata_p2_repair`, `p2Objective_conj_eq_receivedPower`, `p2_max_eq_p1_max`).

4. **Range of equivalence-class representatives $\gamma_m$ (`fewerthanNsteps.tex:17-24, 43`, equation `eqn:Rm`, `arXiv:2311.07686v2`)**:
   - *Source statement*: States $0 \le \gamma_1 < \gamma_2 < \cdots < \gamma_{M/K} < \frac{2\pi}{K}$ for $s_{mk} = e^{j(\gamma_m + (k - \frac{1}{2})\frac{2\pi}{K})}$, while defining $\gamma_m = \min\{\alpha_{n_m,1}, \alpha_{n_m,2}, \ldots, \alpha_{n_m,G_m}\}$ over the raw channel phases $\alpha_n \in [0, 2\pi)$.
   - *Counterexample*: On $N = 2, K = 2, h_0 = 1, \mathbf{h} = [-1, -1]$, both elements belong to the same equivalence class with $\alpha_0 = \alpha_1 = \pi$, so $\min(\alpha_0, \alpha_1) = \pi \ge \frac{2\pi}{2} = \omega$ (`Papers.arxiv_2311_07686.errata_gamma_range_counterexample`).
   - *Repair*: Using the modulo-$\omega$ reduced phase `reducedPhase` places every representative $\gamma_m$ in $[0, 2\pi/K)$ (`reducedPhase_mem_Ico`) while preserving the exact set of boundary points $s_{nk}$ (`boundaryCircle_reducedPhase_eq`, `Papers.arxiv_2311_07686.errata_gamma_range_repair`).

---

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2311_07686'
```
