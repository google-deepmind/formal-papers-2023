# Nonstandard Finite Difference Methods Preserving General Quadratic Lyapunov Functions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Manh Tuan Hoang, *"Nonstandard finite difference methods preserving general quadratic Lyapunov functions"*, `arXiv:2312.01471v1` (`HoangMT_NSFD_LyapunovFunctions.tex`).

## Formalization Notes

Source: Manh Tuan Hoang, *"Nonstandard finite difference methods preserving general quadratic Lyapunov functions"*, `arXiv:2312.01471v1` (`HoangMT_NSFD_LyapunovFunctions.tex`).

### 1. Exponent typo in the Section 3 formula for $\tau_L(y)$ (`HoangMT_NSFD_LyapunovFunctions.tex:327`)

#### Note

In Section 3, the planar cubic test system is defined at lines 302–308 and 318–320 by

$$f_1(y_1, y_2) = -A y_1^3 + B y_2, \qquad f_2(y_1, y_2) = -C y_1 - D y_2^3,$$

with quadratic Lyapunov function $V(y_1, y_2) = \alpha_1 y_1^2 + \alpha_2 y_2^2$ ($\alpha_1 = \frac{C}{B} \alpha_2$) and Lie derivative $\dot{V}(y_1, y_2) = -2\alpha_1 A y_1^4 - 2\alpha_2 D y_2^4$ (line 322). Substituting into the general threshold formula $\tau_L(y) = -\frac{\sum_{i=1}^n \alpha_i (f_i(y))^2}{\dot{V}_{\mathrm{QLF}}(y)}$ from Theorem 2.1 (Eq. (2.6), line 204) gives

$$\tau_L(y_1, y_2) = \frac{\alpha_1(-A y_1^3 + B y_2)^2 + \alpha_2(-C y_1 - D y_2^3)^2}{2 A \alpha_1 y_1^4 + 2 D \alpha_2 y_2^4}.$$

However, the unnumbered display at `HoangMT_NSFD_LyapunovFunctions.tex:327` prints `-C y_1^4 - D y_2^4` inside the second squared numerator term:

$$\tau_{L,\text{typo}}(y_1, y_2) = \frac{\alpha_1(-A y_1^3 + B y_2)^2 + \alpha_2(-C y_1^4 - D y_2^4)^2}{2 A \alpha_1 y_1^4 + 2 D \alpha_2 y_2^4}.$$

#### Counterexample Witness

With the paper's benchmark parameters $(A, B, C, D) = (0.16, 1, 1, 0.1)$, $\alpha_1 = \alpha_2 = 1$, and state $y = (0.5, 0) \neq (0, 0)$:

- The printed expression evaluates to $\tau_{L,\text{typo}}(0.5, 0) = 0.2153125$, whereas the true threshold is $\tau_L(0.5, 0) = 12.52$.
- Using the paper's additive choice $\tau_{\text{typo}}(y) = \tau_{L,\text{typo}}(y) + 0.001$ with $\phi(\Delta t) = \Delta t$ and step size $\Delta t = 1.0$ yields $\Delta V(y) = V(y^1) - V(y) > 0$, so discrete Lyapunov preservation fails.

In [`Examples.lean`](Papers/arxiv_2312_01471/Examples.lean), these facts are verified strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- `Papers.arxiv_2312_01471.cubicTestTauLTypo_lt_tauL_witness`
- `Papers.arxiv_2312_01471.cubicTestTauLTypo_not_preserves`

#### Formalization

Replacing `(-C y_1^4 - D y_2^4)^2` with `(-C y_1 - D y_2^3)^2` restores exact agreement with Theorem 2.1 (Eq. (2.6)), formalized in `Papers.arxiv_2312_01471.tauL_cubicTestField_eq`, and all downstream Section 3 results (`preservesDiscreteLyapunov_nsfd_cubicTestField`, `nsfd_discreteGAS_cubicTestField`, and `nsfd_cubicTestField_benchmark`) hold unconditionally for all step sizes $\Delta t > 0$.

## Source & Attribution

