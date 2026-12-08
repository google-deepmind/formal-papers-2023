# Formalization of `arXiv:2301.03476v2` (Marine Mucilage Chemostat Model)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

### Formalization Notes and Statement Discrepancies (`arXiv:2301.03476v2`)

This section records discrepancies identified in Charles Pierre and Guy Vallet, *A mathematical model
of marine mucilage, the case of the liga on the Basque coast* (`arXiv:2301.03476v2`, 2023-01-09,
`hal_2023_01.tex`) when formalized under the paper's standing parameter assumptions Eqs. (7)–(8).
Each item is backed by a compiling counterexample in [`Errata.lean`](Papers/arxiv_2301_03476/Errata.lean) and a sharp
amended theorem in the main modules.

### 1. Remark 1(iii) after Lemma 5 (`hal_2023_01.tex:1165–1166`)

- **Compiled statement (`arXiv:2301.03476v2`)**: Remark 1(iii) states that if $Q_N \le Q_{\mathrm{min}}^N$
  or $Q_C \le Q_{\mathrm{min}}^C$ on $(0, T)$, then $D(t) = D(0) e^{-(a + m_D) t}$ on $(0, T)$.
- **Note**: Under the standing regularity assumptions Eqs. (7)–(8)
  (`hal_2023_01.tex:714–729`), diatom mortality $m_D \in C([0, +\infty), [0, \mathcal{M}))$ may vary
  with time rather than remaining constant. When $m_D$ is nonconstant, the unintegrated expression
  $D(0) e^{-(a + m_D(t)) t}$ (and likewise $D(0) e^{-(a + m_D(0)) t}$) does not satisfy the ODE
  $D'(t) = -(a + m_D(t)) D(t)$.
- **Counterexample**: [`Papers.arxiv_2301_03476.counterexample_remark_iii`](Papers/arxiv_2301_03476/Errata.lean) exhibits
  `errataMortalityParams` satisfying `HasBounds 3` with strictly positive mortality
  $m_D(t) = 1 + \min(\max(t, 0), 1) \in (0, 3)$ and initial datum $X_0 = (1, 1, 0, 1, 1, 0)$, for
  which $Q_N(s) \le Q_{\mathrm{min}}^N$ throughout $(0, 1/2)$ while at $t = 1/4$,
  $D(t) = e^{-17/32}$ differs from both $e^{-(a + m_D(t)) t} = e^{-9/16}$ and
  $e^{-(a + m_D(0)) t} = e^{-1/2}$.
- **Formalization**: [`Papers.arxiv_2301_03476.diatom_eq_mul_exp_neg_integral_of_limited`](Papers/arxiv_2301_03476/Thresholds.lean)
  establishes the general formula
  $$D(t) = D(0) \exp\!\left(-\int_0^t (a + m_D(s))\,\mathrm{d}s\right),$$
  from which monotone decrease, the dilution bound $D(t) \le D(0) e^{-a t}$, asymptotic extinction
  $D(t) \to 0$ as $t \to +\infty$, and the constant-mortality specialization
  [`diatom_eq_mul_exp_of_limited_const_mD`](Papers/arxiv_2301_03476/Thresholds.lean) follow cleanly.

### 2. Lemma 6 (`hal_2023_01.tex:1226–1242`)

- **Compiled statement (`arXiv:2301.03476v2`)**: Section 4.3 introduces a bound $\mathcal{K} > 0$
  stated to depend only on $T$ and $\mathcal{M}$ such that $0 \le X(t, A) \le \mathcal{K}$, and
  Lemma 6 asserts that there exists $\mathcal{L} > 0$ depending only on $T$ and $\mathcal{M}$ such
  that the chemostat vector field $F$ is $\mathcal{L}$-Lipschitz continuous on
  $[-\mathcal{K}, \mathcal{K}]^6 \times \overline{\mathcal{A}}$.
- **Discrepancies**:
  1. **Signed-domain singularity**: For any $\mathcal{M} > 1$ and $\mathcal{K} > 1/\mathcal{M}$, the
     subset $[-\mathcal{K}, \mathcal{K}]^6 \times \overline{\mathcal{A}}$ contains points with
     $N = -K_N$ (and $C = -K_C$), where the Michaelis–Menten denominator $K_N + N$ vanishes. Hence
     the un-clamped field `mucilageField` fails to be continuous or Lipschitz on
     $[-\mathcal{K}, \mathcal{K}]^6 \times \overline{\mathcal{A}}$
     ([`Papers.arxiv_2301_03476.not_lipschitzOnWith_mucilageField_negBox`](Papers/arxiv_2301_03476/Errata.lean)).
  2. **Dependence on initial data $X_0$**: Even restricted to the nonnegative box
     $[0, \|X_0\|]^6 \times \mathcal{A}$ where `mucilageField` and `mucilageFieldPosPart` agree,
     the Lipschitz constant cannot be chosen independently of $X_0 \ge 0$ because
     $\partial F_1 / \partial V_{\max}^N = -N D / (K_N + N)$ scales linearly with $D_0$
     ([`Papers.arxiv_2301_03476.not_lipschitzOnWith_uniform_in_init`](Papers/arxiv_2301_03476/Errata.lean)). Likewise,
     the trajectory bound $\mathcal{K}$ in Eq. (11) depends on $\|X_0\|$ as well as
     $(T, \mathcal{M})$.
