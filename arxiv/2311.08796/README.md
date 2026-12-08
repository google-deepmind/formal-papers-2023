# Interacting Edge-Reinforced Random Walks (`arXiv:2311.08796v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nina Gantert, Fabian Michel, and Guilherme Reis, *Interacting Edge-Reinforced Random Walks* (`arXiv:2311.08796v1`), verified entirely **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

## Source & Attribution

- **Title**: *Interacting Edge-Reinforced Random Walks*
- **Author(s)**: Nina Gantert, Fabian Michel, Guilherme Reis
- **Copyright**: Copyright © 2023 Nina Gantert, Fabian Michel, Guilherme Reis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.08796 (`arXiv:2311.08796v1`, 2023-11-15); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** None. The paper's three open conjectures (`conj:two_pl_urn_limit`, `conj:limit_rand_atoms`, and `conj:two_pl_urn_limit_rand`) are defined as `Prop` predicates (`ConjectureTwoPlUrnLimitAlt`, `ConjectureLimitRandAtoms`, `ConjectureTwoPlUrnLimitRand` in `Papers.arxiv_2311_08796`) and are not assumed or axiomatized.

## Scope

- **Compiled Results Formalized**: Every compiled mathematical definition, lemma, proposition, theorem, and corollary of `arXiv:2311.08796v1` (`main.tex`) is formalized, including Ionescu–Tulcea canonical path-space constructions on `MultiPathSpace K := ℕ → Fin K → ℤ` for the $K$-walker walk on $\mathbb{Z}$ (`multiWalkerERRWMeasure`) and the alternating and random-selection two-walker walks on $P_3 = \{-1, 0, 1\}$ (`alternatingSegmentMeasure`, `randomSegmentMeasure`). (The empirical Monte Carlo CDF plots in §3.4 are simulation illustrations supporting the conjectures rather than theorem statements.)
- **Localized Source Discrepancies**: Two localized statement/proof discrepancies in `main.tex` (`arXiv:2311.08796v1`) are resolved directly with compiling counterexample theorems and a sharp repaired theorem under `## Formalization Notes` below.

## Formalization Notes

All notes below refer to the compiled LaTeX source `main.tex` of Nina Gantert, Fabian Michel, and Guilherme Reis, *Interacting Edge-Reinforced Random Walks* (`arXiv:2311.08796v1`, 2023-11-15). Both items are localized discrepancies repaired directly in the formalization, with compiling counterexample theorems verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

1. **Variance Rescaling Factor in Weak Convergence of $\sqrt{n}(N_n - M_\infty^{\mathrm{alt}})$ (`thm:main-alternating` (ii), `main.tex:771–774`, `arXiv:2311.08796v1`)**:
   - *Source statement*: After proving in Eq. (3.1) (`main.tex:766–770`) that the 4-step sampled martingale $M_n^{\mathrm{alt}} = N_{4n}$ satisfies the almost sure conditional central limit theorem $\sqrt{n}(M_n^{\mathrm{alt}} - M_\infty^{\mathrm{alt}}) \to \mathcal{N}(0, \frac{1}{2}M_\infty^{\mathrm{alt}}(1 - M_\infty^{\mathrm{alt}}))$ along $(\mathcal{G}_n)_{n \ge 0}$, the text invokes `lemma:weakconv` to state that $\sqrt{n}(N_n - M_\infty^{\mathrm{alt}}) \to \overline{\mathcal{N}}(0, \frac{1}{2}M_\infty^{\mathrm{alt}}(1 - M_\infty^{\mathrm{alt}}))$ weakly.
   - *Resolution*: Because $M_k^{\mathrm{alt}} = N_{4k}$ for $k = \lfloor n/4 \rfloor$ and $|N_n - N_{4\lfloor n/4 \rfloor}| = O(1/n)$, the quantity asymptotically within $o(1)$ a.s. of $\sqrt{k}(M_k^{\mathrm{alt}} - M_\infty^{\mathrm{alt}})$ is $\sqrt{n/4}\,(N_n - M_\infty^{\mathrm{alt}}) = \frac{1}{2}\sqrt{n}(N_n - M_\infty^{\mathrm{alt}})$, so rescaling to $\sqrt{n}(N_n - M_\infty^{\mathrm{alt}})$ multiplies the variance by $4$ to yield $2 M_\infty^{\mathrm{alt}}(1 - M_\infty^{\mathrm{alt}})$. By part (iii) (`thm:main-alternating` (iii)), $0 < M_\infty^{\mathrm{alt}}(1 - M_\infty^{\mathrm{alt}})$ almost surely, so the two Gaussian mixtures have strictly different characteristic functions at $t = 1$.
   - *Lean verification*: `Papers.arxiv_2311_08796.not_tendstoInDistribution_sqrt_mul_leftProportion_sub_altLimit_half_canonical` (`Segment/AlternatingAtoms.lean`) disproves the literal $\frac{1}{2}$ variance mixture on `(multiCoord, alternatingSegmentMeasure)`; `IsAlternatingSegmentERRW.tendstoInDistribution_sqrt_div_two_mul_leftProportion_sub_altLimit` proves the $\frac{1}{2}$ variance limit for $\frac{1}{2}\sqrt{n}(N_n - M_\infty^{\mathrm{alt}})$, and `tendstoInDistribution_sqrt_mul_leftProportion_sub_altLimit` / `tendstoInDistribution_sqrt_mul_leftProportion_sub_altLimit_canonical` / `altWalkersMain` prove the sharp $2 M_\infty^{\mathrm{alt}}(1 - M_\infty^{\mathrm{alt}})$ mixture limit for $\sqrt{n}(N_n - M_\infty^{\mathrm{alt}})$.

