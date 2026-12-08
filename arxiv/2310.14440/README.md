# Coupled Variable-Coefficient Nonlinear Schrödinger Equations (`arXiv:2310.14440v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the similarity transformations, Riccati ODE reductions, explicit dark-bright
soliton and rogue wave solutions, finite-time $L^\infty$ blow-up solutions, and $n$-dimensional
extensions for coupled variable-coefficient nonlinear Schrödinger (VCNLS) systems from
`arXiv:2310.14440v2`. All theorems are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s.

## Formalization Notes

All entries below refer exclusively to the compiled source
`main2.tex` (`arXiv:2310.14440v2`) of Jose Escorcia and Erwin Suazo,
*"On explicit soliton solutions and blow-up for coupled variable coefficient nonlinear Schrödinger
equations"*. Uncompiled `\begin{comment}...\end{comment}` draft blocks in `main2.tex` are excluded.

### 1. Dark-bright bright-component amplitude (Eq. (2.4), Section 2, `main2.tex:150`)

- **Compiled statement (`arXiv:2310.14440v2`, `main2.tex:145–153`)**: The dark-bright soliton pair
  for the focusing Manakov system (Eqs. (2.1)–(2.2)) is written with bright component
  $$\phi(\xi,\tau) = -4 C^2 (a_3 + i b_3)\operatorname{sech}\bigl[C(\xi - 2e\tau) + E\bigr]\exp\bigl[i(e\xi + (3C^2 - e^2)\tau)\bigr],$$
  where $E = \frac{1}{2}\ln\!\left(\frac{a_3^2 + b_3^2}{2C^2}\right)$ and $C, e, a_3, b_3$ are
  arbitrary real constants.
- **Note**: Substituting $(\chi, \phi)$ into Eqs. (2.1)–(2.2) leaves residuals proportional to
  $(|\alpha|^2 - 2C^2)\operatorname{sech}^2(\zeta)$, where $\alpha = -4 C^2(a_3 + i b_3)$ has
  $|\alpha|^2 = 16 C^4 (a_3^2 + b_3^2)$. Consequently, for $(a_3, b_3) \neq (0, 0)$, the literal
  pair solves the Manakov system if and only if $C = 0$ or $8 C^2 (a_3^2 + b_3^2) = 1$. In
  particular, it fails at $(\xi, \tau) = (0, 0)$ for the non-degenerate parameter values
  $C = 1, e = -1, a_3 = 1, b_3 = 1$ (where $E = 0$) used in Figure 5.
- **Counterexample in Lean**: `Papers.arxiv_2310_14440.solvesManakov1D_darkBrightPaper_iff` and
  `Papers.arxiv_2310_14440.not_solvesManakov1D_darkBrightPaper_fig5` in
  `Papers/arxiv_2310_14440/ManakovSolutions.lean`.
- **Amended statement in Lean**: Replacing the prefactor by
  $-\frac{\sqrt{2}\,C}{\sqrt{a_3^2 + b_3^2}}(a_3 + i b_3)$ (which satisfies $|\alpha|^2 = 2C^2$)
  yields `Papers.arxiv_2310_14440.manakovBright`, and
  `Papers.arxiv_2310_14440.solvesManakov1D_darkBright` proves that `(manakovDark, manakovBright)`
  solves the focusing Manakov system for all $(\xi, \tau) \in \mathbb{R}^2$ and all real
  $C, e, E, a_3, b_3$ with $a_3^2 + b_3^2 \neq 0$. This repaired bright component is likewise used
  in Subsections 3.2.1, 3.2.2, 3.3, and 5.0.1.

### 2. Amplitude prefactor `exp(arccos(cos t))` (Subsection 3.1.2, `main2.tex:383–386`)

- **Compiled statement (`arXiv:2310.14440v2`, `main2.tex:373–387`)**: For the coupled VCNLS system
  (Eqs. (3.21)–(3.22)) with $a(t) = -\frac{\cos t}{2}$, $d(t) = -1$, $h(t) = e^{-2t}\cos t$, and
  $\mu(t) = e^{-2t}$, the solution formulas (Eqs. (3.23)–(3.24), `main2.tex:383–386`) write the
  amplitude prefactor $\frac{1}{\sqrt{\mu(t)}}$ as $e^{\arccos(\cos t)}$.