- **Formalization**:
  - [`Papers.arxiv_2301_03476.trajectoryBound`](Papers/arxiv_2301_03476/Stability.lean) keeps the explicit dependence on
    $(T, \mathcal{M}, X_0)$ from the Gronwall estimate Eq. (11).
  - [`Papers.arxiv_2301_03476.lipschitzOnWith_mucilageField_boxCube`](Papers/arxiv_2301_03476/Stability.lean) establishes
    global Lipschitz continuity of the un-clamped field `mucilageField` on
    $[0, \mathcal{K}]^6 \times \overline{\mathcal{A}}$ with constant depending on
    $(\mathcal{M}, \mathcal{K})$.
  - [`Papers.arxiv_2301_03476.lipschitzOnWith_mucilageFieldPosPart_boxCube_param`](Papers/arxiv_2301_03476/Stability.lean)
    establishes global Lipschitz continuity on $[-\mathcal{K}, \mathcal{K}]^6 \times \overline{\mathcal{A}}$
    for the positive-part field `mucilageFieldPosPart`.
  - [`Papers.arxiv_2301_03476.clampedConstField`](Papers/arxiv_2301_03476/PiecewiseField.lean) and
    [`lipschitzWith_clampedConstField`](Papers/arxiv_2301_03476/PiecewiseField.lean) define and bound the globally Lipschitz
    clamped extension on $\mathbb{R}^6 \times \mathbb{R}^{15}$ used for the Murat–Trombetti weak
    chain rule in Lemmas 7–9.

## Source & Attribution

