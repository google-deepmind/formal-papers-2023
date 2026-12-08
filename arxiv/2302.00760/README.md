# Random Walks on Regular Trees Can Not Be Slowed Down (`arXiv:2302.00760v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of every mathematical definition, proposition, lemma, observation, theorem, and
remark in `permuted-RW-20.tex` (`arXiv:2302.00760v1`).

All proofs are checked **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`)
with zero `sorry`s, zero external axioms, and zero conjecture assumptions. Minor statement and
proof discrepancies in the source preprint are repaired in the main theorems and refuted via
standalone counterexamples in [`Errata.lean`](Papers/arxiv_2302_00760/Errata.lean); see [Formalization Notes](#formalization-notes) for the
complete record.

## Source & Attribution

- **Title**: *Random walks on regular trees can not be slowed down*
- **Author(s)**: Omer Angel, Jacob Richey, Yinon Spinka, Amir Yehudayoff
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain
  Dedication.
- **Source**: https://arxiv.org/abs/2302.00760 (`arXiv:2302.00760v1`); DOI:
  https://doi.org/10.1214/24-ejp1109; Electronic Journal of Probability (2024)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication
  (https://creativecommons.org/publicdomain/zero/1.0/, legal code:
  https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of
  CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Verification Scope

- **Axioms**: Every theorem in `Papers.arxiv_2302_00760` uses strictly standard Lean axioms
  (`propext`, `Classical.choice`, `Quot.sound`).
- **Source repairs**: Four inaccurate secondary formulas/constants in the source preprint are
  documented in [Formalization Notes](#formalization-notes) and disproved in [`Errata.lean`](Papers/arxiv_2302_00760/Errata.lean), while
  their sharp repaired statements (`thm_lazy_bad`, `shannonEntropy_lazy_le_permutedLazy`,
  `thm_moreCenterWithT2_gamma`, `thm_simple`) are proved in full.

## Module Architecture

| Module | Contents |
| :--- | :--- |
| [`Papers/arxiv_2302_00760/`](Papers/arxiv_2302_00760/) | Root export importing all 20 paper modules |
| [`Defs.lean`](Papers/arxiv_2302_00760/Defs.lean) | Neighborhoods $N, N'$, multiplicity sets $K_i, K'_i$, $\iso, \conn, \kappa_1, \kappa_2$, balls, half-balls, BFS orderings, quasi-balls, `topMass`, `Majorizes`, greedy/half-greedy arrangements |
| [`WalkMeasures.lean`](Papers/arxiv_2302_00760/WalkMeasures.lean) | `lazyStep`, `gammaLazyStep`, `simpleStep`, Ionescu–Tulcea walk measures, `IsProcessCoupling` |
| [`Isoperimetry.lean`](Papers/arxiv_2302_00760/Isoperimetry.lean) | Exact closed-neighborhood isoperimetry (`prop_iso_exact`, `prop_iso`) and multiplicity majorization (`kSet_majorizedBy_quasiBall`, `isQuasiBall_kSet`) |
| [`LazyWalkMajorization.lean`](Papers/arxiv_2302_00760/LazyWalkMajorization.lean) | Karamata majorization (`thm_conc`), `prop_qstar`, one-step majorization preservation (`thm_moreCenterWithT2`, `thm_moreCenterWithT2_gamma`) |
| [`NNWalkBasics.lean`](Papers/arxiv_2302_00760/NNWalkBasics.lean) | Nearest-neighbor random walks on $\mathbb{Z}$, partial-sum representation, Berry–Esseen estimate |
| [`TreeWalkRadial.lean`](Papers/arxiv_2302_00760/TreeWalkRadial.lean) | Radial reflected depth coupling, exponential speed concentration for $\gamma$-lazy walks, measure-preserving tree lift |
| [`LazyWalk.lean`](Papers/arxiv_2302_00760/LazyWalk.lean) | `thm_moreCenterWithT`, `eq_pt_qt`, `thm_lazy`, `thm_lazy_gamma`, entropy monotonicity (`shannonEntropy_lazy_le_permutedLazy`), single-permutation coupling, non-lazy counterexample |
| [`SimpleWalkMajorization.lean`](Papers/arxiv_2302_00760/SimpleWalkMajorization.lean) | Open-neighborhood isoperimetry (`prop_isoSimple`), half-quasi-ball majorization (`prop_qstar2`, `obs_half_quasi_ball`) |
| [`SimpleWalk.lean`](Papers/arxiv_2302_00760/SimpleWalk.lean) | `thm_moreCenterWithT_nonlazy`, $|B_n| \le |B'_{n+1}|$, shifted domination and speed bound (`thm_simple`) |
| [`SimpleWalkTwoRemark.lean`](Papers/arxiv_2302_00760/SimpleWalkTwoRemark.lean) | Section 1.2 $d = 2$ halving counterexample (`simpleWalk_two_half_expected_dist_remark`) |
| [`ProcessCounterexample.lean`](Papers/arxiv_2302_00760/ProcessCounterexample.lean) | Section 1.3 process-coupling counterexample (`not_exists_processCoupling_le_dist`) |
| [`LazyWalkTwoLaw.lean`](Papers/arxiv_2302_00760/LazyWalkTwoLaw.lean) | $\mathbb{T}_2 \cong \mathbb{Z}$ translations, equivariance, and i.i.d. uniform $\{-1,0,1\}$ law |
| [`LazyWalkTwoLIL.lean`](Papers/arxiv_2302_00760/LazyWalkTwoLIL.lean) | Quantitative upper and lower LIL for lazy walks on $\mathbb{Z}$ with scaling $\sqrt{\frac{4}{3} t \log\log t}$ |
| [`ExceptionalTimesZ.lean`](Papers/arxiv_2302_00760/ExceptionalTimesZ.lean) | Translation sequence `lazyBadPerm` and exceptional slow-down times on $\mathbb{Z}$ (`thm_lazy_bad`) |
| [`BinomialCoupling.lean`](Papers/arxiv_2302_00760/BinomialCoupling.lean) | Monotone-shift coupling of $\mathrm{Bin}(n,q)$ variables with quantitative bounds (`binomial_coupling`) |
| [`MonotoneBlockCoupling.lean`](Papers/arxiv_2302_00760/MonotoneBlockCoupling.lean) | Dyadic Boolean hypercube block coupling `(nlWalk₁, nlWalk₂)` |
| [`SRWCoupling.lean`](Papers/arxiv_2302_00760/SRWCoupling.lean) | Quantitative $\sqrt{t}/(\log t)^C$ coupling of non-trivial nearest-neighbor walks (`lem_srw_coupling`) |
| [`SRWCouplingRemarks.lean`](Papers/arxiv_2302_00760/SRWCouplingRemarks.lean) | Biased absolute-value variant, unbiased recurrence, and impossibility of $c\sqrt{t}$ improvement |
| [`NoExceptionalTimes.lean`](Papers/arxiv_2302_00760/NoExceptionalTimes.lean) | Automorphism-prefix bound (`thm_lazy_bad22`) and no exceptional slow-down times for $d > 2$ (`thm_lazy_bad2`) |
| [`Errata.lean`](Papers/arxiv_2302_00760/Errata.lean) | Standalone standard-Lean-axiom counterexamples for source discrepancy items |

## Source-to-Lean Result Index

| Source item (`permuted-RW-20.tex`) | Lean declaration(s) | Notes |
| :--- | :--- | :--- |
| Theorem 1.1 (L126–134) | `Papers.arxiv_2302_00760.thm_lazy` | Domination, expectation, and a.s. $\liminf$ speed $\ge \frac{d-2}{d+1}$ |
| Sec. 1.1 $\gamma$-lazy remark (L136–141) & Sec. 3 remark (L568–580) | `Papers.arxiv_2302_00760.thm_lazy_gamma`, `thm_moreCenterWithT2_gamma` | Repaired mixture weights $(1-\delta)^{-1}$ |
| Sec. 1.1 non-lazy necessity remark (L144–145) | `Papers.arxiv_2302_00760.exists_permutedSimpleWalk_expected_dist_lt` | For all $d \ge 2$ and $t \ge 1$ |
| Theorem 1.3 (L158–161) | `Papers.arxiv_2302_00760.thm_moreCenterWithT` | Also $\gamma$-lazy version `thm_moreCenterWithT_gamma` |
| Sec. 1.1 entropy remark (L163–166) | `Papers.arxiv_2302_00760.shannonEntropy_lazy_le_permutedLazy` | Repaired direction $H(X_t) \le H(Y_t)$; disproof of reversal in `Errata.lean` |
| Sec. 1.1 single-perm coupling remark (L168–173) | `Papers.arxiv_2302_00760.exists_single_perm_coupling_lazy` | Via Birkhoff/Robin Hood chain `exists_perm_coupling_of_majorizes_of_finite_support` |
| Theorem 1.4 (L186–190) | `Papers.arxiv_2302_00760.thm_moreCenterWithT2` | One-step lazy majorization preservation |
| Equation (1.1) (L196–198) | `Papers.arxiv_2302_00760.eq_pt_qt`, `eq_pt_qt_gamma` | Quasi-ball probability upper bound |
| Theorem 1.5 (L218–223) | `Papers.arxiv_2302_00760.thm_simple` | Shifted domination $\lvert Z_t \rvert + 2 \succeq \lvert S_t \rvert$ and speed $\ge \frac{d-2}{d}$ for $d \ge 3$ |
| Sec. 1.2 $d = 2$ remark (L226–228) | `Papers.arxiv_2302_00760.simpleWalk_two_half_expected_dist_remark` | Halving permutation gives $\mathbb{E}\lvert Z_{2T}\rvert = \frac{1}{2}\mathbb{E}\lvert S_{2T}\rvert$ |
| Theorem 1.6 (L235–239) | `Papers.arxiv_2302_00760.thm_moreCenterWithT_nonlazy`, `thm_moreCenterWithT_nonlazy_iter` | Half-greedy arrangement and majorization preservation |
| Sec. 1.3 process counterexample (L247–256) | `Papers.arxiv_2302_00760.not_exists_processCoupling_le_dist`, `lazyWalkMeasure_dist_two_add_three_lt_permuted` | Exact probabilities $\frac{1}{d+1} + \frac{4d}{(d+1)^3} < \frac{1}{d+1} + \frac{5d-1}{(d+1)^3}$ |
| Theorem 1.7 (L261–267) | `Papers.arxiv_2302_00760.thm_lazy_bad`, `exists_translation_lazy_bad` | Sharp constant $2/\sqrt{3}$; counterexample to printed $\sqrt{3}/2$ in `Errata.lean` |
| Theorem 1.8 (L278–288) | `Papers.arxiv_2302_00760.thm_lazy_bad2` | Coupling with $\lvert Y_t \rvert - \lvert X_t \rvert \ge \sqrt{t}/(\log t)^C \ge t^{1/2-o(1)}$ for $d \ge 3$ |
| Proposition 2.1 (L337–342) | `Papers.arxiv_2302_00760.kSet_majorizedBy_quasiBall` | Multiplicity partition dominance $(k_i) \succ (m_i)$ |
| Proposition 2.2 (L349–352) | `Papers.arxiv_2302_00760.prop_iso_exact` | $\lvert N(J)\rvert = (d-1)\lvert J\rvert + \kappa_1(J) + \kappa_2(J)$ |
| Proposition 2.3 (L386–394) | `Papers.arxiv_2302_00760.prop_iso` | Isolated/connected neighborhood bound |
| Proposition 3.1 (L478–483) | `Papers.arxiv_2302_00760.prop_qstar` | Multiplicity `topMass` comparison |
| Theorem 3.2 (L491–495) | `Papers.arxiv_2302_00760.thm_conc` | Karamata / Hardy–Littlewood–Pólya inequality |
| Observation 3.3 (L507–510) | `Papers.arxiv_2302_00760.isQuasiBall_kSet` | $K_i(B)$ is a quasi-ball |
| Proposition 4.1 (L601–605) | `Papers.arxiv_2302_00760.prop_isoSimple` | $\lvert N'(J)\rvert \ge 1 + (d-1)\lvert J\rvert$ |
| Proposition 4.2 (L620–623) | `Papers.arxiv_2302_00760.prop_qstar2` | Simple-walk multiplicity `topMass` comparison |
| Observation 4.3 (L645–648) | `Papers.arxiv_2302_00760.obs_half_quasi_ball` | $K'_i(B)$ is a half-quasi-ball of opposite parity |
| Lemma 5.1 (L746–752) | `Papers.arxiv_2302_00760.thm_lazy_bad22` | Coupling with $\lvert Y_t \rvert \ge \lvert X_t \rvert - 2\log t$ for automorphisms |
| Lemma 5.2 (L765–769) | `Papers.arxiv_2302_00760.lem_srw_coupling` | Quantitative $\sqrt{t}/(\log t)^C$ nearest-neighbor walk coupling on $\mathbb{Z}$ |
| Sec. 5.2 Lemma 5.2 Remarks 1–2 (L771–778) | `Papers.arxiv_2302_00760.lem_srw_coupling_biased_abs`, `ae_frequently_eq_zero_of_eq`, `not_improvable_to_sqrt` | Biased abs-val separation, unbiased recurrence to $0$, and Fatou non-improvability to $c\sqrt{t}$ |

## Formalization Notes

All primary results of Omer Angel, Jacob Richey, Yinon Spinka, and Amir Yehudayoff, *"Random
walks on regular trees can not be slowed down"* (`arXiv:2302.00760v1`, DOI `10.1214/24-ejp1109`,
`permuted-RW-20.tex`), are true as intended and formalized in full
under standard Lean axioms. Below are the minor statement discrepancies, constant typos, and
proof-index corrections encountered during formalization, together with standalone standard-Lean-axiom
counterexamples in [`Errata.lean`](Papers/arxiv_2302_00760/Errata.lean).

### Discrepancies with Formal Counterexamples

1. **Direction of Shannon entropy comparison (`permuted-RW-20.tex`, lines 165–166, `arXiv:2302.00760v1`)**:
   - *Source text*: Following Theorem 1.3 ($p_t$ majorizes $q_t$), the prose states
     that *"the Shannon entropy of $Y_t$ is at most the Shannon entropy of $X_t$"*.
   - *Mathematical resolution*: Majorization $p_t \succ q_t$ ($p_t^*(j) \ge q_t^*(j)$ for all $j$)
     reverses concave sums (Theorem 3.2), and discrete Shannon entropy
     $H(p) = \sum_v -p(v)\log p(v)$ is Schur-concave (summing the concave function $x \mapsto -x
     \log x$). Therefore majorization gives the opposite inequality $H(X_t) \le H(Y_t)$, proved in
     `Papers.arxiv_2302_00760.shannonEntropy_lazy_le_permutedLazy`. Intuitively, permuting vertices
     can spread mass into previously unvisited regions and strictly increase disorder.
   - *Counterexample*: On $\mathbb{T}_2 \cong \mathbb{Z}$ starting at the root $0$, keeping
     $\pi_t = \mathrm{id}$ for $t \ne 1$ and taking $\pi_1 = \mathrm{swap}(1, 3)$ yields
     $H(X_2) < H(Y_2)$ with gap $H(Y_2) - H(X_2) = \frac{1}{3} \log 3 > 0$, formalized in
     `Papers.arxiv_2302_00760.shannonEntropy_lazy_two_lt_permutedLazy_two` and
     `Papers.arxiv_2302_00760.not_forall_shannonEntropy_permutedLazy_le_lazy`.

2. **Iterated-logarithm constant in Theorem 1.7 (`permuted-RW-20.tex`, line 265, Equation (1.2), `arXiv:2302.00760v1`)**:
   - *Source text*: Equation (1.2) states that
     $\limsup_{t \to \infty} \frac{|X_t| - |Y_t|}{\sqrt{t \log\log t}} = \frac{\sqrt{3}}{2}$
     almost surely.
   - *Mathematical resolution*: The lazy random walk on $\mathbb{T}_2 \cong \mathbb{Z}$ takes
     steps $-1, 0, +1$ each with probability $1/3$, so its single-step variance is
     $\sigma^2 = \frac{1}{3}((-1)^2 + 0^2 + 1^2) = \frac{2}{3}$. By the Hartman–Wintner law of the
     iterated logarithm, the normalization constant is $\sqrt{2\sigma^2} = \sqrt{4/3} =
     \frac{2}{\sqrt{3}}$ (which matches $\phi(t) = \lfloor (\frac{4}{3} t \log\log t)^{1/2} \rfloor$
     used directly in the paper's proof at line 712). The repaired theorem with sharp constant
     $2 / \sqrt{3}$ is formalized in `Papers.arxiv_2302_00760.thm_lazy_bad` and
     `Papers.arxiv_2302_00760.exists_translation_lazy_bad`.
   - *Counterexample*: For the paper's translation sequence `lazyBadPerm` on $\mathbb{T}_2$, in
     every process coupling $(X_t, Y_t)$ the almost sure $\limsup$ is $2/\sqrt{3} \ne \sqrt{3}/2$,
     formalized in `Papers.arxiv_2302_00760.lazyBadPerm_limsup_ne_sqrt_three_div_two`.

3. **Missing $(1 - \delta)^{-1}$ normalization in the $\gamma$-lazy mixture formula (`permuted-RW-20.tex`, line 571, `arXiv:2302.00760v1`)**:
   - *Source text*: In the Section 3 remark extending Theorem 1.4 to laziness $\gamma >
     \delta = \frac{1}{d+1}$, line 571 writes $q'_\gamma = (\gamma - \delta) q + (1 - \gamma +
     \delta) q'_\delta$.
   - *Mathematical resolution*: Writing $S(q)$ for the non-lazy simple random walk step, $q'_\gamma
     = \gamma q + (1 - \gamma) S(q)$ and $q'_\delta = \delta q + (1 - \delta) S(q)$, so
     expressing $q'_\gamma$ as a convex combination of $q$ and $q'_\delta$ requires normalizing by
     $(1 - \delta)^{-1}$:
     $$q'_\gamma = \frac{\gamma - \delta}{1 - \delta} q + \frac{1 - \gamma}{1 - \delta} q'_\delta.$$
     With $\delta = \frac{1}{d+1}$, the weights are $\frac{(d+1)\gamma - 1}{d}$ and
     $\frac{d + 1 - (d+1)\gamma}{d}$. The proof of `Papers.arxiv_2302_00760.thm_moreCenterWithT2_gamma`
     uses this normalized identity (`stepDist_gammaLazyStep_toReal`).
   - *Counterexample*: On $\mathbb{T}_2$ at $q = \delta_{v_0}$, $\delta = 1/3$, and $\gamma = 1/2$,
     $q'_\gamma(v_0) = 1/2$ whereas the unnormalized combination evaluates to
     $(\frac{1}{2} - \frac{1}{3}) \cdot 1 + (1 - \frac{1}{2} + \frac{1}{3}) \cdot \frac{1}{3} =
     \frac{4}{9} \ne \frac{1}{2}$, formalized in
     `Papers.arxiv_2302_00760.gammaLazy_unnormalized_mix_false`.

4. **Middle inequality in the proof of Theorem 1.5 at $n = 0$ (`permuted-RW-20.tex`, line 670, `arXiv:2302.00760v1`)**:
   - *Source text*: Line 670 writes $|B_n| \le 1 + d(d-1)^n \le |B'_{n+1}|$.
   - *Mathematical resolution*: At $n = 0$, $|B_0| = 1$ and $|B'_1| = |\partial B_1| = d$, whereas
     $1 + d(d-1)^0 = 1 + d > d$, so the second inequality fails at $n = 0$. (For $n \ge 1$,
     $|B_n| = 1 + d \sum_{k=0}^{n-1} (d-1)^k \le 1 + d(d-1)^n \le |B'_{n+1}|$ holds for $d \ge 3$.)
     The required bound $|B_n| \le |B'_{n+1}|$ holds directly for all $d \ge 3$ and $n \ge 0$
     (`Papers.arxiv_2302_00760.card_ballFinset_le_card_halfBall_succ`), leaving
     `Papers.arxiv_2302_00760.thm_simple` valid as stated.
   - *Counterexample*: `Papers.arxiv_2302_00760.ball_card_le_middle_bound_false_at_zero` proves
     $\neg (1 + d(d - 1)^0 \le |B'_1|)$ on every $d$-regular tree.

### Additional Prose and Proof-Index Notes

5. **Section 4 prose definition of "half-greedily arranged" (`permuted-RW-20.tex`, line 598, `arXiv:2302.00760v1`)**:
   Line 598 writes *"A half-greedily arranged distribution is a distribution supported on a
   quasi-ball"*, whereas Section 1.2 (lines 231–233) gives the intended parity-class definition: a
   distribution supported on $V_0$ or $V_1$ that is nonincreasing along the breadth-first order
   within that parity class. The formalization follows lines 231–233 (`IsHalfGreedilyArranged`).

6. **Boundary shifts and subscript typos in partition formulas (`permuted-RW-20.tex`, lines 414–426 and 632–639, `arXiv:2302.00760v1`)**:
   - In the proof of Proposition 2.1 (lines 414–426), writing $|B| = |B_n| + a(d-1) + c$
     yields $|B_{n-1}| + a$ for $m_i$ ($i \ge 3$) only when $n \ge 1$, because $|B_0| = 1$ whereas
     $(|B_n| - 2) / (d - 1) = |B_{n-1}|$ requires $n \ge 1$ (`|B_{-1}| = 0` while $(1 - 2)/(d - 1)$
     is negative). Expressing $a' = (|B| - 2)/(d - 1)$ and $c' = (|B| - 2) \bmod (d - 1)$ directly
     gives exact formulas for all $|B| \ge 2$ (`Isoperimetry.lean`).
   - In the proof of Proposition 4.2 (lines 632–639), writing $|B| = |B'_n| + a(d - 1) + c$
     with $B'_n \subset B \subsetneq B'_{n+2}$ shifts the index by $1$ relative to lines 637–639,
     which write $|B'_{n-2}| + a$ instead of $|B'_{n-1}| + a$ (for $n \ge 1$, $|B'_n| - 1 =
     (d - 1)|B'_{n-1}|$). Expressing $Q = (|B| - 1)/(d - 1)$ and $c = (|B| - 1) \bmod (d - 1)$
     directly gives the exact formulas uniformly for all $|B| \ge 1$ (`SimpleWalkMajorization.lean`).