- **Note**: On $\mathbb{R}$, $\arccos(\cos t) \in [0, \pi]$ agrees with $t$ only for
  $t \in [0, \pi]$. For $t \in [-\pi, 0)$, $\arccos(\cos t) = -t$, so the prefactor becomes
  $e^{-t}$ instead of $e^t$, reversing the sign of the damping contribution $-i d(t)\psi = i\psi$
  in Eqs. (3.21)–(3.22). In particular, for the Figure 2 parameters $d_2 = 1, q = -1$, the literal
  formula fails Eqs. (3.21)–(3.22) at $(x, t) = (0, -1)$.
- **Counterexample in Lean**: `Papers.arxiv_2310_14440.not_solvesVCNLS1D_ex2Paper_neg_one` in
  `Papers/arxiv_2310_14440/ExamplesRogue1D.lean` (together with
  `ex2WavePaper_eq_apply_of_mem_Icc` and `solvesVCNLS1D_ex2Paper_of_mem_Ioo` confirming agreement
  on $(0, \pi)$).
- **Amended statement in Lean**: Using the direct prefactor $\frac{1}{\sqrt{\mu(t)}} = e^t$ from
  Theorem 1 (`ex2Transform_inv_sqrt_mu`), `Papers.arxiv_2310_14440.solvesVCNLS1D_ex2` proves that
  `(ex2Transform.apply (rogueWaveIChi d₂ q), ex2Transform.apply (rogueWaveIPhi d₂ q))` solves
  Eqs. (3.21)–(3.22) for all $(x, t) \in \mathbb{R}^2$ and all $d_2, q \in \mathbb{R}$.

### 3. Sign of the nonlinearity coefficient `h(t)` (Subsection 3.1.4, Eqs. (3.29)–(3.30), `main2.tex:434, 437–440`)

- **Compiled statement (`arXiv:2310.14440v2`, `main2.tex:434–464`)**: With
  $a(t) = -\frac{1}{2}(1+t^2)\cos t$, $\mu(t) = \cosh\theta - \sqrt{2}\sinh\theta$, and
  $\beta(t) = 1/\mu(t)$, Subsection 3.1.4 sets $h(t) = \frac{2a(t)}{\cosh\theta - \sqrt{2}\sinh\theta}$
  (corresponding to $-\frac{(|\varphi|^2 + |\psi|^2)\psi}{\cosh\theta - \sqrt{2}\sinh\theta}$
  inside the parenthesized right-hand side of Eqs. (3.29)–(3.30)) and applies Theorem 1 to the
  type II rogue wave (Eqs. (2.7)–(2.8)) of the focusing Manakov system.
- **Note**: Because Eqs. (2.7)–(2.8) satisfy the focusing Manakov system ($l_0 = -1, \lambda = -2$),
  the integrability condition (Eq. (3.14)) requires
  $h(t) = \lambda a(t)\beta(t)^2\mu(t) = \frac{-2a(t)}{\mu(t)} = \frac{(1+t^2)\cos t}{\cosh\theta - \sqrt{2}\sinh\theta}$.
  The written coefficient $h(t) = +\frac{2a(t)}{\mu(t)}$ corresponds instead to $\lambda = +2$
  (defocusing). For the Figure 4 parameters $d_2 = 1, q = -1$, at $(x, t) = (0, 1/10)$ (where
  $\theta(1/10) > 0$ and $\mu(1/10) > 0$), the type II rogue wave solution does not satisfy
  Eqs. (3.29)–(3.30) as written.
- **Counterexample in Lean**: `Papers.arxiv_2310_14440.not_solvesVCNLS1D_ex4Paper` in
  `Papers/arxiv_2310_14440/ExamplesRogue1D.lean`.