- **Title**: *A mathematical model of marine mucilage, the case of the liga on the Basque coast*
- **Author(s)**: Charles Pierre, Guy Vallet
- **Copyright**: Copyright © 2023 Charles Pierre, Guy Vallet (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.03476 (`arXiv:2301.03476v2`, 2023-01-09); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete Lean 4 formalization of the mathematical definitions, lemmas,
remarks, and main result (Section 4, Theorem 1) of Pierre and Vallet
(`arXiv:2301.03476v2`, `hal_2023_01.tex`), proved entirely under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no additional axioms.

- **Formalized mathematical core (`hal_2023_01.tex`, lines 580–1457)**:
  - Section 3.2, Section 4 & Section 4.1 (`Defs.lean`, `Rates.lean`): chemostat state vector
    $X = (N, C, Q_N, Q_C, D, M) \in \mathbb{R}^6$, 15 biological parameters (`MucilageParameters`),
    standing regularity and bounds Eqs. (7)–(8) (`HasBounds`), constant-parameter
    boxes $\mathcal{A} = (1/\mathcal{M}, \mathcal{M})^{15}$ (`paramBox`) and
    $\overline{\mathcal{A}} = [1/\mathcal{M}, \mathcal{M}]^{15}$ (`closedParamBox`), regularized
    Droop–Liebig cutoff $\mathbb{A}$ (Eq. (10), Lemma 1), biological rate functions (Eqs. (1)–(6)),
    vector fields `(S)` and Eq. (9), and Carathéodory / maximal solution predicates (Definition 1).
  - Section 4.1 (`WellPosedness.lean`): local Lipschitz continuity of Eq. (9) (Lemma 2), forward
    nonnegativity invariance (Lemma 3), Gronwall energy bound Eq. (11) and global existence
    and uniqueness (Lemma 4), canonical solution `mucilageSol`, and Theorem 1(1)–(2).
  - Section 4.2, Biologically Relevant Solutions (`Thresholds.lean`): Stampacchia monotonicity and
    forward invariance of $Q_N \ge Q_{\mathrm{min}}^N$ and $Q_C \ge Q_{\mathrm{min}}^C$ (Lemma 5),
    Theorem 1(3), sub-threshold uptake integral formulas (Remark 1(i)–(ii)), and the sharp integral
    form of Remark 1(iii) together with monotone decay and asymptotic extinction $D(t) \to 0$.
  - Section 4.3, Parameter Stability & Sensitivity (`PiecewiseField.lean`, `Stability.lean`,
    `SensitivityODE.lean`): clamped globally Lipschitz vector field `clampedConstField` on a finite
    Borel partition into $C^1$ globally Lipschitz regimes, bounded Borel Jacobians `jacobianX` and
    `jacobianA`, Murat–Trombetti chain rule, repaired global Lipschitz regularity (Lemma 6),
    $W^{1,\infty}((0, T) \times \mathcal{A})^6$ and $C^1([0, T], \mathbb{R}^6)$ parameter
    regularity (Lemma 7), $C^1([0, T], C^0(\overline{\mathcal{A}})^6) \cap
    \mathrm{Lip}([0, T], W^{1,\infty}(\mathcal{A})^6)$ regularity (Lemma 8), Carathéodory
    well-posedness of Eq. (12) and weak/Fréchet derivative identification with
    $\nabla_A X$ (Lemma 9), combined Theorem 1 (`main_result`), and a joint Table 2 non-vacuity
    witness (`nonVacuity_table2_main_result`).
- **Scope boundary for Section 5 (numerical inverse problem, `hal_2023_01.tex:1470–2081`)**:
  Section 5 presents Runge–Kutta 4 forward simulations and Gauss–Newton / modified Gauss–Newton
  parameter identification experiments (Tables 1–5, Figures 1–2), which are empirical numerical
  studies rather than mathematical theorems. The exact Table 2 target parameters and Section 5.1
  initial state (`table2ParamVec`, `table2InitState`, with $D(0) = 10^5\,\mathrm{cell/L} = 10^{-4}$
  in Table 1 units of $10^9\,\mathrm{cell/L}$) are instantiated and verified against all hypotheses
  of `main_result` in `nonVacuity_table2_main_result`. (Note also that the sensitivity ODE display
  equation in Section 5.2 has a typographical print slip writing
  $\partial F/\partial t \cdot \mathrm{d}X/\mathrm{d}X$ where the autonomous specialization of
  Section 4.3 Eq. (12) has $D_X F(X, P) \cdot \partial X/\partial P$.)
- **Statement discrepancies (`## Formalization Notes`, `Errata.lean`)**: Two mathematical discrepancies in
  `arXiv:2301.03476v2`—the unintegrated exponential mortality formula in Remark 1(iii) when $m_D$ is
  time-dependent, and the signed-domain singularity and omitted $X_0$-dependence in Lemma 6—are
  documented in [Formalization Notes](#formalization-notes) with counterexamples in [`Errata.lean`](Papers/arxiv_2301_03476/Errata.lean) and
  amended statements in [`Thresholds.lean`](Papers/arxiv_2301_03476/Thresholds.lean) and [`Stability.lean`](Papers/arxiv_2301_03476/Stability.lean).

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2301_03476/`](Papers/arxiv_2301_03476/) | Umbrella module re-exporting all paper modules |
| [`Defs.lean`](Papers/arxiv_2301_03476/Defs.lean) | State indices, `IsNonnegState`, `MucilageParameters`, `HasBounds`, `paramBox`, `closedParamBox`, `auxA` (Lemma 1) |
| [`Rates.lean`](Papers/arxiv_2301_03476/Rates.lean) | Biological rates, `mucilageField`, `mucilageFieldPosPart`, solution predicates (Definition 1), Table 2 & steady witnesses |
| [`WellPosedness.lean`](Papers/arxiv_2301_03476/WellPosedness.lean) | Lemmas 2–4, Gronwall estimate Eq. (11), `mucilageSol`, Theorem 1(1)–(2) |
| [`Thresholds.lean`](Papers/arxiv_2301_03476/Thresholds.lean) | Lemma 5, Remark 1(i)–(iii) (sharp integral repair), Theorem 1(3), sub-threshold & starved witnesses |
| [`PiecewiseField.lean`](Papers/arxiv_2301_03476/PiecewiseField.lean) | Clamped field `clampedConstField`, finite $C^1$ Borel partition, `jacobianX`, `jacobianA`, Murat–Trombetti bridge |
| [`Stability.lean`](Papers/arxiv_2301_03476/Stability.lean) | `constParamSol`, `trajectoryBound`, amended Lemma 6, Lemma 7 (`W^{1,\infty}`, `C^1`), Lemma 8 (`C^1(C^0) \cap \mathrm{Lip}(W^{1,\infty})`) |
| [`Errata.lean`](Papers/arxiv_2301_03476/Errata.lean) | Counterexamples `counterexample_remark_iii`, `not_lipschitzOnWith_mucilageField_negBox`, `not_lipschitzOnWith_uniform_in_init` |
| [`SensitivityODE.lean`](Papers/arxiv_2301_03476/SensitivityODE.lean) | Variational ODE Eq. (12) (`sensitivitySol`), Lemma 9, `main_result` (Theorem 1), `nonVacuity_table2_main_result` |
