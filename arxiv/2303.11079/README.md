# Differentially Private Algorithms for Synthetic Power System Datasets (`arXiv:2303.11079v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, sensitivity bounds, post-processing
optimization formulations, and differential privacy guarantees of Dvorkin and Botterud
(`arXiv:2303.11079v1`).

## Formalization Notes

The notes below record two minor repairable statement discrepancies identified during the Lean 4
formalization of:

> Vladimir Dvorkin and Audun Botterud,
> *"Differentially Private Algorithms for Synthetic Power System Datasets"*,
> `arXiv:2303.11079v1` (2023), https://arxiv.org/abs/2303.11079.

---

### 1. Unsquared vs. Squared Euclidean Norms in the Ridge Regression Objective (Section III, Equations (2) and (3c))

- **Compiled source location (`arXiv:2303.11079v1`)**:
  Section III, Equation (2) and Algorithm 1, Equation (3c), compared with Equation (4a) and
  Appendix A (Equations (9b) and (10d)).
- **Description of discrepancy**:
  In Equation (2) and Equation (3c), the downstream ridge regression problem is printed with
  unsquared Euclidean norms:
  $$\min_{\beta \in \mathbb{R}^p} \|X\beta - y\| + \lambda \|\beta\|.$$
  Subsequently, in Equation (4a) ("where the linear constraint (4a) is the closed-form solution to
  regression weights on vector $\tilde{y}$") and in the proof of Lemma 1 in Appendix A
  ("from the closed-form solution to the ridged regression"), the paper substitutes the linear
  normal-equation formula
  $$\beta(y) = (X^\top X + \lambda I_p)^{-1} X^\top y.$$
  This closed-form expression is the unique global minimizer of the standard squared-$\ell_2$
  ridge regression objective $\|X\beta - y\|_2^2 + \lambda \|\beta\|_2^2$ for $\lambda > 0$, rather
  than the unsquared objective $\|X\beta - y\|_2 + \lambda \|\beta\|_2$.
- **Lean counterexample on genuine carriers**:
  In [`Papers/arxiv_2303_11079/RidgeSensitivity.lean`](Papers/arxiv_2303_11079/RidgeSensitivity.lean),
  `Papers.arxiv_2303_11079.unsquaredRidgeObj` defines the literal unsquared objective
  $\|X\beta - y\|_2 + \lambda \|\beta\|_2$, and
  `Papers.arxiv_2303_11079.not_isMinOn_unsquaredRidgeObj_ridgeEstimate` proves under standard Lean
  axioms that on $m = 1$, $p = 1$ with feature matrix $X = [1]$, normalized wind power measurement
  $y = [1/2] \in [0, 1]^1$, and regularization parameter $\lambda = 1/1000 = 10^{-3} > 0$
  (matching the paper's normalization $y \in [0, 1]^m$ and Section V.A choice $\lambda = 10^{-3}$),
  the closed-form ridge weight vector $\beta(y) = (X^\top X + \lambda I_1)^{-1} X^\top y =
  [500/1001]$ does not minimize `unsquaredRidgeObj` (yielding objective value $1/1001$ at
  $\beta(y) = [500/1001]$ versus $1/2000$ at $\beta = [1/2]$).
- **Amended statement in Lean**:
  In [`Papers/arxiv_2303_11079/RidgeSensitivity.lean`](Papers/arxiv_2303_11079/RidgeSensitivity.lean),
  `Papers.arxiv_2303_11079.isMinOn_ridgeObjective_iff` recalls
  `ProbabilityTheory.isMinOn_ridgeObjective_iff_eq_ridgeEstimate` from
  `PaperLib.Statistics.RidgeRegression.Basic` for the squared-$\ell_2$ objective
  $\|X\beta - y\|_2^2 + \lambda \|\beta\|_2^2$. All downstream sensitivity bounds (Lemma 1) and
  differential privacy guarantees (Theorem 5) hold verbatim for the closed-form operator
  $\beta(y) = (X^\top X + \lambda I_p)^{-1} X^\top y$ and residual loss
  $\ell(y) = \|X\beta(y) - y\|_2$.

---

### 2. Non-Monotonic Report-Noisy-Max Laplace Scale in Algorithm 2 Step 2 (Section IV vs. Appendix C)

- **Compiled source location (`arXiv:2303.11079v1`)**:
  Section IV, Algorithm 2 (Step 2), Section IV.A, Theorem 6, and Appendix C.
- **Description of discrepancy**:
  In Algorithm 2 Step 2 and the accompanying text in Section IV.A, the worst-case DC-OPF
  model $k^t \in \{1, \dots, m\}$ is selected via Report-Noisy-Max with Laplace scale
  $\overline{c}\alpha / \varepsilon_2$:
  $$\Delta\mathcal{C}_i = \left|\mathcal{C}_i(\overline{f}) - \mathcal{C}_i^R(\overline{\varphi}^{t-1})\right| + \mathrm{Lap}\!\left(\frac{\overline{c}\alpha}{\varepsilon_2}\right), \qquad k^t \leftarrow \arg\max_{i=1,\dots,m} \Delta\mathcal{C}_i.$$
  Theorem 6 and Appendix C claim that this selection step is $\varepsilon_2$-DP (citing
  Theorem 4, the Exponential mechanism), yielding total privacy loss
  $\varepsilon_1 + 2T\varepsilon_2$ and exact $\varepsilon$-DP under $\varepsilon_1 = \varepsilon/2$,
  $\varepsilon_2 = \varepsilon/(4T)$.

  However, for standard Report-Noisy-Max with Laplace noise (Dwork–Roth §3.3, Claim 3.9), adding
  $\mathrm{Lap}(\Delta/\varepsilon_2)$ yields $\varepsilon_2$-DP only when the score family
  $\{u_i(\cdot)\}_{i=1}^m$ is **monotonic** across neighboring inputs (all scores move in the same
  direction). Here the absolute cost deviation
  $u_i(\overline{f}) = |\mathcal{C}_i(\overline{f}) - \mathcal{C}_i^R(\overline{\varphi}^{t-1})|$
  is **non-monotonic**: even though each DC-OPF cost $\mathcal{C}_i(\overline{f})$ is antitone in
  $\overline{f}$, one model can have $\mathcal{C}_0(\overline{f}) > \mathcal{C}_0^R(\overline{\varphi}^{t-1})$
  while another model has $\mathcal{C}_1(\overline{f}) < \mathcal{C}_1^R(\overline{\varphi}^{t-1})$,
  so increasing a line limit simultaneously decreases $u_0$ by $\overline{c}\alpha$ and increases
  $u_1$ by $\overline{c}\alpha$. Without monotonicity, Report-Noisy-Max with scale
  $\mathrm{Lap}(\overline{c}\alpha / \varepsilon_2)$ is $2\varepsilon_2$-DP rather than
  $\varepsilon_2$-DP, and attaining $\varepsilon_2$-DP with Report-Noisy-Max requires scale
  $\mathrm{Lap}(2\overline{c}\alpha / \varepsilon_2)$.
- **Lean counterexample on genuine carriers**:
  In [`Papers/arxiv_2303_11079/OpfWitnesses.lean`](Papers/arxiv_2303_11079/OpfWitnesses.lean),
  `Papers.arxiv_2303_11079.radialPop` defines a connected 3-bus, 2-line radial tree DC-OPF
  population ($n = 3$, $e = 2$, $m = 2$, bus 1 reference, shared PTDF
  $F = \begin{pmatrix} 1 & 0 & 0 \\ 0 & 0 & 1 \end{pmatrix}$) satisfying every standing assumption
  of Section IV on the nonnegative line-limit domain $\mathbb{R}_{\ge 0}^2$:
  Assumption 1 (`isOpfPopulationFeasible_radialPop`), exact maximum cost coefficient
  $\overline{c} = 1$ (`maxPopulationCostCoeff_radialPop`), Assumption 2 with exact sensitivity
  $\overline{c}\alpha = \alpha$ (`hasOpfPopulationSensitivityOn_radialPop`), and any slack penalty
  $\psi \ge 1$ (including Section V.B's $\psi = 3000 \gg \overline{c}$). At
  $\overline{\varphi}^{t-1} = (10, 0)$ and $1$-adjacent line-limit vectors
  $\overline{f}_1 = (5, 50)$ and $\overline{f}_2 = (6, 50)$, the absolute cost deviations are
  $(5, 45)$ and $(4, 46)$ (`tcoScore_radialPop_left`, `tcoScore_radialPop_right`). Under standard
  Lean axioms, `Papers.arxiv_2303_11079.not_isAlphaDPOn_tcoSelectModelLiteralRnmMeasure` proves
  that the literal Step-2 Report-Noisy-Max kernel
  `tcoSelectModelLiteralRnmMeasure radialPop ψ 1 1 1 ![10, 0]` (scale $\overline{c}\alpha/\varepsilon_2 = 1$)
  is **not** $1$-DP on $\mathbb{R}_{\ge 0}^2$.
- **Amended statements in Lean**:
  In [`Papers/arxiv_2303_11079/TransmissionCapacityObfuscation.lean`](Papers/arxiv_2303_11079/TransmissionCapacityObfuscation.lean),
  Theorem 6 is formalized in all three sharp forms (all verified under standard Lean axioms and
  instantiated on `witnessPop` in [`OpfWitnesses.lean`](Papers/arxiv_2303_11079/OpfWitnesses.lean)):
  1. **Exponential Mechanism Step 2 (matching Appendix C's citation of Theorem 4)**:
     `Papers.arxiv_2303_11079.isAlphaDPOn_tcoMechanism_of_split` and
     `Papers.arxiv_2303_11079.isAlphaDP_tcoMechanism` prove exact $\varepsilon$-DP with
     $\varepsilon_1 = \varepsilon/2$, $\varepsilon_2 = \varepsilon/(4T)$.
  2. **Amended Report-Noisy-Max Step 2 with scale $\mathrm{Lap}(2\overline{c}\alpha / \varepsilon_2)$**:
     `Papers.arxiv_2303_11079.isAlphaDPOn_tcoMechanismRnm_of_split` proves exact $\varepsilon$-DP
     with the original budget split $\varepsilon_1 = \varepsilon/2$, $\varepsilon_2 = \varepsilon/(4T)$.
  3. **Literal printed Report-Noisy-Max Step 2 with scale $\mathrm{Lap}(\overline{c}\alpha / \varepsilon_2)$**:
     `Papers.arxiv_2303_11079.isAlphaDPOn_tcoMechanismLiteralRnm` proves
     $(\varepsilon_1 + 3T\varepsilon_2)$-DP, and
     `Papers.arxiv_2303_11079.isAlphaDPOn_tcoMechanismLiteralRnm_of_split` proves exact
     $\varepsilon$-DP under the adjusted split $\varepsilon_1 = \varepsilon/2$,
     $\varepsilon_2 = \varepsilon/(6T)$.

## Source & Attribution

- **Title**: Differentially Private Algorithms for Synthetic Power System Datasets
- **Author(s)**: Vladimir Dvorkin, Audun Botterud (Laboratory for Information & Decision Systems and
  MIT Energy Initiative, Massachusetts Institute of Technology)
- **Copyright**: Copyright © 2023 Vladimir Dvorkin, Audun Botterud (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2303.11079 (`arXiv:2303.11079v1`, submitted 2023-03-20)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) —
  https://creativecommons.org/licenses/by/4.0/
  (Legal Code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is licensed under CC BY 4.0 and is provided
  "as-is" without warranties or representations of any kind, as set forth in Section 5 of the
  CC BY 4.0 Legal Code (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules
  ([`Papers/arxiv_2303_11079/`](Papers/arxiv_2303_11079/) and
  `Papers/arxiv_2303_11079/*.lean`) and companion documentation (`README.md`,
  `## Formalization Notes`) are an AI-generated formalization adapted from the source preprint
  `arXiv:2303.11079v1`, translating and formalizing its mathematical definitions, algorithms,
  sensitivity bounds, and differential privacy proofs in Lean 4. No endorsement by or affiliation
  with the original authors or copyright holders is implied.

## Mathematical Scope & Verification Status

Every theorem, lemma, definition, assumption, and remark in Sections II–IV and Appendices A–C of
`arXiv:2303.11079v1`, together with the theoretical formulas of Section V (Gaussian radial basis
function feature maps, projected-Laplace baseline, and mean percentage relative sub-optimality
metric) and concrete non-vacuity witnesses, is proved in `namespace Papers.arxiv_2303_11079`
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). No external megatheorems
or open-conjecture hypotheses are used.

Two minor repairable statement discrepancies in the source preprint are documented with concrete
counterexamples and adjusted formulations in `## Formalization Notes`: (1) unsquared vs. squared Euclidean
norms in Equations (2) and (3c), and (2) the Laplace scale $\overline{c}\alpha/\varepsilon_2$ vs.
$2\overline{c}\alpha/\varepsilon_2$ (or the Exponential mechanism of Theorem 4, as cited in
Appendix C) for non-monotonic Report-Noisy-Max in Algorithm 2 Step 2. All downstream guarantees
hold cleanly under the amended formulations.

The 300-run Monte Carlo simulations on the external 1,000-record General Electric GE-2.75.103 wind
turbine dataset and the 1,000-instance IEEE 73-Bus Reliability Test System in Section V are
empirical numerical experiments; their mathematical formulas and finite-dimensional witnesses (a
$1 \times 1$ exact Step-3 argmin witness, a $2 \times 1$ ridge benchmark, a 2-bus, 2-parallel-line,
2-model DC-OPF witness, and a 3-bus, 2-line radial tree DC-OPF counterexample) are formalized in
[`WindPowerObfuscation.lean`](Papers/arxiv_2303_11079/WindPowerObfuscation.lean) and [`OpfWitnesses.lean`](Papers/arxiv_2303_11079/OpfWitnesses.lean).

## Section-to-Module Mapping

| Source Section (`arXiv:2303.11079v1`) | Lean Module | Key Declarations (`Papers.arxiv_2303_11079.*`) |
|:--- |:--- |:--- |
| Section II: Preliminaries on Differential Privacy (Definitions 1–2, Theorems 1–4, Report-Noisy-Max) | [`Preliminaries.lean`](Papers/arxiv_2303_11079/Preliminaries.lean) | `AlphaAdjacent`, `IsAlphaDPOn`, `IsAlphaDP`, `IsAlphaDP.div_measureReal_le_exp`, `IsAlphaDP.prod`, `IsAlphaDP.pi`, `IsAlphaDP.bind`, `IsAlphaDP.map`, `IsAlphaDP.bind_const`, `HasAlphaL1Sensitivity`, `HasAlphaScalarSensitivity`, `isAlphaDP_laplacePiMeasure`, `isAlphaDP_laplaceAddNoiseMeasure`, `isAlphaDP_laplaceMeasure`, `isAlphaDP_laplaceId`, `expMechanismMeasure`, `isAlphaDP_expMechanismMeasure`, `isAlphaDPOn_reportNoisyMaxMeasure` |
| Section III & Appendix A: Ridge Regression Sensitivity & Norm Discrepancy (Eq. (2), Lemma 1, Eqs. (9a)–(10e)) | [`RidgeSensitivity.lean`](Papers/arxiv_2303_11079/RidgeSensitivity.lean) | `ridgeOperator`, `ridgeLoss`, `isMinOn_ridgeObjective_iff`, `unsquaredRidgeObj`, `not_isMinOn_unsquaredRidgeObj_ridgeEstimate`, `ridgeWeightSensitivityBound`, `hasAlphaL1Sensitivity_ridgeEstimate`, `ridgeLossSensitivityBound`, `hasAlphaScalarSensitivity_ridgeLoss` |
| Section III, Section V.A & Appendix B: Wind Power Obfuscation (Algorithm 1, Eqs. (3)–(4), Theorem 5) | [`WindPowerObfuscation.lean`](Papers/arxiv_2303_11079/WindPowerObfuscation.lean) | `wpoTranscriptMeasure`, `wpoBoxSet`, `wpoReducedObj`, `exists_isMinOn_wpoReducedObj`, `wpoMechanism`, `isAlphaDP_wpoMechanism`, `isAlphaDP_wpoMechanism_exact`, `wpoPost1D`, `measurable_wpoPost1D`, `isMinOn_wpoReducedObj_wpoPost1D`, `isAlphaDP_wpoMechanism_wpoPost1D`, `gaussianRbfDesignMatrix`, `isAlphaDP_projectedLaplace`, `isAlphaDP_wpoMechanism_exampleDesignMatrix` |
| Section IV: DC-OPF & Relaxed DC-OPF Foundations (Eqs. (5)–(6), Assumptions 1–2) | [`DcOpf.lean`](Papers/arxiv_2303_11079/DcOpf.lean) | `DcOpfModel`, `maxPopulationCostCoeff`, `dcOpfFeasibleSet`, `dcOpfCost`, `exists_isMinOn_dcOpfFeasibleSet`, `IsOpfPopulationFeasible`, `HasOpfPopulationSensitivityOn`, `relaxedDcOpfFeasibleSet`, `relaxedDcOpfCost`, `exists_isMinOn_relaxedDcOpfFeasibleSet`, `abs_relaxedDcOpfCost_sub_le`, `measurable_relaxedDcOpfCost` |
| Section IV, Section V.B & Appendix C: Transmission Capacity Obfuscation (Algorithm 2, Eq. (7), Theorem 6, Remark 1, Eq. (8)) | [`TransmissionCapacityObfuscation.lean`](Papers/arxiv_2303_11079/TransmissionCapacityObfuscation.lean) | `tcoScore`, `tcoSelectModelExpMeasure`, `tcoSelectModelRnmMeasure`, `tcoSelectModelLiteralRnmMeasure`, `tcoWorstCostMeasure`, `tcoBilevelFeasible`, `tcoBilevelObj`, `tcoMechanism`, `isAlphaDPOn_tcoMechanism_of_split`, `isAlphaDP_tcoMechanism`, `tcoMechanismRnm`, `isAlphaDPOn_tcoMechanismRnm_of_split`, `tcoMechanismLiteralRnm`, `isAlphaDPOn_tcoMechanismLiteralRnm_of_split`, `isAlphaDPOn_tcoNoisyScoreMeasure`, `meanRelativeSuboptimality` |
| Section IV & Note 2 Witnesses | [`OpfWitnesses.lean`](Papers/arxiv_2303_11079/OpfWitnesses.lean) | `witnessPop`, `isOpfPopulationFeasible_witnessPop`, `maxPopulationCostCoeff_witnessPop`, `hasOpfPopulationSensitivityOn_witnessPop`, `isAlphaDPOn_tcoMechanism_witness`, `radialPop`, `isOpfPopulationFeasible_radialPop`, `maxPopulationCostCoeff_radialPop`, `hasOpfPopulationSensitivityOn_radialPop`, `not_isAlphaDPOn_tcoSelectModelLiteralRnmMeasure` |
| Umbrella Re-export | [`Papers/arxiv_2303_11079/`](Papers/arxiv_2303_11079/) | Re-exports all six submodules |