2. **Swapped Extension Indices $p_3(\rho)$ and $p_4(\rho)$ in the Proof of `lem:two_pl_urn_rand_recursion` (`main.tex:1508–1509, 1518`, `arXiv:2311.08796v1`)**:
   - *Source statement*: When $\mathrm{left}(\rho) = 1$ (outer walker at $-1$, center walker at $0$ after $2l - 1$ steps), the proof lists $L_n$ (last walker returning to $0$ comes from $-1$) as occurring for $p_1(\rho), p_2(\rho), p_4(\rho)$ and failing for $p_3(\rho)$, summing $\mathbb{P}_{p_1(\rho), a, b} + \mathbb{P}_{p_2(\rho), a, b} + \mathbb{P}_{p_4(\rho), a, b}$ on line 1518.
   - *Resolution*: Under the definitions (`main.tex:1351–1355`, `fig:new_paths`), in $p_3(\rho)$ the center walker steps right to $+1$ and returns to $0$ before the outer walker returns from $-1$ (so $L_n$ occurs), whereas in $p_4(\rho)$ the outer walker returns from $-1$ before the center walker returns from $+1$ (so $L_n$ fails). Since $\mathbb{P}_{p_3(\rho), a, b} = \mathbb{P}_{p_4(\rho), a, b}$ (`pathProb_extendPath`), the algebraic sum and the resulting recursion in `lem:two_pl_urn_rand_recursion` are unaffected.
   - *Lean verification*: `Papers.arxiv_2311_08796.extendPath_isOuterLeft_swap_witness` (`Segment/AlternatingAtoms.lean`) witnesses $\rho = [1_l, 1_r] \in \mathrm{Path}_2$ with `isOuterLeft ρ = true`, `isOuterLeft (extendPath 2 ρ) = true`, and `isOuterLeft (extendPath 3 ρ) = false`, complementing the general theorem `isOuterLeft_extendPath` in `Segment/RandomRecursion.lean`.

## Module Architecture

### Reusable Probability Foundations (`PaperLib/Probability/CentralLimitTheorem/`)

| Module | Contents |
| :--- | :--- |
| `ConditionalConvergence.lean` | Regular conditional distributions (`ProbabilityTheory.condLawMeasure`), `AlmostSureCondConverges`, real and characteristic-function criteria, conditional DCT, filtration coarsening, conditional mixtures (`condMixture`, `gaussianKernel`, `gaussianMixture`), and sharpness witnesses |
| `MartingaleTailSeries.lean` | Deterministic inverse-square tail asymptotics and Crimaldi's adapted tail-series lemma (`lem:a2`) |
| `MartingaleTailCLT.lean` | Crimaldi's conditional martingale tail CLT (`thm:a3`) via McLeish stopped trigonometric products |
| `MartingaleTailWitnesses.lean` | Non-vacuity and jump-envelope / quadratic-variation sharpness witnesses for the conditional martingale tail CLT |

