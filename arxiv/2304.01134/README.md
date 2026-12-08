# On the Impact of Gaslighting on Partially Observed Stochastic Control

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
of Shutian Liu and Quanyan Zhu, *"On the Impact of Gaslighting on Partially Observed Stochastic
Control"* (`arXiv:2304.01134v1`, compiled source `gaslighting.tex`).

## Formalization Notes

The notes below record mathematical statement discrepancies and minor notation ambiguities
identified while formalizing Shutian Liu and Quanyan Zhu, *"On the Impact of Gaslighting on
Partially Observed Stochastic Control"* (`arXiv:2304.01134v1`, compiled source
`gaslighting.tex`). Every discrepancy below refers strictly to compiled text inside
`\begin{document}...\end{document}` of `arXiv:2304.01134v1`, is paired with a compiling Lean 4
counterexample on a genuine one-dimensional `ControlSystem` satisfying all standing assumptions
of the paper ([WitnessesAndErrata.lean](Papers/arxiv_2304_01134/WitnessesAndErrata.lean)), and is accompanied by an
amended theorem proved under standard Lean axioms ([RobustnessStealthiness.lean](Papers/arxiv_2304_01134/RobustnessStealthiness.lean),
[StackelbergEquilibrium.lean](Papers/arxiv_2304_01134/StackelbergEquilibrium.lean)).

---

### 1. Unbounded Information-State Norm in Expected Stage-Wise Stealthiness

- **Source location**: Section IV-A, Definition 1, Eq. (21), `gaslighting.tex`, lines 898–906
  (`arXiv:2304.01134v1`).
- **Note**: Inequality (21) defines $s$-ESS by taking the supremum over all
  $u_{k-1} \in U_{k-1}$ and all $\sigma_{k-1} \in L^1(\mathbb{R}^n)$:
  $$\sup_{u_{k-1} \in U_{k-1},\; \sigma_{k-1} \in L^1(\mathbb{R}^n)} \mathbb{E}_{\phi(y_k)}\bigl[d(\sigma_k^{\phi^\circ_k}(\sigma_{k-1}), \sigma_k^\phi(\sigma_{k-1}))\bigr] \le s.$$
  Because both the baseline operator $\Sigma^*(u, y)$ and the gaslighted operator
  $\Sigma^{*\circ}_k(u, y)$ are linear in $\sigma$, the $L^1$ expected deviation scales
  positively homogeneously in $\sigma$: scaling $\sigma \mapsto c \cdot \sigma$ multiplies the
  expected deviation by $|c|$ (`stagewiseExpectedDeviation_smul`). Consequently, whenever there
  exist $u \in U_{k-1}$ and $\sigma \in L^1(\mathbb{R}^n)$ giving strictly positive expected
  deviation, the supremum over all $\sigma \in L^1(\mathbb{R}^n)$ is $+\infty$, and $s$-ESS fails
  for every $s \in \mathbb{R}$ (`not_isESS_of_pos_stagewiseExpectedDeviation`). In contrast,
  preceding Lemma 2 (Eq. (16), lines 826–833) assumes an $L^1$-norm cap $\|\sigma\|_{L^1} \le \zeta$.
- **Lean counterexamples**:
  - `erratum1_erratum2_cauchy_not_isESS_while_isESSOn` in
    [WitnessesAndErrata.lean](Papers/arxiv_2304_01134/WitnessesAndErrata.lean): a strictly positive 1D Cauchy system
    (`cauchyWitnessSys 1`) with perturbed observation density `cauchyPerturbDensity` where the
    global divergence condition in Eq. (22) holds (bounded by $2$), yet literal `IsESS` fails for
    every $s : \mathbb{R}$.
  - `erratum1_uniform_not_isESS_while_isESSOn` in
    [WitnessesAndErrata.lean](Papers/arxiv_2304_01134/WitnessesAndErrata.lean): a compactly supported 1D Uniform system
    (`uniformWitnessSys 1`) with `skewedUniformDensity`, giving a counterexample to literal `IsESS` for every
    $s : \mathbb{R}$ while `IsESSOn` holds.
