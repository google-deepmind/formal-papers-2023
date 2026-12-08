# Formalization of `arXiv:2303.00368v2`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Sufficient conditions for the surjectivity of radical curve
parametrizations* by Jorge Caravantes, J. Rafael Sendra, David Sevilla, and Carlos Villarino.

## Formalization Notes

Source paper: Jorge Caravantes, J. Rafael Sendra, David Sevilla, Carlos Villarino,
*Sufficient conditions for the surjectivity of radical curve parametrizations*,
`arXiv:2303.00368v2` (DOI `https://doi.org/10.1016/j.jalgebra.2023.11.004`).

The notes below record compiled-source mathematical discrepancies encountered during formalization,
each accompanied by a compiling Lean 4 counterexample and the amended theorem proved under
standard Lean axioms.

### 1. Normalized remainder of a univariate polynomial in `ℂ[t]` (Definition 3.1)

- **Source statement**: At the end of Definition 3.1, the paper writes: *"If
  $f \in \mathbb{C}[t]$, observe that $R(f) = f$."*
- **Note**: In the recursive definition (Definition 3.1, Equations (3)–(4)), each stage
  $k = m, \dots, 1$ forms $F_k = \prod_{j=1}^{e_k} f_k(t, \Delta_1, \dots, \Delta_k \gamma_k^j)$
  and reduces modulo $E_k$. When $f \in \mathbb{C}[t]$, conjugation leaves $f$ unchanged, so
  $F_k = f_k^{e_k}$ and by descending induction
  $$R(f) = f^{e_1 \cdots e_m}.$$
  Whenever $e_1 \cdots e_m > 1$ and $f$ is non-idempotent, $R(f) \neq f$. Note that Remark 3.6
  (*"no polynomial in $\mathbb{C}[t]$ is guilty"*) relies on the true exponent $e_1 \cdots e_m$,
  since $\deg(f^{e_1 \cdots e_m}) = e_1 \cdots e_m \cdot \deg(f)$.
- **Counterexample**:
  `Papers.arxiv_2303_00368.RadicalTower.normRem_liftTPoly_ne_self_counterexample`
  (`Papers/arxiv_2303_00368/NormalizedRemainder.lean`) exhibits the radical tower
  $E_0 = \Delta_0^2 - t$ ($e_0 = 2$) and $f = t \in \mathbb{C}[t]$, proving
  $R(t) = t^2 \neq t$.
- **Formalized statement**: `Papers.arxiv_2303_00368.RadicalTower.normRem_liftTPoly` proves
  $R(p) = p^{e_1 \cdots e_m}$ for every $p \in \mathbb{C}[t]$, from which Remark 3.6
  (`RadicalTower.not_isGuilty_liftTPoly`) follows directly.

### 2. Unreduced rational components and proof reference in Corollary 3.11

- **Source statement**: Corollary 3.11 states: *"Let $\mathcal{P}$ be such that some of its
  components are rational and one of its rational components satisfies the degree condition. If
  every non-rational components $p_i/q_i$ is polynomial in $\mathbb{C}[t, \overline{\Delta}]$, and
  $N(p_i) = p_i$, then $\mathcal{P}$ is surjective."* Its proof concludes: *"Now the result
  follows from Corollary 3.10."*
- **Note**: Unlike Remark 3.9 immediately above it, Corollary 3.11 omits the hypothesis that the
  rational components $p_i(t)/q_i(t)$ be in reduced form ($\gcd(p_i, q_i) = 1$). Without
  coprimality, a common root of $p_i$ and $q_i$ creates a $0/0$ indetermination that can remove
  points from $X(\mathcal{P})$. In addition, even for reduced rational components, Corollary 3.10
  requires $q_i = 1$ for every component and therefore does not apply when a rational component has
  nonconstant denominator; the conclusion instead follows from Theorem 3.8 by checking Hypothesis
  (2) componentwise.
