# Formalization of `arXiv:2307.03149`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Lawrence Frolov, Samuel Leigh, and Shadi Tahvildar-Zadeh**, *Joint evolution of a Lorentz-covariant massless scalar field and its point-charge source in one space dimension* (`arXiv:2307.03149v2`, DOI `10.1063/5.0166527`, Journal of Mathematical Physics, 2024).

## Scope

Every definition, lemma, proposition, theorem, corollary, porism, and proof in the compiled source `FLTZ_joint_evol_final.tex` (Sections 1–4 and Appendix A) is formalized and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms.

Three minor, locally repairable discrepancies in the compiled source (the non-strict equality in Remark 3.2 after Theorem 3.1, an omitted factor of $a$ in Eq. (4.1), and undifferentiated $V_0$ in Eq. (4.14) inside the proof of Corollary 4.1) are documented in [Formalization Notes](#formalization-notes), each accompanied by a formally proved counterexample on genuine smooth compactly supported data, its sharp repair, and complete proofs of all downstream results.

## Module Organization

All paper-specific declarations live inside `namespace Papers.arxiv_2307_03149` under `Papers/arxiv_2307_03149/`:

- **`PaperLib/Analysis/IntegralEquation/Volterra/Bielecki.lean`**: Reusable, universe-polymorphic Bielecki exponentially weighted Banach spaces $C_\gamma^0(\mathbb{R}_{\ge 0}, X)$, the nonlinear Picard–Volterra fixed-point theorem, and anchored Lipschitz subsets $L_{k,\gamma}$ and $L_{\vec{k},\gamma}$ (Appendix A: Lemma A.1, Theorem A.1, Theorem A.2, Corollary A.1).
- **`Papers/arxiv_2307_03149/ForceLaw.lean`**: $(1+1)$-dimensional Minkowski metric $\eta = \operatorname{diag}(1, -1)$, proper-time worldlines (`IsProperTimeWorldline`), dynamical mass and momentum, scalar energy-momentum tensor $T_S^{\mu\nu}$, tubular energy-momentum conservation (`HasTubularEnergyMomentumConservation`), and Theorem 2.1 (force-law identity Eq. (2.12)).
- **`Papers/arxiv_2307_03149/FieldDefs.lean`**: Free radiation d'Alembert solution `freeWave`, stationary cone solution `statWave`, retarded point-source wave `sourceWave`, total field `jointField`, `L^∞`/`L^1` bounds, and global Lipschitz estimates.
- **`Papers/arxiv_2307_03149/WaveCauchy.lean`**: Distributional `(1+1)`-dimensional wave Cauchy problem (`IsWeakWaveCauchySolution`, `IsPointSourceWaveCauchySolution`), existence for `freeWave`, `statWave`, `sourceWave`, and `jointField`, and global uniqueness (`eqOn_of_isPointSourceWaveCauchySolution`).
- **`Papers/arxiv_2307_03149/WellPosedness.lean`**: Section 3.2 Picard–Volterra integral system (`IsJointIntegralSolution`), Lemma 3.1, Proposition 3.1, Lemma 3.2 (mass lower bound and equality-threshold counterexample), Lemma 3.3, Proposition 3.2, Corollary 3.1, Theorem 3.2 (global integral-system well-posedness), and $C^\infty$ bootstrap (Remark 3.3 after Theorem 3.1).
- **`Papers/arxiv_2307_03149/SourceJump.lean`**: Light-cone characteristic inverses `charPlusInv` and `charMinusInv`, continuity on $[0, \infty) \times \mathbb{R}$, and global Lipschitz regularity of `sourceWave` and `jointField`.
- **`Papers/arxiv_2307_03149/SourceFlux.lean`**: One-sided d'Alembert representation of `jointField`, off-worldline classical $C^2$ wave equation, Rankine–Hugoniot derivative jumps, closed-form self-force law (Eq. (3.5)), exact world-tube flux identities, and tubular energy-momentum conservation for both $\nu = 0, 1$.
- **`Papers/arxiv_2307_03149/WorldlineLift.lean`**: Velocity-deficit divergence (Lemma 4.1 on integral solutions), light-cone characteristic escape, finite-time radiation vanishing (Corollary 4.1), uniform subluminality $|v(t)| \le \theta < 1$, proper-time lift `worldlineOfCoord`, worldline uniqueness, and $C^\infty$ worldline lift.
- **`Papers/arxiv_2307_03149/SelfForceDecay.lean`**: Coordinate four-velocity, `selfForce`, `extForce`, repaired proper-time product rule (Eq. (4.1)), radiation-reaction cancellation (Remark 1.1), coordinate acceleration law (Eq. (4.2)), repaired d'Alembert derivative formulas (Eq. (4.14)) and counterexamples, post-radiation self-force ODE (Eq. (4.15)), power-law decay, and asymptotic rest.
- **`Papers/arxiv_2307_03149/JointEvolution.lean`**: Coordinate and proper-time joint IVP predicates (`IsCoordJointIVPSolution`, `IsProperJointIVPSolution`), equivalence bridges, Porism 3.1, Theorem 3.1 (joint IVP global well-posedness), Introduction Theorem 1 (unnumbered), Lemma 4.1, Corollary 4.1, Theorem 4.1 (asymptotic rest), Introduction Theorem 2 (unnumbered), and a non-degenerate accelerating-to-rest witness.

## Source-to-Lean Correspondence

| Paper Result (`FLTZ_joint_evol_final.tex`) | Lean 4 Declaration(s) |
|---|---|
| Intro Theorem 1 (unnumbered, Section 1.2) | `Papers.arxiv_2307_03149.theorem_intro_global_wellposedness` |
| Remark 1.1 (radiation-reaction cancellation) | `Papers.arxiv_2307_03149.radiation_reaction_cancellation` |
| Intro Theorem 2 (unnumbered, Section 1.2) | `Papers.arxiv_2307_03149.theorem_intro_asymptotic_rest` |
| Theorem 2.1 (force-law identity Eq. (2.12)) | `Papers.arxiv_2307_03149.forceLaw_of_tubularConservation`, `forceLaw_unique_of_integral`, `forceLaw_jointField_of_tubularConservation` |
| Closed-Form Force Law (Eq. (3.5)) | `Papers.arxiv_2307_03149.tendsto_neg_normalScalarFlux_jump_one`, `scalarTubeFlux_jointField_eq_integral` |
| Theorem 3.1 (joint IVP global well-posedness) & Remark 3.3 ($C^\infty$ bootstrap) | `Papers.arxiv_2307_03149.theorem_global_wellposedness`, `IsJointIntegralSolution.contDiffOn_top`, `contDiffOn_top_worldlineOfCoord` |
| Theorem 3.2 (integral system global well-posedness) & Corollary 3.1 | `Papers.arxiv_2307_03149.existsUnique_global_integral_solution`, `existsUnique_fixedPoint_jointPicard` |
| Lemma 3.1, Proposition 3.1, Lemma 3.2, Lemma 3.3, Proposition 3.2 | `isClosed_and_nonempty_jointCoordLipZeroSet`, `jointPicard_mapsTo_coordLipZeroSet`, `scaledMassLowerBound_le_coordMass`, `scaledMassLowerBound_pos`, `bieleckiPicard_contraction_and_unique`, `exists_lipschitz_jointPicardField` |
| Porism 3.1 | `Papers.arxiv_2307_03149.porism_joint_ivp_from_integral` |
| Eq. (4.1) (product rule) & Eq. (4.2) (acceleration law) | `Papers.arxiv_2307_03149.proper_acceleration_product_rule`, `coordMass_mul_deriv_coordFourVelOne` |
| Lemma 4.1 (velocity-deficit divergence) | `Papers.arxiv_2307_03149.lemma_displacement_divergence` |
| Corollary 4.1 (finite-time vanishing of $F_{\text{ext}}$; proof uses Eq. (4.14)) | `Papers.arxiv_2307_03149.corollary_external_force_vanish`, `partialSpace_freeWave_along_traj`, `partialTime_freeWave_along_traj` |
| Theorem 4.1 (asymptotic rest) & Eq. (4.15) (post-radiation self-force ODE) | `Papers.arxiv_2307_03149.theorem_asymptotic_rest`, `hasDerivAt_coordFourVelOne_selfODE`, `exists_linear_upper_bound_coordMass_and_power_decay` |
| Appendix A: Lemma A.1, Theorem A.1, Theorem A.2, Corollary A.1 | `MeasureTheory.BieleckiMap` (`instCompleteSpace`, `toBCF`), `MeasureTheory.existsUnique_fixedPoint_bieleckiPicard`, `MeasureTheory.isClosed_bieleckiLipZeroSet`, `MeasureTheory.isClosed_bieleckiCoordLipZeroSet` in `PaperLib.Analysis.IntegralEquation.Volterra.Bielecki` |
| Non-degenerate accelerating-to-rest witness | `Papers.arxiv_2307_03149.exists_moving_radiation_to_rest_witness` |

## Source & Attribution

- **Title**: *Joint evolution of a Lorentz-covariant massless scalar field and its point-charge source in one space dimension*
- **Author(s)**: Lawrence Frolov, Samuel Leigh, Shadi Tahvildar-Zadeh
- **Copyright**: Copyright © 2024 Lawrence Frolov, Samuel Leigh, Shadi Tahvildar-Zadeh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.03149 (`arXiv:2307.03149v2`); DOI: https://doi.org/10.1063/5.0166527; Journal of Mathematical Physics (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

The following minor, locally repairable mathematical discrepancies were identified in the compiled LaTeX source `FLTZ_joint_evol_final.tex` of Lawrence Frolov, Samuel Leigh, and Shadi Tahvildar-Zadeh, *Joint evolution of a Lorentz-covariant massless scalar field and its point-charge source in one space dimension* (`arXiv:2307.03149v2`, DOI `10.1063/5.0166527`). Each item is accompanied by a formally proved counterexample on genuine smooth compactly supported data, a sharp repair, and complete proofs of all downstream results under standard Lean axioms.

---

### 1. Non-strict smallness inequality at the mass-positivity threshold

- **Source location**: `FLTZ_joint_evol_final.tex:346-348` (Remark 3.2 following Theorem 3.1) and `FLTZ_joint_evol_final.tex:432-434` (Lemma 3.2), `arXiv:2307.03149v2`.
- **Compiled statement**: Remark 3.2 specifies the smallness condition
  $$\|V_0\|_{L^\infty} + \frac{1}{2}\|V_1\|_{L^1} \le \frac{\tilde{m}}{|a|},$$
  and Lemma 3.2 asserts that $m_V := \tilde{m} - |a|(\|V_0\|_{L^\infty} + \frac{1}{2}\|V_1\|_{L^1})$ is positive under this smallness assumption. Strict positivity $m_V > 0$ is subsequently used to divide by $m_V$ in Proposition 3.2 (`FLTZ_joint_evol_final.tex:495`) and to guarantee $m(x^0) > 0$.
- **Discrepancy**: At equality $\|V_0\|_{L^\infty} + \frac{1}{2}\|V_1\|_{L^1} = \tilde{m}/|a|$, one obtains $m_V = 0$ and the dynamical mass can vanish at $x^0 = 0$ ($m(0) = \tilde{m} - a V_0(0) = 0$).
- **Formal counterexample**: `Papers.arxiv_2307_03149.scaledMassLowerBound_not_pos_of_eq_threshold` in `Papers/arxiv_2307_03149/WellPosedness.lean` constructs, for every $\tilde{m} > 0$ and $a \ne 0$, smooth compactly supported data $(V_0, 0)$ attaining equality with $m_V = 0$ ($\neg\, 0 < m_V$) and $m(0) = 0$.
- **Repair**: Replace the non-strict bound $\le \tilde{m}/|a|$ with the strict inequality
  $$\|V_0\|_{L^\infty} + \frac{1}{2}\|V_1\|_{L^1} < \frac{\tilde{m}}{|a|}.$$
  Under this sharp condition, `Papers.arxiv_2307_03149.scaledMassLowerBound_pos` proves $0 < m_V$, and all downstream results (Theorem 3.2, Porism 3.1, Theorem 3.1, Lemma 4.1, Corollary 4.1, Theorem 4.1) hold globally.

---

### 2. Omitted charge factor $a$ in the proper-time product rule (Eq. (4.1))

- **Source location**: `FLTZ_joint_evol_final.tex:530-532` (Eq. (4.1), Section 4.1), `arXiv:2307.03149v2`.
- **Compiled statement**: Eq. (4.1) prints
  $$m \frac{du^1}{d\tau} = a u^1 \frac{d U(z(\tau))}{d\tau} - \frac{a^2}{2} u^1 + \partial_1 V.$$
- **Discrepancy**: Differentiating $p^1 = (\tilde{m} - a U(z(\tau))) u^1$ and substituting the force law $\frac{dp^1}{d\tau} = -\frac{a^2}{2} u^1 + a \partial_1 V$ (Eq. (3.5), `FLTZ_joint_evol_final.tex:325`) retains the factor $a$ multiplying $\partial_1 V$. Omitting $a$ fails whenever $a \ne 1$ and $\partial_1 V(z(\tau)) \ne 0$. (The subsequent coordinate acceleration law, Eq. (4.2) at `FLTZ_joint_evol_final.tex:539`, correctly includes the factor $a$.)
- **Formal counterexample**: `Papers.arxiv_2307_03149.exists_moving_solution_and_productRule_counterexample` in `Papers/arxiv_2307_03149/SelfForceDecay.lean` constructs, for every $\tilde{m} > 0$ and $a \ne 0$, smooth compactly supported small data $(V_0, 0)$ and a global $C^\infty$ joint solution that genuinely accelerates from rest and violates the unscaled RHS of Eq. (4.1) at $x^0 = 0$ whenever $a \ne 1$.
- **Repair**: Restore the factor $a$ on the external field gradient term:
  $$m \frac{du^1}{d\tau} = a u^1 \frac{d U(z(\tau))}{d\tau} - \frac{a^2}{2} u^1 + a\,\partial_1 V.$$
  Proved in `Papers.arxiv_2307_03149.proper_acceleration_product_rule`, yielding Remark 1.1 (`radiation_reaction_cancellation`) and Eq. (4.2) (`coordMass_mul_deriv_coordFourVelOne`).

---

### 3. Undifferentiated $V_0$ in the d'Alembert derivative formulas (Eq. (4.14))

- **Source location**: `FLTZ_joint_evol_final.tex:603-609` (Eq. (4.14), proof of Corollary 4.1), `arXiv:2307.03149v2`.
- **Compiled statement**: Eq. (4.14) prints
  $$\partial_1 V(x^0, z^1(x^0)) = \frac{1}{2}\bigl[V_0(z^1(x^0)+x^0) + V_0(z^1(x^0)-x^0) + V_1(z^1(x^0)+x^0) - V_1(z^1(x^0)-x^0)\bigr],$$
  $$\partial_0 V(x^0, z^1(x^0)) = \frac{1}{2}\bigl[V_0(z^1(x^0)+x^0) - V_0(z^1(x^0)-x^0) + V_1(z^1(x^0)+x^0) + V_1(z^1(x^0)-x^0)\bigr].$$
- **Discrepancy**: Differentiating d'Alembert's formula $V(x^0, x^1) = \frac{1}{2}(V_0(x^1+x^0) + V_0(x^1-x^0)) + \frac{1}{2}\int_{x^1-x^0}^{x^1+x^0} V_1(s)\,ds$ produces $V_0'(z^1(x^0)\pm x^0)$ rather than $V_0(z^1(x^0)\pm x^0)$.
- **Formal counterexample**: `Papers.arxiv_2307_03149.exists_vanish_printed_counterexample` in `Papers/arxiv_2307_03149/SelfForceDecay.lean` constructs, for every $\tilde{m} > 0$ and $a \ne 0$, smooth compactly supported small data $(V_0, 0)$ with $V_0(0) = 0$ and $V_0'(0) \ne 0$ together with its global joint solution, where $\partial_1 V(0, Q(0)) \ne \frac{1}{2}(V_0(Q(0)) + V_0(Q(0)) + V_1(Q(0)) - V_1(Q(0)))$.
- **Repair**: Replace $V_0(z^1(x^0)\pm x^0)$ by $V_0'(z^1(x^0)\pm x^0)$ in both formulas (`partialSpace_freeWave_along_traj` and `partialTime_freeWave_along_traj`). Since $V_0 \in C_c^\infty(\mathbb{R})$ implies $\operatorname{supp}(V_0') \subseteq \operatorname{supp}(V_0)$ is compact, Corollary 4.1 (`corollary_external_force_vanish`) holds as stated.