- **Amended formalization**: `IsESSOn` and `IsESSOnLp` in
  [RobustnessStealthiness.lean](Papers/arxiv_2304_01134/RobustnessStealthiness.lean), which restrict the supremum to
  information states satisfying $\|\sigma\|_{L^1} \le \zeta$.

---

### 2. Support-Set Divergence vs. Full-Line Integral in Lemma 3

- **Source location**: Section IV-A, Lemma 3, Eq. (22), `gaslighting.tex`, lines 917–939
  (`arXiv:2304.01134v1`).
- **Note**: Lemma 3 (Eq. (22)) writes the sufficient condition for $s$-ESS as
  $$\int_{\mathbb{R}} \left|\frac{\phi(y)}{\phi^\circ_k(y)} - 1\right| dy \le \bar{s}, \qquad \bar{s} = \frac{s}{c\zeta}.$$
  In the proof (lines 929–936), the integral actually obtained from Lemma 2 is
  $$\int_{\mathbb{R}} \phi(y) \left|\frac{1}{\phi^\circ_k(y)} - \frac{1}{\phi(y)}\right| dy = \int_{\{y : \phi(y) \neq 0\}} \left|\frac{\phi(y)}{\phi^\circ_k(y)} - 1\right| dy$$
  (when $\phi \ll \phi^\circ_k$, i.e. $\phi^\circ_k(y) = 0 \implies \phi(y) = 0$). Whenever
  $\phi$ vanishes on a set of infinite Lebesgue measure while $\phi^\circ_k > 0$ outside the
  support of $\phi$, the full-line integrand $|\phi(y)/\phi^\circ_k(y) - 1|$ equals $1$ outside
  $\mathrm{supp}(\phi)$ and is non-integrable on $\mathbb{R}$, even though the weighted integral
  $\int \phi(y)|(\phi^\circ_k(y))^{-1} - \phi(y)^{-1}|\,dy$ is finite and `IsESSOn` holds.
  (Separately, as noted in Discrepancy 1, boundedness of either integral yields `IsESSOn` on
  $\|\sigma\|_{L^1} \le \zeta$, not the norm-unbounded `IsESS`.)
- **Lean counterexample**: `erratum2_uniform_stealthDivergence_diverges_while_isESSOn` in
  [WitnessesAndErrata.lean](Papers/arxiv_2304_01134/WitnessesAndErrata.lean), using `uniformWitnessSys 1`
  ($\phi = \mathbf{1}_{[-1/2, 1/2]}$) and `cauchyDensity` ($\phi^\circ_0(y) = (\pi(1+y^2))^{-1}$):
  the full-line integral diverges, whereas `φ * obsInvDeviation` is integrable and `IsESSOn`
  holds with $\zeta = 1$, $s = 4 e$.
- **Amended formalization**: `essOn_of_integral_obsInvDeviation_le` (unconditional in terms of
  `∫ y, sys.φ y * obsInvDeviation φo sys.φ y`) and `essOn_of_support_stealthDivergence_le`
  (restricted to $\{y : \phi(y) \neq 0\}$ under $\phi \ll \phi^\circ$) in
  [RobustnessStealthiness.lean](Papers/arxiv_2304_01134/RobustnessStealthiness.lean).

---

### 3. Geometric Sum Index and Support-Mass Factor in Theorem 3

- **Source location**: Section IV-A, Theorem 3, Eqs. (26)–(27), `gaslighting.tex`, lines
  1001–1024 (`arXiv:2304.01134v1`).
