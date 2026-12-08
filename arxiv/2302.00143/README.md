# How many Dice Rolls Would It Take to Reach Your Favorite Kind of Number? (`arXiv:2302.00143v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the symbolic-computational generating-function recurrences, dynamic
programming formulas, probability-measure bridges, quantitative renewal/Chebyshev survival-tail
bounds, unconditional $L^p$ integrability, truncation convergence, Wald identities, and concrete
number-theoretic hitting games from `arXiv:2302.00143v1` (`arXiv:2302.00143v1`).

## Formalization Notes

The notes below record the compiled-source statement discrepancy observed in the Plain TeX source
`main.tex` of Lucy Martinez and Doron Zeilberger, *"How many Dice
Rolls Would It Take to Reach Your Favorite Kind of Number?"* (compiled TeX title: *"How Many Dice
Rolls Would It Take to Hit Your Favorite Kind of Number?"*, `arXiv:2302.00143v1` /
`arXiv:2302.00143v1`, Jan. 31, 2023), together with its genuine-carrier counterexample and sharp
repair in `Papers.arxiv_2302_00143`.

---

### 1. Relative vs. Absolute Expected Exiting Location when `init > 0` (`main.tex` L187, L349, L379)

- **Compiled source (`main.tex` L187, L349, L379, `arXiv:2302.00143v1`)**: At `main.tex` L349
  (prior to specializing to the Alon--Malinovsky `init = 0` case at L357), $L_R$ is introduced in
  prose as *"Conditioned on that event, what is the expected location (relative to the starting
  place) where you wind up at? Let's call it $L_R$."* At `main.tex` L187 and L379, however, `GFpG`
  initializes $S_0(x) := x^{\mathrm{init}}$ and defines
  $$L_R = \left.\frac{\partial}{\partial x} \overline{F}_R(t, x)\right|_{x=1,\, t=1}.$$
- **Counterexample and formalization**:
  - Because $S_0(x) = x^{\mathrm{init}}$ tracks the **absolute** running total
    $\omega(k) = \mathrm{init} + \sum_{j=1}^k X_j$, differentiating $\overline{F}_R(t, x)$ at
    $(1, 1)$ yields the conditional expectation of the absolute exiting location
    $\mathbb{E}[\omega(T) \mid T \le R]$ (`truncCondLocation_eq_cond_integral` in
    `GeneratingBridge.lean`) rather than the displacement $\omega(T) - \mathrm{init}$ whenever
    $\mathrm{init} \ge 1$ and $a_R > 0$. In particular, for the paper's perfect-square game started
    at $\mathrm{init} = 2$ (`main.tex` L314) at $R = 1$, rolling $2$ reaches $4 = 2^2$ with
    probability $a_1 \ge 1/6 > 0$ and `truncCondLocation 6 (fun _ ↦ 1/6) 2 IsSquare 1` strictly
    differs from the conditional expected displacement $\mathbb{E}[\omega(T) - 2 \mid T \le 1]$,
    proved in `Papers.arxiv_2302_00143.truncCondLocation_standard_isSquare_two_one_ne_displacement`
    (`Applications.lean`).
  - The sharp identity for arbitrary $\mathrm{init}$ and $a_R > 0$ is
    $$L_R - \mathrm{init} = \mathbb{E}[\omega(T) - \mathrm{init} \mid T \le R],$$
    proved in `Papers.arxiv_2302_00143.truncCondLocation_sub_init_eq_cond_displacement`
    (`Applications.lean`, matching Wald's first identity
    `exitMeanLocation_eq_add_dieMean_mul_exitMeanDuration`, $L_\infty = \mathrm{init} + \mu M_\infty$,
    and coinciding with displacement when $\mathrm{init} = 0$).

## Source & Attribution

- **Title**: *How many Dice Rolls Would It Take to Reach Your Favorite Kind of Number?* (compiled
  TeX title: *How Many Dice Rolls Would It Take to Hit Your Favorite Kind of Number?*)
