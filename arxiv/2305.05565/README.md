# Formalization of `arXiv:2305.05565v1`: Greedy Heuristics and Linear Relaxations for the Random Hitting Set Problem

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Gabriel Arpino, Daniil Dmitriev, and
Nicolo Grometto, *Greedy Heuristics and Linear Relaxations for the Random Hitting
Set Problem* (`arXiv:2305.05565v1`), comprising all definitions, algorithms,
intermediate lemmas, main theorems, Section 6 open-conjecture predicates, and
repaired errata counterexamples and sharp statements, all proved under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Greedy Heuristics and Linear Relaxations for the Random Hitting Set Problem*
- **Author(s)**: Gabriel Arpino, Daniil Dmitriev, Nicolo Grometto
- **Copyright**: Copyright © 2023 Gabriel Arpino, Daniil Dmitriev, Nicolo Grometto (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.05565 (`arXiv:2305.05565v1`, formalized from `arXiv:2305.05565v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Notes

- Every compiled definition, construction, lemma, proposition, algorithm,
  theorem, corollary, remark, and open-conjecture predicate from `main.tex`
  and `appendix.tex` of `arXiv:2305.05565v1` is formalized inside
  `namespace Papers.arxiv_2305_05565` on canonical `Mathlib`, `TauCeti`, and
  `PaperLib` carriers (`Matrix (Fin m) (Fin n) (Fin 2)`, `Ber((1 : Fin 2), 0, p)`,
  `Bin(m, p)`, `uniformOn`, `Real.lambertW`, multiplicative Chernoff, Efron–Stein
  jackknife variance, and Kaas–Buhrman binomial median).
- Six minor statement discrepancies in `main.tex` and `appendix.tex` are
  resolved via explicit standard-Lean-axioms counterexamples alongside sharp
  repaired statements and full proofs of all downstream Section 5 and Section 1
  theorems; see [Formalization Notes](#formalization-notes) for details:
  1. Appendix A `\label{lemma:d_max_concentration}` and remark (`appendix.tex:21-29`): repaired via entrywise Efron–Stein `Var(d_max) ≤ (1 - p) 𝔼[d_max] ≤ 𝔼[d_max]` (`variance_dMax_le_expectedDMax`) and `𝔼[d_max] / t^2` (`measureReal_abs_dMax_sub_expectedDMax_gt_le`).
  2. Section 5 `\label{lemma:mp<logn_conquering_logn}` (`main.tex:427-433`): repaired by adding `log n / log (log n / (m p)) → ∞` (`eventually_binomial_real_conquering_logn_ge`), with bounded-`𝔼[d_max]` cases handled directly in all downstream results.
  3. Appendix B `\label{lemma:geom_alg}` (`appendix.tex:232-240`): repaired uniformly under `M₀ ≤ 𝔼[d_max]` and `β^k ≤ 𝔼[d_max]` (`eventually_binomial_real_geom_alg_ge`, `eventually_binomial_real_geom_alg_sparse_ge`).
  4. Section 5 `\label{lemma:find_one_col_lb}` (`main.tex:610-650`): repaired via coupled non-overshooting two-phase schedules (`exists_blockGreedy_schedule_le_log`, `exists_blockGreedy_schedule_gt_two_log`, `exists_blockGreedy_schedule_unified`).
  5. Appendix C binomial median claim (`appendix.tex:596`): repaired via Kaas–Buhrman floor median `1 / 2 ≤ Bin(m, p).real (Set.Ici ⌊m p⌋₊)` (`one_half_le_binomial_real_Ici_floor`).
  6. Section 5 `\label{thm:greedy}` (`main.tex:713-718`): separates stretched-exponential `1 - exp (-√n)` upper bounds for `valGr ≤ 2 K n` (`exists_pos_measureReal_valGr_unified`, `exists_pos_measureReal_valGr_le_div_expectedDMax`, `exists_pos_measureReal_valGr_le_div_p_mul_log`) from polynomial `HoldsWHP` equivalence `valIP ≤ valGr ≤ C_hi * valIP` (`holdsWHP_valGr_*`), paired with `exists_bernoulliHSRegime_not_greedy_ratio_stretched_exp`.
- Section 6 open conjectures (`main.tex:850-869`) are defined as explicit `Prop`
  predicates (`VerySparseConjecture`, `SparseConjecture`, `DenseConjecture`).

## Module Map

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2305_05565/` | Root umbrella importing all 17 leaf modules |
| `Papers/arxiv_2305_05565/Defs.lean` | Binary hitting-set LP/IP programs, `dMax`, `circulantTwoThree`, `bernoulliMatrixMeasure`, `expectedDMax`, `IsBernoulliHSRegime`, `HoldsWHP`, regime witnesses |
| `Papers/arxiv_2305_05565/GreedyDefs.lean` | `Greedy` (`valGr`), `BlockGreedy` (`valBGr`), deterministic prefix coupling, `uniformPermMeasure` |
| `Papers/arxiv_2305_05565/ProgramBounds.lean` | Deterministic degree lower bounds (`lemma:lp_lb`), LP upper bound & IP feasibility (`lemma:lp_ub`), Hoorfar–Hassani & variational Lambert `W` lemmas (`lambert*`) |
| `Papers/arxiv_2305_05565/FirstMoment.lean` | Fixed-size hitting counts, first-moment dense lower bound (`lemma:first_moment_mp_large`), dense `LP`/`IP` gap (`holdsWHP_mul_toReal_valLP_lt_toReal_valIP`) |
| `Papers/arxiv_2305_05565/BinomialBounds.lean` | Stirling/binomial PMF lower bounds (`lemma:binom_lb`) and binomial monotonicity (`lemma:binomial_monotonicity`) |
| `Papers/arxiv_2305_05565/VarianceConcentration.lean` | Multiplicative Chernoff upper tail (`lemma:chernoff`), Efron–Stein variance tensorization (`lemma:tensorization_var`), repaired `dMax` variance & Chebyshev bounds |
| `Papers/arxiv_2305_05565/DMaxCounterexamples.lean` | Finite and `IsBernoulliHSRegime` counterexamples to the unadjusted `m p / t^2` bound (`lemma:d_max_concentration`) |
| `Papers/arxiv_2305_05565/MaxDegree.lean` | Counterexample & repair for `lemma:mp<logn_conquering_logn`, `expectedDMax` asymptotics (`lemma:maximal_ineq`), unconditional `dMax` concentration (`lemma:d_max_concentration_whp`) |
| `Papers/arxiv_2305_05565/GeomAlgBounds.lean` | Counterexamples and sharp uniform repairs for `lemma:geom_alg` (`appendix.tex:232-240`) |
| `Papers/arxiv_2305_05565/BlockGreedyCore.lean` | Ceiling-median & dense-overshoot counterexamples, Kaas–Buhrman floor median, bucket descent (`lemma:one_step_beta`), `BlockGreedy` tail engine |
| `Papers/arxiv_2305_05565/BlockGreedySchedules.lean` | Coupled non-overshooting `BlockGreedy` schedule for sparse and threshold regimes (`m p ≤ D log n`) |
| `Papers/arxiv_2305_05565/BlockGreedyDenseSchedules.lean` | Coupled two-phase dense schedule (`m p > 2 log n`) and unified `BlockGreedy` schedule across all regimes |
| `Papers/arxiv_2305_05565/DegreeRemarks.lean` | Chebyshev remark refutations (`appendix.tex:27-29`), `expectedDMax` regime remarks (`main.tex:479-481`), subconstant `lemma:find_one_col_lb` refutation |
| `Papers/arxiv_2305_05565/PermutationCoupling.lean` | Uniform permutation prefix-block probability `exp(-2 K)` and `J`-copy de-randomization engine |
| `Papers/arxiv_2305_05565/GreedyCounterexample.lean` | Planted 3-cover + ternary-trap counterexample refuting `1 - exp(-√n)` for `valGr ≤ C * valIP` in dense regimes |
| `Papers/arxiv_2305_05565/BlockGreedyAnalysis.lean` | Unconditional `BlockGreedy` asymptotic guarantees (`thm:alg_solution_ub`), Section 1 / Figure 1 regime equivalences, non-vacuity witnesses |
| `Papers/arxiv_2305_05565/GreedyReduction.lean` | `J`-copy `Greedy` reduction, repaired `thm:greedy` guarantees, Section 1 regime equivalences, witnesses, and Section 6 Conjectures 1–3 |

## Formalization Notes

This document records statement discrepancies encountered while formalizing
Gabriel Arpino, Daniil Dmitriev, and Nicolo Grometto, *Greedy Heuristics and
Linear Relaxations for the Random Hitting Set Problem* (`arXiv:2305.05565v1`),
together with the corresponding Lean 4 counterexample theorems and repaired
formulations (all proved under standard Lean axioms: `propext`,
`Classical.choice`, `Quot.sound`).

### Summary of Repaired Discrepancies

1. **Variance and Chebyshev concentration bound for $d_{\max}$ (`\label{lemma:d_max_concentration}`, `appendix.tex:21-26`, and Remark, `appendix.tex:27-29`)**
   - *Source statement*: Claims $\mathrm{Var}(d_{\max}) \le m p$ and hence
     $\mathbb{P}(|d_{\max} - \mathbb{E} d_{\max}| > t) \le m p / t^2$ for all
     $t > 0$, with the following remark claiming that choosing
     $t \sim \mathbb{E} d_{\max}$ gives $d_{\max} \sim \mathbb{E} d_{\max}$
     with high probability (decaying faster than an inverse power of $n$) under
     Assumption 1 (`\label{asmpt:A_np_m}`, `main.tex:95-103`).
   - *Discrepancy*: Conditioning on $\{d_{\max} = X_i\}$ in `appendix.tex:34-36`
     requires strict separation $X_i > \max_{j \ne i} X_j$ and does not reduce
     the Efron–Stein sum of conditional variances by a factor of $1/n$. When
     $m p \ll 1$, $\mathrm{Var}(d_{\max})$ and $\mathbb{E} d_{\max}$ can stay
     bounded away from $0$ while $m p \to 0$, so $m p / t^2$ can be strictly
     smaller than $\mathbb{P}(|d_{\max} - \mathbb{E} d_{\max}| > t)$. Moreover,
     even after replacing $m p$ by $\mathbb{E} d_{\max}$, Chebyshev's inequality
     with $t = c\,\mathbb{E} d_{\max}$ yields $\mathbb{E} d_{\max} / (c\,\mathbb{E} d_{\max})^2 = 1 / (c^2\,\mathbb{E} d_{\max})$,
     which decays only as $1 / \log n$ when $m p \sim \log n$ and stays bounded
     away from $0$ when $m p \ll 1$, rather than decaying polynomially in $n$.
   - *Counterexamples and repairs*:
     - `Papers.arxiv_2305_05565.exists_finite_not_dMax_concentration_mp` (`DMaxCounterexamples.lean`) gives finite parameters $m = 1$, $n = 4$, $p = 1/9$, $t = 7/20$ with $m p / t^2 < \mathbb{P}(|d_{\max} - \mathbb{E} d_{\max}| > t) = 1$.
     - `Papers.arxiv_2305_05565.exists_bernoulliHSRegime_not_dMax_concentration_mp` (`DMaxCounterexamples.lean`) exhibits `IsBernoulliHSRegime` parameters $m(n) = \lceil n^{1/4}\rceil$, $p(n) = n^{-3/4}$, $\delta = 3/4$, $t = 1/10$ with $m p / t^2 < \mathbb{P}(|d_{\max} - \mathbb{E} d_{\max}| > t) = 1$ eventually.
     - `Papers.arxiv_2305_05565.exists_not_chebyshev_whp_threshold` and
       `Papers.arxiv_2305_05565.exists_not_chebyshev_whp_sparse` (`DegreeRemarks.lean`) show that neither $m p / (c\,\mathbb{E} d_{\max})^2$ nor $\mathbb{E} d_{\max} / (c\,\mathbb{E} d_{\max})^2$ decays polynomially in $n$ in threshold ($m p \sim \log n$) or very sparse ($m p \ll 1$) regimes.
     - `Papers.arxiv_2305_05565.variance_dMax_le_one_sub_mul_expectedDMax`,
       `Papers.arxiv_2305_05565.variance_dMax_le_expectedDMax`, and
       `Papers.arxiv_2305_05565.measureReal_abs_dMax_sub_expectedDMax_gt_le` (`VarianceConcentration.lean`) establish the entrywise Efron–Stein variance bound $\mathrm{Var}(d_{\max}) \le (1 - p)\,\mathbb{E} d_{\max} \le \mathbb{E} d_{\max}$ and the repaired Chebyshev tail bound $\mathbb{E} d_{\max} / t^2$. Separately, `Papers.arxiv_2305_05565.exists_pos_holdsWHP_dMax_le_mul_expectedDMax` (`MaxDegree.lean`) proves `\label{lemma:d_max_concentration_whp}` (`main.tex:484-512`) unconditionally via MGF/Chernoff concentration.

2. **Point-mass conquering bound when $m p \ll \log n$ (`\label{lemma:mp<logn_conquering_logn}`, `main.tex:427-433`)**
   - *Source statement*: Claims that whenever $m p \ll \log n$ and $\varepsilon > 0$,
     $\mathbb{P}(\mathrm{Bin}(m, p) = \lceil (\varepsilon / 8) \log n / \log(\log n / (m p))\rceil) \ge n^{-\varepsilon}$
     for large $n$.
   - *Discrepancy*: Under `IsBernoulliHSRegime`, $m p \ll \log n$ includes very
     sparse instances with $m p \ll n^{-\varepsilon}$ where
     $g_n := \log n / \log(\log n / (m p))$ remains bounded. Then
     $\lceil (\varepsilon / 8) g_n \rceil \ge 1$, so the singleton probability
     is at most $m p < n^{-\varepsilon}$.
   - *Counterexample and repair*:
     - `Papers.arxiv_2305_05565.exists_bernoulliHSRegime_not_mp_lt_logn_conquering_logn` (`MaxDegree.lean`) gives $m(n) = \lceil n^{1/4}\rceil$, $p(n) = n^{-7/8}$ ($\delta = 7/8$, $\varepsilon = 1/2$) satisfying `IsBernoulliHSRegime` and $m p / \log n \to 0$ where the singleton probability is strictly below $n^{-1/2}$ eventually.
     - `Papers.arxiv_2305_05565.eventually_binomial_real_conquering_logn_ge` (`MaxDegree.lean`) proves the sharp bound under the additional hypothesis $g_n \to \infty$, while all downstream Section 5 `dMax` expectations and high-probability upper bounds are proved without requiring $g_n \to \infty$ by handling the bounded-$\mathbb{E} d_{\max}$ case directly (`expectedDMax_ge_sparse_const`, `exists_pos_eventually_mul_le_expectedDMax_sparse`, `exists_pos_holdsWHP_dMax_le_mul_expectedDMax`).

3. **Geometric-decay binomial point-mass lower bound (`\label{lemma:geom_alg}`, `appendix.tex:232-240`)**
   - *Source statement*: For $m p \lesssim \log n$ and $\varepsilon > 0$, claims
     existence of constants $\tau > 0$ and $1 < \alpha < \beta$ such that for all
     $k \lesssim \log n$ and $\beta^{-k-1} m \le \tilde{m} \le \beta^{-k} m$,
     $\mathbb{P}(\mathrm{Bin}(\tilde{m}, p) = \lceil (\alpha / \beta)^k \tau \mathbb{E} d_{\max} \rceil) \ge n^{-\varepsilon}$
     for large $n$.
   - *Discrepancy*: First, when $m p \ll 1$ ($\mathbb{E} d_{\max}$ bounded), even
     at $k = 0$ and $\tilde{m} = m$ the target is at least $1$, giving probability
     at most $m p < n^{-\varepsilon}$. Second, even when $m p = \Theta(\log n)$,
     if $k \lesssim \log n$ is allowed to exceed $\log \mathbb{E} d_{\max} / \log \beta$,
     then $\tilde{m} p$ decays polynomially while the target remains at least $1$,
     forcing the probability below $n^{-\varepsilon}$. Third, across the combined
     sparse-to-threshold range $m p \le D \log n$, the proof interpolates $\tau_n$
     within a compact interval $[\tau_{\min}, \tau_{\max}] \subset (0, \infty)$
     (reducing to a fixed constant $\tau > 0$ when $m p / \log n \to 0$).
   - *Counterexamples and repairs*:
     - `Papers.arxiv_2305_05565.exists_bernoulliHSRegime_not_geom_alg_at_zero` (`GeomAlgBounds.lean`) refutes the $k = 0$ bound under `IsBernoulliHSRegime` with $m p \le \log n$.
     - `Papers.arxiv_2305_05565.exists_bernoulliHSRegime_not_geom_alg_large_k` (`GeomAlgBounds.lean`) refutes unrestricted $k \lesssim \log n$ even when $\log n \le m p \le 2\log n$.
     - `Papers.arxiv_2305_05565.eventually_binomial_real_geom_alg_ge` and
       `Papers.arxiv_2305_05565.eventually_binomial_real_geom_alg_sparse_ge` (`GeomAlgBounds.lean`) establish the sharp uniform lower bounds under $M_0 \le \mathbb{E} d_{\max}$ and $\beta^k \le \mathbb{E} d_{\max}$.

4. **One-step `BlockGreedy` progress schedules (`\label{lemma:find_one_col_lb}`, `main.tex:610-650`)**
   - *Source statement*: Defines target decrements $f_t$ in Cases (i)–(iii)
     (setting $f_t = \lceil m p (1 - p)^{t - 1} \rceil$ in the dense case, and
     $f_t = \lceil (\alpha/\beta)^k \tau \mathbb{E} d_{\max}\rceil$ when
     $m p \lesssim \log n$) so that $F_K \ge m - K$ and
     $\mathbb{P}(\mathrm{Bin}(m - F_{t-1}, p) \ge f_t) \ge n^{-\varepsilon}$ for all
     $t \le K$.
   - *Discrepancy*: First, when $m p \ll 1$, no schedule with $K \le m - 1$ and
     $F_K \ge m - K$ can guarantee $\mathbb{P}(\mathrm{Bin}(m - F_{t-1}, p) \ge f_t) \ge n^{-1/2}$
     at every step because any positive $f_t$ at the first active step has
     probability at most $m p < n^{-1/2}$; instead `BlockGreedy` achieves the
     optimal $2K \sim m / \mathbb{E} d_{\max}$ count via $f_t = 0$ and $K = m$ in
     the bounded-$\mathbb{E} d_{\max}$ subcase. Second, in the dense case, literal
     uncoupled ceiling targets $f_t = \lceil m p (1 - p)^{t-1}\rceil$ can overshoot
     $m - F_{t-1}$ (for $m = 1, p = 1/10$, $f_0 = f_1 = 1$, giving
     $m - f_0 = 0 < f_1$ and $\mathbb{P}(\mathrm{Bin}(0, p) \ge 1) = 0$). (Notice
     also that `appendix.tex:598` writes $(1-p)^s$ instead of $(1-p)^{t-1}$.)
   - *Counterexamples and repairs*:
     - `Papers.arxiv_2305_05565.exists_bernoulliHSRegime_not_find_one_col_lb_subconst` (`DegreeRemarks.lean`) refutes both the literal Case (i) formula and any schedule with $K \le m - 1$ and $F_K \ge m - K$ when $m p \ll 1$.
     - `Papers.arxiv_2305_05565.exists_dense_ceil_schedule_overshoot` (`BlockGreedyCore.lean`) refutes uncoupled dense ceiling schedules at $m = 1, p = 1/10$.
     - Coupled non-overshooting schedules in `BlockGreedySchedules.lean`
       (`exists_blockGreedy_schedule_le_log`) and `BlockGreedyDenseSchedules.lean`
       (`exists_blockGreedy_schedule_of_gt_two_log_cond`,
       `exists_blockGreedy_schedule_gt_two_log`,
       `exists_blockGreedy_schedule_unified`) repair `\label{lemma:find_one_col_lb}`
       and establish all downstream Section 5 `BlockGreedy` results
       unconditionally in `BlockGreedyAnalysis.lean`.

5. **Binomial ceiling-median lower bound (`appendix.tex:596`)**
   - *Source statement*: States in Appendix C (`Case mp \gg \log n`) that
     $\mathbb{P}(\mathrm{Bin}(\tilde{m}, p) \ge \lceil \tilde{m} p \rceil) \ge 1/3$
     for any $\tilde{m}$.
   - *Discrepancy*: With ceiling rounding, $\tilde{m} = 1$ and $p = 1/10$ yield
     $\lceil \tilde{m} p \rceil = 1$ and
     $\mathbb{P}(\mathrm{Bin}(1, 1/10) \ge 1) = 1/10 < 1/3$.
   - *Counterexample and repair*:
     - `Papers.arxiv_2305_05565.exists_binom_ge_ceil_mul_lt_third` (`BlockGreedyCore.lean`) verifies the counterexample $\tilde{m} = 1, p = 1/10$.
     - `Papers.arxiv_2305_05565.one_half_le_binomial_real_Ici_floor` (`BlockGreedyCore.lean`) proves the sharp Kaas–Buhrman median lower bound
       $\mathbb{P}(\mathrm{Bin}(\tilde{m}, p) \ge \lfloor \tilde{m} p \rfloor) \ge 1/2$
       for all $\tilde{m}$ and $p$, and `BlockGreedyDenseSchedules.lean` uses floor steps $\lfloor r p \rfloor$ in Phase 1.

6. **Stretched-exponential tail rate for `valGr ~ valIP` in dense regimes (`\label{thm:greedy}`, `main.tex:713-718`)**
   - *Source statement*: Under Assumption 1 with
     $\delta < 1/2$, claims $\mathbb{P}(\mathrm{val}_{\mathrm{Gr}} \sim \mathrm{val}_{\mathrm{IP}}) \ge 1 - \exp(-\sqrt{n})$
     for large $n$.
   - *Discrepancy*: The $J$-copy permutation reduction (`main.tex:720-788`) proves
     $\mathbb{P}(\mathrm{val}_{\mathrm{Gr}} \le 2 K_n) \ge 1 - \exp(-\sqrt{n})$
     for the deterministic `BlockGreedy` horizon $K_n$. However, relating $K_n$
     to $\mathrm{val}_{\mathrm{IP}}$ in the dense regime depends on the first-moment
     lower bound (`\label{lemma:first_moment_mp_large}`, `main.tex:344-350`),
     which only gives polynomial high probability $1 - n^{-D}$ rather than
     $1 - \exp(-\sqrt{n})$. When $m(n) = \lceil n^{1/4}\rceil$ and $p(n) = 1/2$
     ($\delta = 1/4 < 1/2$), a planted 3-column hitting set together with $L$
     ternary trap columns occurs with probability at least $2^{-((L+3)m + 1)} \gg \exp(-\sqrt{n})$
     and forces $\mathrm{val}_{\mathrm{IP}} \le 3$ while $\mathrm{val}_{\mathrm{Gr}} > L$.
   - *Counterexample and repair*:
     - `Papers.arxiv_2305_05565.exists_bernoulliHSRegime_not_greedy_ratio_stretched_exp` (`GreedyCounterexample.lean`) proves that for $m(n) = \lceil n^{1/4}\rceil$, $p(n) = 1/2$, $\delta = 1/4 < 1/2$, and every $C > 0$, $\mathbb{P}(\mathrm{IsIPFeasible}\;A \land \mathrm{val}_{\mathrm{Gr}}\;A \le C\,\mathrm{val}_{\mathrm{IP}}\;A) < 1 - \exp(-\sqrt{n})$ eventually.
     - `Papers.arxiv_2305_05565.exists_pos_measureReal_valGr_unified`,
       `Papers.arxiv_2305_05565.exists_pos_measureReal_valGr_le_div_expectedDMax`, and
       `Papers.arxiv_2305_05565.exists_pos_measureReal_valGr_le_div_p_mul_log` (`GreedyReduction.lean`) separate the stretched-exponential bound
       $\mathbb{P}(\mathrm{IsIPFeasible}\;A \land \mathrm{val}_{\mathrm{Gr}}\;A \le 2 K_n) \ge 1 - \exp(-\sqrt{n})$
       from the polynomial `HoldsWHP` ratio equivalence
       $\mathrm{val}_{\mathrm{IP}} \le \mathrm{val}_{\mathrm{Gr}} \le C_{\mathrm{hi}}\,\mathrm{val}_{\mathrm{IP}}$, together with the sparse, threshold, and dense regime equivalences in `GreedyReduction.lean`.