- **Title**: *Nonstandard finite difference methods preserving general quadratic Lyapunov functions*
- **Author(s)**: Manh Tuan Hoang
- **Copyright**: Copyright © 2023 Manh Tuan Hoang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.01471 (`arXiv:2312.01471v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All mathematical theorems, algebraic identities, stability and dynamic-consistency criteria, convergence bounds, positivity characterizations, benchmark comparisons, and joint witnesses in Sections 1–4 of `arXiv:2312.01471v1` are formalized and verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and zero `sorry`.

- **Section 3 numerical figures**: The `.eps` trajectory plots (`fig1a.eps`–`fig9.eps`, $0 \le t \le 1000$) referenced in Section 3 are not included in the source tarball. Their mathematical claims are captured via universal all-step-size Lyapunov preservation and discrete global asymptotic stability theorems (`nsfd_cubicTestField_benchmark`, covering $\Delta t \in \{1, 0.8, 0.001\}$ and all $\Delta t > 0$), exact rational step-0 counterexamples showing that Forward Euler (`forwardEulerStep_cubicTestField_not_preserves`) and explicit trapezoidal RK2 (`heunStep_cubicTestField_not_preserves`) fail to preserve the quadratic Lyapunov function at $(A, B, C, D) = (0.16, 1, 1, 0.1)$, $y_0 = (0.5, 0.01)$, $\Delta t = 0.8$, and formal ODE global asymptotic stability (`isGloballyAsymptoticallyStable_cubicTestField`).
- **Minor source discrepancy repaired**: An exponent typo in the Section 3 display for $\tau_L(y)$ (`HoangMT_NSFD_LyapunovFunctions.tex:327`) is documented in `## Formalization Notes`, refuted by `Papers.arxiv_2312_01471.cubicTestTauLTypo_lt_tauL_witness` and `Papers.arxiv_2312_01471.cubicTestTauLTypo_not_preserves`, and repaired in `Papers.arxiv_2312_01471.tauL_cubicTestField_eq`.
- **Section 5**: Lists open problems (Volterra-type Lyapunov functions, higher-order Lyapunov-preserving NSFD schemes, and fractional-order systems) rather than claimed theorems.

## Module Map

### Paper Modules (`namespace Papers.arxiv_2312_01471`)

| Module | Contents | Source Correspondence |
|:--- |:--- |:--- |
| [`Papers/arxiv_2312_01471/`](Papers/arxiv_2312_01471/) | Umbrella re-export of all paper modules | Full paper |
| [`Defs.lean`](Papers/arxiv_2312_01471/Defs.lean) | `IsEquilibrium`, `quadLyapunov`, `quadLyapunovDeriv`, `discreteLyapunovDiff`, `PreservesDiscreteLyapunov`, `nsfdRhsApprox`, `IsNsfdImplicitStep`, `nsfdStep`, `nsfdTrajectory`, `tauL`, `tauStar`, `tauStarMax` | Eq. (1.1), (1.3)–(1.5), (2.1)–(2.6), (4.1), (4.3) |
| [`LyapunovPreservation.lean`](Papers/arxiv_2312_01471/LyapunovPreservation.lean) | Barbashin–Krasovskii GAS (`barbashinKrasovskii_zero`, `barbashinKrasovskii_eq`), variation identities, unconditional Lyapunov preservation (`preservesDiscreteLyapunov_nsfdStep`), discrete GAS (`nsfd_discreteGAS_of_continuous`, `nsfd_discreteGAS_of_bddAbove_compact`), additive weights (`tauL_add_nonneg_ge`), well-definedness (`nsfd_wellDefined`), local truncation & order-one convergence (`nsfdTrajectory_global_convergence_order_one`) | Theorem 1.1 (`Lyapunov1`), Eq. (2.7)–(2.8), Theorem 2.1 (`MainTheorem1`), Remark 2.2, Remark 2.3 (`remark2new`) |
| [`Positivity.lean`](Papers/arxiv_2312_01471/Positivity.lean) | Inward orthant boundary characterization (`isPositivelyInvariant_nonnegOrthant_iff`), coordinatewise positivity criterion, explicit and implicit orthant invariance (`nsfdTrajectory_mem_nonnegOrthant_of_isPositivelyInvariant`, `mem_nonnegOrthant_of_isNsfdImplicitStep_of_tauStar_le`), sharpness below $\tau_i^*$ (`exists_pos_step_nsfdStep_coord_neg_of_lt_tauStar`), two-compartment Markov witness | Eq. (4.1)–(4.2), Theorem 4.1 (`MainTheorem2`), Eq. (4.3)–(4.4) |
| [`Examples.lean`](Papers/arxiv_2312_01471/Examples.lean) | Combined Lyapunov–positivity–GAS theorems (`nsfd_preserves_lyapunov_positivity_and_gas_of_isPositivelyInvariant_bddAbove`), Section 3 planar cubic system (`cubicTestField`, `tauL_cubicTestField_eq`, `nsfd_cubicTestField_benchmark`), Euler/RK2 non-preservation counterexamples, Section 3 numerator-typo counterexample (`cubicTestTauLTypo_not_preserves`), and coupled 2D interior-equilibrium joint witness (`coupledMetzlerField_joint_witness`) | Remark 4.2 (`remark2`), Section 3 (`sec3`, Eq. (3.1)–(3.2)) |

### Companion Library Modules (`PaperLib/`)

- [`PaperLib/Analysis/ODE/BarbashinKrasovskii.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/ODE/BarbashinKrasovskii.lean): Continuous-time Barbashin–Krasovskii global asymptotic stability on proper normed spaces, global ODE forward existence from radially unbounded Lyapunov functions, and Bouligand–Nagumo nonnegative-orthant invariance characterization.
- [`PaperLib/Dynamics/DifferenceEquation/DiscreteLyapunov.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Dynamics/DifferenceEquation/DiscreteLyapunov.lean): Discrete-time direct Lyapunov stability and Barbashin–Krasovskii global asymptotic stability theorems (both continuous-map and compact-dissipation formulations).

## Building & Checking

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2312_01471'
lake exe axioms --module 'Papers.arxiv_2312_01471'
```
