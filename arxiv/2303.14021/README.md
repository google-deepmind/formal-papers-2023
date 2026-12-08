# Forward-Backward Algorithms for Weakly Convex Problems (`arXiv:2303.14021v3`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Forward-Backward algorithms for weakly convex problems*
- **Author(s)**: Ewa Bednarczuk, Giovanni Bruccola, Gabriele Scrivanti, The Hung Tran
- **Copyright**: Copyright © 2023 Ewa Bednarczuk, Giovanni Bruccola, Gabriele Scrivanti, The Hung Tran (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.14021 (`arXiv:2303.14021v3`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This directory formalizes the mathematical definitions, examples, remarks, lemmas, propositions,
theorems, corollaries, and appendices of `arXiv:2303.14021v3`
(`13_arxiv.tex`) inside `namespace Papers.arxiv_2303_14021` under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero
megatheorems, and zero unproved conjecture or preprint hypotheses.

Upfront note on Eq. (45): the strict-annulus persistence condition
Eq. (45) (`∀ t ≥ t₀, E⁻ < dist(x_t, S) < E⁺`) used in the second bullet of Theorem 1
(`13_arxiv.tex:1080–1088`) and in Corollary 1 (`13_arxiv.tex:1245–1247`) is vacuously unsatisfiable
under the standing hypotheses for every `ε ≥ 0`
(`Papers.arxiv_2303_14021.not_exists_strict_tube_inexactFBSeq`).
Those two Eq. (45)-dependent statements are therefore omitted as vacuous, while the
sound first bullet of Theorem 1 (`theo_Et_constant_convergence_rate`,
`theo_Et_constant_convergence_limsup`), finite-time entry into the inner tube
(`exists_infDist_le_tubeLower`), and the exact-regime `ε = 0` convergence results
(`theo_Et_constant_convergence_tendsto_zero`, `cor_eps_strong_conv_zero`) are fully proved (see
`## Formalization Notes` below).

- **Sections 1–7 & Appendices A–C, E**: Formalizes the composite minimization problem
  Eq. (1) and quadratic-shift reduction Eq. (2), extended-real
  `ρ`-weak convexity and global proximal `ε`-subdifferentials (`Definitions 1–2`, `Example 1`,
  `Proposition 1`), exact and `ε`-inexact proximal operators together with domain, fixed-point,
  and `(1 - α ρ)⁻¹`-Lipschitz properties (`Definitions 3–6`, `Lemma 1`, `Remark 1`), local and
  global sharpness, `C`-`ε`-criticality ring localization, and sublevel proximal subdifferential
  error bounds (`Definitions 7 & 9`, `Proposition 2`, `Remarks 2–3`, `Examples 2–4`), the proximal
  Kurdyka–Łojasiewicz characterization of local sharpness via Ekeland's variational principle and
  normal-cone subdifferential calculus (`Definition 8`, `Proposition 3`, `Lemma 6`, `Theorem 3`),
  the Inexact Forward-Backward splitting method and its tube invariance, geometric distance
  contraction, finite-time inner-tube entry, and exact-regime strong iterate convergence
  (`Assumptions 1–2`, `Algorithm 1`, `Proposition 4`, `Remarks 4–6`, `Lemmas 2–3`, `Theorem 1`
  Part 1 and `ε = 0` specialization of `Corollary 1`), exact variable-step Forward-Backward strong
  convergence to global minimizers (`Lemma 4`, `Proposition 5`, `Remark 7`), and smooth strongly
  convex surrogate `ε`-proximal computation (`Appendix E`, `Lemma 7`, `Example 5`).
- **Section 8 & Appendix D**: Formalizes the nonsmooth sphere and binary penalties and their closed
  proximal formulas (`Appendix D`, `Figure 1`, `Remark 8`), the Fenchel conjugate and `1`-Lipschitz
  gradient of half squared distance to convex sets (`Lemma 5`), local and global sharpness of
  composite feasibility sums (`Theorem 2`), the Discrete Tomography variational relaxation
  (`Subsection 8.1`) with closed-ball projection / block soft-thresholding gradient and
  `‖A‖²`-smoothness, and a concrete non-degenerate 2D Discrete Tomography Forward-Backward witness
  on `EuclideanSpace ℝ (Fin 2)` jointly inhabiting both the `ε = 0` and `ε > 0` convergence regimes.
- **Empirical figures excluded from theorem scope**: The numerical reconstruction comparison images
  in `Figure 2` (`13_arxiv.tex:2165–2177`) and accompanying
  qualitative image-processing commentary (`Remark 9`, `13_arxiv.tex:2158–2160`) are empirical
  illustrations and are outside the mathematical formalization scope.

## Formalization Notes

All notes below refer to the compiled LaTeX source `13_arxiv.tex` of
`arXiv:2303.14021v3`. Each item pairs a compiling counterexample or refutation on the paper's
mathematical carriers (satisfying all standing assumptions of the corresponding statement) with the
repaired theorem(s) proved under standard Lean axioms inside `namespace Papers.arxiv_2303_14021`.

1. **Proposition 1(a) (`13_arxiv.tex:446–453`, `arXiv:2303.14021v3`)**:
   Condition `(a.i)` restricts `ρ`-weak convexity of `h` to a subset `U ⊆ X`, whereas `(a.ii)`
   quantifies `h(y) ≥ h(x) + ⟨∇h(x), y - x⟩ - (ρ / 2) ‖x - y‖²` over all `y ∈ X` rather than `y ∈ U`.
   Because weak convexity on `U` places no lower bound on `h` outside `U`, `(a.i)` does not imply
   `(a.ii)` for `y ∉ U`. Disproved in `Papers.arxiv_2303_14021.not_prop_subdiff_a_unrestricted`
   (`U = (-1, 1) ⊂ ℝ`, `h = 0` on `(-1, 1)` and `-4` outside); repaired on `U` in
   `Papers.arxiv_2303_14021.prop_subdiff_a` and globally in
   `Papers.arxiv_2303_14021.prop_subdiff_a_global`.
2. **Post-Definition 3 bounded-below proximal domain (Definition 3, `13_arxiv.tex:551`, `arXiv:2303.14021v3`)**:
   Line `551` states *"When `1 / α > ρ`, or when `h` is bounded from below, `dom prox_{α h} = X`."*
   While `1 / α > ρ` yields global existence and uniqueness on every Hilbert space
   (`Papers.arxiv_2303_14021.multivaluedDom_proxMap_eq_univ`), boundedness from below alone
   guarantees `dom prox_{α h} = X` for general `α > 0` when closed balls are compact (`[ProperSpace X]`,
   proved for proper lower-semicontinuous `h` in
   `Papers.arxiv_2303_14021.multivaluedDom_proxMap_eq_univ_of_bddBelow`) and can fail in
   infinite-dimensional Hilbert spaces when `1 / α ≤ ρ`, as witnessed on `ℓ²(ℕ, ℝ)` in
   `Papers.arxiv_2303_14021.not_multivaluedDom_proxMap_eq_univ_of_bddBelow_hilbert`.
3. **Lemma 1 (`13_arxiv.tex:612–619`, `arXiv:2303.14021v3`)**:
   States *"for any `e ∈ X`"* with `‖e‖² / (2α) ≤ ε` that `(y - x_ε - e) / α ∈ ∂^ε_{ρ/2} h(x_ε)`,
   whereas the cited perturbation theorem and its use in Proposition 4 (`13_arxiv.tex:949`) are
   existential (`∃ e`). Disproved in `Papers.arxiv_2303_14021.not_cor_proxsub_2_forall` (`h(x) = x² / 2`,
   `α = 1`, `ε = 1 / 2`, `e = 0`); proved existentially in `Papers.arxiv_2303_14021.cor_proxsub_2`.
4. **Proposition 2 (`13_arxiv.tex:697–709`, `arXiv:2303.14021v3`)**:
   Strict positivity `0 < dist(x, S)` for `x ∈ ε-crit_C(h) \ S` requires closedness of `S` (automatic
   for `h ∈ Γ_ρ(X)`), without which `x ∉ S` can lie in `closure S` (`not_prop_eps_statpoint_pos_dist_without_isClosed`).
   Formalized unconditionally for `C > 0` in `Papers.arxiv_2303_14021.prop_eps_statpoint`, with
   `IsClosed (solutionSet h)` in `Papers.arxiv_2303_14021.prop_eps_statpoint_pos_dist`, and at
   `C = 0` in `Papers.arxiv_2303_14021.prop_eps_statpoint_zero_const`.
5. **Proposition 3 (`13_arxiv.tex:806–825, 2259`, `arXiv:2303.14021v3`)**:
   Composing `h ∈ Γ_ρ(X)` with `φ(t) = t / μ` scales the weak-convexity modulus to `ρ / μ`. Retaining
   unscaled `ρ / 2` in `∂_{ρ/2}(φ ∘ h)(x)` allows `∂_{ρ/2}(h / μ)(x)` to be empty when `0 < μ < 1`
   and `ρ > 0`, making `(ii)` hold vacuously when local sharpness `(i)` fails
   (`Papers.arxiv_2303_14021.not_cor_sh_versus_kl_ii_imp_i_unscaled`, using a dyadic-arch
   functional in `Γ_2(ℝ)` at `μ = 1 / 2`). Repaired for all `μ > 0` with scaled modulus `ρ / (2μ)` in
   `Papers.arxiv_2303_14021.cor_sh_versus_kl_ii_imp_i_scaled` and with unscaled `ρ / 2` when
   `1 ≤ μ ∨ ρ = 0` in `Papers.arxiv_2303_14021.cor_sh_versus_kl_ii_imp_i_of_one_le`. (Line `2259`
   also prints `((i) ⇒ (ii))` at the start of the `(ii) ⇒ (i)` paragraph.)
6. **Example 4 (`13_arxiv.tex:847–870`, `arXiv:2303.14021v3`)**:
   For `f̄(x) = |x² - 1|`: (i) `dist(0, ∂_P f̄(x)) = 2|x|` holds on `ℝ \ {-1, 1}`
   (`infDist_zero_proxSubdiffUnion_absQuadPenalty`), whereas at `x = ±1` one has `0 ∈ ∂_P f̄(±1)` and
   `dist(0, ∂_P f̄(±1)) = 0 ≠ 2|±1|` (`infDist_zero_proxSubdiffUnion_absQuadPenalty_of_mem`);
   (ii) Definition 9 (`HasSubdiffErrorBound`) measures distance to `crit f̄ = {-1, 0, 1}` and holds
   globally (`hasSubdiffErrorBound_absQuadPenalty_neg_one_one`), whereas distance to `S = {-1, 1}`
   holds locally on `B(S, ε)` (`local_error_bound_absQuadPenalty_neg_one_one`) and fails globally at
   `x = 0` (`not_global_error_bound_absQuadPenalty_neg_one_one`).
7. **Proposition 4, Eq. (32) (`13_arxiv.tex:941–946`, `arXiv:2303.14021v3`)**:
   Eq. (32) writes strict `>` when `2 / α_t > ρ + L_g`, which becomes `0 > 0` at
   exact stationary steps `x_{t+1} = x_t` (`not_prop_eps_FB_strict_decrease_at_minimizer`). Formalized
   non-strictly in `prop_eps_FB_decrease_ge`, strictly for `x_{t+1} ≠ x_t` in `prop_eps_FB_decrease_gt`,
   and quantitatively in `prop_eps_FB_descent_quant`.
8. **Remark 5 (`13_arxiv.tex:1022–1031`, `arXiv:2303.14021v3`)**:
   Writes strict `E⁻ < E⁺`, whereas Assumption 2 permits equality `α = 2ε(ρ + 1) / (μ² - 2ε(ρ + 1))`
   where `E⁻ = E⁺` (`not_rem_tubeE_strict_at_boundary`). Repaired with `E⁻ ≤ E⁺` and the exact
   strictness characterization in `Papers.arxiv_2303_14021.rem_tubeE`.
9. **Remark 6 (`13_arxiv.tex:1045–1048`, `arXiv:2303.14021v3`)**:
   Specializing to `ε = 0`, line `1047` writes `E⁺ = τ₂(0) = 2μ / ρ`, whereas `E⁺ = 2μ / (ρ + 1)`
   while `τ₂(0) = 2μ / ρ` (`tubeUpper_zero_ne_critUpper_zero`, `rem_exact_case`).
10. **Theorem 1 (second bullet, `13_arxiv.tex:1080–1088`) & Corollary 1 (`13_arxiv.tex:1245–1278`) on Eq. (45) (`arXiv:2303.14021v3`)**:
    For every `ε ≥ 0`, no trajectory can satisfy `∀ t ≥ t₀, E⁻ < dist(x_t, S) < E⁺` under the
    standing hypotheses (`Assumption 1`, global `μ`-sharpness of `f + g`, `Assumption 2`, and
    constant-parameter `Algorithm 1`), as proved under standard Lean axioms by
    `Papers.arxiv_2303_14021.not_exists_strict_tube_inexactFBSeq` (joint standing-hypothesis
    non-vacuity is established on `ℝ` in
    `Papers.arxiv_2303_14021.exists_standing_hypotheses_theo_Et` and on `EuclideanSpace ℝ (Fin 2)` in
    `Papers.arxiv_2303_14021.exists_nondegenerate_discreteTomography_fb_instance`).
    - *Downstream results not formalized (depend on Eq. (45))*: the Eq. (45)-conditioned second
      bullet of Theorem 1 (`lim_{t → +∞} dist(x_t, S) = E⁻`) and the Eq. (45)-conditioned
      general-`ε > 0` strong convergence claim of Corollary 1. Exact-proximal comparison shows
      iterates initialized with `dist(x_{t₀}, S) < E⁺` reach `{x | dist(x, S) ≤ E⁻}` in finite time
      (`Papers.arxiv_2303_14021.exists_infDist_le_tubeLower`), yielding `dist(x_t, S) → 0` and
      finite-time strong convergence when `ε = 0` (`theo_Et_constant_convergence_tendsto_zero`,
      `cor_eps_strong_conv_zero`).
11. **Theorem 2 (`13_arxiv.tex:2105–2114`, `arXiv:2303.14021v3`)**:
    In the global branch when `S ⊆ S₁` and `S₂ = ∅`, local nonnegativity `(iii)` allows `h₂` to turn
    negative outside `B(S, δ₂)` and cancel the linear growth of `h₁`
    (`Papers.arxiv_2303_14021.not_theo_sharpness_1_global_of_local_nonneg`). Proved locally in
    `theo_sharpness_1_local`, globally under global `h₂ ≥ 0` in `theo_sharpness_1_global` or under
    `S ⊆ S₂` in `theo_sharpness_1_global_of_subset_inter`, and unconditionally for the feasibility
    problem `(FP0)` in `exists_isGloballySharp_feasibilityObj`.

## Module Layout

Reusable paper-independent variational-analysis background is placed in:

- `PaperLib/Optimization/VariationalAnalysis/ProximalEpsSubdiff.lean`: extended-real `ρ`-weak
  convexity (`VariationalAnalysis.IsWeaklyConvexEReal`), the class `Γ_ρ(E)`
  (`VariationalAnalysis.IsGammaRho`), global proximal `ε`-subdifferentials
  (`VariationalAnalysis.proxEpsSubdiff`), `ε`-solutions, `ε`-proximal sets, `C`-`ε`-criticality,
  the Hahn–Banach effective-domain identity for `∂^ε_{ρ/2} h` (`ε > 0`), and the
  Brøndsted–Rockafellar perturbation inclusion for `ε`-proximal points.
- `PaperLib/Optimization/VariationalAnalysis/HilbertClarke.lean` and
  `PaperLib/Optimization/VariationalAnalysis/ProximalCalculus.lean`: `halfInfDistSq`, Fréchet
  gradient of half squared distance to closed convex sets, `proximalOp`, and `proximalOp_norm`.

Paper-specific modules (exported via `Papers/arxiv_2303_14021/`):

- `Papers/arxiv_2303_14021/Defs.lean`: Sections 1–2 (`Eq. (1)`, `Eq. (2)`, `Definition 1`,
  `Example 1`, `Proposition 1`, `Definition 2`).
- `Papers/arxiv_2303_14021/ProximalMapping.lean`: Section 3 (`Definition 3`, `Definition 4`,
  `Definition 5`, `Definition 6`, `Lemma 1`, `Remark 1`) and standing definitions for sharpness
  (`Definition 7`), `Assumption 1`, `Algorithm 1`, `Assumption 2`, and tube thresholds `E⁻, E⁺`.
- `Papers/arxiv_2303_14021/SharpnessCriticality.lean`: Section 4 (`Example 2`, `Proposition 2`,
  `Remark 2`, `Remark 3`, `Example 3`, `Definition 9` proximal subdifferential error bounds, and
  `Example 4`).
- `Papers/arxiv_2303_14021/KurdykaLojasiewicz.lean`: Section 4 and Appendix A (`Definition 8`,
  `Proposition 3`, `Lemma 6`, `Theorem 3`).
- `Papers/arxiv_2303_14021/InexactConvergence.lean`: Sections 5–6 and Appendices B–C
  (`Proposition 4`, `Remark 4`, `Remark 5`, `Remark 6`, `Lemma 2`, `Lemma 3`, `Theorem 1`,
  `Corollary 1`, and `not_exists_strict_tube_inexactFBSeq`).
- `Papers/arxiv_2303_14021/ExactConvergence.lean`: Section 7 and Appendix E (`Lemma 4`,
  `Proposition 5`, `Remark 7`, `Appendix E`, `Lemma 7`, `Example 5`).
- `Papers/arxiv_2303_14021/Applications.lean`: Section 8, Subsection 8.1, Appendix D, and Figure 1
  (`Appendix D`, `Figure 1`, `Remark 8`, `Lemma 5`, `Theorem 2`, `Subsection 8.1`, and
  `exists_nondegenerate_discreteTomography_fb_instance`).
