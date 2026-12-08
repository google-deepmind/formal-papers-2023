# Infinite Order Differential Operators Associated with Superoscillations in the Half-Plane Barrier (`arXiv:2305.19715v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Peter Schlosser, *"Infinite order differential operators associated with superoscillations in the half-plane barrier"* (`arXiv:2305.19715v1`, `main.tex`).

## Formalization Notes

The notes below record statement discrepancies encountered while formalizing Peter Schlosser, *"Infinite order differential operators associated with superoscillations in the half-plane barrier"* (`arXiv:2305.19715v1`, `main.tex`). Each entry cites the exact compiled location in `arXiv:2305.19715v1`, documents a machine-checked counterexample on the paper's actual objects, and records the repaired formalization.

### 1. Missing Dependence on the Exponential-Type Rate $B$ in Theorem `satz_U_continuity` (`main.tex:351–357`)

- **Compiled location**: `main.tex` (`arXiv:2305.19715v1`), Section 3, Theorem `satz_U_continuity` (`L351–357`), display `Eq_U_continuity` (`L354`).
- **Stated claim**: For every fixed $t > 0$ and $\mathbf{x} \in \Omega$, the theorem asserts the existence of a nonnegative constant $C(t, \mathbf{x}) \ge 0$ depending continuously on $t$ and $\mathbf{x}$ (without dependence on $B$) such that
  $$|U_{D,N}(t, \mathbf{x}) F(\mathbf{z})| \le A \, C(t, \mathbf{x}) \, e^{B |\mathbf{z}|}, \qquad \mathbf{z} \in \mathbb{C}^2,$$
  whenever $F \in \mathcal{A}_1(\mathbb{C}^2)$ satisfies $|F(\mathbf{z})| \le A e^{B |\mathbf{z}|}$ for some $A \ge 0$ and $B > 0$.
- **Discrepancy and counterexample**: No constant $C(t, \mathbf{x})$ independent of $B$ can hold uniformly over all $B > 0$. Specifically, at $t = 1$, $\mathbf{x} = \mathbf{e}_2 = (0, 1) \in \Omega$, with Neumann boundary conditions, the reflection term simplifies so that $G_N(1, \mathbf{e}_2, \mathbf{y})$ equals the free two-dimensional Schrödinger kernel $\frac{1}{4 i \pi} e^{-(y_1^2 + (y_2 - 1)^2)/(4 i)}$ (`Papers.arxiv_2305_19715.greenFun_neumann_at_e2` in [GreenFun.lean](Papers/arxiv_2305_19715/GreenFun.lean)). For any $B > 0$, taking $A = 1$ and the entire exponential function
  $$F_B(\mathbf{z}) = \exp\!\left(\frac{B}{\sqrt{2}}(1 - i) z_2\right) \in \mathcal{A}_1(\mathbb{C}^2)$$
  gives $|F_B(\mathbf{z})| \le e^{B |\mathbf{z}|}$ for all $\mathbf{z} \in \mathbb{C}^2$, while exact Gaussian integration and `psiWave_eq_diffOp_zero` yield
  $$|(U_N(1, \mathbf{e}_2) F_B)(\mathbf{0})| = |\Psi_N(1, \mathbf{e}_2; F_B)| = \exp\!\left(\frac{B}{\sqrt{2}} + B^2\right) \xrightarrow{B \to \infty} \infty.$$
  In fact, the proof's own explicit constant at `main.tex:382` contains the factor $E_{1/2, 1/2}(4 e B \sqrt{t} / \sqrt{\sin(2\alpha)})^2$, which depends on $B$.
- **Lean counterexample declarations** ([DiffOp.lean](Papers/arxiv_2305_19715/DiffOp.lean)):
  - `Papers.arxiv_2305_19715.neumann_psiWave_exp_at_e2`: proves $\Psi_N(t, \mathbf{e}_2; z \mapsto e^{\kappa z_2}) = e^{\kappa + i \kappa^2 t}$ for all $t > 0$ and $\kappa \in \mathbb{C}$.
  - `Papers.arxiv_2305_19715.not_exists_uniform_diffOp_bound` and `Papers.arxiv_2305_19715.not_exists_continuous_uniform_diffOp_bound`: prove that no $B$-independent function $C(t, \mathbf{x})$ satisfies `Eq_U_continuity` over all $t > 0$, $\mathbf{x} \in \Omega$, $A \ge 0$, $B > 0$, and $F \in \mathcal{A}_1(\mathbb{C}^2)$.