- **Note**: Two distinct issues affect Theorem 3 and its proof:
  1. **Missing $i = 0$ term in the geometric sum**: Unrolling the one-step inequality
     $e_k \le A e_{k-1} + s$ (Eq. (27)) for $k = 1, \dots, K$ yields
     $e_K \le A^K e_0 + s \sum_{i=0}^{K-1} A^i$.
     Equation (26) writes $\sum_{i=1}^{K-1} c^i$, omitting the $i = 0$ term $s$ (so for $K = 1$
     the sum is empty and reduces to $0$).
  2. **Incorrect simplification $\mathbb{E}_\phi[c/\phi(y)] = c$**: In lines 1016–1018 (Eq. (27)),
     the proof replaces $\mathbb{E}_{\phi(y_k)}[c/\phi(y_k)] = \int_{\mathbb{R}} \phi(y) \frac{c}{\phi(y)}\,dy$
     by $c$. Actually, $\phi(y) \cdot (c/\phi(y)) = c$ on $\{y : \phi(y) \neq 0\}$ and $0$ where
     $\phi(y) = 0$, so
     $$\mathbb{E}_{\phi}\!\left[\frac{c}{\phi(y)}\right] = c \cdot \mathrm{vol}(\{y \in \mathbb{R} : \phi(y) \neq 0\}) = c \cdot \mathrm{supportMass}(\phi).$$
     This equals $c$ only when $\mathrm{vol}(\{y : \phi(y) \neq 0\}) = 1$; when the support has
     finite measure $M \neq 1$, the contraction factor becomes $cM$, and when the support has
     infinite Lebesgue measure (e.g., any strictly positive density such as Cauchy or Gaussian),
     $y \mapsto \phi(y) \cdot (c/\phi(y))$ is constant $c$ everywhere and not integrable on
     $\mathbb{R}$.
- **Lean counterexamples**:
  - `erratum3_missing_i0_term_counterexample` in [WitnessesAndErrata.lean](Papers/arxiv_2304_01134/WitnessesAndErrata.lean):
    a $K = 1$ system (`thm3CounterexampleSys`) with `supportMass φ = 1`, `d₀ = 0`, `eΦ = 1`,
    `φHat = l = ζ = 1`, and `s = 2/3` satisfying every standing and stealthiness assumption, yet
    `gaslightDMCost - infoStateCost = 1/3 > 0`, whereas the $\sum_{i=1}^{K-1}$ formula in Eq. (26)
    evaluates to $0$.
  - `erratum3_unif2_supportMass_ne_one` in [WitnessesAndErrata.lean](Papers/arxiv_2304_01134/WitnessesAndErrata.lean):
    uniform density on $[-1, 1]$ has `supportMass = 2 ≠ 1` and gives $\int \phi(y)(c/\phi(y))\,dy = 2c$.
  - `erratum3_cauchy_mul_inv_not_integrable` in [WitnessesAndErrata.lean](Papers/arxiv_2304_01134/WitnessesAndErrata.lean):
    strictly positive `cauchyDensity` makes $y \mapsto \phi(y)(1/\phi(y))$ non-integrable on $\mathbb{R}$.
- **Amended formalization**: `infoStateDeviation_refExpectation_step`,
  `infoStateDeviation_refExpectation_bound`, `gaslightDMCostFrom_sub_infoStateCostFrom_le_of_ess`,
  and `gaslightDMCostFrom_sub_infoStateCostFrom_le_of_ess_unit_support` in
  [RobustnessStealthiness.lean](Papers/arxiv_2304_01134/RobustnessStealthiness.lean), incorporating `supportMass sys.φ`
  and `∑ i ∈ Finset.range K, (φHat * l * supportMass sys.φ) ^ i` (requiring finite support
  measure `volume {y | sys.φ y ≠ 0} ≠ ⊤`).

---

### 4. Reversed Stealthiness Inequality, Cross-Policy Cost Identity, and Bound Inheritances in Theorem 5

- **Source location**: Section IV-B, Theorem 5, Eq. (33) and its proof, `gaslighting.tex`,
  lines 1110–1154 (`arXiv:2304.01134v1`).
