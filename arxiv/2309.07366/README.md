# Formalization of *Induced Distributions from Generalized Unfair Dice*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Douglas T. Pfeffer, J. Darby Smith, and William Severa, *Induced
Distributions from Generalized Unfair Dice* (`arXiv:2309.07366v2`).

All definitions, lemmas, propositions, theorems, corollaries, remarks, non-vacuity witnesses, and
sharpness counterexamples are proved with zero `sorry` under **standard Lean axioms** (`propext`,
`Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Induced Distributions from Generalized Unfair Dice*
- **Author(s)**: Douglas T. Pfeffer, J. Darby Smith, William Severa
- **Copyright**: Copyright © 2023 Douglas T. Pfeffer, J. Darby Smith, William Severa (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.07366 (`arXiv:2309.07366v2`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` documentation are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Overview

The paper studies the probability distributions on $[0, 1]$ induced by radix-$q$ encodings
$X = \sum_{i=1}^\infty x_i q^{-i}$ of infinite sequences of independent $q$-sided die rolls
($q \ge 2$) and independent non-identically distributed coin flips, together with two analytic
comparisons to the uniform distribution: a sup-norm bound via Banach contraction and finite-roll
graph arclength formulas.

Every compiled mathematical result in `arXiv:2309.07366v2` is formalized inside
`namespace Papers.arxiv_2309_07366` using canonical `Mathlib`, `TauCeti`, and `PaperLib`
carriers (`PMF (Fin q)`, `MeasureTheory.Measure.infinitePi`, `Real.ofDigits`,
`ProbabilityTheory.cdf`, `StieltjesFunction`, `Measure.MutuallySingular`, `TauCeti.cantorFunction`,
`C(unitInterval, ℝ)`, `ContractingWith`, and `eVariationOn` on `Complex.graphEmbedding`).
Statement discrepancies (missing boundary conditions on the recursion operator $T$, omitted
non-degeneracy hypothesis $p_j < 1$, and an unguarded continuity step inside the proof of
Theorem 3.4) are accompanied by formal counterexamples, joint non-vacuity witnesses, and sharp
repairs documented in [Formalization Notes](#formalization-notes). Section 5's open question (`Question 5.1`,
comparing dice with $q \neq \widetilde{q}$) and future simulation remarks carry no proved claims.

## Formalization Notes

- **Theorem 3.2, Theorem 3.3, and Claim II without $p_j < 1$**: Although Lemma 3.1 requires
  `HasSubunitWeights p` ($p_j < 1$ for all $j$), Theorem 3.2 (`maintheorem2`,
  `maintheorem2_of_iid`), Theorem 3.3 (`maintheorem3`), and Claim II (`folklore2_characterization`)
  also hold in the degenerate point-mass case $\exists j,\, p_j = 1$ and are proved unconditionally.
- **Proposition 1 generality (`prop_disjointsupports_measureReal`, `prop_disjointsupports`)**:
  Proposition 1 (`_d_main_dice.tex:84-86`) states that $F \colon [0, 1] \to [0, 1]$ is
  differentiable, whereas Theorem 3.2 applies it to singular monotone CDFs that are differentiable
  only almost everywhere. The formalization proves the equivalence assuming only
  $\mu((a, b]) = F(b) - F(a)$ for $0 \le a \le b \le 1$ (finite on $(0, 1]$), which automatically
  implies monotonicity and almost-everywhere differentiability of $F$.
- **Minor source typos**: Lemma 3.2 (`_d_main_dice.tex:71`) writes $1/q$ for $1/b$ in base $b > 1$
  (formalized with $1/b$ in `lemma_bnnt`); the proof of Theorem 3.4 (`_d_main_dice.tex:206, 210,
  218`) writes $2^m$ and $q^i$ for $2^{-m}$ and $2^i$; and Remark 4.1 (`_e_comparisons.tex:81`)
  labels interval $7/4^2$ with $(p_2, p_3)$ instead of $(p_1, p_3)$ (both $(p_2, p_3) \mapsto 11$
  and $(p_1, p_3) \mapsto 7$ are recorded in `remark_tags_base4_example`).

The subsections below document statement discrepancies identified in the compiled LaTeX source of
Douglas T. Pfeffer, J. Darby Smith, and William Severa, *Induced Distributions from Generalized
Unfair Dice*, `arXiv:2309.07366v2`, together with formal counterexamples, non-vacuity witnesses,
and sharp repairs proved in `Papers/arxiv_2309_07366/` under standard Lean axioms.

---

### 1. Missing Boundary Conditions on the Recursion Operator $T$

* **Source location**: Section 4.1, Eq. (7) (`_e_comparisons.tex:4-12`) and Lemma 4.1
  (`_e_comparisons.tex:13-15`, `arXiv:2309.07366v2`).
* **Statement discrepancy**: Eq. (7) defines $T \colon C[0, 1] \to C[0, 1]$ on all continuous
  functions on $[0, 1]$ by matching the piecewise branches
  $(Tf)(x) = \sum_{j < k} p_j + p_k f(qx - k)$ on $[k/q, (k+1)/q]$, and Lemma 4.1 states that $T$
  is a contraction on $C[0, 1]$. At an interior breakpoint $x = (k + 1)/q$ ($0 \le k < q - 1$),
  the left branch evaluates to $\sum_{j < k} p_j + p_k f(1)$ while the right branch evaluates to
  $\sum_{j \le k} p_j + p_{k+1} f(0)$. For a general $f \in C[0, 1]$ these values need not agree,
  so $Tf$ does not define a continuous function on $[0, 1]$ without boundary conditions.
* **Formal counterexample**: `Papers.arxiv_2309_07366.exists_not_continuous_dieOperatorFun`
  (`Papers/arxiv_2309_07366/SupNormComparison.lean`) exhibits $f \equiv 0 \in C[0, 1]$ and the fair
  coin $p_0 = p_1 = 1/2$, for which the two branches at $x = 1/2$ take values $0 \neq 1/2$ and
  `dieOperatorFun (uniformDiePMF 2) f` is discontinuous on $[0, 1]$.
* **Repair & non-vacuity**: Restrict $T$ to the closed (hence complete) affine subspace
  `boundaryUnitSet := {f ∈ C(I, ℝ) | f 0 = 0 ∧ f 1 = 1}` (`mapsTo_dieRecOp`, `dieRecOpSub`). Both
  the initial iterate $f_0(x) = x$ (`unitIdentityMap_mem_boundaryUnitSet`) and the induced CDF $F$
  (`dieCdfUnit_mem_boundaryUnitSet`, under `HasSubunitWeights p`) lie in `boundaryUnitSet`, as
  jointly witnessed by `Papers.arxiv_2309_07366.nonvacuous_unfair_die_witness`, so Lemma 4.1
  (`lemma_contraction`), Theorem 4.1 (`theorem_uniformcomp`), and all downstream arclength results
  hold without change on this domain.

---

### 2. Omitted Non-Degeneracy Hypothesis ($p_j < 1$ for all $j$)

* **Source locations** (`arXiv:2309.07366v2`):
  - Theorem 3.1 (`_d_main_dice.tex:7-14`);
  - Lemma 3.1 (`_d_main_dice.tex:54-59`);
  - Lemma 4.1 (`_e_comparisons.tex:13-15`);
  - Theorem 4.1 (`_e_comparisons.tex:27-33`);
  - Proposition 2 (`_e_comparisons.tex:61-67`);
  - Corollary 4.1 (`_e_comparisons.tex:137-142`).
* **Statement discrepancy**: Conjecture 2.1 (`_c_bernoulli.tex:45`) explicitly includes *"suppose
  there is no $j$ such that $p_j = 1$"*, and the proofs of Theorem 3.1 (`_d_main_dice.tex:16`,
  *"Since each $p_{u_i} < 1$"*) and Theorem 4.1 (`_e_comparisons.tex:41`, *"the fact that
  $|p_{\max}| < 1$"*) invoke this condition. However, the standalone statements listed above omit
  $\forall j,\, p_j < 1$. When $p_0 = 1$ (`PMF.pure 0`), $X = 0$ almost surely, so
  $F(x) = \mathbf{1}_{[0,\infty)}(x)$ jumps at $0$ and equals $1$ identically on $[0, 1]$,
  $\mu((0, 1]) = 0$, and $p_{\max} = 1$.
* **Formal counterexamples**:
  - `Papers.arxiv_2309_07366.exists_discontinuous_dieCdf_of_weight_one`
    (`Papers/arxiv_2309_07366/SingleDie.lean`): for every $q > 1$, `p = PMF.pure 0` has
    `(p 0).toReal = 1` and discontinuous `dieCdf p` (Theorem 3.1(i)).
  - `Papers.arxiv_2309_07366.exists_not_lemma_blln_of_weight_one`
    (`Papers/arxiv_2309_07366/SingleDie.lean`): for every $q > 1$, `p = PMF.pure 0` concentrates
    all mass at $0 \notin (0, 1]$, so the digit-frequency set in $(0, 1]$ has `dieMeasure p`-measure
    $0 \neq 1$ (Lemma 3.1).
  - `Papers.arxiv_2309_07366.exists_not_contracting_of_pMax_eq_one`
    (`Papers/arxiv_2309_07366/SupNormComparison.lean`): for $q = 2$ and `p = PMF.pure 0`,
    `pMax p = 1`, `dieRecOp` acts isometrically on distinct functions in `boundaryUnitSet`, and
    `dieRecOp` admits no fixed point in `boundaryUnitSet` (Lemma 4.1 and Theorem 4.1).
  - `Papers.arxiv_2309_07366.exists_arclength_ne_two_of_weight_one`
    (`Papers/arxiv_2309_07366/ArclengthComparison.lean`): for every $q > 1$, `p = PMF.pure 0`
    satisfies `IsUnfairDie p`, yet `dieCdf p` has graph arclength $1 \neq 2$ on $[0, 1]$
    (Proposition 2(ii) and Corollary 4.1).
* **Repair & non-vacuity**: Include `HasSubunitWeights p`
  ($\forall j : \mathrm{Fin}\, q,\ (p\, j).\mathrm{toReal} < 1$, equivalent to `pMax p < 1`) in
  the results above; joint satisfiability on strictly-positive unfair dice is verified by
  `Papers.arxiv_2309_07366.nonvacuous_unfair_die_witness`. By contrast, Theorem 3.2
  (`maintheorem2`), Theorem 3.3 (`maintheorem3`), and Claim II (`folklore2_characterization`)
  remain valid even for degenerate weight-$1$ dice and are proved unconditionally without
  `HasSubunitWeights p`.

---

### 3. Continuity Step in the Proof of Theorem 3.4 (Non-i.i.d. Coins)

* **Source location**: Theorem 3.4 (`_d_main_dice.tex:185-189`, `arXiv:2309.07366v2`).
* **Statement discrepancy**: Theorem 3.4 assumes independent coin flips with
  $0 < p_{i;0} < 1$, $p_{i;0} \neq 1/2$, and $p_{i;0} \not\to 1/2$. The opening sentence of the
  proof (`_d_main_dice.tex:189`) states that *"Analogous arguments to those in Theorem 3.1
  demonstrate that $F$ is well-defined, continuous, and increasing"*. Under the stated hypotheses
  alone, continuity of $F$ does not hold in general: `noniidCoinCdf p` is continuous if and only if
  $\sum_{i=0}^\infty (1 - \max(p_{i;0}, 1 - p_{i;0})) = \infty$
  (`Papers.arxiv_2309_07366.continuous_noniidCoinCdf_iff`). When that series converges, the
  induced distribution is purely atomic and hence discontinuous.
* **Formal counterexample**: `Papers.arxiv_2309_07366.exists_noniidCoinCdf_discontinuous`
  (`Papers/arxiv_2309_07366/TwoDiceAndCoins.lean`) constructs $p_{i;0} = 1 - 2^{-(i+2)}$, which
  satisfies $0 < p_{i;0} < 1$, $p_{i;0} \neq 1/2$, and $p_{i;0} \to 1 \neq 1/2$, yet yields a
  discontinuous CDF.
* **Repair & non-vacuity**: The conclusion of Theorem 3.4 itself ($F'(x) = 0$ almost everywhere and
  $F$ singular) remains valid without any continuity assumption, and in fact for all
  $p_{i;0} \in [0, 1]$ with $p_{i;0} \not\to 1/2$. The formal proof (`thm_noniidcoinlips`,
  `thm_noniidcoinlips_of_indep`) splits on whether $\sum_{i=0}^\infty (1 - \max(p_i, 1 - p_i))$
  converges (yielding a countable full-measure support, hence singularity and $F' = 0$ a.e.) or
  diverges (yielding atomlessness, where the dyadic ratio argument applies). A genuinely
  non-constant continuous witness satisfying all hypotheses of Theorem 3.4 is proved in
  `Papers.arxiv_2309_07366.nonvacuous_noniidCoin_witness`.

## Module Structure

- [`Papers/arxiv_2309_07366/`](Papers/arxiv_2309_07366/): umbrella module re-exporting all six
  submodules.
- [`Papers/arxiv_2309_07366/Defs.lean`](Papers/arxiv_2309_07366/Defs.lean): canonical probability spaces
  (`dieSpaceMeasure`, `dieMeasure`, `dieCdf`, `noniidCoinSpaceMeasure`, `noniidCoinMeasure`,
  `noniidCoinCdf`), i.i.d. / independent bridging lemmas, prefix cylinders, `nonTerminatingDigits`,
  `digitFreqCount`, `DisjointSupports`, `HasSubunitWeights`, `IsUnfairDie`, `pMax`, `tupleProd`,
  `boundaryUnitSet`, `dieOperatorFun`, and `dieRecOp`.
- [`Papers/arxiv_2309_07366/SingleDie.lean`](Papers/arxiv_2309_07366/SingleDie.lean): atomlessness (Eq. (3)),
  rank-$n$ interval increment formula (Eq. (4)), Theorem 3.1, Borel's law of large numbers,
  Borel's normal number theorem, Proposition 1, Theorem 3.2 (unconditional uniform/singular
  dichotomy and recursion formula), Claim II, Conjecture 2.1 (Billingsley Problem 31.1), and the
  Cantor distribution specialization (Remark 3.1).
- [`Papers/arxiv_2309_07366/TwoDiceAndCoins.lean`](Papers/arxiv_2309_07366/TwoDiceAndCoins.lean): Theorem 3.3 / Claim I
  (mutual singularity for pairs of distinct $q$-sided dice), Theorem 3.4 (singularity and
  almost-everywhere vanishing derivative for independent non-i.i.d. coins), exact continuity
  characterization (`continuous_noniidCoinCdf_iff`), discontinuity counterexample, and continuous
  non-i.i.d. non-vacuity witness (`nonvacuous_noniidCoin_witness`).
- [`Papers/arxiv_2309_07366/ArclengthLemma.lean`](Papers/arxiv_2309_07366/ArclengthLemma.lean): bounded-variation graph
  arclength (`eVariationOn (Complex.graphEmbedding F) (Icc a b)`) for monotone and piecewise-affine
  functions, and Lemma 4.2 (equivalence between arclength $2$ on $[0, 1]$ and singularity).
- [`Papers/arxiv_2309_07366/SupNormComparison.lean`](Papers/arxiv_2309_07366/SupNormComparison.lean): contraction estimate
  (Lemma 4.1), Banach fixed-point convergence and sup-norm comparison bound (Theorem 4.1), and
  sharpness counterexamples for the boundary conditions and `pMax p < 1`.
- [`Papers/arxiv_2309_07366/ArclengthComparison.lean`](Papers/arxiv_2309_07366/ArclengthComparison.lean): arclength
  dichotomy (Proposition 2), base-$4$ tag example (Remark 4.1), exact finite-roll polygonal
  arclength formula (Theorem 4.2), convergence of finite-roll arclength sums to $2$ (Corollary 4.1
  and tree-path average reformulation), the Cantor function arclength remark, and the joint
  non-vacuity witness (`nonvacuous_unfair_die_witness`).

## Source-to-Lean Correspondence

| Compiled Source Item (`arXiv:2309.07366v2`) | Lean Declaration (`Papers.arxiv_2309_07366`) | Module |
|---|---|---|
| Eq. (1) (`_c_bernoulli.tex:10-15`) | `dieCdf_uniform_piecewise` | `SingleDie.lean` |
| Eq. (2) (`_c_bernoulli.tex:21-27`) | `dieCdf_coin_recursion` | `SingleDie.lean` |
| Conjecture 2.1 (`_c_bernoulli.tex:44-52`) | `conjecture_billingsley_dice`, `conjecture_billingsley_dice_of_iid` | `SingleDie.lean` |
| Claim I (`_c_bernoulli.tex:58`) | `maintheorem3`, `maintheorem3_of_iid` | `TwoDiceAndCoins.lean` |
| Claim II (`_c_bernoulli.tex:59`) | `folklore2_characterization` | `SingleDie.lean` |
| Eq. (3) (`_d_main_dice.tex:17-19`) | `tendsto_prod_toReal_zero`, `tendsto_prod_ennreal_zero`, `dieSpaceMeasure_singleton_eq_zero` | `SingleDie.lean` |
| Eq. (4) (`_d_main_dice.tex:29-37`) | `dieCdf_rank_interval_sub`, `dieCdf_rank_interval_sub_word` | `SingleDie.lean` |
| Theorem 3.1 (`_d_main_dice.tex:7-14`) | `maintheorem1`, `maintheorem1_of_iid` | `SingleDie.lean` |
| Lemma 3.1 (`_d_main_dice.tex:54-59`) | `lemma_blln` | `SingleDie.lean` |
| Lemma 3.2 (`_d_main_dice.tex:68-74`) | `lemma_bnnt`, `lemma_bnnt_Ioc`, `lemma_bnnt_digits` | `SingleDie.lean` |
| Definition 1 (`_d_main_dice.tex:77-82`) | `DisjointSupports`, `disjointSupports_iff_mutuallySingular_restrict` | `Defs.lean` |
| Proposition 1 (`_d_main_dice.tex:84-86`) | `prop_disjointsupports_measureReal`, `prop_disjointsupports`, `prop_disjointsupports_hasDerivAt`, `prop_disjointsupports_stieltjes` | `SingleDie.lean` |
| Theorem 3.2 & Eq. (5) (`_d_main_dice.tex:90-106`) | `maintheorem2`, `maintheorem2_of_iid`, `maintheorem2_uniform`, `maintheorem2_singular`, `dieCdf_recursion` | `SingleDie.lean` |
| Remark 3.1 (`_d_main_dice.tex:147-157`) | `cantorPMF`, `dieCdf_cantorPMF_recursion`, `dieCdf_cantorPMF_eq_cantorFunction`, `dieMeasure_cantorPMF_eq_cantorStieltjes` | `SingleDie.lean` |
| Theorem 3.3 (`_d_main_dice.tex:161-163`) | `maintheorem3_disjointSupports`, `maintheorem3`, `maintheorem3_of_iid` | `TwoDiceAndCoins.lean` |
| Theorem 3.4 (`_d_main_dice.tex:185-187`) | `thm_noniidcoinlips`, `thm_noniidcoinlips_of_indep`, `continuous_noniidCoinCdf_iff` | `TwoDiceAndCoins.lean` |
| Eq. (7) (`_e_comparisons.tex:5-12`) | `dieOperatorFun`, `dieRecOp`, `dieRecOpSub`, `dieIter` | `Defs.lean`, `SupNormComparison.lean` |
| Lemma 4.1 (`_e_comparisons.tex:13-15`) | `lemma_contraction_piecewise`, `lemma_contraction_norm_le`, `lemma_contraction` | `SupNormComparison.lean` |
| Theorem 4.1 (`_e_comparisons.tex:27-33`) | `theorem_uniformcomp_tendsto`, `theorem_uniformcomp_bound`, `theorem_uniformcomp` | `SupNormComparison.lean` |
| Lemma 4.2 (`_e_comparisons.tex:53-59`) | `lemma_arclength_ennreal`, `lemma_arclength` | `ArclengthLemma.lean` |
| Proposition 2 (`_e_comparisons.tex:61-67`) | `prop_arclengthbounds_fair`, `prop_arclengthbounds_unfair`, `prop_arclengthbounds`, `prop_arclengthbounds_of_iid` | `ArclengthComparison.lean` |
| Remark 4.1 (`_e_comparisons.tex:76-82`) | `remark_tags_base4_example` | `ArclengthComparison.lean` |
| Theorem 4.2 (`_e_comparisons.tex:84-89`) | `theorem_arclength`, `theorem_arclength_fin`, `dieIter_affine_on_rank_interval` | `ArclengthComparison.lean` |
| Fair-die arclength limit (`_e_comparisons.tex:130-136`) | `dieArclengthSum_fair`, `tendsto_arclength_fair` | `ArclengthComparison.lean` |
| Corollary 4.1 (`_e_comparisons.tex:137-149`) | `corr_unfairarc`, `corr_unfairarc_average`, `tendsto_dieArclengthSum` | `ArclengthComparison.lean` |
| Remark 4.2 (Cantor arclength, `_e_comparisons.tex:152-154`) | `cantor_arclength_eq_two`, `cantor_arclength_sum_formula`, `cantor_arclength_limit_direct` | `ArclengthComparison.lean` |
| Non-vacuity witnesses | `nonvacuous_unfair_die_witness`, `nonvacuous_noniidCoin_witness` | `ArclengthComparison.lean`, `TwoDiceAndCoins.lean` |
| Sharpness counterexamples (see [Formalization Notes](#formalization-notes)) | `exists_discontinuous_dieCdf_of_weight_one`, `exists_not_lemma_blln_of_weight_one`, `exists_noniidCoinCdf_discontinuous`, `exists_not_continuous_dieOperatorFun`, `exists_not_contracting_of_pMax_eq_one`, `exists_arclength_ne_two_of_weight_one` | `SingleDie.lean`, `TwoDiceAndCoins.lean`, `SupNormComparison.lean`, `ArclengthComparison.lean` |