- **Formalized repair** ([DiffOp.lean](Papers/arxiv_2305_19715/DiffOp.lean)):
  - `Papers.arxiv_2305_19715.diffOpBoundConst` defines the sharp $B$-dependent constant
    $$C(B, t, \mathbf{x}) = 8 \pi^2 e^{9 |\mathbf{x}|^2 / (2 t)} E_{1/2, 1/2}\!\left(4 e B \sqrt{t}\right)^2,$$
    proved nonnegative (`diffOpBoundConst_nonneg`) and jointly continuous on $\mathbb{R} \times (0, \infty) \times \Omega$ (`continuousOn_diffOpBoundConst`).
  - `Papers.arxiv_2305_19715.norm_diffOp_le_of_bound` proves $|(U_{D,N}(t, \mathbf{x}) F)(\mathbf{z})| \le A \, C(B, t, \mathbf{x}) \, e^{B |\mathbf{z}|}$. Sequential continuity `a1Tendsto_diffOp` (`satz_U_continuity`) and uniform convergence on compact sets `tendstoUniformlyOn_psiWave_compact` (`cor_Continuous_dependency` (ii)) remain valid without change because convergence in $\mathcal{A}_1(\mathbb{C}^2)$ provides a single uniform rate $B$ along the sequence.

### 2. Intermediate Gamma Inequality at `main.tex:371`

- **Compiled location**: `main.tex` (`arXiv:2305.19715v1`), Section 3, proof of `Eq_c_estimate`, display at `L371`.
- **Stated claim**: For all real numbers $a, b \ge 0$, the proof asserts
  $$\Gamma(a + b + 1) \le 2^{a + b + 1} \Gamma\!\left(a + \frac{1}{2}\right) \Gamma\!\left(b + \frac{1}{2}\right).$$
- **Discrepancy and counterexample**: By Stirling's approximation for $a = b \to \infty$, $\Gamma(2a + 1) / \bigl(2^{2a + 1} \Gamma(a + 1/2)^2\bigr) \sim \sqrt{a / (4\pi)} \to \infty$. The stated inequality already fails at $a = b = 13$, where
  $$2^{27} \Gamma\!\left(\frac{27}{2}\right)^2 = \frac{13 \cdot 25!}{2^{23}} \, \pi \binom{25}{12} < 26! = \Gamma(27).$$
- **Lean counterexample declarations** ([DerivBounds.lean](Papers/arxiv_2305_19715/DerivBounds.lean)):
  - `Papers.arxiv_2305_19715.not_gamma_paper_ineq_at_13`: proves $(2 : \mathbb{R})^{13 + 13 + 1} \Gamma(13 + 1/2)^2 < \Gamma(13 + 13 + 1)$.
  - `Papers.arxiv_2305_19715.not_gamma_paper_ineq`: refutes $\forall a\, b \ge 0,\ \Gamma(a + b + 1) \le 2^{a + b + 1} \Gamma(a + 1/2) \Gamma(b + 1/2)$.
- **Formalized repair** ([DerivBounds.lean](Papers/arxiv_2305_19715/DerivBounds.lean), [GreenIntegral.lean](Papers/arxiv_2305_19715/GreenIntegral.lean)):
  - The target coefficient bound `Eq_c_estimate` (`main.tex:367`) itself is true as stated. Using the Gamma duplication formula $n! = \frac{2^n}{\sqrt{\pi}} \Gamma(\frac{n+1}{2}) \Gamma(\frac{n+2}{2})$ and the integer-index ratio estimate $\frac{\Gamma((n_1 + n_2 + 2)/2)}{\Gamma((n_1 + 2)/2)\Gamma((n_2 + 2)/2)} \le 2^{n_1 + n_2 + 1}$ proved by two-step induction on $n_1, n_2 \in \mathbb{N}$, `gamma_half_add_div_factorial_le` proves
    $$\frac{\Gamma(\frac{n_1 + n_2 + 2}{2})}{n_1! \, n_2!} \le \frac{\pi^2 \, 2^{\frac{n_1 + n_2 + 2}{2}}}{\Gamma(\frac{n_1 + 1}{2}) \Gamma(\frac{n_2 + 1}{2})}$$
    for all $n_1, n_2 \in \mathbb{N}$, from which `norm_diffCoeffWith_le` and `norm_diffCoeff_le` (`Eq_c_estimate`) follow unconditionally.

## Source & Attribution

