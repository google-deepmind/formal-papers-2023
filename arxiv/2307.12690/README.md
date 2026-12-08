# On the Stability of a Double Porous Elastic System with Visco-Porous Dampings (`arXiv:2307.12690`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ahmed Keddi, Aicha Nemsi, and Abdelfeteh Fareh, *On the stability of a
double porous elastic system with visco-porous dampings* (`arXiv:2307.12690v1`), verified under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no extra axioms.

## Source & Attribution

- **Title**: *On the stability of a double porous elastic system with visco-porous dampings*
- **Author(s)**: Ahmed Keddi, Aicha Nemsi, Abdelfeteh Fareh
- **Copyright**: Copyright © 2023 Ahmed Keddi, Aicha Nemsi, Abdelfeteh Fareh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.12690 (`arXiv:2307.12690v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Notes

- **Scope**: Every compiled mathematical section, constitutive hypothesis, Sobolev energy space,
  operator definition, well-posedness theorem, multiplier lemma, exponential stability theorem,
  and lack-of-decay spectral theorem of `main.tex` is formalized in
  `namespace Papers.arxiv_2307_12690` under standard Lean axioms. All theorem, lemma, remark,
  and equation numbers below follow the compiled counters of `main.tex` (where Sections 1, 2, 2.1,
  and 3 cover the Introduction, Existence and uniqueness, Exponential stability, and Lack of
  exponential decay, respectively).
- **Boundary-condition variants**: Sections 2–3 are formalized for the paper's primary boundary
  conditions in Eq. (1.7) ($u(0) = u(\pi) = \varphi_x(0) = \varphi_x(\pi) = \psi_x(0) = \psi_x(\pi) = 0$).
  The symmetric boundary-condition setting in Eq. (1.6) and the mixed-endpoint setting in Remark 4
  at the end of Section 2.1 are analogous boundary settings noted in the paper without separate
  semigroup instantiations.
- **Source discrepancies repaired**: Remark 3 (Eq. (2.26)) and Theorem 6 admit degenerate
  counterexamples when $b \sigma + d \omega = 0$ (for $\beta > 0$, satisfying Section 1's
  positivity list) or in the uncoupled equal-wave-speed branch
  ($\beta = 0 \land \mu \kappa_1 / \rho = \alpha \land \mu \kappa_2 / \rho = \gamma$, permitted by
  Section 1's isothermal discussion, Remark 1's condition $\alpha \gamma - \beta^2 > 0$, and
  Remark 3's $\beta = 0$ case in Eq. (2.26), where $\chi_0 = \chi_1 = 0$ yet exponential decay
  holds). Both the verbatim $\beta \neq 0$ version of Theorem 6 and the sharp general equivalence
  (`IsStableRegime ∨ IsEqualWaveSpeedUncoupled`), together with concrete non-degenerate
  counterexamples, are proved in full and documented in [Formalization Notes](#formalization-notes).
- **Typographical corrections in `main.tex`**: The formalization transparently uses the intended
  forms for minor typographical slips in the preprint: $\int_0^\pi \varphi_t \, dx$ and
  $\int_0^\pi \psi_t \, dx$ (without an extra $d/dt$) in Eq. (2.11) matching Eq. (2.12); $\tau_4$
  in place of $\tau_2$ and $\varphi_t \psi_t$ in place of $\varphi_t \psi$ in Lemma 1,
  Eqs. (2.14)–(2.15); $\alpha_1 / \kappa_1$ and $\alpha_3 / \kappa_2$ in the operator matrix
  $\mathcal{A}$ associated with Eq. (2.16); $-\beta^2 / \varepsilon$ in Lemma 2's proof (proved
  via the exact quadratic form decomposition); $(0, \pi)$ integration limits and
  $\sin(n x)$ / $\cos(n x)$ modes in Sections 2.1 and 3 (written as $(0, 1)$ and $\sin(n \pi x)$
  in some lines of the preprint); and $-d \beta / b$ in place of $-d \beta / d$ in Case 2 of the
  proof of Theorem 6.

## Module Map

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2307_12690/Params.lean` | `DoublePorousParams`, Sylvester & damping coercivity (Remark 1, Eqs. (1.9)–(1.10), Eq. (2.13)), `chi0`, `chi1`, `IsStableRegime`, `IsEqualWaveSpeedUncoupled`, exact Eq. (2.26) equivalence, Case 2 `0–0` trichotomy, and parameter witnesses |
| `Papers/arxiv_2307_12690/Spaces.lean` | `L2Pi`, `H1Pi`, `H10Pi`, `H2Pi`, `L2StarPi`, `H1StarPi`, `H2DirichletPi`, `H2StarPi`, Wirtinger–Poincaré inequalities, 1D elliptic regularity, `sinMode` / `cosMode`, and $4 \times 4$ mean-zero ODE reduction (Eqs. (2.11)–(2.12)) |
| `Papers/arxiv_2307_12690/Semigroup.lean` | `EnergyProd`, physical energy `energy` (Eq. (1.8)), energy Hilbert space `EnergyState`, and Sobolev-energy norm equivalence |
| `Papers/arxiv_2307_12690/Operator.lean` | `OperatorDomainData`, `domainLift`, `operatorFormula`, `doublePorousOperator` (Eq. (2.16)), energy dissipation (Lemma 1, Eqs. (2.14)–(2.15)), and dissipativity |
| `Papers/arxiv_2307_12690/Resolvent.lean` | `LaxSpace`, Lax–Milgram solvability (Eq. (2.18)), 1D elliptic regularity surjectivity (Eqs. (2.20), (2.23)), `bijective_neg_doublePorousOperator`, and `zero_mem_resolventSet_doublePorousOperator` ($0 \in \rho(\mathcal{A})$) |
| `Papers/arxiv_2307_12690/WellPosedness.lean` | m-dissipativity via Neumann series, dense domain, `doublePorousSemigroup` (Theorem 1), Theorem 2 semigroup regularity, Theorem 3 existence, uniqueness, and component $C([0,\infty); H^1/H^2) \cap C^1 \cap C^2$ regularity (`wellPosedness_weak*`, `wellPosedness_strong*`), and `energy_hasDerivWithinAt_eq` |
| `Papers/arxiv_2307_12690/ExponentialStability.lean` | Antiderivative `antiderivL`, multipliers `F1`, `F2`, `F3` (Lemmas 2–4, Eqs. (2.27)–(2.29)), Lyapunov functional `lyapunov`, and Theorem 4 (Eqs. (2.24)–(2.25)) |
| `Papers/arxiv_2307_12690/LackOfDecay.lean` | Complexified Gearhart–Prüss–Huang (Theorem 5) eigenmode resolvent blow-up (Eqs. (3.30)–(3.31)), sharp & $\beta \neq 0$ Theorem 6, full iff characterization, and Remark 3 / Theorem 6 counterexamples |
| `Papers/arxiv_2307_12690/` | Root module re-exporting all formalization submodules |

## Key Paper Results to Lean Declarations

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2307_12690` |
| :--- | :--- |
| Standing hypotheses, Remark 1, Eqs. (1.9)–(1.10), Eq. (2.13) | `DoublePorousParams`, `DoublePorousParams.exists_eps_coercive`, `DoublePorousParams.damping_quad_lower_bound` |
| Mean-zero ODE reduction (Eqs. (2.11)–(2.12)) | `meanOdeMatrix`, `meanOdeEvolution`, `hasDerivAt_meanOdeEvolution` |
| Energy (Eq. (1.8)) & Hilbert space $\mathcal{H}$ | `energy`, `energyInner`, `EnergyState`, `exists_energy_norm_bounds` |
| Operator $\mathcal{A}$ (Eq. (2.16)) & Lemma 1 (Eqs. (2.14)–(2.15)) | `doublePorousOperator`, `inner_doublePorousOperator_self`, `inner_doublePorousOperator_self_le_zero`, `isDissipative_doublePorousOperator`, `energy_hasDerivWithinAt_eq` |
| Theorem 1 (Lumer–Phillips) & Theorem 2 (semigroup $C^1$ regularity) | `isDissipative_doublePorousOperator`, `dense_operatorDomain`, `isMDissipative_doublePorousOperator`, `doublePorousSemigroup`, `doublePorousSemigroup_generator_eq`, `wellPosedness_strong`, `wellPosedness_strong_regularity` |
| Theorem 3: well-posedness (existence, uniqueness, component regularity) | `zero_mem_resolventSet_doublePorousOperator`, `isMDissipative_doublePorousOperator`, `doublePorousSemigroup`, `wellPosedness_weak`, `wellPosedness_weak_unique`, `wellPosedness_weak_eq_orbit`, `wellPosedness_weak_existsUnique`, `wellPosedness_weak_regularity`, `wellPosedness_strong`, `wellPosedness_strong_unique`, `wellPosedness_strong_eq_orbit`, `wellPosedness_strong_existsUnique`, `wellPosedness_strong_regularity` |
| Remark 3 (Eq. (2.26)): repaired equivalence & counterexamples | `DoublePorousParams.isStableRegime_or_equalWaveSpeed_iff_exists_multipliers`, `remarkHPrimeCounterexample`, `not_remark_H'_literal_of_beta_pos`, `not_remark_H'_literal_beta_zero` |
| Lemma 2 (Eq. (2.27)): estimate for $F_1$ | `antiderivL`, `F1`, `F1_hasDerivWithinAt_le` |
| Lemma 3 (Eq. (2.28)): estimate for $F_2$ | `F2`, `F2_hasDerivWithinAt_le` |
| Lemma 4 (Eq. (2.29)): estimate for $F_3$ | `F3`, `F3_hasDerivWithinAt_le` |
| Theorem 4 (Eqs. (2.24)–(2.25)): exponential stability | `lyapunov`, `doublePorousSemigroup_isUniformlyExponentiallyStable_of_isStableRegime`, `doublePorousSemigroup_isUniformlyExponentiallyStable_of_stableOrUncoupled`, `energy_exp_decay_of_isStableRegime`, `energy_exp_decay_const_of_isStableRegime`, `energy_exp_decay_of_stableOrUncoupled` |
| Theorem 5 (Gearhart–Prüss–Huang) & Theorem 6: lack of exponential decay ($\beta \neq 0$ & sharp repair) | `not_isUniformlyExponentiallyStable_of_not_isStableRegime_of_beta_ne_zero`, `not_isUniformlyExponentiallyStable_of_not_stableOrUncoupled`, `isUniformlyExponentiallyStable_iff_stableOrUncoupled`, `isUniformlyExponentiallyStable_iff_isStableRegime_of_beta_ne_zero`, `not_energy_exp_decay_of_not_isStableRegime_of_beta_ne_zero`, `not_energy_exp_decay_of_not_stableOrUncoupled`, `equalWaveSpeedWitness_not_isStableRegime_and_stable` |

## Formalization Notes

This section records mathematical statement discrepancies identified between the compiled LaTeX
source (`main.tex`, `arXiv:2307.12690v1`) and the Lean 4 formalization in
`Papers.arxiv_2307_12690`, together with verified counterexamples and sharp repairs proved
strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Remark 3 and Eq. (2.26): Omitted Non-Degeneracy and Degenerate Uncoupled Equal-Wave-Speed Branch

- **Source statement (Section 2.1, Remark 3 and Eq. (2.26))**: Remark 3 states that hypothesis
  Eq. (2.24) ($\chi_0 = 0$ and $\chi_1 \neq 0$, i.e. `DoublePorousParams.IsStableRegime`) is
  equivalent to Eq. (2.26): the existence of $\sigma, \omega \in \mathbb{R}^\ast$ satisfying
  $$\frac{\mu}{\rho} = \frac{\sigma\alpha + \omega\beta}{\sigma\kappa_1} = \frac{\sigma\beta + \omega\gamma}{\omega\kappa_2} \quad (\beta \neq 0),$$
  and to
  $$\left(\frac{\mu}{\rho} = \frac{\alpha}{\kappa_1} \text{ and } b \neq 0\right) \text{ or } \left(\frac{\mu}{\rho} = \frac{\gamma}{\kappa_2} \text{ and } d \neq 0\right) \quad (\beta = 0).$$
- **Discrepancy**: Both branches admit non-degenerate `DoublePorousParams` counterexamples where
  literal Eq. (2.26) holds while $\chi_0 = \chi_1 = 0$ (so Eq. (2.24) fails):
  1. **When $\beta \neq 0$** (satisfying $\beta > 0$ from Section 1): Eq. (2.26) omits the coupling
     non-degeneracy hypothesis $b\sigma + d\omega \neq 0$ (needed in Lemma 3, Eq. (2.28), and the
     Lyapunov functional). Taking $\rho = \kappa_1 = \kappa_2 = \beta = b = \tau_1 = \tau_4 = 1$,
     $\mu = 3$, $\alpha = \gamma = \alpha_1 = \alpha_2 = 2$, $\alpha_3 = \tau_2 = \tau_3 = 0$,
     $d = -1$, and $(\sigma, \omega) = (1, 1)$ satisfies all standing hypotheses (including
     $\beta > 0$) and literal Eq. (2.26) with $\mu/\rho = 3$, yet $\chi_0 = \chi_1 = 0$ and the
     system is not uniformly exponentially stable (since $b\sigma + d\omega = 0$).
  2. **When $\beta = 0$** (explicitly treated in Section 1's isothermal discussion and in Remark 3,
     Eq. (2.26)): If both uncoupled porous wave speeds match the elastic wave speed
     ($\mu\kappa_1/\rho = \alpha$ and $\mu\kappa_2/\rho = \gamma$, i.e.
     `DoublePorousParams.IsEqualWaveSpeedUncoupled`), then the literal $\beta = 0$ clause of
     Eq. (2.26) holds because $(b, d) \neq (0, 0)$, yet $\chi_0 = \chi_1 = 0$ (while exponential
     stability still holds with $(\sigma, \omega) = (b, d)$).
- **Verified counterexamples & sharp repair**:
  - `Papers.arxiv_2307_12690.remarkHPrimeCounterexample` and
    `Papers.arxiv_2307_12690.not_remark_H'_literal_of_beta_pos` (together with
    `Papers.arxiv_2307_12690.not_isUniformlyExponentiallyStable_remarkHPrimeCounterexample`)
    refute the literal $\beta \neq 0$ equivalence under all standing hypotheses, including
    $\beta > 0$.
  - `Papers.arxiv_2307_12690.DoublePorousParams.equalWaveSpeedWitness` and
    `Papers.arxiv_2307_12690.not_remark_H'_literal_beta_zero` refute the literal $\beta = 0$
    equivalence of Remark 3 (Eq. (2.26)).
  - `Papers.arxiv_2307_12690.DoublePorousParams.isStableRegime_or_equalWaveSpeed_iff_exists_multipliers`
    proves the exact equivalence: `p.IsStableRegime ∨ p.IsEqualWaveSpeedUncoupled` holds if and
    only if there exist $\sigma, \omega \in \mathbb{R}$ with $b\sigma + d\omega \neq 0$,
    $\mu\sigma\kappa_1/\rho = \sigma\alpha + \omega\beta$, and
    $\mu\omega\kappa_2/\rho = \sigma\beta + \omega\gamma$.