- **Amended statement in Lean**: With $h(t) = \frac{-2a(t)}{\cosh\theta - \sqrt{2}\sinh\theta}$
  (`ex4Coeffs`), `Papers.arxiv_2310_14440.solvesVCNLS1D_ex4` proves that the type II rogue wave
  transform solves the coupled VCNLS system on `{t | ex4Theta t ≠ 0 ∧ 0 < ex4Transform.μ t}`.
  In addition, `solvesVCNLS1D_ex4Paper_of_defocusing` records that the literal PDE
  (`ex4CoeffsPaper`) is solved via Theorem 1 by solutions of the defocusing ($\lambda = 2$)
  constant-coefficient system.

### 4. Blow-up time expression `T_b = γ₀'(-α(0))` (Section 4, Proof of Theorem 2, `main2.tex:718`)

- **Compiled statement (`arXiv:2310.14440v2`, `main2.tex:713–721`)**: The proof of Theorem 2 states
  that the amplitude $\mu(t) = 2\mu(0)\mu_0(t)(\alpha(0) + \gamma_0(t))$ yields finite-time
  $L^\infty$ blow-up at $T_b = \gamma_0'(-\alpha(0)) \in I \cap I'$.
- **Note**: The factor $\alpha(0) + \gamma_0(t)$ vanishes when $\gamma_0(T_b) = -\alpha(0)$,
  i.e. at the inverse value $T_b = \gamma_0^{-1}(-\alpha(0))$ rather than the derivative
  $\gamma_0'(-\alpha(0))$. In Subsection 4.0.1 ($a = 1/2$, $b = c = d = f = g = 0$), where
  $\mu_0(t) = t$, $\mu_1(t) = 1$, $\gamma_0(t) = \frac{1}{2t}$, and $\alpha(0) = -1 < 0$, the true
  blow-up instant is $T_b = \gamma_0^{-1}(1) = \frac{1}{2}$ (agreeing with $T_b = -\frac{1}{2\alpha(0)}$
  on `main2.tex:771`), whereas $\gamma_0'(-\alpha(0)) = \gamma_0'(1) = -\frac{1}{2}$, where
  $\mu(-1/2) = 2\mu(0) > 0$ and the wave modulus remains finite and continuous at $(\sqrt{2})^{-1}$.
- **Counterexample in Lean**: `Papers.arxiv_2310_14440.not_tendsto_blowupExample_at_deriv_gamma0`
  in `Papers/arxiv_2310_14440/Blowup1D.lean`.
- **Amended statement in Lean**: `Papers.arxiv_2310_14440.tendsto_blowupWave_at_Tb` and
  `Papers.arxiv_2310_14440.solvesVCNLS1D_and_blowup_at_Tb` prove both pointwise and spatial
  $L^\infty(\mathbb{R})$ (`MeasureTheory.eLpNorm · ⊤ volume`) blow-up as $t \to T_b$ whenever
  $\gamma_0(T_b) = -\alpha(0)$ and $\mu(t) > 0$ on the approaching domain.

### 5. Purely time-dependent phase `κ(t)` in Subsection 4.0.1 (`main2.tex:769`)

- **Compiled statement (`arXiv:2310.14440v2`, `main2.tex:756–771`)**: For the blow-up example
  $a = 1/2$, $b = c = d = f = g = 0$, the phase function $\kappa(t)$ is written as
  $$\kappa(t) = \kappa(0) + \frac{\delta(0)^2 t}{4\alpha(0)(1 + 2\alpha(0)t)} - \frac{2}{\mu(0)^s}\int_0^t \frac{h(t')}{(1 + 2\alpha(0)t')^s}\,dt'.$$
