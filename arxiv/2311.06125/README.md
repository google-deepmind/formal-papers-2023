# Loewner Functions for Bilinear Systems

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Pauline Kergus, Ion Victor Gosea, and Mihaly Petreczky**, *"Loewner functions for bilinear systems"*, `arXiv:2311.06125v2` (2023; revised 2024).

## Scope

All sound definitions, intermediate lemmas, theorems, and repaired identities from Sections 2 and 3 of `arXiv:2311.06125v2` (compiled `main.tex`, lines 1–818, and `macros.tex`, lines 1–141; excluding post-`\end{document}` and `%`-commented draft material) are formalized strictly inside `namespace Papers.arxiv_2311_06125`.

**Important scope notice**: **Theorem 5** (`main.tex:608-633`, `arXiv:2311.06125v2`) is **refuted** under all standing assumptions of the paper (see [Formalization Notes](#formalization-notes)). In addition, the literal non-square $1 \times \kappa$ moment-matching BLF pencil in Equations (44), (46), and Remark 2 (`main.tex:533-589`) is singular for every $\kappa \ge 2$; Theorem 4 is proved in full generality for every square regular BLF realization with invertible $E_{\mathrm{red}} = -\mathbb{L}$ (`BilinearSystem.blfReducedSystem_isKappaLoewnerEquivalent`), together with the literal square $\kappa = 1$ corollary (`BilinearSystem.momentMatching_kappa_one_blf_isKappaLoewnerEquivalent`).

## Module Map

- [`Papers/arxiv_2311_06125/`](Papers/arxiv_2311_06125/) — Top-level umbrella module re-exporting all eight submodules.
- [`Papers/arxiv_2311_06125/Defs.lean`](Papers/arxiv_2311_06125/Defs.lean) — Section 2.1 (Eqs. (1)–(11)):
  - `InputAffineSystem`, `InputAffineSystem.velocity`, `LeftGenerator`, `RightGenerator`, `SolvesControllabilityPDE`, `SolvesObservabilityPDE`.
  - `loewnerFun`, `loewnerV`, `loewnerW`, `SolvesLeftLoewnerPDE`, `rightLoewnerFun`, `shiftedLoewnerFun`, `fderiv_loewnerFun_apply_generator`, `fderiv_rightLoewnerFun_apply_generator`.
  - `AreLoewnerEquivalentAt` (Definition 1), `loewnerReducedSystem`, `reduced_model_loewnerEquivalent` (Theorem 1, Eq. (11)).
- [`Papers/arxiv_2311_06125/BilinearFramework.lean`](Papers/arxiv_2311_06125/BilinearFramework.lean) — Section 2.2 (Eqs. (12)–(22)):
  - `BilinearSystem`, `BilinearSystem.toInputAffineSystem`, `BilinearSystem.resolvent`, `BilinearSystem.reachabilityVec`, `BilinearSystem.observabilityVec`, `BilinearSystem.generalizedTransferFun`, `BilinearSystem.reachabilityMatrix`, `BilinearSystem.observabilityMatrix`.
  - `BilinearSystem.loewnerMatrix`, `BilinearSystem.shiftedLoewnerMatrix`, `BilinearSystem.blfV`, `BilinearSystem.blfW`, `BilinearSystem.blfT`, `BilinearSystem.blfReducedSystem`, `IsPrefixClosed`, `IsSuffixClosed`, `BilinearSystem.blfReducedSystem_interpolates_gtf` (Lemma 1, Eq. (22)).
  - `BilinearSystem.toStandard` and invariance of resolvents, reachability vectors, and generalized transfer functions under descriptor-to-standard conversion.
- [`Papers/arxiv_2311_06125/BilinearLoewner.lean`](Papers/arxiv_2311_06125/BilinearLoewner.lean) — Section 3.1 (Eqs. (23)–(32)):
  - `scalarLeftGenerator`, `scalarRightGenerator`, `BilinearSystem.phiCoeff`, `BilinearSystem.controllabilitySeries`, `BilinearSystem.controllabilitySeries_solves_pde` (Theorem 2, Eqs. (23)–(24), and Remark 1), `BilinearSystem.observabilityLinear`, `BilinearSystem.observabilityLinear_solves_pde`.
  - `BilinearSystem.bilinearLoewnerFun`, `BilinearSystem.bilinearLoewnerV`, `BilinearSystem.bilinearLoewnerW`, `BilinearSystem.bilinearShiftedLoewnerFun`, `BilinearSystem.psiLeftCoeff`, `BilinearSystem.psiRightCoeff`, `BilinearSystem.bilinearLeftLoewnerFun`, `BilinearSystem.bilinearRightLoewnerFun`, `BilinearSystem.literalPrintedLeftLoewnerFun`, `BilinearSystem.bilinearLeftLoewnerFun_solves_pde` (repaired Eq. (30)), `BilinearSystem.bilinearRightLoewnerFun_eq_rightLoewnerFun` (Eq. (31)), `BilinearSystem.bilinearEquivalentModel_eq_loewnerReducedSystem` (Eq. (32)).
- [`Papers/arxiv_2311_06125/Truncation.lean`](Papers/arxiv_2311_06125/Truncation.lean) — Section 3.2 (Eqs. (33)–(37)):
  - `BilinearSystem.controllabilityTrunc`, `BilinearSystem.truncLeftLoewnerFun`, `BilinearSystem.truncRightLoewnerFun`, `BilinearSystem.truncLeftLoewnerFun_solves_pde` (repaired Eq. (34)), `BilinearSystem.truncRightLoewnerFun_eq_rightLoewnerFun` (repaired Eq. (35)), `BilinearSystem.truncModel_eq_loewnerReducedSystem` (Eq. (36)).
  - `AreKappaLoewnerEquivalentAt` and `AreMultiKappaLoewnerEquivalentAt` (Definition 2, Eq. (37), using `ContDiffAt 𝕜 (⊤ : ℕ∞)`), `BilinearSystem.truncated_loewnerFuns_isKappaLoewnerEquivalent`, and `BilinearSystem.truncated_model_isKappaLoewnerEquivalent` (Theorem 3, proved directly for the actual truncated reduced model Eq. (36)).
- [`Papers/arxiv_2311_06125/BLFConnection.lean`](Papers/arxiv_2311_06125/BLFConnection.lean) — Sections 3.3 (Eqs. (38)–(47)) and 3.4 (Eqs. (48)–(54)):
  - `descendingMultiples`, `momentMatchingLeftTuple`, `momentMatchingRightTuple`, `monomialVec`, `BilinearSystem.momentMatching_loewner_identities` (repaired Eq. (43)), `BilinearSystem.kappa_one_models_coincide` (repaired Eqs. (44)–(45) coincidence at $\kappa = 1$, both in descriptor form and as standard `InputAffineSystem`s), `BilinearSystem.momentMatching_blf_pencil_nontrivial_ker` (non-squareness obstruction for $\kappa \ge 2$).
  - `BilinearSystem.resolvent_divided_diff`, `BilinearSystem.psiLeftCoeff_eq_gtf`, `BilinearSystem.psiRightCoeff_eq_gtf`, `BilinearSystem.blfReducedSystem_isKappaLoewnerEquivalent` (Theorem 4 wired end-to-end through Lemma 1 and `toStandard`), `BilinearSystem.momentMatching_kappa_one_blf_isKappaLoewnerEquivalent`.
  - `diagonalLeftGenerator`, `diagonalRightGenerator`, `BilinearSystem.multiControllabilityColumn_solves_pde`, `BilinearSystem.multiObservabilityFun_solves_pde` (Theorem 6, Eq. (51)), `blockMonomialMatrix`, `BilinearSystem.multiGenerator_blf_identities` (repaired Eq. (54)).
- [`Papers/arxiv_2311_06125/CanonicalBilinear.lean`](Papers/arxiv_2311_06125/CanonicalBilinear.lean) — Canonical Hurwitz-stable complex bilinear witness and standing-hypothesis non-vacuity:
  - `canonicalComplexBilinearSystem`, `canonicalComplexBilinearSystem_joint_nonvacuity`, `canonicalComplexBilinearSystem_multi_nonvacuity`.
- [`Papers/arxiv_2311_06125/TheoremsNonvacuity.lean`](Papers/arxiv_2311_06125/TheoremsNonvacuity.lean) — End-to-end theorem instantiations on the canonical witness:
  - `canonicalComplexBilinearSystem_theorems_nonvacuity` (jointly instantiating all hypotheses and conclusions of Theorems 1, 2, 3 ($\kappa = 1$), 4 ($\kappa = 1, 2$), and 6).
- [`Papers/arxiv_2311_06125/Counterexamples.lean`](Papers/arxiv_2311_06125/Counterexamples.lean) — Refutation of Theorem 5 and standing-hypothesis counterexamples:
  - `theorem5_decoupled_controllability_disproof`, `theorem5_no_decoupled_solution`.
  - `literalPrintedLeftLoewnerFun_sign_disproof`, `gtf_ascending_ne_descending_counterexample`, `literal_eq43_sign_counterexample`, `literal_eq44_kappa_one_sign_counterexample`, `literal_eq45_sign_counterexample`, `literal_eq44_eq46_nonsquare_obstruction`, `literal_eq54_sign_counterexample`.

Note on non-mathematical content: Section 4 of `arXiv:2311.06125v2` (`main.tex:790-794`) is a brief conclusion/outlook containing no theorem statements or proofs.

## Source & Attribution

- **Title**: *Loewner functions for bilinear systems*
- **Authors / Creators**: Pauline Kergus, Ion Victor Gosea, Mihaly Petreczky
- **Copyright Notice**: Copyright © 2023 Pauline Kergus, Ion Victor Gosea, Mihaly Petreczky
- **Source**: https://arxiv.org/abs/2311.06125 (`arXiv:2311.06125v2`)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Warranty Disclaimer**: Provided without warranties of any kind, as set forth in Section 5 of the Creative Commons Attribution 4.0 International Public License (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Adaptation / Modification Notice**: This directory contains an AI-generated Lean 4 formalization and companion documentation adapted from the LaTeX source of `arXiv:2311.06125v2`. Mathematical definitions, lemmas, theorems, and proofs have been translated into Lean 4.
- **Non-Endorsement Notice**: Nothing in this adaptation constitutes or may be construed as permission to assert or imply that the original authors or attribution parties are connected with, sponsor, or endorse this formalization.

## Formalization Notes

This section records mathematical discrepancies identified in the compiled text of Pauline Kergus, Ion Victor Gosea, and Mihaly Petreczky, *"Loewner functions for bilinear systems"*, `arXiv:2311.06125v2` (`main.tex`, lines 1–818, and `macros.tex`, lines 1–141; post-`\end{document}` and `%`-commented draft lines excluded). All equation numbers below match the compiled PDF numbering (Equations (1)–(54)). Every disproof and counterexample is verified under **all** standing assumptions of the paper (complex state space $\mathbb{C}^2$, $E = I_2$, strictly Hurwitz-stable $A = \mathrm{diag}(-1, -2)$, nontrivial bilinear term $N \ne 0$, and distinct purely imaginary generator eigenvalues) under standard Lean axioms across `CanonicalBilinear.lean`, `TheoremsNonvacuity.lean`, and `Counterexamples.lean` (`Papers.arxiv_2311_06125.canonicalComplexBilinearSystem_joint_nonvacuity`, `Papers.arxiv_2311_06125.canonicalComplexBilinearSystem_multi_nonvacuity`, and `Papers.arxiv_2311_06125.canonicalComplexBilinearSystem_theorems_nonvacuity`).

### 1. Decoupled Higher-Order Controllability Function (Section 3.4, Theorem 5, Equation (48))

- **Location**: Section 3.4, Theorem 5 (defining Equation (48), `main.tex:608-633`, `arXiv:2311.06125v2`).
- **Description**: Equation (4) (`main.tex:96-101`) defines a tangential generalized controllability function for a system of order $n$ and a left generator of order $\rho$ as a vector-valued map $X : \mathbb{C}^\rho \to \mathbb{C}^n$ solving
  $$\frac{\partial X}{\partial \zeta_r}(\zeta_r) \Lambda \zeta_r = A X(\zeta_r) + \bigl(N X(\zeta_r) + B\bigr) R \zeta_r, \qquad X(0) = 0.$$
  Theorem 5 instead writes Equation (48) as $X(\zeta_r) = [X^{(1)}(\zeta_{r,1}) \ \dots \ X^{(\rho)}(\zeta_{r,\rho})]$ (an $n \times \rho$ matrix rather than a vector in $\mathbb{C}^n$) whose $i$-th column $X^{(i)}(\zeta_{r,i}) = \sum_{k=1}^\infty \Phi_k^{(i)} \zeta_{r,i}^k$ depends only on $\zeta_{r,i}$, and deduces from the 1D columnwise PDEs that $X$ solves Equation (4). For $\rho \ge 2$ and $N \ne 0$, summing the columns $X(\zeta_r) = \sum_{j=1}^\rho X^{(j)}(\zeta_{r,j}) \in \mathbb{C}^n$ fails Equation (4) on every neighborhood of $0$ because the coupled right-hand side contains the missing bilinear cross-terms $\sum_{i \ne j} N X^{(i)}(\zeta_{r,i}) R_j \zeta_{r,j}$. More strongly, no decoupled function $X(\zeta_1, \zeta_2) = f_0(\zeta_1) + f_1(\zeta_2)$ with $f_0(0) = f_1(0) = 0$ can solve Equation (4) on any neighborhood of $0$.
- **Lean 4 Disproofs and Scope**:
  - `Papers.arxiv_2311_06125.theorem5_decoupled_controllability_disproof` (`Counterexamples.lean`) disproves `SolvesControllabilityPDE` for $X(\zeta_r) = \sum_{j=1}^2 X^{(j)}(\zeta_{r,j})$ on `canonicalComplexBilinearSystem` ($\Lambda = \mathrm{diag}(i, 2i)$, $R = [1, 1]$) on every neighborhood $U \in \mathcal{N}(0)$.
  - `Papers.arxiv_2311_06125.theorem5_no_decoupled_solution` (`Counterexamples.lean`) proves that no decoupled map $X(\zeta_1, \zeta_2) = f_0(\zeta_1) + f_1(\zeta_2)$ with $f_0(0) = f_1(0) = 0$ solves `SolvesControllabilityPDE` on `canonicalComplexBilinearSystem` on any neighborhood $U \in \mathcal{N}(0)$.
  - The valid 1D columnwise PDE from the proof (`main.tex:630-631`) is formalized in `Papers.arxiv_2311_06125.BilinearSystem.multiControllabilityColumn_solves_pde` (`BLFConnection.lean`), and Theorem 6 (observability PDE, Eq. (51)) is proved in `Papers.arxiv_2311_06125.BilinearSystem.multiObservabilityFun_solves_pde` (`BLFConnection.lean`). Downstream results depending on Theorem 5 (Section 3.4 multi-generator $\kappa$-Loewner equivalence claim for $\rho \ge 2$ with $N \ne 0$, `main.tex:689`) are omitted.

### 2. Sign of the Left Loewner Function and Truncated Right Loewner Function (Sections 3.1–3.2, Equations (30), (34), (35))

- **Location**: Section 3.1, Equation (30) (`main.tex:345`) and Section 3.2, Equations (34)–(35) (`main.tex:393, 398-403`, `arXiv:2311.06125v2`).
- **Description**: Equation (8) (`main.tex:120-123`) defines $\mathcal{L}^l(\zeta_r)$ as the solution of
  $$\frac{\partial \mathcal{L}^l}{\partial \zeta_r}(\zeta_r) \lambda \zeta_r = \mu \mathcal{L}^l(\zeta_r) - \mathcal{V}(\zeta_r) R \zeta_r, \qquad \mathcal{L}^l(0) = 0.$$
  Equating coefficients of $\zeta_r^k$ gives $(k\lambda - \mu) \psi^l_k = -[\mathcal{V}(\zeta_r) R \zeta_r]_k$, so $\psi^l_1 = -(\lambda - \mu)^{-1} L R C(\mu I - A)^{-1} B$ and $\psi^l_k = -(k\lambda - \mu)^{-1} L R C(\mu I - A)^{-1} N \Phi_{k-1}$ for $k \ge 2$. Equations (30) and (34) omit the leading minus sign, which solves $\frac{\partial \mathcal{L}^l}{\partial \zeta_r}(\lambda \zeta_r) = \mu \mathcal{L}^l(\zeta_r) + \mathcal{V}(\zeta_r) R \zeta_r$ instead. Meanwhile, Equation (31) (`main.tex:349-353`) matches the repaired $\mathcal{L}(\zeta_r) - \mathcal{L}^l(\zeta_r)$, whereas the degree-$(\kappa + 1)$ boundary term in Equation (35) (`main.tex:401`) inherits the printed sign of Equation (34) rather than $-\hat{\mathcal{L}}^l$.
- **Counterexample and Repair**:
  - `Papers.arxiv_2311_06125.literalPrintedLeftLoewnerFun_sign_disproof` (`Counterexamples.lean`) proves that on `canonicalComplexBilinearSystem` at $(\lambda, R, \mu, L) = (i, 1, -i, 1)$, the literal printed formula (`BilinearSystem.literalPrintedLeftLoewnerFun`) fails `SolvesLeftLoewnerPDE` on every neighborhood $U \in \mathcal{N}(0)$.
  - `BilinearSystem.psiLeftCoeff`, `BilinearSystem.bilinearLeftLoewnerFun`, `BilinearSystem.truncLeftLoewnerFun`, and `BilinearSystem.truncRightLoewnerFun` use the repaired sign $-(k\lambda - \mu)^{-1}$, verified in `BilinearSystem.bilinearLeftLoewnerFun_solves_pde`, `BilinearSystem.bilinearRightLoewnerFun_eq_rightLoewnerFun`, `BilinearSystem.truncLeftLoewnerFun_solves_pde`, and `BilinearSystem.truncRightLoewnerFun_eq_rightLoewnerFun`.

### 3. Sign Discrepancies in the BLF Connection Equations (Section 3.3, Equations (43), (44), (45))

- **Location**: Section 3.3, Equation (43) (`main.tex:521`), Equation (44) (`main.tex:533`), and Equation (45) (`main.tex:541`, `arXiv:2311.06125v2`).
- **Description**: By Equation (20) (`main.tex:249-251`), $\mathbb{L} = -\mathcal{O} E \mathcal{R}$ and $\mathbb{L}_s = -\mathcal{O} A \mathcal{R}$. For $E = I$, $\hat{X}(\zeta_r) = \mathcal{R}\mathbf{v}(\zeta_r)$, and $Y(x) = \mathcal{O} x$:
  1. In Equation (43), $\mathcal{L}(\zeta_r) = -\mathcal{O}\mathcal{R}\mathbf{v}(\zeta_r) = +\mathbb{L}\mathbf{v}(\zeta_r)$ (not $-\mathbb{L}\mathbf{v}(\zeta_r)$ as printed in `main.tex:521`).
  2. In Equation (44), the BLF realization of Lemma 1 (Equation (22)) is $-\mathbb{L}\dot{x}_r = -\mathbb{L}_s x_r + \mathbf{T} x_r u + \mathbf{V} u$, $y_r = \mathbf{W} x_r$; printing $-\mathbf{T} x_r u - \mathbf{V} u$ in `main.tex:533` negates the input and bilinear terms and flips the sign of $H_1(\mu)$.
  3. In Equation (45), substituting $\mathcal{L}(\zeta_r) = +\mathbb{L}\mathbf{v}(\zeta_r)$ into Equation (36) (`main.tex:410-416`) yields $-\mathbb{L}\frac{\partial \mathbf{v}}{\partial \zeta_r}(x_r)\dot{x}_r = -\mathbb{L}_s \mathbf{v}(x_r) + (\mathbf{T}\mathbf{v}(x_r) + \mathbf{V}) u$; the printed RHS $+\mathbb{L}_s \mathbf{v}(x_r) - (\mathbf{T}\mathbf{v}(x_r) + \mathbf{V}) u$ in `main.tex:541` has the opposite sign.
- **Counterexamples and Repairs**:
  - `Papers.arxiv_2311_06125.literal_eq43_sign_counterexample`, `Papers.arxiv_2311_06125.literal_eq44_kappa_one_sign_counterexample`, and `Papers.arxiv_2311_06125.literal_eq45_sign_counterexample` (`Counterexamples.lean`) refute each literal printed sign on `canonicalComplexBilinearSystem` at $(\lambda, \mu) = (i, -i), \kappa = 1$.
  - `BilinearSystem.momentMatching_loewner_identities` and `BilinearSystem.kappa_one_models_coincide` (`BLFConnection.lean`) prove the repaired identities and exact $\kappa = 1$ model coincidence.

### 4. Non-Square $1 \times \kappa$ Pencil Obstruction for $\kappa \ge 2$ and Missing Inverse in Equation (46) (Section 3.3, Theorem 4, Remark 2, Equations (44) and (46))

- **Location**: Section 3.3, Equation (44) (`main.tex:533`), Remark 2 (`main.tex:563-565`), and Theorem 4 / Equation (46) (`main.tex:574-589`, `arXiv:2311.06125v2`).
- **Description**: For the asymmetric moment-matching multi-tuples of Equation (38) (`main.tex:484-491`, $1$ left tuple and $\kappa$ right tuples), $\mathbb{L}, \mathbb{L}_s \in \mathbb{C}^{1 \times \kappa}$ are $1 \times \kappa$ matrices. Whenever $\kappa \ge 2$, the pencil $-s\mathbb{L} + \mathbb{L}_s \in \mathbb{C}^{1 \times \kappa}$ of the BLF model in Equation (44) is strictly underdetermined, always has a nonzero right kernel vector, and admits no left inverse, so the inverses $(-\lambda\mathbb{L} + \mathbb{L}_s)^{-1}$ and $(-k\lambda\mathbb{L} + \mathbb{L}_s)^{-1}$ written in the proof of Theorem 4 (`main.tex:587-588`, which also prints $\lambda_i$ for $\lambda$) do not exist, and $Y_{\mathrm{BLF}}(x) = \mathbf{W}(-\mu\mathbb{L}+\mathbb{L}_s)x$ in Equation (46) (`main.tex:580`) also omits the inverse exponent ${}^{-1}$.
- **Obstruction Proof and Repair**:
  - `Papers.arxiv_2311_06125.BilinearSystem.momentMatching_blf_pencil_nontrivial_ker` (`BLFConnection.lean`) and `Papers.arxiv_2311_06125.literal_eq44_eq46_nonsquare_obstruction` (`Counterexamples.lean`) prove the nontrivial kernel and non-existence of a left inverse for every $\kappa \ge 2$ and every $s \in \mathbb{k}$.
  - `BilinearSystem.blfReducedSystem_isKappaLoewnerEquivalent` (`BLFConnection.lean`) proves Theorem 4 for any square regular BLF realization with invertible $E_{\mathrm{red}} = -\mathbb{L}$ (as in Remark 2's balanced left/right multi-tuples), wired directly through Lemma 1 (`blfReducedSystem_interpolates_gtf`) and `toStandard`; `BilinearSystem.momentMatching_kappa_one_blf_isKappaLoewnerEquivalent` specializes it to the literal square $\kappa = 1$ moment-matching BLF model.

### 5. Frequency Argument Ordering in the BLF Interpolation Equations (Section 3.3, Proof of Theorem 4, Equation (47))

- **Location**: Section 3.3, Proof of Theorem 4, Equation (47) (`main.tex:593-600`, `arXiv:2311.06125v2`).
- **Description**: Equation (47) in the proof of Theorem 4 writes the interpolated generalized transfer function samples in ascending order $H_l(\lambda, 2\lambda, \dots, l\lambda)$ and $H_{l+1}(\mu, \lambda, 2\lambda, \dots, l\lambda)$, whereas the recursive definition $\Phi_k = (k\lambda I - A)^{-1} N \Phi_{k-1}$ in Equation (24) (Theorem 2) and the right multi-tuple $\boldsymbol{\lambda}^{(1)} = \{\{\lambda\}, \{2\lambda, \lambda\}, \dots, \{\kappa\lambda, \dots, 2\lambda, \lambda\}\}$ in Equation (38) evaluate $H_l$ on the descending tuples $(l\lambda, \dots, 2\lambda, \lambda)$ and $(\mu, (l-1)\lambda, \dots, \lambda)$. When $A$ and $N$ do not commute, the ascending and descending values differ.
- **Counterexample and Repair**:
  - `Papers.arxiv_2311_06125.gtf_ascending_ne_descending_counterexample` (`Counterexamples.lean`) proves $H_2(2i, i) \ne H_2(i, 2i)$ on `canonicalComplexBilinearSystem` at $\lambda = i$.
  - `BilinearSystem.psiLeftCoeff_eq_gtf`, `BilinearSystem.psiRightCoeff_eq_gtf`, and `BilinearSystem.blfReducedSystem_isKappaLoewnerEquivalent` (`BLFConnection.lean`) prove Theorem 4 using the descending-tuple samples.

### 6. Sign Discrepancies in the Multi-Generator Block BLF Identities (Section 3.4, Equation (54))

- **Location**: Section 3.4, Equation (54) (`main.tex:668-676`, `arXiv:2311.06125v2`).
- **Description**: As in Equation (43), since $\mathbb{L} = -\mathcal{O}\mathcal{R}$ and $\mathbb{L}_s = -\mathcal{O}A\mathcal{R}$ for $E = I$, the block factorization $\hat{X}(\zeta_r) = \mathcal{R}\mathbf{w}(\zeta_r)$ satisfies $-\mathcal{O}\hat{X}(\zeta_r) = +\mathbb{L}\mathbf{w}(\zeta_r)$ and $-\mathcal{O}A\hat{X}(\zeta_r) = +\mathbb{L}_s\mathbf{w}(\zeta_r)$ rather than $-\mathbb{L}\mathbf{w}(\zeta_r)$ and $-\mathbb{L}_s\mathbf{w}(\zeta_r)$ as printed in `main.tex:670, 673` (in addition, $\mathbf{V} \in \mathbb{C}^\rho$ is a column vector whereas $\mathbf{T}\mathbf{w}(\zeta_r) \in \mathbb{C}^{\rho \times \rho}$ is a square matrix).
- **Counterexample and Repair**:
  - `Papers.arxiv_2311_06125.literal_eq54_sign_counterexample` (`Counterexamples.lean`) refutes both printed minus signs on `canonicalComplexBilinearSystem` for $\rho = 2, \kappa = 1$, $\Lambda = \mathrm{diag}(i, 2i)$, $M = \mathrm{diag}(-i, -2i)$.
  - `BilinearSystem.multiGenerator_blf_identities` (`BLFConnection.lean`) proves the repaired matrix factorizations.