---

### 2. Theorem 6 and Proof Case 2: Degenerate Equal-Wave-Speed Regime at $\beta = 0$

- **Source statement (Section 3, Theorem 6 and Case 2 of its proof)**: Theorem 6 asserts that
  whenever Eq. (2.24) ($\chi_0 = 0 \land \chi_1 \neq 0$) does not hold, the energy of the system
  is not exponentially stable. In Case 2 of its proof ($\chi_0 = \chi_1 = 0$), the text asserts
  that
  $$\left(\frac{\mu\kappa_1}{\rho} - \alpha\right)\tau_4 + \left(\frac{\mu\kappa_2}{\rho} - \gamma\right)\tau_1 + \beta(\tau_2 + \tau_3) \neq 0$$
  always holds when $\chi_0 = \chi_1 = 0$.
- **Standing $\beta$ convention and discrepancy**: While Section 1 lists $\beta > 0$ among the
  positive constitutive coefficients (under which literal Theorem 6 holds), Section 1's isothermal
  discussion and Remark 3 (Eq. (2.26)) explicitly consider $\beta = 0$, and Remark 1 (Eq. (1.10))
  requires only $\alpha\gamma - \beta^2 > 0$. In the $\beta = 0$ uncoupled equal-wave-speed branch
  `DoublePorousParams.IsEqualWaveSpeedUncoupled` ($\beta = 0$, $\mu\kappa_1/\rho = \alpha$,
  $\mu\kappa_2/\rho = \gamma$), all remaining constitutive, Sylvester, coupling, and damping
  hypotheses of Sections 1–2 (including Eq. (2.13)) hold and $\chi_0 = \chi_1 = 0$ (so
  `¬ p.IsStableRegime`), yet the $\lambda^3$ coefficient in $K_1$ vanishes and the multiplier pair
  $(\sigma, \omega) = (b, d)$ gives $b\sigma + d\omega = b^2 + d^2 > 0$, yielding uniform
  exponential stability and exponential energy decay.