- **Title**: *Infinite order differential operators associated with superoscillations in the half-plane barrier*
- **Author(s)**: Peter Schlosser
- **Copyright**: Copyright © 2023 Peter Schlosser (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.19715 (`arXiv:2305.19715v1`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: All compiled mathematical definitions, remarks, lemmas, propositions, theorems, and corollaries across Sections 1–4 of `main.tex` (`arXiv:2305.19715v1`) are formalized in Lean 4 on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers.
- **Amended Statement Discrepancies**: Two mathematical discrepancies discovered during formalization are documented in `## Formalization Notes`, together with machine-checked counterexamples and adjusted formulations:
  1. In Theorem `satz_U_continuity` (`Eq_U_continuity`, `main.tex:352-356`), the continuity bound constant cannot be chosen independently of the exponential-type rate $B$; the formalized theorem uses the sharp constant $C(B, t, \mathbf{x})$ (`diffOpBoundConst`) and includes an explicit Neumann counterexample at $\mathbf{e}_2 = (0, 1)$.
  2. In the proof of `Eq_c_estimate` (`main.tex:371`), the intermediate inequality $\Gamma(a + b + 1) \le 2^{a + b + 1}\Gamma(a + 1/2)\Gamma(b + 1/2)$ fails at $a = b = 13$; `Eq_c_estimate` (`norm_diffCoeff_le`) is proved unconditionally via a valid integer-index Gamma/factorial estimate (`gamma_half_add_div_factorial_le`).
- **Background Context**: As in the source paper, the derivation of the explicit Green's function $G_{D,N}$ as the propagator of the half-plane barrier Schrödinger equation (`Eq_Schroedinger_equation`) from Schulman `[S82]` is taken as the starting Green's-function model (`Eq_Psi_regularized`); the formalization begins from the explicit formulas `Eq_G`–`Eq_Psi_regularized` and proves every analytical and superoscillatory result stated in the paper.

## Module Map

| Module | Contents |
|:--- |:--- |
| [Geometry.lean](Papers/arxiv_2305_19715/Geometry.lean) | Barrier $\Gamma$, slit domain $\Omega$, shifted polar coordinates, and change of variables on $\Omega$ |
| [Defs.lean](Papers/arxiv_2305_19715/Defs.lean) | Embedding $\mathbb{R}^2 \hookrightarrow \mathbb{C}^2$, $\mathcal{A}_1(\mathbb{C}^2)$, superoscillations, supershift, $\Lambda$, $G_{D,N}$, $\widetilde{G}_{D,N}$, $\Psi_{D,N}$, $U_{D,N}$ |
| [DerivBounds.lean](Papers/arxiv_2305_19715/DerivBounds.lean) | Cauchy derivative estimate (`Eq_F_derivative_estimate`), integer-index Gamma bound, Note #2 counterexample (`a = b = 13`) |
| [Fresnel.lean](Papers/arxiv_2305_19715/Fresnel.lean) | Fresnel contour-rotation lemma (`lem_Fresnel_integral`) on $\mathbb{C}_{\Re > 0}$ |
| [GreenFun.lean](Papers/arxiv_2305_19715/GreenFun.lean) | Entireness and decay of $\Lambda$, continuity/holomorphicity/bounds for $G_{D,N}$ and $\widetilde{G}_{D,N}$, collapse at $(0, 1)$ |
| [Superoscillations.lean](Papers/arxiv_2305_19715/Superoscillations.lean) | $\mathcal{A}_1(\mathbb{C}^2)$ membership of plane-wave integrals, supershift specialization, standard example `stdSuperosc` |
| [GreenIntegral.lean](Papers/arxiv_2305_19715/GreenIntegral.lean) | Contour-rotated representation `satz_Psi_Fresnel`, $\alpha$-independence of $c_{n_1,n_2}$, and `Eq_c_estimate` |
| [DiffOp.lean](Papers/arxiv_2305_19715/DiffOp.lean) | Repaired `satz_U_continuity`, `cor_Continuous_dependency` (i)–(ii), and Note #1 counterexample at $\mathbf{e}_2 = (0, 1)$ |
| [Supershift.lean](Papers/arxiv_2305_19715/Supershift.lean) | Entireness in $\mathbf{k}$, time persistence (`Eq_Fn_time_persistence` / `Eq_Psi_convergence`), discrete corollary (`Eq_Psin_example`), and `stdSuperosc` witness |
| [Papers/arxiv_2305_19715/](Papers/arxiv_2305_19715/) | Root export module importing all submodules |

## Source-to-Lean Inventory

| Source (`main.tex`) | Lean Declaration(s) | Module |
|:--- |:--- |:--- |
| $\Gamma$, $\Omega$, polar coords (`L69, L187`) | `barrierGamma`, `halfPlaneOmega`, `polarPoint`, `polarRadius`, `polarAngle`, `integral_halfPlaneOmega_polar` | [Geometry.lean](Papers/arxiv_2305_19715/Geometry.lean) |
| $\mathcal{A}_1(\mathbb{C}^2)$ and convergence (`L106–111`) | `IsExpTypeA1`, `A1Tendsto`, `a1Tendsto_iff_uniform`, `a1Tendsto_iff_exists_seq_bound` | [Defs.lean](Papers/arxiv_2305_19715/Defs.lean) |
| Standard example (`Eq_Fn_example`, `L113–127`) | `stdSuperosc`, `a1Tendsto_stdSuperosc`, `isSuperoscillating_stdSuperosc`, `tendsto_stdSuperosc_ofRealVec` | [Superoscillations.lean](Papers/arxiv_2305_19715/Superoscillations.lean) |
| Definition `defi_Superoscillations` (`L132–142`) | `IsSuperoscillating` | [Defs.lean](Papers/arxiv_2305_19715/Defs.lean) |
| Remark on $\mathcal{A}_1$ membership (`L144–150`) | `norm_complexMeasure_exp_integral_le`, `isExpTypeA1_complexMeasure_exp_integral`, `IsSuperoscillating.isExpTypeA1` | [Superoscillations.lean](Papers/arxiv_2305_19715/Superoscillations.lean) |
| $G_{D,N}$, $\Lambda$, $\Psi_{D,N}$, $U_{D,N}$ (`L188–201, L294–303`) | `greenFun`, `greenFunRad`, `greenFunRed`, `lambdaFun`, `psiRegInt`, `psiWave`, `diffCoeff`, `diffOp` | [Defs.lean](Papers/arxiv_2305_19715/Defs.lean) |
| Lemma `lem_Fresnel_integral` (`L204–217`) | `tendsto_fresnel_integral` | [Fresnel.lean](Papers/arxiv_2305_19715/Fresnel.lean) |
| Theorem `satz_Psi_Fresnel` (`L221–226`) | `tendsto_psiRegInt_fresnel`, `psiWave_eq_fresnel` | [GreenIntegral.lean](Papers/arxiv_2305_19715/GreenIntegral.lean) |
| Estimate `Eq_Gtilde_estimate` & $\Lambda = e^{z^2}\operatorname{erfc}(z)$ (`L198, L256–263`) | `lambdaFun_eq_cexp_mul_erfc`, `norm_greenFunRed_le`, `norm_greenFunRad_rotated_le`, `norm_greenFun_le` | [GreenFun.lean](Papers/arxiv_2305_19715/GreenFun.lean) |
| `Eq_c` $\alpha$-independence (`L295`) | `diffCoeffWith_eq_psiWave_monomial`, `diffCoeffWith_eq_diffCoeff` | [GreenIntegral.lean](Papers/arxiv_2305_19715/GreenIntegral.lean) |
| Lemma `Eq_F_derivative_estimate` (`L307–312`) | `norm_partialDeriv2D_le` | [DerivBounds.lean](Papers/arxiv_2305_19715/DerivBounds.lean) |
| Coefficient bound `Eq_c_estimate` (`L367`) & `L371` formalization note | `norm_diffCoeffWith_le`, `norm_diffCoeff_le`, `gamma_half_add_div_factorial_le`, `not_gamma_paper_ineq` | [DerivBounds.lean](Papers/arxiv_2305_19715/DerivBounds.lean), [GreenIntegral.lean](Papers/arxiv_2305_19715/GreenIntegral.lean) |
| Repaired `satz_U_continuity` & `L352–356` formalization note | `diffOpBoundConst`, `norm_diffOp_le_of_bound`, `isExpTypeA1_diffOp`, `a1Tendsto_diffOp`, `not_exists_uniform_diffOp_bound` | [DiffOp.lean](Papers/arxiv_2305_19715/DiffOp.lean) |
| Corollary `cor_Continuous_dependency` (i)–(ii) (`L397–404`) | `psiWave_eq_diffOp_zero`, `tendstoUniformlyOn_psiWave_compact` | [DiffOp.lean](Papers/arxiv_2305_19715/DiffOp.lean) |
| Definition `defi_Supershift` & Remark (`L448–466`) | `AdmitsSupershift`, `IsSuperoscillating.admitsSupershift_exp` | [Defs.lean](Papers/arxiv_2305_19715/Defs.lean), [Superoscillations.lean](Papers/arxiv_2305_19715/Superoscillations.lean) |
| Theorem `Eq_Fn_time_persistence` / `Eq_Psi_convergence` (`L470–480`) | `psiWave_complexMeasure_exp_integral_eq`, `psiWave_time_persistence_eq`, `psiWave_time_persistence` | [Supershift.lean](Papers/arxiv_2305_19715/Supershift.lean) |
| Corollary `Eq_Psin_example` (`L512–527`) | `psiWave_discrete_supershift`, `admitsSupershift_psiWave_stdSuperosc` | [Supershift.lean](Papers/arxiv_2305_19715/Supershift.lean) |
| Proposition on entireness in $\mathbf{k}$ (`L531–536`) | `psiWave_exp_cBilin_eq_tsum`, `differentiable_psiWave_exp_cBilin` | [Supershift.lean](Papers/arxiv_2305_19715/Supershift.lean) |
