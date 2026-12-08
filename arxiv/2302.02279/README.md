# Primal Characterizations of Stability of Error Bounds for Semi-Infinite Convex Systems in Banach Spaces

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Zhou Wei, Michel Théra, and Jen-Chih Yao**, *Primal Characterizations of
Stability of Error Bounds for Semi-infinite Convex Constraint Systems in Banach Spaces*
(`arXiv:2302.02279v1`).

## Source & Attribution

- **Title**: *Primal Characterizations of Stability of Error Bounds for Semi-infinite Convex
  Constraint Systems in Banach Spaces*
- **Authors / Creators**: Zhou Wei, Michel Théra, and Jen-Chih Yao
- **Source**: [https://arxiv.org/abs/2302.02279](https://arxiv.org/abs/2302.02279) (`arXiv:2302.02279v1`,
  submitted 2023-02-04, `math.OC`)
- **License / Public-Domain Dedication**: Creative Commons CC0 1.0 Universal Public Domain
  Dedication (`CC0 1.0`) —
  [https://creativecommons.org/publicdomain/zero/1.0/](https://creativecommons.org/publicdomain/zero/1.0/)
  (legal code:
  [https://creativecommons.org/publicdomain/zero/1.0/legalcode](https://creativecommons.org/publicdomain/zero/1.0/legalcode)),
  dedicated to the public domain by the authors via arXiv without copyright restrictions.
- **Disclaimer of Warranties**: Provided "as-is", without warranties or conditions of any kind,
  as set forth in Section 4(b) of the CC0 1.0 Universal legal code.
- **Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2302_02279/` (together with
  `Papers/arxiv_2302_02279/` and `README.md`) are an AI-generated formalization adapted from the
  `arXiv:2302.02279v1` LaTeX source (`stability_of_error_bound_for_SCC.tex`).
- **Non-Endorsement Notice**: Nothing in this repository constitutes or implies endorsement by the
  authors of the source preprint or any affiliated institution.

## Mathematical Scope & Carriers

All definitions, propositions, theorems, corollaries, remarks, and worked examples in Sections 2–4
of `arXiv:2302.02279v1` (lines 1–1403; Section 5 is concluding prose) are formalized in namespace
`Papers.arxiv_2302_02279` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`),
with zero `sorry`s, zero custom axioms, zero megatheorems, and zero open-conjecture hypotheses:

- **Carriers**: Arbitrary nontrivial real Banach spaces $\mathbb{X}$ (`[NormedAddCommGroup X]
  [NormedSpace ℝ X] [CompleteSpace X] [Nontrivial X]`) with continuous dual $\mathbb{X}^*$
  (`StrongDual ℝ X`), nonempty compact parameter spaces $T$ (`[TopologicalSpace T] [CompactSpace T]
  [Nonempty T]`), bundled continuous constraint families $F \in \mathcal{C}(T \times \mathbb{X},
  \mathbb{R})$ (`C(T × X, ℝ)`), and `ℝ≥0∞`-valued error-bound moduli, Lipschitz constants, and local
  perturbation slopes obeying the paper's extended-real convention $\mathbf{d}(x, \emptyset) = +\infty$.
- **Cited results proved from first principles**: Ekeland's variational principle
  (`TauCeti.Topology.MetricSpace.Ekeland`), the Moreau–Rockafellar directional-derivative support
  formula and subdifferential sum rule (`PaperLib.Analysis.Convex.DirectionalDerivative`,
  `PaperLib.Analysis.Convex.FenchelRockafellar`), the Kruger–Ngai–Théra primal/dual error-bound
  modulus identities (Proposition 3.1), and the Ioffe–Tikhomirov directional-derivative theorem for
  compact convex supremum envelopes (`PaperLib.Optimization.Minimax.EnvelopeDirDeriv`,
  `PaperLib.Optimization.Minimax.CompactDanskinSubdiff`).
- **Routine formalization conventions**: Nonemptiness of $T$ (`[Nonempty T]`), nontriviality of the
  ambient Banach space $\mathbb{X}$ (`[Nontrivial X]`) when minimizing over the unit sphere
  $\{h \in \mathbb{X} : \|h\| = 1\}$, nonemptiness of compact index subsets $J \subseteq T$ in
  $\sup_{t \in J} \langle a^*(t), h \rangle$ in Theorem 4.1(a), and typing single-function
  perturbations $g \in \mathcal{C}(\mathbb{X}, \mathbb{R})$ (`C(X, ℝ)`) in Theorems 3.4(i) and 3.5(ii)
  (where the source lines 762 and 959 write $\mathcal{C}(T \times \mathbb{X}, \mathbb{R})$ instead of
  $\mathcal{C}(\mathbb{X}, \mathbb{R})$) are made explicit in type signatures. Additional
  side-conditions and calculation details identified during formalization are documented with
  compiling Lean witnesses and repaired statements in [Formalization Notes](#formalization-notes).

## Formalization Notes

Each note below records a statement refinement or calculation clarification observed while formalizing
`arXiv:2302.02279v1` (`stability_of_error_bound_for_SCC.tex`) under standard Lean axioms, together with
compiling Lean counterexamples on canonical carriers and repaired theorems:

1. **Convexity of perturbed functions in Theorem 3.3(ii), Corollary 3.1, and Corollary 3.2(i)**
   (`stability_of_error_bound_for_SCC.tex:626–630`, `719–725`, `728–734`, `arXiv:2302.02279v1`):
   Theorem 3.3(ii) and Corollaries 3.1–3.2(i) quantify over arbitrary continuous perturbations
   $g \in \mathcal{C}(\mathbb{X}, \mathbb{R})$ satisfying $\bar x \in S_g$ and local perturbation
   slope $\le \varepsilon$, whereas the proof on lines 648 and 658 invokes Proposition 3.2 on $g$,
   which requires convexity of $g$ (matching Theorem 3.1(ii) at line 448). In dimension $\ge 2$, a
   non-convex continuous perturbation agreeing with $f$ to second order at $\bar x$ can vary
   quartically along a tangential direction and have vanishing local error-bound modulus
   $\mathrm{Er}\, g(\bar x) = 0$ even when $\inf_{\|h\| = 1} d^+ f(\bar x, h) \ne 0$.
   - *Counterexample*: `Papers.arxiv_2302_02279.not_localStability_unconstrained_continuous_fin2`
     (`Papers/arxiv_2302_02279/LocalStability.lean`), on `EuclideanSpace ℝ (Fin 2)` with `T = Unit`,
     `F (t, x) = x 0`, `x₀ = 0`, and `g x = max (x 0) (min (x 1 ^ 4) (x 0 + x 1 ^ 2))`.
   - *Repaired statements*: `Papers.arxiv_2302_02279.localStability_maxConstraint_tfae`,
     `Papers.arxiv_2302_02279.localStability_convex_tfae`,
     `Papers.arxiv_2302_02279.minUnitDirDeriv_ne_zero_iff_exists_pos_iInf_localErrorModulus`, and
     `Papers.arxiv_2302_02279.ofReal_abs_minUnitDirDeriv_sub_le_iInf_localErrorModulus`
     (`Papers/arxiv_2302_02279/LocalStability.lean`), adding `ConvexOn ℝ Set.univ (g : X → ℝ)`.
     Corollary 3.2(ii) holds both over convex perturbations
     (`Papers.arxiv_2302_02279.iInf_localErrorModulus_eq_zero_of_minUnitDirDeriv_eq_zero`) and
     over all continuous perturbations
     (`Papers.arxiv_2302_02279.iInf_localErrorModulus_unconstrained_eq_zero_of_minUnitDirDeriv_eq_zero`).

2. **Feasibility hypothesis in Theorem 3.4(i), Corollary 3.3, and Theorem 4.1(a) Eq. (4.10)**
   (`stability_of_error_bound_for_SCC.tex:758–766`, `928–933`, `1266–1269`, `arXiv:2302.02279v1`):
   Unlike Proposition 3.1 (line 534), Theorem 3.4(i), Corollary 3.3, and Eq. (4.10) of
   Theorem 4.1(a) omit feasibility ($S_f \ne \emptyset$ / $\mathcal{S}_{a^*, b} \ne \emptyset$). When
   the system is infeasible, $\mathrm{bdry}(S_f) = \emptyset$ and $\mathrm{Er}\, f = 0$ (respectively
   $\sigma(a^*, b) = 0$) under $\mathbf{d}(x, \emptyset) = +\infty$, while the boundary or
   $a^*$-only minimax lower bound remains positive.
   - *Counterexamples*:
     `Papers.arxiv_2302_02279.not_theorem34_i_or_corollary33_of_sublevelZero_empty`
     (`Papers/arxiv_2302_02279/GlobalStability.lean`, constant $F \equiv 1$ on $\mathbb{R}$) and
     `Papers.arxiv_2302_02279.hoffmanConstant_eq_zero_of_infeasible_witness`
     (`Papers/arxiv_2302_02279/HoffmanSensitivity.lean`, $T = \mathrm{Fin}\, 2$ on $\mathbb{R}$ with
     $a^*(0) = 1$, $a^*(1) = -1$, $b = (-1, -1)$).
   - *Repaired statements*: `Papers.arxiv_2302_02279.exists_pos_le_globalErrorModulus_of_sublevel_subset`
     and `Papers.arxiv_2302_02279.iInf_frontier_abs_minUnitDirDeriv_le_globalErrorModulus`
     (`Papers/arxiv_2302_02279/GlobalStability.lean`) add `(sublevelZero (maxConstraint F)).Nonempty`,
     and `Papers.arxiv_2302_02279.iInf_compact_abs_linearMinimaxVal_le_hoffmanConstant`
     (`Papers/arxiv_2302_02279/HoffmanSensitivity.lean`) adds `(linearSolSet aStar b).Nonempty`
     (while `Papers.arxiv_2302_02279.hoffmanConstant_perturbation_bound` holds without feasibility).

3. **Zero constraints $0 \le 0$ in Proposition 4.1**
   (`stability_of_error_bound_for_SCC.tex:1209–1230`, `arXiv:2302.02279v1`):
   The forward inclusion of Proposition 4.1 selects $u_t$ with $\langle a^*(t), u_t \rangle > 0$ at
   any index satisfying $\langle a^*(t), \bar x \rangle = b(t)$, which fails when $a^*(t) = 0$ and
   $b(t) = 0$.
   - *Counterexamples*: `Papers.arxiv_2302_02279.not_interior_linearSolSet_eq_of_zero_constraint`
     ($T = \mathrm{Fin}\, 2$) and `Papers.arxiv_2302_02279.not_interior_linearSolSet_eq_Icc`
     ($T = [0, 1]$) in `Papers/arxiv_2302_02279/LinearSystem.lean`.
   - *Repaired statements*: `Papers.arxiv_2302_02279.strictLinearSolSet_subset_interior`
     (unconditional reverse inclusion), `Papers.arxiv_2302_02279.interior_linearSolSet_eq`, and
     `Papers.arxiv_2302_02279.mem_frontier_linearSolSet_iff` under `∀ t : T, aStar t = 0 → b t ≠ 0`
     (`Papers/arxiv_2302_02279/LinearSystem.lean`).

4. **Calculation details in Examples 4.1 and 4.2**
   (`stability_of_error_bound_for_SCC.tex:1330–1335`, `1366–1371`, `arXiv:2302.02279v1`):
   - In Example 4.1, for $J_2 = \{2, 3\}$ the minimum $\theta_2 = -\sqrt{2}/2$ is attained at
     $h_2 = (\sqrt{2}/2, \sqrt{2}/2)$ rather than $(-\sqrt{2}/2, -\sqrt{2}/2)$ (where the maximum
     is $+\sqrt{2}/2$), and for $J_4 = \{1, 2, 3\}$ the minimum at $h_4 = (-\sqrt{2}/2, -\sqrt{2}/2)$
     is $\theta_4 = \sqrt{2}/2$ rather than $\sqrt{2}$. The overall minimum remains $\sqrt{2}/2 > 0$
     (`Papers.arxiv_2302_02279.example41_isLeast_J2`,
     `Papers.arxiv_2302_02279.example41_J2_paper_vector_disproof`,
     `Papers.arxiv_2302_02279.example41_isLeast_J4`,
     `Papers.arxiv_2302_02279.example41_J4_paper_value_disproof`,
     `Papers.arxiv_2302_02279.example41_hoffman_stability_and_bound`).
   - In Example 4.2, at $u_\varepsilon = (-\varepsilon, \varepsilon)$ the Euclidean distance to
     $\mathcal{S}(a^*_\varepsilon, b_\varepsilon)$ equals $\sqrt{2}\varepsilon$ for $0 < \varepsilon \le 2$
     and $\varepsilon^2 / \sqrt{\varepsilon^2 - 2\varepsilon + 2} < \sqrt{2}\varepsilon$ for
     $\varepsilon > 2$; in both regimes $\sigma(a^*_\varepsilon, b_\varepsilon) < \varepsilon$ holds for
     all $\varepsilon > 0$ (`Papers.arxiv_2302_02279.example42_infDist_of_le_two`,
     `Papers.arxiv_2302_02279.example42_infDist_of_two_le`,
     `Papers.arxiv_2302_02279.example42_infDist_ne_sqrt2_mul_at_four`,
     `Papers.arxiv_2302_02279.example42_hoffmanConstant_lt`).

## Section-to-Module Mapping

| Paper Section (`arXiv:2302.02279v1`) | Source Items | Lean Module(s) | Key Declarations |
| :--- | :--- | :--- | :--- |
| **Section 2**: Preliminaries (lines 346–388) | Directional derivative `(2.1)`–`(2.2)`, subdifferential `(2.3)`–`(2.4)`, Lipschitz constant | `Papers/arxiv_2302_02279/Defs.lean` | `Papers.arxiv_2302_02279.tendsto_rightDirDeriv`, `Papers.arxiv_2302_02279.rightDirDeriv_eq_sInf`, `Papers.arxiv_2302_02279.isGreatest_subdifferential_eval`, `Papers.arxiv_2302_02279.lipConst` |
| **Section 3 & 3.2**: Semi-Infinite Convex Constraint Systems (lines 392–508, 1051–1155) | System carriers `(3.1)`–`(3.5)`, Ioffe–Tikhomirov bridge `Eq. (3.38)`, **Theorem 3.1**, **Theorem 3.2**, infinite-index Banach witnesses | `Papers/arxiv_2302_02279/Defs.lean`, `Papers/arxiv_2302_02279/SystemStability.lean` | `Papers.arxiv_2302_02279.rightDirDeriv_maxConstraint_eq_sSup`, `Papers.arxiv_2302_02279.systemLocalStability_tfae`, `Papers.arxiv_2302_02279.systemGlobalStability_tfae`, `Papers.arxiv_2302_02279.infiniteIndex_banach_system_stability_witness`, `Papers.arxiv_2302_02279.infiniteIndex_lp2_system_stability_witness` |
| **Section 3.1 (Part 1)**: Primal Moduli & Local Stability for $f$ (lines 509–745) | Subdifferential distance `Eq. (3.13)`, **Proposition 3.1**, **Proposition 3.2**, Remark 3.1, **Theorem 3.3**, Remark 3.2, Corollaries 3.1–3.2 | `Papers/arxiv_2302_02279/LocalStability.lean` | `Papers.arxiv_2302_02279.neg_minUnitDirDeriv_eq_infDist_subdifferential_of_pos`, `Papers.arxiv_2302_02279.globalErrorModulus_maxConstraint_eq_primalGlobalSlope`, `Papers.arxiv_2302_02279.localErrorModulus_maxConstraint_eq_primalLocalSlope`, `Papers.arxiv_2302_02279.localStability_maxConstraint_tfae` |
| **Section 3.1 (Part 2)**: Global Stability for $f$ (lines 747–1040) | **Theorem 3.4**, Corollary 3.3, Remarks 3.3–3.4 (`e^x - 1`), Claim `Eq. (3.34)`, **Theorem 3.5** | `Papers/arxiv_2302_02279/GlobalStability.lean` | `Papers.arxiv_2302_02279.exists_pos_le_globalErrorModulus_of_sublevel_subset`, `Papers.arxiv_2302_02279.exists_pos_forall_le_abs_minUnitDirDeriv_of_globalStability`, `Papers.arxiv_2302_02279.iInf_frontier_abs_minUnitDirDeriv_le_globalErrorModulus`, `Papers.arxiv_2302_02279.globalStability_maxConstraint_tfae` |
| **Section 4**: Sensitivity of Hoffman Constants (lines 1160–1373) | Linear system carriers & Hoffman constant `(4.1)`–`(4.3)`, **Proposition 4.1**, **Theorem 4.1(a)–(b)**, **Examples 4.1 & 4.2** | `Papers/arxiv_2302_02279/LinearSystem.lean`, `Papers/arxiv_2302_02279/HoffmanSensitivity.lean` | `Papers.arxiv_2302_02279.hoffmanConstant_eq_iInf`, `Papers.arxiv_2302_02279.interior_linearSolSet_eq`, `Papers.arxiv_2302_02279.mem_frontier_linearSolSet_iff`, `Papers.arxiv_2302_02279.hoffmanConstant_perturbation_bound`, `Papers.arxiv_2302_02279.iInf_compact_abs_linearMinimaxVal_le_hoffmanConstant`, `Papers.arxiv_2302_02279.exists_perturbation_hoffmanConstant_lt_of_iInf_eq_zero`, `Papers.arxiv_2302_02279.example41_hoffman_stability_and_bound`, `Papers.arxiv_2302_02279.example42_hoffmanConstant_lt` |