- **Verified counterexample & sharp repairs**:
  - `Papers.arxiv_2307_12690.equalWaveSpeedWitness_not_isStableRegime_and_stable` (together with
    `Papers.arxiv_2307_12690.DoublePorousParams.equalWaveSpeedWitness_properties`) proves that at
    $\beta = 0$, `DoublePorousParams.equalWaveSpeedWitness` violates `IsStableRegime` while its
    semigroup is uniformly exponentially stable.
  - Under the Section 1 hypothesis $\beta \neq 0$ (in particular $\beta > 0$), literal Theorem 6
    holds unchanged: proved in
    `Papers.arxiv_2307_12690.not_isUniformlyExponentiallyStable_of_not_isStableRegime_of_beta_ne_zero`,
    `Papers.arxiv_2307_12690.not_energy_exp_decay_of_not_isStableRegime_of_beta_ne_zero`, and
    `Papers.arxiv_2307_12690.isUniformlyExponentiallyStable_iff_isStableRegime_of_beta_ne_zero`.
  - Allowing general $\beta \in \mathbb{R}$ ($\alpha\gamma - \beta^2 > 0$),
    `Papers.arxiv_2307_12690.DoublePorousParams.case_zero_zero_branch` establishes the exact
    trichotomy in the $\chi_0 = \chi_1 = 0$ branch, and
    `Papers.arxiv_2307_12690.not_isUniformlyExponentiallyStable_of_not_stableOrUncoupled`,
    `Papers.arxiv_2307_12690.not_energy_exp_decay_of_not_stableOrUncoupled`, and
    `Papers.arxiv_2307_12690.isUniformlyExponentiallyStable_iff_stableOrUncoupled` prove that
    uniform exponential stability holds if and only if
    `p.IsStableRegime ∨ p.IsEqualWaveSpeedUncoupled`.