- **Note**: Several issues prevent the stated inequality (Eq. (33))
  $$\mathcal{I}(\phi^\circ) \ge -e_\Gamma\bigl(\hat{\phi}^K d_0 + s \sum_{i=1}^{K-1} \hat{\phi}^i\bigr) + K t \bar{s}$$
  from holding under hypotheses (i) and (ii):
  1. **Direction of the design-cost hypothesis**: Hypothesis (ii) assumes Eq. (22)
     *strictly*, i.e. $H(\phi^\circ_k) = t \int_{\mathbb{R}} |\phi(y)/\phi^\circ_k(y) - 1|\,dy < t\bar{s}$,
     which upper-bounds $\sum_{k=1}^K H(\phi^\circ_k) < K t \bar{s}$ rather than lower-bounding it
     by $+Kt\bar{s}$ as needed for a lower bound on $\mathcal{I}(\phi^\circ)$.
  2. **Cross-control comparison and measure mismatch in the proof**: In the proof of Theorem 5,
     the argument equates $|J(u^\circ) - J(u)|$ for two distinct policies $u^\circ \neq u$ with
     the deviation bound from Theorem 3 (which compares $\mathcal{J}_{\sigma^\circ_K}(u)$ and
     $\mathcal{J}_{\sigma_K}(u)$ at a *single* control $u$), and identifies the gaslighter's true
     terminal-cost expectation $\mathbb{E}^{u^\circ}[\exp(\mu\Gamma(x_K))]$ under
     $\mathcal{P}^{u^\circ}$ with the mismatched information-state quantity
     $\mathcal{J}^\circ_{\sigma^\circ_K}(u^\circ)$ generated by $\Psi^\circ_k$.
  3. **Inherited Theorem 3 issues**: Setting $L \equiv 0$ replaces $c = \hat{\phi} l$ by $\hat{\phi}$
     while retaining both the missing $i = 0$ term in $\sum_{i=1}^{K-1} \hat{\phi}^i$ and the
     missing `supportMass φ` factor (infinite unless `supportMass φ < ∞`).
- **Lean counterexamples**:
  - `erratum5_estimation_skewed_counterexample` in
    [WitnessesAndErrata.lean](Papers/arxiv_2304_01134/WitnessesAndErrata.lean): explicit $K = 1$ system
    (`thm5CounterexampleSys`, `supportMass = 1`, `d₀ = 0`, `t = 1`, `Γ(x) = 1_{x_0 > 1/2}`) where
    both `u` and `uo` are DM-optimal (`gaslightDMCost` / `infoStateCost`), the design penalty is
    `2/3`, yet `gaslighterCost = 1 - exp 1 + 2/3 < 2/3` (the value claimed by Eq. (33) at $K = 1$,
    $\bar{s} = 2/3$).
  - `erratum5_estimation_strict_counterexample` in
    [WitnessesAndErrata.lean](Papers/arxiv_2304_01134/WitnessesAndErrata.lean): for every $\bar{s} > 0$, taking
    $\phi^\circ = \phi$ satisfies the strict `< \bar{s}` assumption ($0 < \bar{s}$), while
    `gaslighterCost = 1 - exp 1 < 0 < \bar{s}`.
