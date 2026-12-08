# Formalization of `arXiv:2310.09936v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of Álvaro Castañeda and Fernanda Torres,
*A nonautonomous $C^r-$topological equivalence involving contractions and unbounded nonlinearities*
(`arXiv:2310.09936v1`), verified solely under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero `sorry`s.

**Scope and proof architecture:** Every compiled main theorem in the paper — **Theorem 3.6**
(`theorem_3_6`), **Theorem 4.2** (`theorem_4_2`), and **Theorem 5.2** (`theorem_5_2`), together
with sharp variants without **(P4)** or **(N)** (`theorem_3_6_general`, `theorem_4_2_general`,
`theorem_5_2_general`) and non-vacuous model instantiations on $\mathbb{R}^n$ ($n \ge 1$,
$r \ge 1$) — is **formally proved**. Key **Lemma 3.3** (Section 3, `main.tex:359-366`), the
uniform-in-time continuity assertion in the proof of **Lemma 3.5** (Section 3,
`main.tex:553, 598-602`), and the claim that the paper's constructed Palmer--Lin maps $(H, G)$
witness **Definitions 3.1, 4.1, and 5.1** are **formally refuted** under all standing and local
hypotheses of the paper (on a concrete non-degenerate system on $\mathbb{R}^n$ for every $n \ge 1$
and $r \ge 1$). Because the theorems themselves remain true, the formalization proves **Theorem 3.6**
and **Theorem 4.2** via shift reduction to $f_0(t, 0) = 0$, whole-line flow extensions, and smooth
$L^{2m}$ Lyapunov crossing-time homeomorphisms `(crossH, crossG)`, and proves **Theorem 5.2** by
establishing $C^1$ regularity of `(crossH 0, crossG 0)` and lifting to a $C^r$-continuous
topological equivalence via Whitney $C^\infty$ diffeomorphism approximation; see
[Formalization Notes](#formalization-notes).

## Module Map

- [`Papers/arxiv_2310_09936/`](Papers/arxiv_2310_09936/): root export module exporting the
  core definitions, Sections 2--3, counterexamples, and headline Theorems 3.6, 4.2, and 5.2.
- [`Defs.lean`](Papers/arxiv_2310_09936/Defs.lean): Euclidean state space `Vec n := EuclideanSpace ℝ (Fin n)`, continuous
  linear operators `LinOp n`, transition matrix `IsTransitionMatrix`, uniform bound (2.3)
  `IsUniformlyBoundedMatrix`, nonlinear flow `IsNonlinearFlow`, standing hypotheses
  `SatisfiesP1`--`SatisfiesP5` and `SatisfiesN`, Remark 2.1 (`remark_2_1_exponentialDichotomy_id`),
  Definitions 3.1, 4.1, and 5.1, Picard iterates `zStarIter`, `wStar`, `mapG`, `theta0`, and `theta`.
- [`Section2.lean`](Papers/arxiv_2310_09936/Section2.lean): variation of constants (`variation_of_constants`), Duhamel
  differentiation (`hasDerivWithinAt_duhamelIntegral`), exponential decay bound
  (`norm_duhamelIntegral_le`), Volterra contraction (`volterraOp`, `contractingWith_volterraOp`),
  Proposition 2.2 (`proposition_2_2`), Remark 2.3 (`remark_2_3_nonlinear_sol_bounded`), sharp
  repaired Proposition 2.4 (`proposition_2_4_repaired_gronwall`,
  `proposition_2_4_repaired_p1_upper`, `proposition_2_4_repaired_p1_lower`), and Corollary 2.5
  (`corollary_2_5`, `corollary_2_5_zero`, `linearSol_bounded_on_Ici`).
- [`Section3.lean`](Papers/arxiv_2310_09936/Section3.lean): contraction operator `gammaOp` and fixed point `zStar` with
  uniform Picard convergence (`zStarIter_tendsto_zStar_uniform`), Remark 3.2
  (`remark_3_2_zStarIter_zero_ode`, `remark_3_2_zStarIter_succ_ode`), Palmer--Lin maps `mapH` and
  `mapG`, closed-form identities `mapG_eq_phi_y0` and `mapH_eq_y_phi0`, conjugacy and inversion
  theorems (`mapG_conjugacy`, `mapH_conjugacy`, `mapG_mapH`, `mapH_mapG`, `mapH_mapsSolutions`,
  `mapG_mapsSolutions`), fixed-time Lipschitz estimates (`mapG_lipschitz_fixed_time`,
  `mapH_lipschitz_fixed_time`), spatial homeomorphism property
  (`mapH_mapG_spatialHomeomorphismPair`), joint continuity on $\mathbb{R}^+ \times \mathbb{R}^n$
  (`mapH_mapG_continuousOn`), Lemma 3.4 (`lemma_3_4_zStarIter_bounded`), and fixed-time Lemma 3.5
  (`lemma_3_5_zStarIter_lipschitz_fixed_time`,
  `lemma_3_5_zStarIter_uniformContinuous_fixed_time`).
- [`Counterexamples.lean`](Papers/arxiv_2310_09936/Counterexamples.lean): concrete model system $A(t) = -2 I_n$,
  $f(t, y) = y$ on `Vec n` ($n > 0$), joint non-vacuity (`joint_standing_hypotheses_nonvacuous`),
  Section 2 counterexamples (`disproof_proposition_2_4_upper_literal`,
  `disproof_proposition_2_4_lower_literal`,
  `disproof_proposition_2_2_uniqueness_without_initial_zero`), and the negated claims in
  [Formalization Notes](#formalization-notes).
- [`ShiftReduction.lean`](Papers/arxiv_2310_09936/ShiftReduction.lean): bounded continuous solution `exists_bounded_sol_from_zero`,
  shifted nonlinearity `shiftedF`, hypothesis preservation, and equivalence transfer lemmas.
- [`FlowExtension.lean`](Papers/arxiv_2310_09936/FlowExtension.lean) and [`YFlowBounds.lean`](Papers/arxiv_2310_09936/YFlowBounds.lean): whole-line
  linear and nonlinear flow extensions (`extA`, `extF`, `phiExt`, `yFlow`) and exponential bounds.
- [`FlowUniqueness.lean`](Papers/arxiv_2310_09936/FlowUniqueness.lean), [`FlowConjugacy.lean`](Papers/arxiv_2310_09936/FlowConjugacy.lean), and
  [`FlowConjugacyNonlin.lean`](Papers/arxiv_2310_09936/FlowConjugacyNonlin.lean): half-line uniqueness and abstract
  flow-conjugacy solution mapping.
- [`LyapunovNorm.lean`](Papers/arxiv_2310_09936/LyapunovNorm.lean), [`LyapunovDeriv.lean`](Papers/arxiv_2310_09936/LyapunovDeriv.lean),
  [`LyapunovDecay.lean`](Papers/arxiv_2310_09936/LyapunovDecay.lean), and [`LyapunovCrossing.lean`](Papers/arxiv_2310_09936/LyapunovCrossing.lean):
  smooth $L^{2m}$ Lyapunov norm `lyapJ`, differentiation, exponential decay, and crossing times
  `tauX` and `tauY`.
- [`CrossingBounds.lean`](Papers/arxiv_2310_09936/CrossingBounds.lean), [`CrossingMaps.lean`](Papers/arxiv_2310_09936/CrossingMaps.lean),
  [`CrossingAsymptotics.lean`](Papers/arxiv_2310_09936/CrossingAsymptotics.lean),
  [`CrossingLipschitz.lean`](Papers/arxiv_2310_09936/CrossingLipschitz.lean),
  [`CrossingUnifCont.lean`](Papers/arxiv_2310_09936/CrossingUnifCont.lean),
  [`CrossingZeroLip.lean`](Papers/arxiv_2310_09936/CrossingZeroLip.lean),
  [`CrossingContinuity.lean`](Papers/arxiv_2310_09936/CrossingContinuity.lean), and
  [`CrossingConjugacy.lean`](Papers/arxiv_2310_09936/CrossingConjugacy.lean): crossing homeomorphisms `crossH` and
  `crossG`, inversion, uniform-in-time continuity, coercivity, joint continuity, and conjugacy.
- [`LyapunovEquivalence.lean`](Papers/arxiv_2310_09936/LyapunovEquivalence.lean): `crossG_isRPlusContinuouslyTopologicallyEquivalent`,
  **Theorem 3.6** (`theorem_3_6`, `theorem_3_6_general`), and **Theorem 4.2** (`theorem_4_2`,
  `theorem_4_2_general`).
- [`FlowRegularity.lean`](Papers/arxiv_2310_09936/FlowRegularity.lean),
  [`FlowInverseRegularity.lean`](Papers/arxiv_2310_09936/FlowInverseRegularity.lean),
  [`LyapunovRegularity.lean`](Papers/arxiv_2310_09936/LyapunovRegularity.lean), and
  [`CrossingDiffeo.lean`](Papers/arxiv_2310_09936/CrossingDiffeo.lean): forward/backward flow $C^r$ regularity and global
  $C^1$ regularity of `crossG 0` and `crossH 0`.
- [`WhitneySmoothing.lean`](Papers/arxiv_2310_09936/WhitneySmoothing.lean) and
  [`SmoothConjugacy.lean`](Papers/arxiv_2310_09936/SmoothConjugacy.lean): Whitney $C^\infty$ diffeomorphism approximation
  (`exists_smooth_diffeo_approx`) and $C^r$ smooth conjugacy lifting
  (`exists_isCr_of_contDiff_one_equiv`).
- [`Section5.lean`](Papers/arxiv_2310_09936/Section5.lean): **Theorem 5.2** (`theorem_5_2`, `theorem_5_2_general`) and
  non-vacuous model system witnesses (`model_areRPlusTopologicallyEquivalent`,
  `model_areRPlusContinuouslyTopologicallyEquivalent`, `model_areCrContinuouslyTopologicallyEquivalent`).
- [Formalization Notes](#formalization-notes): detailed log of mathematical discrepancies with
  compiled `.tex` line citations and formal Lean 4 witnesses.

## Source & Attribution

- **Title**: *A nonautonomous $C^r-$topological equivalence involving contractions and unbounded nonlinearities*
- **Author(s)**: Álvaro Castañeda, Fernanda Torres
- **Copyright**: Copyright © 2023 Álvaro Castañeda, Fernanda Torres (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.09936 (`arXiv:2310.09936v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

This document records mathematical discrepancies identified in Álvaro Castañeda and Fernanda Torres,
*A nonautonomous $C^r-$topological equivalence involving contractions and unbounded nonlinearities*
(`arXiv:2310.09936v1`, `main.tex`), all verified in Lean 4 solely
under standard Lean axioms, retaining every standing and local hypothesis `(2.3)`, **(P1)--(P5)**
(for any $r \ge 1$), **(N)**, and $K \gamma < \alpha$, whose joint non-vacuity on $\mathbb{R}^n$
($n \ge 1$) is proved in `Papers.arxiv_2310_09936.joint_standing_hypotheses_nonvacuous`.

**Downstream results not formalized:** None (Theorems 3.6, 4.2, and 5.2 hold generally and are all
formally proved in `LyapunovEquivalence.lean` and `Section5.lean`; only Lemma 3.3, the
uniform-in-time step of Lemma 3.5, and the specific Palmer--Lin maps $(H, G)$ are negated). All
sound portions of Section 3 and Section 4 for the Palmer--Lin maps (Picard convergence, Remark 3.2,
conjugacy, spatial homeomorphisms, joint continuity on $\mathbb{R}^+ \times \mathbb{R}^n$,
Lemma 3.4, and fixed-time Lemma 3.5) are proved in `Papers/arxiv_2310_09936/Section3.lean`.

---

### 1. Lemma 3.3 (Section 3, `main.tex:359-366`)

**Compiled claim (`main.tex:359-366`, `arXiv:2310.09936v1`):** Under **(P1)--(P4)**, **(N)**, and
$K \gamma < \alpha$, the solutions of (3.3), (3.5), and (3.7) satisfy:
- (i) $|z^*(t; (t, \xi))| \to +\infty$ and $|z_j^*(t; (t, \xi))| \to +\infty$ as $|\xi| \to +\infty$,
  uniformly with respect to $t \in \mathbb{R}^+$;
- (ii) $|w^*(t; (t, \eta))| \to +\infty$ as $|\eta| \to +\infty$, uniformly with respect to
  $t \in \mathbb{R}^+$.

**Why the claim is false:**
1. At $t = 0$, the defining integrals (3.2), (3.5), and of $w^*$ (`main.tex:318`; IVP (3.7)) vanish identically:
   $z^*(0; (0, \xi)) = z_j^*(0; (0, \xi)) = w^*(0; (0, \eta)) = 0$ for all $\xi, \eta \in \mathbb{R}^n$,
   so uniform coercivity over $t \in \mathbb{R}^+$ fails for every system.
2. Even when $t$ is restricted to strictly positive times $t \in (0, +\infty)$, uniform coercivity
   still fails. On the concrete autonomous system on $\mathbb{R}^n$ ($n \ge 1$) given by
   $A(t) = -2 I_n$ and $f(t, y) = y$, with transition matrix $\Phi(t, s) = e^{-2(t-s)} I_n$ and
   nonlinear flow $y(t, \tau, \eta) = e^{-(t-\tau)} \eta$:
   - Every standing and local hypothesis holds jointly (`joint_standing_hypotheses_nonvacuous`):
     (2.3) with $M = 2 > 1$, **(P1)** with $K = 1 \ge 1$ and $\alpha = 2 > 0$, **(P2)** with
     $\gamma = 1$, **(P3)** with $\mu = 0$, **(P4)**, **(P5)** for every $r \ge 1$, **(N)**, and
     $K \gamma = 1 < 2 = \alpha$.
   - The exact solutions are
     $$z^*(t; (t, \xi)) = (e^t - 1)\xi, \qquad z_j^*(t; (t, \xi)) = \left(\sum_{k=1}^{j+1} \frac{t^k}{k!}\right)\xi, \qquad w^*(t; (t, \eta)) = -(1 - e^{-t})\eta.$$
   - As $t \to 0^+$, all three prefactors vanish, so neither $|z^*(t; (t, \xi))|$,
     $|z_j^*(t; (t, \xi))|$, nor $|w^*(t; (t, \eta))|$ is uniformly coercive over $t > 0$.

**Formal disproofs:**
- `Papers.arxiv_2310_09936.joint_standing_hypotheses_nonvacuous`
- `Papers.arxiv_2310_09936.disproof_lemma_3_3_part_i`
- `Papers.arxiv_2310_09936.disproof_lemma_3_3_part_i_pos_time`
- `Papers.arxiv_2310_09936.disproof_lemma_3_3_part_ii`
- `Papers.arxiv_2310_09936.disproof_lemma_3_3_part_ii_pos_time`

---

### 2. Uniform-in-Time Continuity in the Proof of Lemma 3.5 (Section 3, `main.tex:490-605`)

**Compiled claim (`main.tex:490-492`, proof `main.tex:551-603`, `arXiv:2310.09936v1`):**
Lemma 3.5 states that under **(P1)--(P2)**, for any $j \in \mathbb{N}_0$, $z_j^*(t; (t, \xi))$ is
uniformly continuous with respect to $\xi$. While this holds for each **fixed** $t \ge 0$
(proved in `Papers.arxiv_2310_09936.lemma_3_5_zStarIter_uniformContinuous_fixed_time` and
`Papers.arxiv_2310_09936.lemma_3_5_zStarIter_lipschitz_fixed_time`), the inductive hypothesis
(`main.tex:553`) and conclusion (`main.tex:598-602`) assert uniform continuity in $\xi$ **uniformly
for all $t \ge 0$**. The proof defines $\omega = \omega_\xi + \omega_{\overline{\xi}}$ with
$\omega_\xi = \sup_{s \in \mathbb{R}^+} |x(s, t, \xi) + z_j^*(s; (t, \xi))|$ (`main.tex:512`),
which depends on $t$, $\xi$, and $\overline{\xi}$ rather than being a uniform constant, causing
$L^*(\varepsilon)$ and $\Theta_0^*$ to depend on $t$, $\xi$, and $\overline{\xi}$.

**Why the uniform-in-time claim is false:** On the same model system $A(t) = -2 I_n$,
$f(t, y) = y$, $z_j^*(t; (t, \xi)) = \left(\sum_{k=1}^{j+1} \frac{t^k}{k!}\right)\xi$, whose
spatial Lipschitz constant grows without bound as $t \to +\infty$, refuting uniform-in-$t$
continuity at $\xi = 0$ for every $j \in \mathbb{N}$.

**Formal disproof:**
- `Papers.arxiv_2310_09936.disproof_lemma_3_5_uniform_in_time`

---

### 3. Failure of the Constructed Palmer--Lin Maps $(H, G)$ for Definitions 3.1, 4.1, and 5.1 (`main.tex:247-340, 611-997`)

**Compiled claim (`main.tex:345, 611-744, 770-863, 884-997`, `arXiv:2310.09936v1`):**
The proofs of Theorem 3.6 (Section 3, `main.tex:611-744`), Theorem 4.2 (Section 4,
`main.tex:770-863`), and Theorem 5.2 (Section 5, `main.tex:884-997`) rely on the explicit
Palmer--Lin maps $H(t, \xi) = \xi + z^*(t; (t, \xi))$ (3.1) and
$G(t, \eta) = \eta + w^*(t; (t, \eta))$ (3.6), invoking Lemma 3.3 for condition (iii) of
Definition 3.1 (`main.tex:625-627`), a uniform-in-time constant $\beta$ for condition (ii) of $G$
(`main.tex:642-722`), and the uniform-in-time version of Lemma 3.5 for condition (ii) of $H$
(`main.tex:724-741`).

**Why the construction fails:** On the model system $A(t) = -2 I_n$, $f(t, y) = y$ (which satisfies
every hypothesis (2.3), **(P1)--(P5)** for all $r \ge 1$, **(N)**, and $K \gamma < \alpha$), the
unique bounded continuous solution of (3.2) yields the closed-form maps
$$H(t, \xi) = e^t \xi, \qquad G(t, \eta) = e^{-t} \eta.$$
Although $(H, G)$ satisfies Definition 3.1 (i) and (iv) and Definition 4.1 (v) (proved generally
in `Section3.lean`), it violates:
- Definition 3.1 (ii) for $H$: $|H(t, \xi) - H(t, 0)| = e^t |\xi| \to +\infty$ as $t \to +\infty$
  for any $\xi \neq 0$;
- Definition 3.1 (iii) for $G$: $|G(t, \eta)| = e^{-t} |\eta| \to 0$ as $t \to +\infty$ for any
  fixed $\eta$.

Consequently, the constructed pair $(H, G)$ fails Definitions 3.1, 4.1, and 5.1, and Theorems 3.6,
4.2, and 5.2 cannot be proved via the paper's Palmer--Lin construction. All three main theorems
remain true and are proved in `LyapunovEquivalence.lean` and `Section5.lean` by constructing
smooth $L^{2m}$ Lyapunov crossing-time equivalences `(crossH, crossG)` after shifting to
$f_0(t, 0) = 0$ and lifting $C^1$-at-zero regularity via Whitney $C^\infty$ diffeomorphism
approximation.

**Formal disproof:**
- `Papers.arxiv_2310_09936.disproof_palmer_lin_maps_top_equiv`

---

### 4. Repairable Discrepancies in Section 2

#### 4a. Inverted Exponent Signs in Proposition 2.4 (Section 2, `main.tex:201-207`)

**Compiled claim (`main.tex:205`, `arXiv:2310.09936v1`):**
$$\frac{1}{K}|\eta - \overline{\eta}| e^{(-\alpha(t-s) + K \gamma_h |t-s|)} \le |y(t, s, \eta) - y(t, s, \overline{\eta})| \le K|\eta - \overline{\eta}| e^{(\alpha(t-s) - K \gamma_h |t-s|)}.$$

**Discrepancy:** Both exponents have inverted signs:
- For $A(t) = -2 I_n$, $h(t, y) = y$ ($\gamma_h = 1$, $K = 1$, $\alpha = 2$), at $t = 0, s = 1$,
  $|y(0, 1, e_0)| = e$, whereas the stated upper bound is $e^{-3}$ (false).
- For $A(t) = -2 I_n$, $h(t, y) = -y$ ($\gamma_h = 1$, $K = 1$, $\alpha = 2$), at $t = 1, s = 0$,
  $|y(1, 0, e_0)| = e^{-3}$, whereas the stated lower bound is $e^{-1}$ (false).

**Counterexamples and sharp repairs:**
- Disproofs: `Papers.arxiv_2310_09936.disproof_proposition_2_4_upper_literal`,
  `Papers.arxiv_2310_09936.disproof_proposition_2_4_lower_literal`.
- Repairs: `Papers.arxiv_2310_09936.proposition_2_4_repaired_gronwall` (two-sided Grönwall
  comparison with exponent $\pm(M + \gamma_h)|t - s|$ for all $t, s \ge 0$),
  `Papers.arxiv_2310_09936.proposition_2_4_repaired_p1_upper` (forward bound for $t \ge s \ge 0$
  with exponent $(-\alpha + K \gamma_h)(t - s)$), and
  `Papers.arxiv_2310_09936.proposition_2_4_repaired_p1_lower` (backward bound for $0 \le t \le s$
  with exponent $(-\alpha + K \gamma_h)(t - s)$).

#### 4b. Uniqueness Wording in Proposition 2.2 (Section 2, `main.tex:166-189`)

**Compiled claim (`main.tex:180-188`, `arXiv:2310.09936v1`):** For any fixed $\eta \in \mathcal{B}$,
system (2.4) "has a unique bounded solution $X(t, \eta)$ given by
$X(t, \eta) = \int_0^t \Phi(t, s) g(s, X(s, \eta), \eta)\,ds$."

**Discrepancy:** On $\mathbb{R}^+$, every initial condition $x(0) = x_0 \in \mathbb{R}^n$ produces
a bounded solution of (2.4) (as Remark 2.3 itself observes at `main.tex:195-197`). Uniqueness holds
specifically among bounded solutions satisfying the Volterra integral equation
$X(t, \eta) = \int_0^t \Phi(t, s) g(s, X(s, \eta), \eta)\,ds$ (equivalently, with initial condition
$X(0, \eta) = 0$).

**Counterexample and repair:**
- Disproof of global ODE uniqueness without $X(0, \eta) = 0$:
  `Papers.arxiv_2310_09936.disproof_proposition_2_2_uniqueness_without_initial_zero`.
- Repaired statement: `Papers.arxiv_2310_09936.proposition_2_2`.

---

### 5. Minor Variable Typo in Remark 3.2 (Section 3, `main.tex:280-303`)

In `main.tex:284, 291, 298`, the differential equations for $r \mapsto z_l^*(r; (t, \xi))$ print
$A(t)z + f(t, x(r, t, \xi) + \cdots)$ instead of $A(r)z + f(r, x(r, t, \xi) + \cdots)$. The
formalized statements `remark_3_2_zStarIter_zero_ode` and `remark_3_2_zStarIter_succ_ode` use the
intended integration variable $r$.