- **Note**: Differentiating $\frac{\delta(0)^2 t}{4\alpha(0)(1 + 2\alpha(0)t)}$ yields
  $\frac{\delta(0)^2}{4\alpha(0)(1 + 2\alpha(0)t)^2}$, whereas the modified Riccati equation
  (Eq. (4.10)) for $a = 1/2, g = 0, \delta(t) = \frac{\delta(0)}{1 + 2\alpha(0)t}$ requires
  $\kappa'(t) = -\frac{1}{2}\delta(t)^2 - \frac{2h(t)}{\mu(t)^s} = -\frac{\delta(0)^2}{2(1 + 2\alpha(0)t)^2} - \frac{2h(t)}{\mu(t)^s}$.
  Integrating $-\frac{\delta(0)^2}{2(1 + 2\alpha(0)t')^2}$ from $0$ to $t$ gives
  $\frac{\delta(0)^2}{4\alpha(0)(1 + 2\alpha(0)t)} - \frac{\delta(0)^2}{4\alpha(0)} = -\frac{\delta(0)^2 t}{2(1 + 2\alpha(0)t)}$.
  For $\alpha(0) = -1 < 0$, $\beta(0) = 1$, $\gamma(0) = 0$, $\delta(0) = 1$, $\varepsilon(0) = 0$,
  $\kappa(0) = 0$, $\mu(0) = 1 > 0$, $h \equiv 0$, and $s = 1 > 0$, the literal formula fails both
  the modified Riccati ODE (Eq. (4.10)) and the VCNLS PDE (Eqs. (4.16)–(4.17)) at $(x, t) = (0, 0)$.
- **Counterexample in Lean**:
  `Papers.arxiv_2310_14440.not_isModifiedRiccatiSolution1D_blowupExamplePaper` and
  `Papers.arxiv_2310_14440.not_solvesVCNLS1D_blowupExamplePaper` in
  `Papers/arxiv_2310_14440/Blowup1D.lean`.
- **Amended statement in Lean**: With
  $\kappa(t) = \kappa(0) - \frac{\delta(0)^2 t}{2(1 + 2\alpha(0)t)} - \frac{2}{\mu(0)^s}\int_0^t \frac{h(t')}{(1 + 2\alpha(0)t')^s}\,dt'$
  (`blowupExampleTransform`), `isModifiedRiccatiSolution1D_blowupExample`,
  `solvesVCNLS1D_blowupExample`, and `tendsto_blowupExample_at_Tb` prove full modified Riccati
  and VCNLS satisfaction together with finite-time $L^\infty$ blow-up at
  $T_b = -\frac{1}{2\alpha(0)}$ for all $\alpha(0) < 0$.

## Source & Attribution

- **Title**: *On explicit soliton solutions and blow-up for coupled variable coefficient nonlinear Schrödinger equations*
- **Author(s)**: Jose Escorcia, Erwin Suazo
- **Copyright**: Copyright © 2023 Jose Escorcia, Erwin Suazo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.14440 (`arXiv:2310.14440v2`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formalizable compiled theorem, explicit solution family, worked example, and appendix
formula in `main2.tex` (`arXiv:2310.14440v2`) is formalized on
canonical mathematical carriers (`EuclideanSpace ℝ (Fin n)`, `Laplacian.laplacian`,
`MeasureTheory.eLpNorm`, `Complex.hypergeometric0F1`, `Real.coth`, and `TauCeti.Real.erf`) under
standard Lean axioms. Five localized formula discrepancies identified in the compiled preprint
(dark-bright bright-component amplitude, `exp(arccos(cos t))` prefactor, nonlinearity sign in
Subsection 3.1.4, blow-up time notation `γ₀'(-α(0))`, and the rational phase term in `κ(t)` in
Subsection 4.0.1) are documented with compiling counterexamples and amended statements in
`## Formalization Notes`. Uncompiled `\begin{comment}...\end{comment}` draft blocks and purely
numerical plot figures (Figs. 1–7) are not formalized.

## Section-to-Module Mapping

| Paper section (`main2.tex`, `arXiv:2310.14440v2`) | Lean module | Key declarations (`namespace Papers.arxiv_2310_14440`) |
|:--- |:--- |:--- |
| Sections 1, 3, 4, 5 (PDE & Riccati system definitions) | `Papers/arxiv_2310_14440/Defs.lean` | `VCNLSCoefficients1D`, `SolvesVCNLS1D`, `SolvesConstNLS1D`, `SolvesManakov1D`, `SimilarityTransform1D`, `IsRiccatiSolution1D`, `IsModifiedRiccatiSolution1D`, `SimilarityTransformND`, `IsRiccatiSolutionND`, `SolvesVCNLSND`, `SolvesConstNLSND` |
| Section 2 (Focusing Manakov dark-bright soliton & type I/II rogue waves) | `Papers/arxiv_2310_14440/ManakovSolutions.lean` | `manakovDark`, `manakovBright`, `solvesManakov1D_darkBright`, `solvesManakov1D_darkBrightPaper_iff`, `not_solvesManakov1D_darkBrightPaper_fig5`, `rogueWaveIChi`, `rogueWaveIPhi`, `solvesManakov1D_rogueWaveI`, `rogueWaveIIChi`, `rogueWaveIIPhi`, `solvesManakov1D_rogueWaveII` |
| Section 3 (Theorem 1 reduction, Eq. (3.12)) & Section 7 Appendix (Eqs. (7.1)–(7.13)) | `Papers/arxiv_2310_14440/Similarity1D.lean` | `solvesVCNLS1D_of_solvesConstNLS1D`, `solvesVCNLS1D_of_solvesManakov1D`, `riccati_alpha_iff_characteristic_ode`, `riccatiMultiparameter`, `abel_wronskian_characteristic`, `isRiccatiSolution1D_riccatiMultiparameter`, `tendsto_riccatiMultiparameter_*_zero` |
| Section 3.1 (Worked 1D rogue wave examples, Eqs. (3.17)–(3.30)) | `Papers/arxiv_2310_14440/ExamplesRogue1D.lean` | `realHypergeometric0F1`, `gudermannian`, `solvesVCNLS1D_ex1`, `solvesVCNLS1D_ex2`, `not_solvesVCNLS1D_ex2Paper_neg_one`, `solvesVCNLS1D_ex3`, `solvesVCNLS1D_ex4`, `solvesVCNLS1D_ex4Paper_of_defocusing`, `not_solvesVCNLS1D_ex4Paper` |
| Section 3 (Theorem 1 combined existence), Section 3.2 (Eqs. (3.33)–(3.38)), Section 3.3 (Bending dynamics) | `Papers/arxiv_2310_14440/ExamplesSoliton1D.lean` | `theorem1_darkBright`, `theorem1_rogueWaveI`, `theorem1_rogueWaveII`, `solvesVCNLS1D_ex5`, `ex6BendingTransform`, `solvesVCNLS1D_ex6Bending`, `solvesVCNLS1D_ex6`, `solvesVCNLS1D_ex6BendLeft`, `solvesVCNLS1D_ex6BendRight` |
| Section 4 (Theorem 2 finite-time $L^\infty$ blow-up & Subsection 4.0.1) | `Papers/arxiv_2310_14440/Blowup1D.lean` | `solvesVCNLS1D_blowupWave`, `SimilarityTransform1D.eLpNorm_blowupWave_top`, `tendsto_blowupWave_at_Tb`, `solvesVCNLS1D_and_blowup_at_Tb`, `solvesVCNLS1D_blowupExample`, `tendsto_blowupExample_at_Tb`, `not_tendsto_blowupExample_at_deriv_gamma0`, `not_isModifiedRiccatiSolution1D_blowupExamplePaper`, `not_solvesVCNLS1D_blowupExamplePaper` |
| Section 5 (Theorem 3 $n$-D VCNLS reduction & 2D/3D examples, Eqs. (5.15)–(5.20)) | `Papers/arxiv_2310_14440/GeneralizedND.lean` | `solvesVCNLSND_of_solvesConstNLSND`, `riccati_alpha_nd_iff_characteristic_ode`, `hyperplaneLift`, `solvesConstNLSND_hyperplaneLift`, `solvesVCNLSND_ex10`, `solvesVCNLSND_ex11` |
| Umbrella entrypoint | `Papers/arxiv_2310_14440/` | Re-exports all seven modules |

## Building

```bash
lake build
```