- **Amended formalization**: In [StackelbergEquilibrium.lean](Papers/arxiv_2304_01134/StackelbergEquilibrium.lean):
  - `gaslighterCost_ge_of_unchanged_control`: when $u^\circ = u$ and $t\bar{s} \le H(\phi^\circ_i)$,
    $K t \bar{s} \le \mathcal{I}(\phi^\circ)$.
  - `gaslighterCost_ge_trivial_of_design_ge`: unconditionally for any $u^\circ, u$ with
    $\exp(\mu\Gamma) \le e_\Gamma$ and $t\bar{s} \le H(\phi^\circ_i)$,
    $-e_\Gamma + K t \bar{s} \le \mathcal{I}(\phi^\circ)$.
  - `gaslighterInfoCost_ge_of_ess`: when $u^\circ = u$ and the gaslighter's terminal cost is
    evaluated via the information-state difference `gaslighterInfoCost` (using `withGaslighterTerminal`
    and $L = 0$, $l = 1$), integrable ESS stealthiness and $t\bar{s} \le H(\phi^\circ_i)$ yield
    $-e_\Gamma\bigl(s \sum_{i=0}^{K-1} (\hat{\phi} \cdot \mathrm{supportMass}\,\phi)^i\bigr) + K t \bar{s} \le \mathcal{I}_{\mathrm{info}}(\phi^\circ)$.

---

### Minor Notation Notes

- **Stage-`k` control set in Eq. (28)** (`gaslighting.tex`, line 1042): the
  infimum is written $\inf_{u_k \in U_K}$, whereas Section III-A (line 638) specifies
  $u_k \in U_k \subset \mathbb{R}^m$. The formalization uses `sys.U ⟨k, hk⟩` in `dmValueZ`
  ([DynamicProgramming.lean](Papers/arxiv_2304_01134/DynamicProgramming.lean)).
- **Objective symbol at line 1155** (`gaslighting.tex`, line 1155): the remark following Theorem 5
  writes $\mathcal{J}(\phi^\circ)$ where $\mathcal{I}(\phi^\circ)$ (Eq. (10)) is intended.

## Source & Attribution