- **Author(s)**: Lucy Martinez, Doron Zeilberger
- **Copyright**: Copyright © 2023 Lucy Martinez, Doron Zeilberger (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00143 (`arXiv:2302.00143v1`, version `arXiv:2302.00143v1`,
  submitted 2023-01-31); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, recurrence, identity, asymptotic limit, and concrete game theorem in
`Papers.arxiv_2302_00143` is proved **under standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`), with zero additional axioms or megatheorems and zero open
conjecture hypotheses:

- **Symbolic and dynamic-programming recurrences**: The polynomial extraction operator
  $\mathcal{P}$ (`extractTarget`), die generating polynomial $P(x)$ (`diePoly`, `fairDiePoly`),
  survivor/inductee/bivariate PGF recurrence (`survivePoly`, `inducteePoly`, `truncBivariatePGF`,
  modeling `GFpG(n, R, init, t, x, P)`), dynamic-programming survival table $p(k, n)$
  (`dpRecurrence`, `surviveProb`), round survival probability $p(k)$ (`roundSurviveProb`), truncated
  expectation $E_K$ (`dpTruncExpectation`), truncated exit probability $a_R = F_R(1, 1)$
  (`truncExitProb`), conditional PGF $\overline{F}_R(t, x) = F_R(t, x) / a_R$ (`condTruncPGF`), and
  conditional means, variances, central moments, skewness, kurtosis, covariance, and correlation are
  all formalized and proved to match their path-space expectations under `diceWalkLaw` and the
  conditional probability measure `condDiceLaw`.
- **Rigorous tail decay, integrability, and asymptotic limits**: Although the source paper treats
  its large-$R$ numerical tables heuristically while discussing Alon and Malinovsky's rigorous tail
  analysis, this formalization proves under standard Lean axioms (using lattice Blackwell renewal
  theory from `TauCeti` together with Chebyshev prime-window bounds from `Mathlib` and
  `PaperLib`, without needing the Prime Number Theorem) that for **every** aperiodic bounded-step
  die (`fairDiePMF` and general `loadedDiePMF`) and arbitrary starting point `init : ℕ`:
  1. Every infinite target set $P \subseteq \mathbb{N}$ is hit in finitely many rolls almost surely
     (`ae_hittingRound_ne_top_of_infinite`), so $a_R \to 1$.
  2. For primes (`Nat.Prime`), products of $k \ge 1$ distinct primes (`IsDistinctPrimeProduct k`),
     and perfect squares (`IsSquare`), the survival probability decays super-polynomially
     (`(K + 1)^p * roundSurviveProb ... → 0` for all $p \in \mathbb{N}$), both exit duration $T$
     (`exitRoundVal`) and exit location $X_T$ (`exitLocation`) belong to $L^p$ for every finite
     $p \ne \infty$, and $E_K \to M_\infty$, $M_R \to M_\infty$, $L_R \to L_\infty$, conditional
     variances, skewness, kurtosis, covariance, and correlation $\rho_R \to \rho_\infty$ all
     converge as $R \to \infty$, with explicit tail error bounds and Wald's first and second
     identities ($L_\infty = \mathrm{init} + \mu M_\infty$ and
     $\mathbb{E}[(X_T - \mathrm{init} - \mu T)^2] = \sigma^2 M_\infty$).
- **Numerical tables and external Maple logs**: External Maple script outputs (`HIT1.txt`,
  `HIT2.txt`, `oHIT1*.txt`, `oHIT2*.txt`, `oHIT2pics.pdf`) and heuristic multi-hundred round
  decimal displays ($R = 200, 400, 1000$ at `main.tex` L383–446 and the Preface decimal expansion
  at `main.tex` L86–89, where L89 prints 81 digits rather than 103 and L417/L444 repeat the printed
  digits of $M_{400}$ from L403) are represented structurally by the exact rational recurrences
  over `ℚ`, verified symbolically at $R = 1, 2$ and paired with the rigorous convergence and lower
  bound theorems (`16 / 9 < M_∞`, positive variances, Wald identities) above; note also that for
  primes from `0` the upper endpoint $6k$ is composite (`eval_truncBivariatePGF_standard_prime_eq_sum_Ico`),
  whereas for general `GFpG` targets such as `IsSquare` the closed endpoint $\mathrm{init} + n k$
  can carry positive hitting mass (`hitProb_standard_isSquare_endpoint_pos`). The relative-vs-absolute
  exiting location discrepancy for $\mathrm{init} > 0$ is recorded with its counterexample and
  repair in `## Formalization Notes`.

## Module Architecture

All declarations reside in `namespace Papers.arxiv_2302_00143` and are re-exported by
[`Papers/arxiv_2302_00143/`](Papers/arxiv_2302_00143/):

| Module | Contents |
|:--- |:--- |
| [`TargetSets.lean`](Papers/arxiv_2302_00143/TargetSets.lean) | `IsDistinctPrimeProduct`, squareness of `0, 1` vs. `¬ IsSquare 2`, unbounded counts in dyadic windows `(2X, 4X]` for primes, $k$-distinct-prime products, and squares, and infinitude of each target class. |
| [`SymbolicRecurrence.lean`](Papers/arxiv_2302_00143/SymbolicRecurrence.lean) | `extractTarget` ($\mathcal{P}$), `diePoly`, `fairDiePoly`, `survivePoly` ($S_R$), `inducteePoly` ($N_R$), `truncBivariatePGF` ($F_R$), `truncExitProb` ($a_R$), `condTruncPGF` ($\overline{F}_R$), `truncCondDuration` ($M_R$), `truncCondLocation` ($L_R$), `MvPolynomial.pderiv` & `HasDerivAt` bridges, ring/field-homomorphism transfers, and exact worked formulas for $R = 1, 2$. |
| [`Defs.lean`](Papers/arxiv_2302_00143/Defs.lean) | `loadedDiePMF`, `fairDiePMF`, `standardDiePMF`, `diceWalkLaw` (via `TauCeti` Markov-chain laws), `hittingRound`, `surviveProb`, `hitProb`, `roundSurviveProb`, `dpTruncExpectation` ($E_K$), `dpRecurrence` (`dpRecurrence_eq_surviveProb`), and exact Preface round-1/round-2 prime-hitting probabilities and geometric survival lower bounds. |
| [`AlmostSureAndMoments.lean`](Papers/arxiv_2302_00143/AlmostSureAndMoments.lean) | Lattice Blackwell renewal hitting lower bound (`tendsto_prob_exists_eq_inv_mean`, `exists_pos_hit_singleton_ge`), overshoot stopping times, strong-Markov miss-probability product bound (`roundSurviveProb_le_pow_of_spaced`), and almost-sure termination (`ae_hittingRound_ne_top_of_infinite`). |
| [`GeneratingBridge.lean`](Papers/arxiv_2302_00143/GeneratingBridge.lean) | Identification of `survivePoly` / `inducteePoly` / `truncBivariatePGF` with `surviveProb` / `hitProb` / path-space set integrals, `exitRoundVal` and `exitLocation`, conditional path law `condDiceLaw`, raw conditional moments, and Pearson skewness--kurtosis inequality $\gamma_1^2 + 1 \le \beta_2$. |
| [`ConditionalPGFMoments.lean`](Papers/arxiv_2302_00143/ConditionalPGFMoments.lean) | Second and mixed partial derivatives of $F_R$ and $\overline{F}_R$ at $(1, 1)$, conditional factorial and central moments up to order $4$, conditional variance, covariance, skewness, kurtosis, Pearson correlation (`abs_truncCondCorr_le_one`), and exact rational moments at $R = 1, 2$. |
| [`TailDecayAndIntegrability.lean`](Papers/arxiv_2302_00143/TailDecayAndIntegrability.lean) | Spaced-target lower bounds of order $K / \log K$ (primes and $k$-prime products) and $\sqrt{K}$ (squares), super-polynomial survival tail decay, `MemLp` integrability for all finite $p \ne \infty$, and unconditional asymptotic moments $M_\infty$, $L_\infty$, $\mathrm{Var}$, $\mathrm{Cov}$, $\gamma_1$, $\beta_2$, $\rho_\infty$. |
| [`AsymptoticsAndWald.lean`](Papers/arxiv_2302_00143/AsymptoticsAndWald.lean) | Convergence $a_R \to 1$, $E_K \to M_\infty$, $M_R \to M_\infty$, $L_R \to L_\infty$, and convergence of all higher conditional moments, variances, skewness, kurtosis, covariance, and correlation as $R \to \infty$; explicit tail truncation bounds; Wald's first and second identities on `diceWalkLaw`. |
| [`Applications.lean`](Papers/arxiv_2302_00143/Applications.lean) | Concrete theorems for the standard six-sided prime game (`16 / 9 < M_∞`, positive duration and location variances, Wald identities, full convergence suite), `init = 10 ^ 10`, general fair $n$-sided and loaded dice, $k = 2, 3, 4$ distinct-prime products, perfect squares from `init = 2`, `[k, 6k)` prime-sum equivalence vs. general closed support, and relative vs. absolute exit location. |

## Source Correspondence Highlights

| Source Passage (`main.tex`) | Key Lean Declarations |
|:--- |:--- |
| Preface: round-1 & round-2 prime probabilities ($1/2$, $1/9, 1/18, 1/18$, $2/9$, $5/18$) and positive survival at every horizon (`L60–80`) | `prob_hit_one_standard_prime`, `prob_first_{one,four,six}_hit_two_standard_prime`, `prob_hit_two_standard_prime`, `prob_survive_two_standard_prime`, `survive_standard_prime_lower_bound`, `pos_survive_standard_prime` |
| Numerical Dynamical Programming: $p(k, n)$, $p(k+1)$, $E_K = \sum_{k=1}^K p(k)$, convergence $E_K \to M_\infty$ (`L96–112`) | `dpRecurrence`, `surviveProb`, `dpRecurrence_eq_surviveProb`, `roundSurviveProb_succ_eq_sum_surviveProb`, `dpTruncExpectation`, `tendsto_dpTruncExpectation_exitMeanDuration`, `exitMeanDuration_eq_tsum_roundSurviveProb` |
| Variants: `init = 10^{10}`, $n$-sided fair dice, loaded dice, products of $k$ distinct primes, perfect squares from non-squares (`L117–141`, `L272–334`) | `IsDistinctPrimeProduct`, `standard_prime_from_ten_pow_ten`, `fairDie_prime_suite`, `loadedDie_prime_suite`, `fairDie_distinctPrimeProduct_suite`, `standardDie_distinctPrimeProduct_two_three_four`, `fairDie_isSquare_from_two_suite`, `standardDie_isSquare_from_two` |
| Symbolic PGF model: $\mathcal{P}$, $P(x)$, $N_R$, $S_R$, $F_R(t, x)$, worked example & rounds $R = 1, 2$ (`L150–265`) | `extractTarget`, `extractTarget_example_tex`, `diePoly`, `survivePoly`, `inducteePoly`, `truncBivariatePGF`, `coeff_survivePoly_eq_surviveProb`, `coeff_inducteePoly_eq_hitProb`, `eval_truncBivariatePGF_eq_setIntegral`, `eval_truncBivariatePGF_standard_prime_eq_sum_Ico`, `hitProb_standard_isSquare_endpoint_pos`, `*_standard_prime_{one,two}` |
| Conditional PGF $\overline{F}_R = F_R / a_R$, $a_R, M_R, L_R$, higher/mixed moments, correlation, limits $M_\infty, L_\infty$, and tail bounds (`L158–160`, `L234–238`, `L345–432`) | `truncExitProb`, `condTruncPGF`, `truncCondDuration`, `truncCondLocation`, `truncCondLocation_sub_init_eq_cond_displacement`, `truncCond{Duration,Location}{Var,Skewness,Kurtosis}`, `truncCondCov`, `truncCondCorr`, `tendsto_truncExitProb_one`, `tendsto_truncCond{Duration,Location}_exitMean{Duration,Location}`, `exitMeanDuration_sub_truncCondDuration_le`, `convergence_suite_standard_prime`, `wald_identities_standard_prime` |