### Paper Formalization (`Papers/arxiv_2311_08796/`)

Exported by [`Papers/arxiv_2311_08796/`](Papers/arxiv_2311_08796/) in `namespace Papers.arxiv_2311_08796`:

- **Two Walkers on $P_3 = \{-1, 0, 1\}$ (`Segment/`)**:
  - `Segment/Model.lean` — linear edge weights (`segmentWeight`), left-edge proportion `leftProportion` ($N_n$), filtrations (`segmentHistory`, `proportionFiltration`, `proportionSubfiltration`), and `IsAlternatingSegmentERRW`.
  - `Segment/RandomPaths.lean` — finite excursion steps `SegmentStep`, valid excursions `excursionPaths`, crossings `leftCrossings`, last-return indicator `isOuterLeft`, and recursive 3-step extensions `extendPath`.
  - `Segment/RandomModel.lean` — stochastic specification `IsRandomSegmentERRW`, path-cylinder tracking `followsStepsFrom`, and conditional step probabilities.
  - `Segment/CanonicalLaw.lean` — Ionescu–Tulcea path-space measures `alternatingSegmentMeasure` and `randomSegmentMeasure` satisfying `isAlternatingSegmentERRW_canonical` and `isRandomSegmentERRW_canonical`.
  - `Segment/AlternatingMartingale.lean` — sampled martingale `altMartingale` ($M_n^{\mathrm{alt}} = N_{4n}$), limit `altLimit` ($M_\infty^{\mathrm{alt}}$), `thm:main-alternating` (i), and CLT moment estimates.
  - `Segment/AlternatingCLT.lean` — bridge `lemma:weakconv`, tail quadratic variation `eq:secon_step`, `thm:main-alternating` (ii) (`eq:altwalkersclt`), and the repaired weak convergence theorem.
  - `Segment/AlternatingTailBound.lean` — outward departure times, double-factorial combinatorial tail bound (`eq:claim1`), and boundary tail estimate $\limsup \mathbb{P}(M_n^{\mathrm{alt}} \le \varepsilon/\sqrt{n}) \le 9\sqrt{\varepsilon}$ (`eq:pnc_lim_inequ`).
  - `Segment/RandomRecursion.lean` — path decomposition `lem:rec_path_union`, extension formulas `lem:rec_path_construc`, coupled recursion `lem:two_pl_urn_rand_recursion`, and closed-form solution `cor:two_pl_urn_rand_recursion_solved`.
  - `Segment/RandomStopping.lean` — guarded $\mathbb{N}_\infty$ meeting times `randMeetingENat` ($\tau_n$), geometric return law `lem:two_pl_urn_rand_meeting_time`, and `thm:randwalkersmain` (ii).
  - `Segment/RandomSelection.lean` — sampled martingale `randMartingale` ($M_n^{\mathrm{rd}} = N_{\tau_n}$), `lem:two_pl_urn_mart_rand`, Borel–Cantelli convergence of $N_n$ (`thm:randwalkersmain` (iii)), and bundled `randWalkersMain`.
  - `Segment/AlternatingAtoms.lean` — interior and boundary non-atomicity (`thm:main-alternating` (iii)), bundled `altWalkersMain`, the three open-conjecture `Prop` definitions, and the counterexample theorems for both source discrepancies.
- **$K$ Walkers on $\mathbb{Z}$ (`MultiWalker/`)**:
  - `MultiWalker/Model.lean` — `IsReinforcementScheme`, `linearReinforcement`, `IsSingleWalkerERRW`, `IsMultiWalkerERRW`, and canonical Ionescu–Tulcea measure `multiWalkerERRWMeasure`.
  - `MultiWalker/LawInvariance.lean` — finite-cylinder law uniqueness `map_eq_canonical` and spatial translation, reflection, walker-permutation, and conditioned time-shift invariances.
  - `MultiWalker/Events.lean` — transience, recurrence, finite range (`def:rectrans_multiple`), infinite meetings, and discrete intermediate value theorem.
  - `MultiWalker/ReturnOrFiniteNew.lean` — Davis-type martingale argument proving `lem:retRootOrFinManyNew`.
  - `MultiWalker/LabelExchange.lean` — excursion-level label-swapping measure-preservation proving `lem:labelExchange`.
  - `MultiWalker/RecurrenceDichotomy.lean` — simultaneous recurrence vs. finite-range dichotomy `thm:allRecurrentOrAllFiniteRange`.
  - `MultiWalker/SequenceType.lean` — sequence-type reinforcement schemes and series dichotomy `thm:seqtypefinrange`.