- **Title**: *On the Impact of Gaslighting on Partially Observed Stochastic Control*
- **Author(s)**: Shutian Liu, Quanyan Zhu
- **Copyright**: Copyright © 2023 Shutian Liu, Quanyan Zhu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.01134 (`arXiv:2304.01134`, formalized from `arXiv:2304.01134v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Formalization Boundaries

- **Formalized coverage**: All formalizable definitions, equations, lemmas, and theorems in
  Sections III and IV of `gaslighting.tex` (`arXiv:2304.01134v1`), together with non-degenerate
  one-dimensional intended-domain witnesses and compiling counterexamples for the four compiled
  source discrepancies documented in `## Formalization Notes`. Sections I, II, and V of the source
  contain narrative motivation, literature review, and concluding remarks without formal
  statements.
- **Axioms**: Every declaration is proved under standard Lean axioms only (`propext`,
  `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero additional axioms.
- **Standing regularity hypotheses made explicit**:
  - `IsControlSystem` specifies positive risk sensitivity `0 < μ`, Lebesgue probability densities
    `ρ`, `ψ`, `φ`, compact stagewise control sets `U_k`, and measurability of `b`, `h`, `L`, `Φ`.
  - `dmCost_eq_infoStateCost` states explicitly the absolute continuity assumption
    `φ y = 0 → φ (y - h x) = 0` (also needed for `isProbabilityMeasure_controlledMeasure`) and
    uniform upper bounds `φHat`, `l`, `eΦ` on `φ`, `exp(μ L)`, and `exp(μ Φ)`.
  - Dynamic programming and Stackelberg results include explicit integrable majorants on
    `φ * (φo j)⁻¹` (so `dmContinuationV`, `dmCausalV`, and `dmFeedbackV` are well-defined and
    Lipschitz in `L¹`), continuity of `b(ξ, ·)` and `L(ξ, ·)` for compact infimum attainment,
    and admissibility of feedback policies (`IsAdmissibleInfoPolicy`).
- **Repaired source statements**: Four compiled-source statements in Section IV (Definition 1 /
  Eq. (21), Lemma 3 / Eq. (22), Theorem 3 / Eq. (26), and Theorem 5 / Eq. (33)) do not hold as
  stated on genuine systems; both the literal versions (with explicit Lean counterexamples) and
  repaired unconditional theorems are included. See `## Formalization Notes` for full details.

## Module Overview

| Module | Source section / items | Mathematical contents |
|:--- |:--- |:--- |
| [Papers/arxiv_2304_01134/](Papers/arxiv_2304_01134/) | Umbrella | Public re-export of all 10 submodules |
| [System.lean](Papers/arxiv_2304_01134/System.lean) | Sec. III-A (Eqs. (1)–(8)) | `ControlSystem`, `IsControlSystem`, `refMeasure`, `controlledMeasure`, `dmCost`, `dmCostRef`, `infoStateUpdate`, `infoStateSeq`, `infoStateCost` |
| [InformationStateEquiv.lean](Papers/arxiv_2304_01134/InformationStateEquiv.lean) | Sec. III-A (Eq. (8)) | Unconditional proof of `dmCost_eq_infoStateCost` ($J(u) = \mathcal{J}(u)$) |
| [GaslightingGame.lean](Papers/arxiv_2304_01134/GaslightingGame.lean) | Sec. III-B & IV-A (Eqs. (9)–(19), Lemmas 1–2, Theorem 1) | `GaslightingEffort`, `gaslightUpdate`, `gaslightSeq`, `gaslightDMCost`, `gaslighterCost`, $L^1$ metric `l1Dist`/`infoStateDist`, Lemmas 1–2, Theorem 1 (`infoState_deviation_bound`) |
| [RobustnessStealthiness.lean](Papers/arxiv_2304_01134/RobustnessStealthiness.lean) | Sec. IV-A (Definition 1, Lemma 3, Theorems 2–3; Eqs. (21)–(27)) | Unbounded `IsESS` and repaired `IsESSOn`, sufficient divergence conditions, Theorem 2 (`gaslightDMCost_sub_infoStateCost_le`), amended Theorem 3 (`gaslightDMCost_sub_infoStateCost_le_of_ess`) |
| [DynamicProgramming.lean](Papers/arxiv_2304_01134/DynamicProgramming.lean) | Sec. IV-B (Eq. (28)) | Backward value function `dmValueZ`, $L^1$ Lipschitz continuity, argmin existence, and verification (`dmValueZ_le_infoStateCost`) |
| [PolicyRollouts.lean](Papers/arxiv_2304_01134/PolicyRollouts.lean) | Sec. IV-B | `InfoStatePolicy`, `IsAdmissibleInfoPolicy`, `IsAdmissibleEffortDensity`, causal rollouts, horizon peeling, and $L^1$ integral domination/continuity lemmas |
| [DMGameValue.lean](Papers/arxiv_2304_01134/DMGameValue.lean) | Sec. IV-B (Eq. (29)) | Gaslighted DM value functions `dmContinuationV`, `dmFeedbackV`, `dmCausalV`, Lipschitz bounds, stage-control continuity, and recovery of `gaslightDMCost` at `k = 0` |
| [StackelbergEquilibrium.lean](Papers/arxiv_2304_01134/StackelbergEquilibrium.lean) | Sec. IV-B (Eqs. (30)–(33), Theorems 4–5) | Gaslighter value functions `leaderContinuationW`, `leaderFeedbackW`, `leaderCausalW`, `responseSet`, `IsFeedbackEpsStackelberg`, `IsFeedbackPolicyEpsStackelberg`, and amended Theorem 5 bounds (`gaslighterCost_ge_of_unchanged_control`, `gaslighterInfoCost_ge_of_ess`) |
| [WitnessesAndErrata.lean](Papers/arxiv_2304_01134/WitnessesAndErrata.lean) | Sec. III–IV | Non-degenerate 1D Cauchy and Uniform witnesses and compiling counterexamples for all 4 source discrepancies |
| [EquilibriumWitnesses.lean](Papers/arxiv_2304_01134/EquilibriumWitnesses.lean) | Sec. IV-B | Non-degenerate 1D benchmark control systems witnessing `IsFeedbackEpsStackelberg` and `IsFeedbackPolicyEpsStackelberg` |
