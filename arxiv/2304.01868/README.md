# On the Ergodicity of Infinite Antisymmetric Extensions of Symmetric IETs

> This formalization is of v4 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Przemysław Berk and Frank Trujillo, *"On the ergodicity of infinite
antisymmetric extensions of symmetric IETs"* (`arXiv:2304.01868v4`, *Journal of the European
Mathematical Society*, 2025, compiled source
`one-half_v6_essential_one.tex`).

## Source & Attribution

- **Title**: *On the ergodicity of infinite antisymmetric extensions of symmetric IETs*
- **Author(s)**: Przemysław Berk, Frank Trujillo
- **Copyright**: Copyright © 2023–2025 Przemysław Berk, Frank Trujillo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.01868 (`arXiv:2304.01868v4`); DOI: https://doi.org/10.4171/jems/1635; Journal of the European Mathematical Society
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results in this formalization are proved completely without `sorry` under **standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no additional axioms, external
hypotheses, or unproved conjectures.

Every compiled definition, theorem, proposition, lemma, corollary, claim, and remark-level
obstruction in `one-half_v6_essential_one.tex` is formalized,
including:
- Background ergodic theorems cited by the paper (Atkinson–Schmidt recurrence and conservativity,
  Schmidt's essential-values ergodicity criterion, Conze–Frączek partial-rigidity criterion for
  essential values, Masur–Veech ergodicity of Rauzy–Veech induction, uniform height-ratio bounds
  along positive Rauzy paths, and Veech's positive-matrix unique ergodicity criterion), proved from
  first principles in reusable `PaperLib` modules under standard Lean axioms.
- The `d = 2` case of Theorem 2.1 (proved directly in `CaseTwo.lean` via the same partial-rigidity
  and essential-values framework rather than appealing externally to Oren's classification).
- Five genuine-carrier counterexamples and sharp repairs for intermediate statement discrepancies
  in Sections 5–7 (documented below in `## Formalization Notes` and formalized in
  `ErrataCounterexamples.lean`).

## Module Map

### Paper Modules (`namespace Papers.arxiv_2304_01868`)

- `Papers/arxiv_2304_01868/`: umbrella re-exporting all 11 paper modules below.
- `Papers/arxiv_2304_01868/Defs.lean`: symmetric combinatorial permutations (`IsSymmetricPermPair`,
  `stdSymmPerm`), invertible IET permutations on `ℝ` and `[0, 1)` (`ietRealPerm`, `unitIETMap`,
  `unitIETMeasurableEquiv`, `unitIntervalMeasure`), interval involutions (`intervalInvolution`,
  `unitInvolution`), odd cocycles (`IsOddCocycle`), the antisymmetric cocycle
  `f = χ_{(0, 1/2)} - χ_{(1/2, 1)}` (`antisymCocycle`, `antisymCocycleUnit`), subinterval centers
  (`ietCenter`, `rvCenter`), minimum tower heights (`minTowerHeight`), and the simplex target
  neighborhoods (`simplexSetOdd`, `simplexSetEven`).
- `Papers/arxiv_2304_01868/SymmetricIET.lean`: Section 1.1 real-fiber non-ergodicity of
  `ℤ`-valued cocycles (`not_ergodic_skewProduct_intCast_volume`), Section 2 ergodic index 1
  (`not_ergodic_prod_skewProduct_antisymCocycleUnit`), Section 2 left-endpoint coboundary and
  non-ergodicity (`antisymCocycleUnit_ae_coboundary_of_ietTopLeft_eq_half`,
  `not_ergodic_skewProduct_antisym_of_ietTopLeft_eq_half`), Section 5 Lemma 5.2 and Corollary 5.3
  (`IsSymmetricPermPair.birkhoffSumInt_succ_half_eq_neg`,
  `IsSymmetricPermPair.birkhoffSum_two_mul_zpow_neg_half`,
  `birkhoffSum_antisymCocycle_two_mul_zpow_neg_half`), and full-measure orbit avoidance of
  subinterval left endpoints by `1/2` (`ae_rvSimplexLebesgue_forall_orbit_half_notMem_ietTopLeft`).
- `Papers/arxiv_2304_01868/SymmetricReturns.lean`: minimal first symmetric returns of Rauzy–Veech
  induction (`exists_first_symmetric_return_of_typeZero`,
  `exists_first_symmetric_return_of_typeOne`) preserving the set of subinterval centers and
  midpoint under the first-return projection.
- `Papers/arxiv_2304_01868/PositionOfCenters.lean`: construction of positive symmetric Rauzy loops
  (`exists_positive_symmetric_rauzyLoop`) and Section 6 Lemma 6.1 on renormalized subinterval
  center positions (`ae_exists_positions_of_centers_of_pos_measure`,
  `ae_forall_open_exists_positions_of_centers`).
- `Papers/arxiv_2304_01868/CaseAOddClaims.lean`: Section 7, Case A (odd `d ≥ 3`), Claims A1–A4
  (`claimA1_abs_sub_lt`, `claimA2_proj_close_to_center`, `claimA2_half_close_to_center`,
  `claimA3_rigidity_interval`, `claimA4_birkhoffSum_sub_half`).
- `Papers/arxiv_2304_01868/CaseAOdd.lean`: Section 7, Case A Birkhoff-sum cancellation at `1/2`
  and partial-rigidity ergodicity for odd `d ≥ 3` (`ergodic_skewProduct_antisym_of_odd_renorm`,
  `ergodic_skewProduct_antisym_of_odd_renorm_of_loop`).
- `Papers/arxiv_2304_01868/CaseBEvenClaims.lean`: Section 7, Case B (even `d ≥ 4`), repaired
  Claims B1–B3 (`claimB1_scaled_abs_sub_lt_uniform`, `claimB1_scaled_abs_sub_lt_nonSpecial`,
  `claimB2_eq_center_of_special`, `claimB2_half_close_to_center`, and itineraries for non-special
  and special symbols `0, 1, d - 1`).
- `Papers/arxiv_2304_01868/CaseBEven.lean`: Section 7, Case B Claim B4, Birkhoff-sum cancellation
  at `1/2`, and partial-rigidity ergodicity for even `d ≥ 4`
  (`claimB4_birkhoffSum_sub_half_even`, `ergodic_skewProduct_antisym_of_even_renorm`).
- `Papers/arxiv_2304_01868/CaseTwo.lean`: target simplex neighborhood `simplexSetTwo`, rigidity
  time `twoRigidityTime`, and direct partial-rigidity ergodicity proof for `d = 2`
  (`ergodic_skewProduct_antisym_of_two_renorm`,
  `ergodic_skewProduct_antisym_of_two_renorm_of_loop`).
- `Papers/arxiv_2304_01868/MainTheorem.lean`: Veech positive-loop bridge
  (`tendsto_ietTotalLength_zero_and_ergodic_unitIETMap_of_pos_loop`), Theorem 2.1 on
  `rvSimplexLebesgue`, `rvSimplexMeasure`, and `stdSymmPerm d`
  (`ae_rvSimplexLebesgue_ergodic_skewProduct_antisym`,
  `ae_rvSimplexMeasure_ergodic_skewProduct_antisym`,
  `ae_ergodic_skewProduct_antisym_stdSymmPerm`), and joint non-vacuity witness
  (`exists_symmetric_ergodic_skewProduct_antisym`).
- `Papers/arxiv_2304_01868/ErrataCounterexamples.lean`: genuine-carrier counterexamples N1–N5 for
  the intermediate statement discrepancies documented under `## Formalization Notes`.

### Supporting `PaperLib` Prerequisites

- `PaperLib.Dynamics.Ergodic.SkewRecurrence`: skew products, measure preservation, and
  Atkinson–Schmidt recurrence and conservativity (Theorem 1.1).
- `PaperLib.Dynamics.Ergodic.EssentialValues`: essential values `essentialValues`, closed
  subgroup structure, and invariance properties.
- `PaperLib.Dynamics.Ergodic.SkewErgodicity`: Schmidt's essential-values criterion for
  ergodicity of `ℤ`-valued skew products (Theorem 4.1).
- `PaperLib.Dynamics.Ergodic.PartialRigidity`: partial rigidity sequences and Conze–Frączek
  essential-values criterion (Proposition 4.2).
- `PaperLib.Dynamics.Teichmuller.RauzyVeech.Towers`: multi-step Rauzy–Veech Rokhlin towers,
  first-return projections `rauzyProj`, orbit-word properties for `rvOrbitWord`, positive Rauzy
  paths `IsPositiveRauzyPath`, and uniform height-ratio bounds (Proposition 3.2).
- `PaperLib.Dynamics.Teichmuller.RauzyVeech.RauzyClass`: normalized Rauzy–Veech induction,
  combinatorial Rauzy classes, and simplex Lebesgue measure equivalence.
- `PaperLib.Dynamics.Teichmuller.RauzyVeech.RauzyErgodic`: Masur–Veech invariant measure and
  full-measure recurrence/ergodicity of Rauzy–Veech induction (Theorem 3.1).
- `PaperLib.Dynamics.Teichmuller.VeechCriterion` & `PaperLib.Dynamics.Ergodic.UniqueErgodicity`:
  exponential length decay and Veech's positive-matrix unique ergodicity criterion.

## Correspondence with Compiled Source (`one-half_v6_essential_one.tex`)

| Source item | Lean declaration |
| :--- | :--- |
| Sec. 1.1, Thm. 1.1 (`thm:recurrence_skewproducts`) | `MeasureTheory.MeasurePreserving.skewProduct_prod`, `Ergodic.isRecurrentSkewProduct_iff_integral_eq_zero`, `Ergodic.conservative_skewProduct_iff_integral_eq_zero` |
| Sec. 1.1, real-fiber non-ergodicity | `Papers.arxiv_2304_01868.not_ergodic_skewProduct_intCast_volume` |
| Sec. 2, Thm. 2.1 (`thm: ergodicity1`) | `Papers.arxiv_2304_01868.ae_rvSimplexLebesgue_ergodic_skewProduct_antisym`, `ae_rvSimplexMeasure_ergodic_skewProduct_antisym`, `ae_ergodic_skewProduct_antisym_stdSymmPerm` |
| Sec. 2, ergodic index 1 | `Papers.arxiv_2304_01868.not_ergodic_prod_skewProduct_antisymCocycleUnit` |
| Sec. 2, left-endpoint coboundary & non-ergodicity | `Papers.arxiv_2304_01868.antisymCocycleUnit_ae_coboundary_of_ietTopLeft_eq_half`, `not_ergodic_skewProduct_antisym_of_ietTopLeft_eq_half` |
| Sec. 3, Thm. 3.1 (`thm: RVergodic`) | `Dynamics.ae_frequently_mem_rvNormStep_of_rvSimplexLebesgue`, `Dynamics.ae_forall_open_frequently_mem_rvNormStep` |
| Sec. 3, Prop. 3.2 (`prop: gammaconstant`) | `Dynamics.exists_height_ratio_bound_of_isPositiveRauzyPath`, `Dynamics.exists_height_ratio_bound_for_rauzyPath` |
| Sec. 4, Thm. 4.1 (`thm: erg_criterion`) | `MeasureTheory.ergodic_skewProduct_int_iff_essentialValues_eq_univ`, `MeasureTheory.ergodic_skewProduct_int_of_mem_essentialValues` |
| Sec. 4, Prop. 4.2 (`prop:intessentialvalue`) | `MeasureTheory.mem_essentialValues_int_of_isPartialRigiditySeq` |
| Sec. 5, Def. 5.1 (`def: odd_cocycle`) | `Papers.arxiv_2304_01868.IsOddCocycle` |
| Sec. 5, Lem. 5.2 (`lem: odd_values`) | `Papers.arxiv_2304_01868.IsSymmetricPermPair.birkhoffSumInt_succ_half_eq_neg` (see Formalization Notes, N1) |
| Sec. 5, Cor. 5.3 (`cor: cancellations`) | `Papers.arxiv_2304_01868.IsSymmetricPermPair.birkhoffSum_two_mul_zpow_neg_half`, `birkhoffSum_antisymCocycle_two_mul_zpow_neg_half` (see Formalization Notes, N1) |
| Sec. 6, Lem. 6.1 (`lem: positions_of_centers`) | `Papers.arxiv_2304_01868.ae_exists_positions_of_centers_of_pos_measure`, `ae_forall_open_exists_positions_of_centers` (see Formalization Notes, N2) |
| Sec. 7, Case A, Claims A1–A4 & odd `d ≥ 3` | `Papers.arxiv_2304_01868.claimA1_abs_sub_lt`, `claimA2_half_close_to_center`, `claimA3_rigidity_interval`, `claimA4_birkhoffSum_sub_half`, `ergodic_skewProduct_antisym_of_odd_renorm_of_loop` (see Formalization Notes, N3) |
| Sec. 7, Case B, Claims B1–B4 & even `d ≥ 4` | `Papers.arxiv_2304_01868.claimB1_scaled_abs_sub_lt_uniform`, `claimB2_eq_center_of_special`, `claimB2_half_close_to_center`, `claimB4_birkhoffSum_sub_half_even`, `ergodic_skewProduct_antisym_of_even_renorm` (see Formalization Notes, N4–N5) |
| Sec. 1.2 / Sec. 2 (Thm. 2.1), `d = 2` | `Papers.arxiv_2304_01868.ergodic_skewProduct_antisym_of_two_renorm_of_loop` |

## Formalization Notes

During formalization of the compiled source
`one-half_v6_essential_one.tex` (`arXiv:2304.01868v4`), five
intermediate statements in Sections 5–7 were found to require local sharpening. Each entry below is
backed by a genuine-carrier counterexample proved under standard Lean axioms in
`Papers/arxiv_2304_01868/ErrataCounterexamples.lean` and paired with the sharp repair used to
complete the proof of Theorem 2.1, whose statement is unaffected.

### N1. Left-endpoint exception in Lemma 5.2 and Corollary 5.3

- **Source location**: `one-half_v6_essential_one.tex:527-534` (Section 5, Lemma 5.2) and `one-half_v6_essential_one.tex:547-553` (Corollary 5.3), `arXiv:2304.01868v4`.
- **Statement in source**: For any symmetric IET $T$ and odd cocycle $\varphi : [0, 1) \to \mathbb{R}$,
  $S_{n+1}\varphi(\tfrac{1}{2}) = S_{-n}\varphi(\tfrac{1}{2})$ and
  $S_{2n}\varphi(T^{-n}(\tfrac{1}{2})) = -\varphi(T^n(\tfrac{1}{2}))$ for all $n \ge 0$.
- **Mathematical note**: The symmetry relation $T \circ \mathcal{I} = \mathcal{I} \circ T^{-1}$
  holds on the interiors of the exchanged subintervals $[l_\alpha, r_\alpha)$, but fails at
  subinterval left endpoints because $T$ is right-continuous while $\mathcal{I}(x) = 1 - x$ maps
  left endpoints to right endpoints. Consequently, if the orbit of $\tfrac{1}{2}$ hits a left
  endpoint of an exchanged subinterval, the conjugation step in the proof of Lemma 5.2 fails and
  both literal identities can fail.
- **Counterexample**:
  `Papers.arxiv_2304_01868.counterexample_leftEndpoint_oddCocycle_cancellation` in
  `ErrataCounterexamples.lean`. For the 3-interval symmetric IET `stdSymmPerm 3` with lengths
  $\lambda = (\tfrac{1}{4}, \tfrac{1}{4}, \tfrac{1}{2})$, $\tfrac{1}{2}$ is the left endpoint of
  $I_2$; for $f = \chi_{(0, 1/2)} - \chi_{(1/2, 1)}$ and $n = 1$,
  $S_2 f(\tfrac{1}{2}) = 0 \ne -1 = S_{-1} f(\tfrac{1}{2})$ and
  $S_2 f(T^{-1}(\tfrac{1}{2})) = 1 \ne 0 = -f(T(\tfrac{1}{2}))$.
- **Sharp repair**: Add the hypothesis that the orbit of $\tfrac{1}{2}$ avoids all subinterval
  left endpoints (`Set.range (ietTopLeft π ℓ)`), proved in `SymmetricIET.lean`
  (`IsSymmetricPermPair.birkhoffSumInt_succ_half_eq_neg`,
  `IsSymmetricPermPair.birkhoffSum_two_mul_zpow_neg_half`,
  `birkhoffSum_antisymCocycle_two_mul_zpow_neg_half`). This avoidance condition holds for
  Lebesgue-almost every length vector $\lambda \in \Lambda^{\mathcal{A}}$
  (`ae_rvSimplexLebesgue_forall_orbit_half_notMem_ietTopLeft`).

### N2. Quantifier order in Lemma 6.1

- **Source location**: `one-half_v6_essential_one.tex:579-592` (Section 6, Lemma 6.1), `arXiv:2304.01868v4`.
- **Statement in source**: *"For almost every symmetric IET $T = (\pi, \lambda)$ and for every
  subset $A \subseteq \Lambda^{\mathcal{A}}$ of positive Lebesgue measure, there exists a finite
  positive Rauzy path $\gamma$, and an increasing sequence $\{n_k\}_{k \in \mathbb{N}}$ such that
  ... $\lambda^{n_k}/|\lambda^{n_k}| \in A$ ..."*
- **Mathematical note**: With the quantifier *"for every positive-measure measurable
  $A \subseteq \Lambda^{\mathcal{A}}$"* inside *"for almost every $T$"*, the statement is false for
  every single IET $T = (\pi, \lambda)$: the normalized Rauzy–Veech orbit
  $\{\lambda^n / |\lambda^n| : n \in \mathbb{N}\}$ is countable and hence has simplex Lebesgue
  measure zero, so its complement
  $A = \Lambda^{\mathcal{A}} \setminus \{\lambda^n / |\lambda^n| : n \in \mathbb{N}\}$ is a
  measurable subset of full positive simplex measure that the orbit never visits.
- **Counterexample**:
  `Papers.arxiv_2304_01868.counterexample_quantifier_order_rvSimplex_recurrence` and
  `Papers.arxiv_2304_01868.not_exists_forall_measurable_rvProj_mem` in
  `ErrataCounterexamples.lean`.
- **Sharp repair**: Either quantify over a fixed positive-measure measurable target
  $A \subseteq \Lambda^{\mathcal{A}}$ before the full-measure set of length vectors
  (`ae_exists_positions_of_centers_of_pos_measure` in `PositionOfCenters.lean`, which suffices for
  the proof of Theorem 2.1 where $A$ is fixed in each parity regime), or restrict the inner
  universal quantifier to nonempty open subsets $U \cap \Lambda^{\mathcal{A}}$ using a countable
  topological basis (`ae_forall_open_exists_positions_of_centers` in `PositionOfCenters.lean`).

### N3. Middle-symbol ($\overline{\alpha} = \alpha$) rigidity time in Section 7, Case A (and Case B non-special self-paired symbol)

- **Source location**: `one-half_v6_essential_one.tex:932-939` (Section 7, Case A, Claim A4) and `one-half_v6_essential_one.tex:976` (equation `(13)`); similarly for the non-special self-paired symbol
  $\pi_0(\alpha) = d/2 + 1$ in Case B (`one-half_v6_essential_one.tex:1068-1073`),
  `arXiv:2304.01868v4`.
- **Statement in source**: With $\mathfrak{h}_k := h_\alpha^{n_k} + h_{\overline{\alpha}}^{n_k}$,
  Claim A4 asserts $S_{\mathfrak{h}_k} f(x) - S_{\mathfrak{h}_k} f(\tfrac{1}{2}) = f(T^i(x))$ and
  equation `(13)` asserts $S_{\mathfrak{h}_k} f|_{\Xi_k} = -1$.
- **Mathematical note**: When $d \ge 3$ is odd and $\alpha = \pi_0^{-1}((d+1)/2)$ is the middle
  symbol, $\overline{\alpha} = \alpha$, so $\mathfrak{h}_k = 2 h_\alpha^{n_k}$ traverses the tower
  over $I_\alpha^{n_k}$ twice rather than once. Thus the floor containing $\tfrac{1}{2}$ is visited
  twice by the $\mathfrak{h}_k$-orbit of $x$, doubling the jump across $\tfrac{1}{2}$ and breaking
  both $S_{\mathfrak{h}_k} f(\tfrac{1}{2}) = 0$ and
  $S_{\mathfrak{h}_k} f(x) - S_{\mathfrak{h}_k} f(\tfrac{1}{2}) = f(T^i(x))$.
- **Counterexample**:
  `Papers.arxiv_2304_01868.counterexample_oddMiddleSymbol_birkhoffSum` in
  `ErrataCounterexamples.lean`. For `stdSymmPerm 3` with
  $\lambda = (\tfrac{1}{3} + \tfrac{1}{3000}, \tfrac{1}{3}, \tfrac{1}{3} - \tfrac{1}{3000}) \in A$,
  $\alpha = 1$ (middle symbol), $n = 0$, $h_1^0 = 1$, $\mathfrak{h}_k = 2$, and
  $x = c_1^0 + \tfrac{3}{10}\lambda_1^0$, one obtains $S_2 f(\tfrac{1}{2}) = 1 \ne 0$,
  $S_2 f(x) = -2 \ne -1$, and $S_2 f(x) - S_2 f(\tfrac{1}{2}) = -3 \ne -1 = f(x)$.
- **Sharp repair**: Take $\mathfrak{h}_k = h_\alpha^{n_k}$ whenever $\overline{\alpha} = \alpha$
  and $\mathfrak{h}_k = h_\alpha^{n_k} + h_{\overline{\alpha}}^{n_k}$ when
  $\overline{\alpha} \ne \alpha$ (`oddRigidityTime` in `CaseAOddClaims.lean` and the analogous
  non-special branch of `evenRigidityTime` in `CaseBEvenClaims.lean`), under which the single
  traversal of the tower over $I_\alpha^{n_k}$ satisfies all conclusions of Claim A4 and
  $S_{\mathfrak{h}_k} f|_{\Xi_k} = -1$ (`CaseAOdd.lean`, `CaseBEven.lean`).
- **Typographical note**: At `one-half_v6_essential_one.tex:979`, the prose writes
  $\mathrm{Leb}(\Xi_k) = q_k \cdot \lambda_\alpha^{n_k}$ (omitting the factor $1/5$ from
  $|B_k| = \lambda_\alpha^{n_k}/5$), although the displayed inequality immediately following at
  lines 984–986 uses the exact measure $\mathrm{Leb}(\Xi_k) = q_k \cdot \lambda_\alpha^{n_k}/5$
  via $2 d \rho(\gamma) q_k \lambda_\alpha^{n_k} = 10 d \rho(\gamma) \mathrm{Leb}(\Xi_k)$.

### N4. Upper bound in Section 7, Case B, Claim B1

- **Source location**: `one-half_v6_essential_one.tex:1050-1065` (Section 7, Case B, Claim B1), `arXiv:2304.01868v4`.
- **Statement in source**: For $\lambda^{n_k}/|\lambda^{n_k}| \in A$ (the open box around
  $(\tfrac{3}{7}, \tfrac{4}{7}, 1, \dots, 1)/(d-1)$ with half-width $\tfrac{1}{100 d^3}$ in the
  unscaled coordinates), Claim B1 asserts that the maximum of all pairwise differences among
  $\{\tfrac{7}{3}\lambda_{\pi_0^{-1}(1)}^{n_k}, \tfrac{7}{4}\lambda_{\pi_0^{-1}(2)}^{n_k}\} \cup \{\lambda_\beta^{n_k} : \beta \notin \{\pi_0^{-1}(1), \pi_0^{-1}(2)\}\}$
  is strictly smaller than $\lambda_\alpha^{n_k}/(40 d^2)$ for every $\alpha \in \mathcal{A}$.
- **Mathematical note**: When $\alpha = \pi_0^{-1}(1)$, $\lambda_\alpha^{n_k}$ is approximately
  $\tfrac{3}{7(d-1)} |\lambda^{n_k}|$, whereas two non-special lengths
  $\lambda_\beta^{n_k}, \lambda_{\beta'}^{n_k}$ can differ by nearly
  $\tfrac{2}{100 d^3}|\lambda^{n_k}|$. For $d = 4$,
  $\tfrac{2}{100 \cdot 64} = \tfrac{1}{3200} > \tfrac{3/7}{40 \cdot 16 \cdot 3} = \tfrac{1}{4480}$.
- **Counterexample**:
  `Papers.arxiv_2304_01868.counterexample_evenLengthDiff_bound` in
  `ErrataCounterexamples.lean`. For `stdSymmPerm 4` with
  $\lambda = (\tfrac{1}{7}, \tfrac{4}{21}, \tfrac{1}{3} + \tfrac{1}{8000}, \tfrac{1}{3} - \tfrac{1}{8000}) \in A$,
  $|\lambda_2 - \lambda_3| = \tfrac{1}{4000} > \tfrac{1}{4480} = \lambda_0 / (40 \cdot 4^2)$.
- **Sharp repair**: Replace $\lambda_\alpha^{n_k}/(40 d^2)$ by the uniform bound
  $\max_\beta \lambda_\beta^{n_k} / (40 d^2)$ (`claimB1_scaled_abs_sub_lt_uniform` in
  `CaseBEvenClaims.lean`), while retaining the original bound $\lambda_\alpha^{n_k}/(40 d^2)$ for
  all non-special $\alpha \notin \{\pi_0^{-1}(1), \pi_0^{-1}(2)\}$
  (`claimB1_scaled_abs_sub_lt_nonSpecial`). Both bounds suffice directly for Claims B2–B4.

### N5. Rigidity time for the rightmost symbol $\alpha = \pi_0^{-1}(d)$ in Section 7, Case B

- **Source location**: `one-half_v6_essential_one.tex:1090-1168` (Section 7, Case B, universal
  choice $\mathfrak{h}_k := h_{\pi_0^{-1}(1)}^{n_k} + h_{\pi_0^{-1}(2)}^{n_k} + 2 h_{\pi_0^{-1}(d)}^{n_k}$
  applied to $\alpha = \pi_0^{-1}(d)$ in Claim B3, Claim B4, and the subsequent cancellation
  argument for $S_{\mathfrak{h}_k} f(\tfrac{1}{2}) = 0$), `arXiv:2304.01868v4`.
- **Statement in source**: The text sets
  $\mathfrak{h}_k := h_{\pi_0^{-1}(1)}^{n_k} + h_{\pi_0^{-1}(2)}^{n_k} + 2 h_{\pi_0^{-1}(d)}^{n_k}$
  universally for all $\alpha \in \{\pi_0^{-1}(1), \pi_0^{-1}(2), \pi_0^{-1}(d)\}$ and asserts
  $S_{\mathfrak{h}_k} f(\tfrac{1}{2}) = 0$ and $S_{\mathfrak{h}_k} f|_{\Xi_k} = -1$.
- **Mathematical note**: For $\alpha = \pi_0^{-1}(d)$, the 4-step itinerary
  $[b(i, \alpha)]_{i=0}^4 = [d, 2, d, 1, d]$ visits the tower over $I_{\pi_0^{-1}(d)}^{n_k}$ twice
  during $\mathfrak{h}_k$ steps (at $i = 0$ and $i = 2$), so the floor containing $\tfrac{1}{2}$ is
  visited twice rather than once. This breaks both $S_{\mathfrak{h}_k} f(\tfrac{1}{2}) = 0$ and
  $S_{\mathfrak{h}_k} f(x) = -1$ on the base subinterval
  $(c_\alpha^{n_k} + \lambda_\alpha^{n_k}/100, c_\alpha^{n_k} + \lambda_\alpha^{n_k}/50)$.
- **Counterexample**:
  `Papers.arxiv_2304_01868.counterexample_evenRightmostSymbol_heightSum` in
  `ErrataCounterexamples.lean`. For `stdSymmPerm 4` with
  $\lambda = (\tfrac{3}{35}, \tfrac{4}{35}, \tfrac{1}{5}, \tfrac{3}{5}) \in \Lambda^{\mathrm{Fin}\,4}$,
  after $n = 3$ Rauzy–Veech steps the permutation returns to `stdSymmPerm 4` with lengths
  $(\tfrac{3}{35}, \tfrac{4}{35}, \tfrac{1}{5}, \tfrac{1}{5})$ (normalized projection in $A$),
  tower heights $(2, 2, 2, 1)$, and $c_3^3 = \tfrac{1}{2}$. With the literal height
  $\mathfrak{h}_k = h_0 + h_1 + 2 h_3 = 6$, one obtains $S_6 f(\tfrac{1}{2}) = 1 \ne 0$ and
  $S_6 f(x) = 0 \ne -1$ on $(\tfrac{1}{2} + \lambda_3^3/100, \tfrac{1}{2} + \lambda_3^3/50)$.
- **Sharp repair**: For $\alpha = \pi_0^{-1}(d)$, use the 2-step return time
  $\mathfrak{h}_k' := h_{\pi_0^{-1}(2)}^{n_k} + h_{\pi_0^{-1}(d)}^{n_k}$ (encoded in
  `evenRigidityTime` in `CaseBEvenClaims.lean`), corresponding to the half-itinerary
  $[d, 2, d]$ forward and $[d, 2, d]$ backward. Each tower visited in $\mathfrak{h}_k'$ steps is
  traversed once, yielding $S_{\mathfrak{h}_k'} f(\tfrac{1}{2}) = 0$ and
  $S_{\mathfrak{h}_k'} f(x) = -1$ on $\Xi_k$ (verified in the same counterexample theorem at
  $\mathfrak{h}_k' = 3$ and proved in full generality in `CaseBEven.lean`).