- **Counterexample**:
  `Papers.arxiv_2303_00368.RadicalParam.cor3_unreduced_counterexample`
  (`Papers/arxiv_2303_00368/MainTheorem.lean`) exhibits the radical tower $E_0 = \Delta_0^2 - t$
  with $\mathcal{P}(t, \Delta_0) = \bigl(\frac{t(t - 1)}{t - 1}, \Delta_0\bigr)$. Its rational
  component satisfies $\deg(p_0) = 2 > 1 = \deg(q_0)$, its non-rational component $\Delta_0$ is a
  reduced polynomial, and $N(p_i) = p_i$, $N(q_i) = q_i$ for $i = 0, 1$; yet $(1, 1) \in
  \overline{X(\mathcal{P})} \setminus X(\mathcal{P})$, so $\mathcal{P}$ is not surjective.
- **Formalized statement**:
  `Papers.arxiv_2303_00368.RadicalParam.isSurjective_of_rational_and_polynomial` proves
  surjectivity assuming that every component is either a coprime rational function in
  $\mathbb{C}(t)$ or a polynomial in $\mathbb{C}[t, \overline{\Delta}]$ ($q_i = 1$), with at least
  one rational component satisfying $\deg(q_{i_0}) < \deg(p_{i_0})$.

### 3. Cardinality inequality in Remark 5.5

- **Source statement**: Remark 5.5 states that points failing to lift from
  $\mathcal{A}_\mathcal{P}$ to $\mathcal{D}_\mathcal{P}$ have tower coordinates
  $(t, \overline{\Delta})$ solving $I_i(\mathcal{P}) = \langle \overline{E}, p_i, q_i \rangle$ for
  some $i$, and concludes: *"Taking their projections on the space of $\overline{x}$ coordinates,
  this means that the number of missing points due to hypothesis 2 failure is less than or equal to
  the number of solutions of those algebraic systems of equations."*
- **Note**: While the first sentence (every point of $\mathcal{A}_\mathcal{P}$ not lifting
  to $\mathcal{D}_\mathcal{P}$ projects to a zero of some $I_i(\mathcal{P})$) is valid, the
  cardinality inequality in the second sentence does not hold in general. Over a singular point of
  the tower variety $V(\overline{E})$, the closure $\mathcal{A}_\mathcal{P}$ can contain multiple
  limit points with distinct $\overline{x}$-coordinates lying over a single indetermination point
  $(t, \overline{\Delta}) \in V(I_i(\mathcal{P}))$, corresponding to distinct analytic branches of
  $V(\overline{E})$ through the singularity.
- **Counterexample**:
  `Papers.arxiv_2303_00368.rem_cota2_cardinality_counterexample`
  (`Papers/arxiv_2303_00368/MissingPoints.lean`) exhibits the irreducible nodal cubic tower
  $E_0 = \Delta_0^2 - t^2(t + 1)$ (`nodalTower`, with prime ideal `nodalTower.ideal`) and
  $\mathcal{P}(t, \Delta_0) = (t, \Delta_0 / t)$ (`nodalParam`), whose components are in normal
  form and satisfy Hypothesis 1 of Theorem 3.8 ($p_0 = t$ is not guilty and
  $\deg(p_0) = 1 > 0 = \deg(q_0)$). It proves that
  $$\pi(\mathcal{A}_\mathcal{P}) \setminus X(\mathcal{P}) = \{(0, 1), (0, -1)\}$$
  has cardinality $2$, whereas $V(I_0(\mathcal{P})) = \emptyset$ and
  $V(I_1(\mathcal{P})) = \{(0, 0)\}$, so both the union and the sum of the solution sets of the
  indetermination ideals have cardinality $1 < 2$.
- **Formalized statement**: The valid set-theoretic lifting obstruction from the first sentence is
  proved in `RadicalParam.exists_mem_zeroLocus_indetIdeal_of_mem_AP_not_lift` and
  `RadicalParam.projAP_diff_XP_subset_proj_indetIdeal`, together with unconditional finiteness of
  $\pi(\mathcal{A}_\mathcal{P}) \setminus X(\mathcal{P})$ (`RadicalParam.finite_projAP_diff_XP`)
  and of all missing points (`RadicalParam.missingPoints_finite`).

## Source & Attribution

