# Quadruple Inequalities: Between Cauchy--Schwarz and Triangle

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a `sorry`-free Lean 4 formalization of Christof Schötz,
*Quadruple Inequalities: Between Cauchy--Schwarz and Triangle* (`arXiv:2307.01361v5`), exported via
`Papers/arxiv_2307_01361/`. All 64 theorems, propositions, lemmas, corollaries, remarks, and
benchmark examples in the compiled `arXiv:2307.01361v5` manuscript hold as stated and are proved
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Source & Attribution

- **Title**: *Quadruple Inequalities: Between Cauchy--Schwarz and Triangle*
- **Author**: Christof Schötz (ORCID: `0000-0003-3528-4544`)
- **Copyright**: Copyright © 2023–2026 Christof Schötz (retained under the Creative Commons
  Attribution 4.0 International license)
- **Source**: https://arxiv.org/abs/2307.01361 (`arXiv:2307.01361v5`, `arXiv math.MG`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  https://creativecommons.org/licenses/by/4.0/ (full legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is provided "as-is" without warranties or
  representations of any kind, as set forth in Section 5 (Disclaimer of Warranties and Limitation
  of Liability) of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2307_01361/` and
  `Papers/arxiv_2307_01361/*.lean`) and companion documentation (`README.md`) are
  an AI-generated formalization adapted and translated from the source preprint into Lean 4. No
  endorsement by or affiliation with the original author is implied.

## Scope & Canonical Mathematical Carriers

Every definition, lemma, proposition, theorem, corollary, remark, and benchmark example in the
compiled `arXiv:2307.01361v5` manuscript (Sections 1–5 and Appendices A–C) is formalized and proved
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and
zero conditional or open-conjecture hypotheses:

- **Canonical mathematical carriers**:
  - Metric and pseudometric spaces (`MetricSpace Q`, `PseudoMetricSpace Q`) satisfying the
    four-point Reshetnyak / `cosq` inequality `Papers.arxiv_2307_01361.IsCosqQuadruple`, with
    automatic bridges from real inner product spaces (`SeminormedAddCommGroup V`,
    `InnerProductSpace ℝ V`) and $\mathrm{CAT}(0)$ spaces (`TauCeti.IsCATZeroSpace Q`).
  - Function classes $\mathcal{S}$, $\mathcal{S}_0$, $\mathcal{S}^k$, and $\mathcal{S}_0^k$ on
    $[0, \infty)$ (`Papers.arxiv_2307_01361.IsConvexConcaveDeriv`,
    `Papers.arxiv_2307_01361.IsZeroConvexConcaveDeriv`,
    `Papers.arxiv_2307_01361.IsSmoothConvexConcaveDeriv`,
    `Papers.arxiv_2307_01361.IsZeroSmoothConvexConcaveDeriv`) with right-extended derivatives
    `derivWithin τ (Set.Ici 0)` and `iteratedDerivWithin j τ (Set.Ici 0)`, plus smooth
    mollification via compactly supported bump convolutions (`ContDiffBump`) and scaling bridge to
    `VariationalAnalysis.huberLoss`.
  - Euclidean plane embeddings (`EuclideanSpace ℝ (Fin 2)`) and unoriented angles
    (`InnerProductGeometry.angle`) for the 3-point and 4-point cosine parametrizations, paired with
    `SeparationQuotient` metric realizations.
  - Extended real supremal constants (`EReal`) for $L_\alpha$, $K_\alpha$, $J_\alpha$,
    $L_{\mathcal{S}_0}$, $K_{\mathcal{S}_0}$, and $J_{\mathcal{S}_0}$.

## Module Architecture & Section Mapping

| Module | Manuscript Scope (`arXiv:2307.01361v5`) | Key Mathematical Content |
| :--- | :--- | :--- |
| `ConvexConcave.lean` | Section 3 & Appendix C.1 (Lemmas 13–15, Propositions 17–18) | Classes $\mathcal{S}, \mathcal{S}_0, \mathcal{S}^k, \mathcal{S}_0^k$, square-root composition $\tau_{\sqrt{}}$, boundary differentiability, polynomial & difference bounds, limit and conical stability |
| `Merging.lean` | Sections 1 & 3, Appendices B & C (Lemma 30 & Appendices C.1–C.2) | Concave-derivative balance bounds, concavity and derivatives of $\tau_{\sqrt{}}$, 4-point and 6-point merging inequalities, and benchmarks ($\tau_1$, $\tau_2$, $\tau_\alpha$, shifted powers, Huber loss, Pseudo-Huber loss) |
| `SmoothApprox.lean` | Section 3 (Lemma 16) | Approximation of any $\tau \in \mathcal{S}$ (resp. $\mathcal{S}_0$) by $C^\infty$ functions $\tau_n \in \mathcal{S}^\infty$ (resp. $\mathcal{S}_0^\infty$) with pointwise convergence of values and right-extended derivatives |
| `MechanicalCalc.lean` | Appendix C.3 (Lemmas 52–67) | Sixteen derivative and concavity calculus bounds used in the parametric proof |
| `Parametrization.lean` | Section 4 (Propositions 19–20) | Isometric 3-point embeddings into $\mathbb{R}^2$, 3-point and 4-point cosine parametrizations, `Papers.arxiv_2307_01361.FourPointTriangleCond`, and metric realization converses |
| `QuadrupleDefs.lean` | Sections 1 & 2 (Lemmas 4–5, 8; Propositions 6, 9–12) | `Papers.arxiv_2307_01361.IsCosqQuadruple`, `Papers.arxiv_2307_01361.IsQuadrupleTransformationWith`, `Papers.arxiv_2307_01361.quadrupleConstant`, monotonicity, zero-extension, difference/derivative lower bounds, $L^*_\tau \ge 1$, limit and linear stability |
| `InnerProductSymm.lean` | Section 1 & Appendix A (Theorem 3) | Symmetric quadruple inequality $\tau(d(y,q)) - \tau(d(y,p)) - \tau(d(z,q)) + \tau(d(z,p)) \le \tau(d(q,p)) + \tau(d(y,z))$ in real inner product spaces and $\log\cosh$ loss |
| `ParametricLower.lean` | Appendix B (Lemma 35 & $c \le a$ branch: Lemmas 40–43) | $r$-extremal bound (Lemma 35), sub-regimes (Lemmas 40–42 and Lemma 43), and unified $c \le a$ half-argument bound |
| `ParametricUpper.lean` | Appendix B ($a \le c$ branch: Lemmas 36–39) | Shorthands `Papers.arxiv_2307_01361.paramLHS` and `Papers.arxiv_2307_01361.paramDiff`, directional derivative bound $\partial_b g + \partial_c g \le 0$ (Lemma 38), and sub-regimes (Lemmas 36, 37, 39) |
| `MainTheorems.lean` | Sections 1 & 4, Appendix B (Theorems 1, 21, 22; Lemmas 31–34) | Elimination of $r$, convexity of $r \mapsto F_\tau$, boundary maximization (Lemma 34), main parametric inequality on $\mathcal{S}_0$, strengthened and main metric quadruple inequalities, $\mathcal{S} \subseteq \mathcal{T}$, $L^*_\tau \in [1, 2]$ |
| `PowerQuadruple.lean` | Section 2 (Proposition 7) | Characterization $(x \mapsto x^\alpha) \in \mathcal{T} \iff \alpha \in [1, 2]$ for $\alpha > 0$, sharp power quadruple inequality, and exact constant $L^*_{\tau_\alpha} = 2^{2 - \alpha}$ |
| `Implications.lean` | Section 5 (Corollaries 23–26, Proposition 28) | Symmetries, eight right-hand-side bounds (Corollary 23), 3-point, real-line, and inner-product (Corollaries 24–26) corollaries, and exact/interval evaluations of $L_\alpha, K_\alpha, J_\alpha, L_{\mathcal{S}_0}, K_{\mathcal{S}_0}, J_{\mathcal{S}_0}$ (Proposition 28) |

## Headline Declarations

- **Main Metric Quadruple Theorem (Theorem 1, `MainTheorems.lean`)**:
  - `Papers.arxiv_2307_01361.quadruple_le_two_mul_of_isConvexConcaveDeriv`,
    `Papers.arxiv_2307_01361.quadruple_le_two_mul_of_differentiableOn_Ici`, and
    `Papers.arxiv_2307_01361.IsCosqQuadruple.quadruple_le_two_mul`:
    for every $\tau \in \mathcal{S}$ and every quadruple $(y, z, q, p)$ in a pseudometric space
    satisfying $d(y,q)^2 - d(y,p)^2 - d(z,q)^2 + d(z,p)^2 \le 2\,d(q,p)\,d(y,z)$,
    $$\tau(d(y,q)) - \tau(d(y,p)) - \tau(d(z,q)) + \tau(d(z,p)) \le 2\,d(q,p)\,\tau'(d(y,z)).$$
  - `Papers.arxiv_2307_01361.convexConcaveDerivSet_subset_quadrupleTransformationSet`:
    $\mathcal{S} \subseteq \mathcal{T}$.
  - `Papers.arxiv_2307_01361.quadrupleConstant_mem_Icc_of_isConvexConcaveDeriv`:
    $L^*_\tau \in [1, 2]$ for every nonconstant $\tau \in \mathcal{S}$.
- **Strengthened Metric & Parametric Inequalities (Theorems 21 and 22, `MainTheorems.lean`)**:
  - `Papers.arxiv_2307_01361.quadruple_le_of_isConvexConcaveDeriv_of_two_le`
  - `Papers.arxiv_2307_01361.IsZeroConvexConcaveDeriv.paramLHS_le_two_mul_derivWithin_max`
- **Symmetric Inner-Product Quadruple Inequality (Theorem 3, `InnerProductSymm.lean`)**:
  - `Papers.arxiv_2307_01361.quadruple_le_add_of_innerProductSpace`
  - `Papers.arxiv_2307_01361.IsZeroConvexConcaveDeriv.norm_sub_quadruple_le_add`
- **Power Quadruple Characterization (Proposition 7, `PowerQuadruple.lean`)**:
  - `Papers.arxiv_2307_01361.isQuadrupleTransformation_rpow_iff`
  - `Papers.arxiv_2307_01361.rpow_quadruple_le`
  - `Papers.arxiv_2307_01361.quadrupleConstant_rpow`
- **Summary of Supremal Quadruple Constants (Proposition 28, `Implications.lean`)**:
  - `Papers.arxiv_2307_01361.powerQuadrupleConstL_eq_of_mem_Icc`,
    `Papers.arxiv_2307_01361.classQuadrupleConstL_eq_two`,
    `Papers.arxiv_2307_01361.classQuadrupleConstK_mem_Icc`,
    `Papers.arxiv_2307_01361.classQuadrupleConstJ_mem_Icc`,
    `Papers.arxiv_2307_01361.isGreatest_mul_two_rpow_one_sub`.

## Formalization Notes

All 64 statements in the `arXiv:2307.01361v5` manuscript hold as stated and are faithfully
formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### Routine Domain & Notation Conventions

- **Explicit positivity guard $c > 0$ in `Papers.arxiv_2307_01361.mech_twelve` (Appendix C.3)**:
  Following the convention at the start of Appendix B of restricting to dense parameter domains
  where denominators are nonzero, `mech_twelve` includes `0 < c` so
  $\tau_{\sqrt{}}'(c^2) = \tau'(c)/(2c)$ is evaluated on $(0, \infty)$ rather than via Lean's
  totalized derivative at $0$; $c = 0$ is handled separately at call sites.
- **Nonzero-denominator guards in Proposition 9 (`QuadrupleDefs.lean`)**:
  Ratios $(\cdots)/\tau'(\cdot) \le L^*_\tau$ include explicit $\tau'(\cdot) \ne 0$ hypotheses in
  `QuadrupleDefs.lean` to avoid Lean's totalized division by zero.
- **Absolute-value and difference forms in Lemma 39 (`ParametricUpper.lean`)**:
  Both the $b - a$ form matching the statement of Lemma 39 (`param_le_of_le_of_le_right`) and the
  equivalent $|a - b|$ form (`param_abs_le_of_le_of_le_right`) are exported.

### Historical Note on Earlier `v1` Draft Displays

The Lean modules also retain auxiliary counterexample lemmas that were written against earlier
`arXiv:2307.01361v1` draft displays before those seven intermediate typographical/omitted-hypothesis
items were already corrected by the author in `arXiv:2307.01361v5`:

1. **Proposition 12(i)** (`QuadrupleDefs.lean`: `not_isQuadrupleTransformationWith_half_sq`,
   `not_isQuadrupleTransformationWith_const_mul_of_lt`): in `v5`, scaling $\tau$ by $a \ge 0$
   already states the same quadruple constant $L_\tau$ (`isQuadrupleTransformationWith_const_mul`,
   `quadrupleConstant_const_mul_of_pos`).
2. **Lemma 38 and Lemma 67** (`MechanicalCalc.lean`: `mech_seventeen_source_counterexample`,
   `not_mech_seventeen_source`): in `v5`, the extraneous factor $c$ in the first-derivative
   coefficients is already removed (`mech_seventeen`,
   `IsZeroSmoothConvexConcaveDeriv.gbcs_deriv_sum_nonpos`).
3. **Lemma 31(ii) and Lemma 35** (`ParametricLower.lean`: `param_redu_two_source_counterexample`,
   `not_param_redu_two_source`): in `v5`, the sign and square-root subscript are already corrected
   to $-\tau_{\sqrt{}}((a - b)^2 + 4bc) + \tau(b + c)$
   (`IsZeroSmoothConvexConcaveDeriv.sub_sqrtComp_add_le_derivWithin`).
4. **Lemma 34(iii)** (`MainTheorems.lean`: `maxlhs_three_source_counterexample`,
   `not_maxlhs_three_source`): in `v5`, the term is already corrected to $-\tau(|a - b|)$
   (`IsZeroConvexConcaveDeriv.paramLHS_le_of_le_right`,
   `IsZeroSmoothConvexConcaveDeriv.paramLHS_le_of_le_right`).
5. **Lemma 40** (`ParametricLower.lean`: `param_redu_lab_gsc_source_counterexample`,
   `not_param_redu_lab_gsc_source`): in `v5`, the lemma statement already has
   $\tau_{\sqrt{}}(c^2 - 2scb + b^2)$ and $2b\tau'((a - sc)/2)$
   (`IsZeroConvexConcaveDeriv.param_abs_half_le_of_two_mul_le`,
   `IsZeroSmoothConvexConcaveDeriv.param_abs_half_le_of_two_mul_le`).
6. **Lemma 43** (`ParametricLower.lean`: `xabc_source_counterexample`, `not_xabc_source`): in
   `v5`, the right-hand side already reads $\tau(c) + \tau(x) + 2\tau(b)$
   (`IsZeroSmoothConvexConcaveDeriv.apply_add_add_sqrtComp_le`).
7. **Lemma 42** (`ParametricLower.lean`: `param_redu_la_gb_sc_b_lsc_source_counterexample`,
   `not_param_redu_la_gb_sc_b_lsc_source`): in `v5`, the hypothesis $a \ge c$ is already stated
   explicitly (`IsZeroSmoothConvexConcaveDeriv.param_half_le_of_mul_le_sub`,
   `IsZeroSmoothConvexConcaveDeriv.param_abs_half_le_of_mul_le_sub`, and
   `IsZeroSmoothConvexConcaveDeriv.param_half_le_of_le_add_of_mul_le_sub`).