## Source-to-Lean Correspondence

| Source Label (`main.tex`) | Lean Declaration(s) |
| :--- | :--- |
| `def:errw` | `IsReinforcementScheme`, `linearReinforcement`, `IsSingleWalkerERRW`, `IsMultiWalkerERRW` |
| `def:conditionalas` | `ProbabilityTheory.AlmostSureCondConverges`, `almostSureCondConverges_real_iff_forall_boundedContinuous` |
| `lemma:weakconv` | `tendstoInDistribution_of_almostSureCondConverges_sub_zero` |
| `thm:a3` | `ProbabilityTheory.Martingale.almostSureCondConverges_sqrt_mul_sub_limit_gaussian*` |
| `lem:a2` | `ProbabilityTheory.ae_tendsto_mul_tsum_tail_sq_div*` |
| `thm:main-alternating` (i) | `IsAlternatingSegmentERRW.altWalkersMartingaleMain` (and `altWalkersMain`) |
| `thm:main-alternating` (ii), `eq:altwalkersclt`, `eq:secon_step` | `IsAlternatingSegmentERRW.ae_tendsto_tailQuadVar_altMartingale`, `altWalkersCLT_proportionFiltration`, repaired `tendstoInDistribution_sqrt_mul_leftProportion_sub_altLimit` (disproof: `not_tendstoInDistribution_sqrt_mul_leftProportion_sub_altLimit_half_canonical`) |
| `thm:main-alternating` (iii), `eq:pnc_lim_inequ`, `eq:claim1` | `IsAlternatingSegmentERRW.prob_altLimit_eq_zero`, `not_ae_eq_const_altLimit`, `IsAlternatingSegmentERRW.limsup_prob_altMartingale_le_div_sqrt_le` |
| `conj:two_pl_urn_limit` | `ConjectureTwoPlUrnLimitAlt` |
| `thm:randwalkersmain` (i)–(iii) | `IsRandomSegmentERRW.randWalkersMain`, `randWalkersMain_canonical` |
| `lem:two_pl_urn_mart_rand`, `lem:two_pl_urn_rand_meeting_time` | `IsRandomSegmentERRW.martingale_randMartingale`, `prob_randMeetingTime_sub_eq`, `integral_randMeetingTime_sub_eq_four` |
| `lem:rec_path_union`, `lem:rec_path_construc` | `excursionPaths_succ_eq_biUnion`, `sum_excursionPaths_succ`, `pathProb_extendPath`, `pathRatio_extendPath`, `leftCrossings_extendPath`, `isOuterLeft_extendPath` |
| `lem:two_pl_urn_rand_recursion`, `cor:two_pl_urn_rand_recursion_solved` | `pathExpectation_succ`, `pathLeftLastProb_succ`, `pathExpectation_eq`, `pathLeftLastProb_eq`, `pathReturnProb_eq` |
| `conj:limit_rand_atoms`, `conj:two_pl_urn_limit_rand` | `ConjectureLimitRandAtoms`, `ConjectureTwoPlUrnLimitRand` |
| `def:rectrans_multiple` | `IsTransientWalker`, `IsRecurrentWalker`, `HasFiniteRangeWalker` |
| `lem:retRootOrFinManyNew` | `IsMultiWalkerERRW.prob_hitZero_add_prob_visitsOnlyFinitelyManyNewNodes_eq_one` |
| `lem:labelExchange` | `IsMultiWalkerERRW.labelExchange_bothInf`, `IsMultiWalkerERRW.labelExchange_bothVisInf`, `IsMultiWalkerERRW.labelExchange_bothRec` |
| `thm:allRecurrentOrAllFiniteRange` | `IsMultiWalkerERRW.ae_all_recurrent_or_all_finiteRange`, `prob_allRecurrent_add_prob_allFiniteRange_eq_one` |
| `thm:seqtypefinrange` | `IsMultiWalkerERRW.sequenceType_dichotomy`, `ae_isRecurrentWalker_linear_canonical`, `ae_hasFiniteRangeWalker_two_pow_succ_canonical` |