- **Title**: *Sufficient conditions for the surjectivity of radical curve parametrizations*
- **Author(s)**: Jorge Caravantes, J. Rafael Sendra, David Sevilla, Carlos Villarino
- **Copyright**: Copyright © 2024 Jorge Caravantes, J. Rafael Sendra, David Sevilla, Carlos Villarino (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.00368 (`arXiv:2303.00368v2`); DOI: https://doi.org/10.1016/j.jalgebra.2023.11.004; Journal of Algebra, Volume 640 (2024), Pages 129–146
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers every compiled definition, lemma, proposition, theorem, corollary,
worked example, and mathematical remark in `arXiv:2303.00368v2`,
all placed inside `namespace Papers.arxiv_2303_00368`. Every declaration compiles without `sorry`
under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with no extra axioms,
no external megatheorems, and no open-conjecture hypotheses.

Three statement discrepancies in the compiled source are documented in
`## Formalization Notes` together with compiling counterexamples and proved repairs:

1. Definition 3.1: $R(f) = f^{e_1 \cdots e_m}$ for $f \in \mathbb{C}[t]$ rather than $R(f) = f$.
2. Corollary 3.11: requires coprimality $\gcd(p_i, q_i) = 1$ on rational components and follows from Theorem 3.8 rather than Corollary 3.10.
3. Remark 5.5: the cardinality bound by the number of solutions of $I_i(\mathcal{P})$ fails at singular points of $V(\overline{E})$ (nodal cubic counterexample); the set-theoretic lifting obstruction and finiteness of missing points hold unconditionally.

## Module Map

- [Papers/arxiv_2303_00368/](Papers/arxiv_2303_00368/) — Umbrella module re-exporting all 13 submodules.
- [Defs.lean](Papers/arxiv_2303_00368/Defs.lean) — Radical towers (`RadicalTower`), radical parametrizations (`RadicalParam`), image `XP`, Zariski closure `XPBar`, surjectivity `IsSurjective`, branch decomposition (`XP_eq_iUnion_branchImage`), incidence variety `DP`, intermediate closure `AP`, indetermination ideals `indetIdeal`, Closure Theorem, and Geometric Extension Theorem (`exists_mem_zeroLocus_extension`).
- [Tower.lean](Papers/arxiv_2303_00368/Tower.lean) — Reduced monic Gröbner basis of `E_1, …, E_m` (`isReducedGroebnerBasis_E`), freeness of `ℂ[t, Δ] / ⟨E⟩` over `ℂ[t]` (`splitQuotientBasis`), minimal-prime non-vanishing over `ℂ[t]`, polynomial representation in `ℂ(t)[δ]` (`mem_algebraAdjoin_of_mem_intermediateField`, Remark 2.1), and lifting from `V(I(AP) ∩ ℂ[t, x])` to `AP`.
- [WeightedDegree.lean](Papers/arxiv_2303_00368/WeightedDegree.lean) — Recursive weighted degree `towerWeight` / `towerDeg` (Definition 2.6), maximal-weight homogeneous component `topComp`, and scaling invariance.
- [NormalForm.lean](Papers/arxiv_2303_00368/NormalForm.lean) — Normal form operator `normalForm` (Definition 2.8), degree non-increase (`towerDeg_normalForm_le`), and Examples 2.7 and 2.9 (`ejEje_not_isSurjective`, `ejEje_conjugate_normalForm`).
- [NormalizedRemainder.lean](Papers/arxiv_2303_00368/NormalizedRemainder.lean) — Recursive normalized remainder `normRem` (Definition 3.1, Lemma 3.2), `normRem_liftTPoly` + Note 1 counterexample (`normRem_liftTPoly_ne_self_counterexample`), guiltiness `IsGuilty` (Definition 3.5, Remark 3.6), vanishing of `R(f)` (Proposition 4.7), and the coprimality criterion for `I_i(P) = ⊤` (Corollary 4.8).
- [NormalizedRemainderRemarks.lean](Papers/arxiv_2303_00368/NormalizedRemainderRemarks.lean) — Remark 3.3 items 1, 2, and 4: nested resultants (`remStep_conjProd_eq_resultant`), normal-form invariance (`normRemNF_eq_normRem`), unnested product formula (`liftTPoly_normRem_eq_normalForm_prod_of_unnested`), and the nested-radical counterexample (Example 3.4).
- [NormalizedRemainderNorm.lean](Papers/arxiv_2303_00368/NormalizedRemainderNorm.lean) — Remark 3.3 item 3: algebra norm over `ℂ[t]` (`algebraNorm_quotient_eq_normRem`) and field norm power over `ℂ(t)` (`algebraMap_normRem_eq_fieldNorm_pow`).
- [ProjectiveElimination.lean](Papers/arxiv_2303_00368/ProjectiveElimination.lean) — Section 5 items 1–4 (`DPBar`, `DPBarInf`, `vanishing_DPBar_iff_vanishing_DP`, `proj_DPBar_eq_XPBar`, `missingPoints_subset_proj_DPBarInf`) and Remark 5.1 (`exists_principal_generator_apXiTIdeal`, `XPBar_diff_projAP_subset_zeroLocus_leadingCoeff`, `ncard_XPBar_diff_projAP_le_prod_natDegree`).
- [MainTheorem.lean](Papers/arxiv_2303_00368/MainTheorem.lean) — Lemma 3.14 (`normRemPolyStage_const_deg_gt`, `leadingCoeff_normRemPoly_t_eq_C`), Theorem 3.8 (`isSurjective_of_not_isGuilty_of_deg_gt`), Remark 3.9 (`satisfies_main_of_rational_coprime`), Corollary 3.10 (`isSurjective_of_polynomial_components`), amended Corollary 3.11 (`isSurjective_of_rational_and_polynomial`) + Note 2 counterexample (`cor3_unreduced_counterexample`), radical graphs (Remark 3.12), Fermat curves (Remark 3.13), and the unit circle (Example 2.4).
- [GuiltCriterion.lean](Papers/arxiv_2303_00368/GuiltCriterion.lean) — Single-radical guilt characterization (Lemma 4.1, `not_isGuilty_single_tfae`), suspicious polynomials (Definition 4.9, `IsSuspicious`), Example 4.10, Remark 4.11 (`not_isSuspicious_g_of_unnested`), and Theorem 4.12 (`not_isGuilty_of_not_isSuspicious`).
- [Examples.lean](Papers/arxiv_2303_00368/Examples.lean) — Corollary 4.13 (`isSurjective_of_not_isSuspicious_of_deg_gt`), quadratic cancellation vs shifted radicand (Example 3.7), sufficiency-only examples (Examples 4.3–4.5: `guiltySurjParam`, `lemniscateParam`, `poleCancelParam`), and sharpness of missing-point bounds with properness (Example 5.3 and Remark 5.4: `cotasParam_ncard_missingPoints`, `cotasParam_unique_t_of_evalAt`).
- [MissingPoints.lean](Papers/arxiv_2303_00368/MissingPoints.lean) — Indetermination-locus classification (Remark 4.6: `zeroLocus_indetIdeal_eq_empty_iff`, `finite_zeroLocus_indetIdeal_of_forall_minimalPrimes`, `finite_zeroLocus_indetIdeal_of_isPrime`), finiteness of missing points (`finite_projAP_diff_XP`, `missingPoints_finite`), lifting obstructions (Remark 5.5), and Note 3 nodal-tower counterexample (`rem_cota2_cardinality_counterexample`).
- [TowerDegreeBounds.lean](Papers/arxiv_2303_00368/TowerDegreeBounds.lean) — Remark 5.2: tower-index bound (`ncard_XPBar_diff_projAP_le_eProd`) and Bézout-type degree bound (`ncard_XPBar_diff_projAP_le_prod_max_e_totalDegree`) proved via valuation rings on component function fields.

## Correspondence Summary

| Source item (`arXiv:2303.00368v2`) | Lean declaration(s) |
|:--- |:--- |
| Remark 2.1 | `RadicalTower.mem_algebraAdjoin_of_mem_intermediateField` |
| Definition 2.2, Section 2 (Equation (2), Remark 2.3) | `RadicalParam.XP`, `RadicalParam.IsSurjective`, `RadicalParam.DP`, `RadicalParam.XP_eq_iUnion_branchImage`, `RadicalParam.missingPoints_finite` |
| Example 2.4 | `RadicalParam.circleParam_XP_eq`, `RadicalParam.circleParam_XPBar_eq`, `RadicalParam.circleParam_isSurjective` |
| Closure & Extension Theorems (Section 2, Theorem 2.5) | `RadicalParam.XPBar_eq_zeroLocus_vanishingIdeal`, `exists_mem_zeroLocus_extension` |
| Definition 2.6, Section 2, Definition 2.8 | `RadicalTower.towerDeg`, `RadicalTower.isReducedGroebnerBasis_E`, `RadicalTower.normalForm` |
| Examples 2.7, 2.9, and 3.7 | `RadicalParam.ejEje_not_isSurjective`, `RadicalParam.ejEje_conjugate_normalForm`, `ejEje_p_one_isGuilty`, `shiftedEjeParam_isSurjective` |
| Definition 3.1 (Equations (3)–(4)), Lemma 3.2 | `RadicalTower.normRem`, `RadicalTower.degreeOf_normRemStage_eq_zero`, `RadicalTower.normRem_liftTPoly`, `RadicalTower.normRem_liftTPoly_ne_self_counterexample` |
| Remark 3.3, Example 3.4 | `RadicalTower.remStep_conjProd_eq_resultant`, `RadicalTower.normRemNF_eq_normRem`, `RadicalTower.algebraNorm_quotient_eq_normRem`, `RadicalTower.algebraMap_normRem_eq_fieldNorm_pow`, `RadicalTower.liftTPoly_normRem_eq_normalForm_prod_of_unnested`, `RadicalTower.nestedProd_normRem_ne_normalForm_fullProd` |
| Definition 3.5, Remark 3.6 | `RadicalTower.IsGuilty`, `RadicalTower.towerDeg_normRem_le`, `RadicalTower.not_isGuilty_liftTPoly` |
| Theorem 3.8, Lemma 3.14 | `RadicalParam.isSurjective_of_not_isGuilty_of_deg_gt`, `RadicalTower.normRemPolyStage_const_deg_gt`, `RadicalTower.leadingCoeff_normRemPoly_t_eq_C` |
| Remark 3.9, Corollaries 3.10–3.11, Remarks 3.12–3.13 | `RadicalParam.satisfies_main_of_rational_coprime`, `RadicalParam.isSurjective_of_polynomial_components`, `RadicalParam.isSurjective_of_rational_and_polynomial`, `RadicalParam.cor3_unreduced_counterexample`, `RadicalParam.isSurjective_radicalGraphParam`, `RadicalParam.fermatParam_isSurjective` |
| Lemma 4.1 | `RadicalTower.not_isGuilty_single_tfae` |
| Examples 4.3–4.5, Remark 4.6 | `guiltySurjParam_isSurjective`, `lemniscateParam_isSurjective`, `poleCancelParam_isSurjective`, `RadicalParam.zeroLocus_indetIdeal_eq_empty_iff`, `RadicalParam.finite_zeroLocus_indetIdeal_of_isPrime` |
| Proposition 4.7, Corollary 4.8 | `RadicalTower.eval_normRem_eq_zero_of_aeval_eq_zero`, `RadicalParam.indetIdeal_eq_top_of_isCoprime_normRem` |
| Definition 4.9, Example 4.10, Theorem 4.12, Corollary 4.13 | `RadicalTower.IsSuspicious`, `RadicalTower.sospechosoF_isSuspicious`, `RadicalTower.not_isGuilty_of_not_isSuspicious`, `RadicalParam.isSurjective_of_not_isSuspicious_of_deg_gt` |
| Projective elimination (Section 5, items 1–4) | `RadicalParam.vanishing_DPBar_iff_vanishing_DP`, `RadicalParam.proj_DPBar_eq_XPBar`, `RadicalParam.missingPoints_subset_proj_DPBarInf` |
| Remark 5.1 | `RadicalParam.exists_principal_generator_apXiTIdeal`, `RadicalParam.XPBar_diff_projAP_subset_zeroLocus_leadingCoeff`, `RadicalParam.ncard_XPBar_diff_projAP_le_prod_natDegree` |
| Remark 5.2 | `RadicalParam.ncard_XPBar_diff_projAP_le_eProd`, `RadicalParam.ncard_XPBar_diff_projAP_le_prod_max_e_totalDegree` |
| Example 5.3 & Remark 5.4 | `cotasParam_XP_eq`, `cotasParam_XPBar_eq`, `cotasParam_ncard_missingPoints`, `cotasParam_unique_t_of_evalAt` |
| Remark 5.5 | `RadicalParam.exists_mem_zeroLocus_indetIdeal_of_mem_AP_not_lift`, `RadicalParam.projAP_diff_XP_subset_proj_indetIdeal`, `rem_cota2_cardinality_counterexample` |
