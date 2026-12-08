# Catching-up Algorithm with Approximate Projections for Moreau's Sweeping Processes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Juan Guillermo Garrido and Emilio Vilches, *"Catching-up Algorithm with
Approximate Projections for Moreau's Sweeping Processes"* (`arXiv:2308.08093v1`).

## Source & Attribution

- **Title**: *Catching-up Algorithm with Approximate Projections for Moreau's Sweeping Processes*
- **Author(s)**: Juan Guillermo Garrido, Emilio Vilches
- **Copyright**: Copyright © 2023 Juan Guillermo Garrido, Emilio Vilches (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.08093 (`arXiv:2308.08093v1`, submitted 2023-08-15); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Formalization License**: Apache License 2.0 (`Apache-2.0`). The Lean 4 formalization modules
  and documentation in this repository are distributed under Apache-2.0, while the original source
  paper remains licensed by its authors under CC BY 4.0.
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are
  an AI-generated mathematical formalization adapted from the source preprint. No endorsement by
  or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization proves every numbered definition, lemma, proposition, theorem, quantitative
remark, and Section 7 convex separation oracle identity in the compiled source
`Catching-up_for_approximate_projections.tex` (`arXiv:2308.08093v1`, 2023-08-15). All proofs are
`sorry`-free and rely exclusively on standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`), with no external megatheorem axioms or unproved conjecture hypotheses.

Remark 1 (`Catching-up_for_approximate_projections.tex:906-908`), the prose survey of Frank–Wolfe
algorithms in Section 7 (`:1035-1042`, `:1049-1050`), and Section 8 concluding remarks
(`:1054-1055`) are expository literature discussion and contain no formal claims beyond the
convex sublevel separation oracle and finite-intersection identities formalized in
`ConvergenceTools.lean`.

## Module Map

All declarations live in `namespace Papers.arxiv_2308_08093` and are re-exported by
`Papers/arxiv_2308_08093/`.

| Module | Contents |
| --- | --- |
| `Defs.lean` | Enlargements (`U_ρ(S)`, `U_ρ^γ(S)`), ball-compactness, approximate projections `proj_S^ε(x)`, support functions, proximal subdifferential, (equi-uniformly) subsmooth sets, hypotheses `(ℋ_1^F)`–`(ℋ_3^F)`, Hausdorff-Lipschitz moving sets, catching-up grid/nodes/curves, perturbed sweeping solutions, and Clarke/Fréchet distance subdifferential bridges. |
| `ProxRegularProps.lean` | Formula `(1)` (`N^P(S; x) ∩ B = ∂_P d_S(x)`), equality `N(S; x) = N^P(S; x)` for uniformly prox-regular sets, and Proposition 1 (4-way TFAE characterization). |
| `ProximalApprox.lean` | Hilbert Borwein–Preiss variational principle for approximate projections, Lemma 1, and Proposition 2(a)–(b). |
| `ConvergenceTools.lean` | Support function calculus, Lemma 2, Lemma 3, Proposition 3, Mazur's lemma + a.e. subsequence extraction, Arzelà–Ascoli sequential compactness on `[0, T]`, fixed-set support function upper semicontinuity, and Section 7 convex sublevel separation oracle + finite-max representation. |
| `AlgorithmBasic.lean` | Existence of catching-up node sequences, discrete Grönwall lemma, piecewise absolute continuity and a.e. derivative formula for `catchingUpCurve`, and Theorem 3.1 parts `(a)(i)–(v)`, `(b)`, `(c)`. |
| `AlgorithmInclusion.lean` | Theorem 3.1(d) (eq. `(8)`), global proximal curve `v_n`, and bundled Theorem 3.1. |
| `SweepingLimitHelpers.lean` | Equi-uniform subsmoothness of uniformly prox-regular families, monotonicity + `(ℋ_2^F)` pointwise norm bound, Hilbert AC/weak-closure/limsup utilities, and uniqueness of prox-regular sweeping solutions (`thm2_prox_unique`). |
| `ProxRegularCauchy.lean` | Explicit Cauchy estimate `(14)` (`thm2_cauchy_estimate`) for catching-up iterates in the uniformly prox-regular case. |
| `ProxRegularCase.lean` | Theorem 4.1 (`thm2_prox`) and Remark 2 convergence rate (`remark2_rate_of_convergence`). |
| `SubsmoothFixedCase.lean` | Theorem 5.1 (`thm3_subsmooth`, equi-uniformly subsmooth ball-compact case), Theorem 6.1 (`thm4_fixed_set`, fixed ball-compact set with a.e. velocity bound `2(h(x(t)) + √γ)`), and joint 2D Hilbert-space non-vacuity witness (`nonvacuity_witness_theorems_1_to_4`). |

## Statement Correspondence

Theorem numbers below follow the compiled `svjour3` section-numbered counters (Theorems 3.1, 4.1,
5.1, and 6.1); internal Lean declaration prefixes (`thm1_*`–`thm4_*`) correspond to Sections 3–6
respectively.

| Paper Item | Source Location | Lean Declaration (`Papers.arxiv_2308_08093.*`) | Module |
| --- | --- | --- | --- |
| Equation `(1)` | `.tex:345-347` | `proximalNormalCone_inter_ball_eq_proximalSubdiff_infDist` | `ProxRegularProps.lean` |
| Definition 1 (`ρ`-uniformly prox-regular) | `.tex:361-366` | `Optimization.IsUniformlyProxRegular` (upstream canonical carrier) | `Defs.lean` |
| Proposition 1 | `.tex:368-383` | `prop1_prox_reg_equiv` | `ProxRegularProps.lean` |
| Definition 2 (Subsmooth / equi-uniformly subsmooth, eq. `(2)`) | `.tex:386-393` | `IsSubsmoothAt`, `IsSubsmooth`, `IsUniformlySubsmooth`, `IsEquiUniformlySubsmooth` | `Defs.lean` |
| Lemma 1 | `.tex:419-422` | `lemma1_proximal_approx` | `ProximalApprox.lean` |
| Proposition 2(a)–(b) | `.tex:436-445` | `prop2a_approxProj_tendsto`, `prop2b_approxProj_ineq` | `ProximalApprox.lean` |
| Lemma 2 | `.tex:508-511` | `lemma2_upper_semicontinuity` | `ConvergenceTools.lean` |
| Lemma 3 | `.tex:537-545` | `lemma3_convergence` | `ConvergenceTools.lean` |
| Proposition 3 | `.tex:631-633` | `prop3_measurable_selection` | `ConvergenceTools.lean` |
| Theorem 3.1 | `.tex:647-673` | `thm1_properties_alg` (`thm1_a_i`–`thm1_a_v`, `thm1_b`, `thm1_c`, `thm1_d`) | `AlgorithmBasic.lean`, `AlgorithmInclusion.lean` |
| Theorem 4.1 | `.tex:798-804` | `thm2_prox` (`thm2_prox_unique`, `thm2_cauchy_estimate`) | `SweepingLimitHelpers.lean`, `ProxRegularCauchy.lean`, `ProxRegularCase.lean` |
| Remark 2 (Rate of convergence) | `.tex:910-920` | `remark2_rate_of_convergence` | `ProxRegularCase.lean` |
| Theorem 5.1 (Subsmooth case) | `.tex:924-926` | `thm3_subsmooth` | `SubsmoothFixedCase.lean` |
| Theorem 6.1 (Fixed set) | `.tex:984-992` | `thm4_fixed_set` | `SubsmoothFixedCase.lean` |
| Section 7 separation oracle & max sublevel | `.tex:1043-1049` | `convex_sublevel_separation_oracle`, `max_sublevel_eq_iInter`, `convexOn_finset_sup'` | `ConvergenceTools.lean` |
| Joint non-vacuity witness (Theorems 3.1, 4.1, 5.1, 6.1) | — | `nonvacuity_witness_theorems_1_to_4` | `SubsmoothFixedCase.lean` |

## Formalization Notes

- **Theorem 3.1(d) (`thm1_d`, `thm1_properties_alg`)**: In the source preprint, equation `(8)` in
  Theorem 3.1(d) is stated pointwise for all `t ∈ (t_k^n, t_{k+1}^n)`. Because the measurable
  selection `f(·, x_k^n)` is only Bochner-measurable (and a.e. bounded by `(ℋ_2^F)`), the
  piecewise trajectory `x_n` is guaranteed to satisfy the derivative formula and differential
  inclusion `(8)` for *almost every* `t ∈ (t_k^n, t_{k+1}^n)` rather than pointwise at every `t`.
  Both `thm1_d` and the bundled `thm1_properties_alg` formalize this a.e. quantifier on each
  subinterval `(t_k^n, t_{k+1}^n)`, which is exactly what is used in the proofs of Theorems 4.1,
  5.1, and 6.1. In addition, the missing subscript in `λ_n(t)` (written `h(x(δ_n(t)))` in the
  statement of Theorem 3.1(a)(i) and (d)) is formalized as `h(x_n(δ_n(t)))`, matching the proof.
- **Hypothesis `(ℋ_2^F)` (`HypH2`)**: `HypH2` formalizes the growth bound with the quantifier
  order `∀ᵐ t ∂(volume.restrict (Icc 0 T)), ∀ x, infDist 0 (F t x) ≤ h x`—that is, on a single
  full-measure subset of `[0, T]` uniformly across all `x ∈ H`. This avoids taking an uncountable
  union of null sets when `H` is not assumed separable. `HypH2` also allows `L_h ≥ 0` (rather than
  strictly `L_h > 0`), naturally accommodating constant bounds `h`.
- **Minor source typographical conventions**: In Proposition 1(d) (`prop1_prox_reg_equiv`),
  `∂_P d_S(x)` is read as `∂_P d_S(x_1)`; in Theorem 6.1 (`thm4_fixed_set`), `x_0 ∈ S` is read as
  `x_0 ∈ C`. Theorem 3.1 (`thm1_properties_alg`) omits the unused hypothesis `(ℋ_1^F)`.
