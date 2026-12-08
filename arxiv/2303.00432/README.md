# Formalization of `arXiv:2303.00432`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Naqi Fan and Lijun Zhang, *Realization of the transient dynamics of dimension-varying control systems* (`arXiv:2303.00432v1`, `Manuscript.tex`).

All sound definitions, lemmas, theorems, corollaries, remarks, and Example 1 in `arXiv:2303.00432v1` are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). **Note on refuted claim**: Proposition 1 (Section 5, `Manuscript.tex:596-620`, `arXiv:2303.00432v1`) does not hold as stated under the paper's standing hypotheses; it has a counterexample formalized in `Papers.arxiv_2303_00432.proposition1_false` (with non-vacuity witness `Papers.arxiv_2303_00432.proposition1_hypotheses_nonvacuous` and a sharp cross-invariance repair in `Papers.arxiv_2303_00432.proposition1_repaired`). See `## Formalization Notes`.

## Formalization Notes

Source: Naqi Fan, Lijun Zhang, *Realization of the transient dynamics of dimension-varying control systems*, `arXiv:2303.00432v1` (`Manuscript.tex`).

### 1. Proposition 1 (Section 5, `Manuscript.tex:596-620`) — Counterexample and repaired sufficient condition

- **Claim in source (`Manuscript.tex:596-599`)**:
  Under the standing hypotheses of Theorem 1 ($p < q$ and $\exists \mathcal{C}_{2^*} \subseteq \mathcal{C}_2$ with $\bar{\mathcal{C}}_1 \vec{\oplus} \bar{\mathcal{C}}_{2^*} = \bar{\mathbb{R}}^q$) and Cheng's convex transient model (Equations (25)–(26), `Manuscript.tex:582-591`) with $\mathbf{A}^* = \mu \mathbf{A}_1 + (1 - \mu) \mathbf{A}_2$, $\mathbf{B}_1^* = \mu \mathbf{B}_1$, $\mathbf{B}_2^* = (1 - \mu) \mathbf{B}_2$, and $\mu = m_1 / (m_1 + m_2) \in (0, 1)$ ($m_1, m_2 > 0$), the paper claims $\bar{\mathcal{C}}_1 + \bar{\mathcal{C}}_2 \subseteq \bar{\mathcal{C}}_z^*$.
- **Reason for failure**:
  In the proof (`Manuscript.tex:616-617`), the manuscript asserts without justification that $\bar{\mathcal{C}}_1 \subseteq \operatorname{span}\{\bar{\mathbf{C}}_1^*\}$ and $\bar{\mathcal{C}}_2 \subseteq \operatorname{span}\{\bar{\mathbf{C}}_2^*\}$, where $\mathbf{C}_i^*$ is the controllability matrix of $(\mathbf{A}^*, \mathbf{B}_i^*)$. Because $\mathbf{A}^* = \mu \mathbf{A}_1 + (1 - \mu) \mathbf{A}_2$ mixes $\mathbf{A}_1$ and $\mathbf{A}_2$, powers of $\mathbf{A}^*$ need not reproduce the Krylov subspaces of $\mathbf{A}_1$ or $\mathbf{A}_2$; destructive cancellation between $\mu \mathbf{A}_1$ and $(1 - \mu) \mathbf{A}_2$ can collapse $\mathcal{C}_z^*$ into a proper subspace.
- **Formal counterexample (standard Lean axioms only)**:
  In `Papers/arxiv_2303_00432/TransientModelingAndExample.lean`,
  - `Papers.arxiv_2303_00432.proposition1_hypotheses_nonvacuous` exhibits a concrete instance with $p = 2$, $q = 4$, $r = s = 1$, $n = \operatorname{lcm}(2, 4) = 4$, $m_1 = m_2 = 1$ ($\mu = 1/2$),
    $$A_1 = \begin{bmatrix} 0 & 0 \\ 1 & 0 \end{bmatrix}, \quad B_1 = \begin{bmatrix} 1 \\ 0 \end{bmatrix}, \qquad A_2 = \begin{bmatrix} 0 & 0 & 1 & 0 \\ 1 & 0 & 0 & 0 \\ -1/2 & -1/2 & 0 & 0 \\ -1/2 & -1/2 & 0 & 0 \end{bmatrix}, \quad B_2 = \begin{bmatrix} 0 \\ 0 \\ 1 \\ -1 \end{bmatrix},$$
    for which both $(A_1, B_1)$ and $(A_2, B_2)$ are completely controllable ($\mathcal{C}_1 = \mathbb{R}^2$, $\mathcal{C}_2 = \mathbb{R}^4$), so Theorem 1's direct-sum hypothesis holds with $\mathcal{C}_{2^*} = \{y \in \mathbb{R}^4 \mid y_1 = y_2 = 0\}$.
  - `Papers.arxiv_2303_00432.proposition1_false` proves $\neg\,\mathrm{Proposition1Statement}$: the last two rows of $\mathbf{A}^* = \frac{1}{2}(\mathbf{A}_1 + A_2)$ vanish identically and both $\mathbf{B}_1^*$ and $\mathbf{B}_2^*$ lie in the proper hyperplane $W = \{z \in \mathbb{R}^4 \mid z_3 + z_4 = 0\}$, so $\mathcal{C}_z^* \subseteq W \subsetneq \mathbb{R}^4 = \mathcal{C}_2$.
- **Formalization**:
  `Papers.arxiv_2303_00432.proposition1_repaired` proves that for any $\alpha, \beta \neq 0$, if the cross-action images $\mathbf{A}_2(\mathcal{C}_1^{\mathrm{lift}})$ and $\mathbf{A}_1(\mathcal{C}_2^{\mathrm{lift}})$ lie inside $\mathcal{C}_z$ (in particular, if $\mathbf{A}_2$ leaves $\mathcal{C}_1^{\mathrm{lift}}$ invariant and $\mathbf{A}_1$ leaves $\mathcal{C}_2^{\mathrm{lift}}$ invariant), then $\bar{\mathcal{C}}_1 + \bar{\mathcal{C}}_2 \subseteq \bar{\mathcal{C}}_z$.
- **Downstream impact**:
  No numbered downstream theorem, corollary, remark, or example depends on Proposition 1: Remark 1 (Section 5) requires choosing $\alpha, \beta > 0$ so that Equation (23) holds, and Example 1 (Section 5) verifies Equation (23) directly.

### 2. Example 1 (Section 5, `Manuscript.tex:691-699`) — Printed entries in the display matrix $C_{z_1}$

- **Claim in source (`Manuscript.tex:691-699`)**:
  For the $6 \times 6$ transient system `(exAz1, exBz1)` with $\alpha = 3/2, \beta = 1/2$, the displayed controllability matrix $C_{z_1}$ prints:
  1. Entry $(3, 2)$ (the 3rd coordinate of $\mathbf{A}_{z_1} \mathbf{B}_{z_1, 1}$) as $4/9$ (`Manuscript.tex:695`), whereas the immediately following formula for $\mathcal{C}_{z_1}$ (`Manuscript.tex:702`) correctly uses $9/4$.
  2. Entries in rows $5$–$6$, columns $9$–$12$ (the 5th and 6th coordinates of $\mathbf{A}_{z_1}^k \mathbf{B}_{z_1, 2}$ for $k = 2, 3, 4, 5$) as $3/8, 3/32, 3/32, 3/128$ (`Manuscript.tex:697-698`), whereas direct matrix multiplication yields $1/16, 1/16, 1/64, 1/64$.
- **Formal verification**:
  `Papers.arxiv_2303_00432.ex_Cz1_erratum_entry_2_1` proves $(\mathbf{A}_{z_1} \mathbf{B}_{z_1, 1})_3 = 9/4 \neq 4/9$, and `Papers.arxiv_2303_00432.ex_Cz1_erratum_entry_4_2` proves $(\mathbf{A}_{z_1}^2 \mathbf{B}_{z_1, 2})_5 = 1/16 \neq 3/8$.
- **Downstream impact**:
  The conclusions of Example 1 are completely unaffected: `Papers.arxiv_2303_00432.ex_controllabilitySubspace_z1` proves that $\mathcal{C}_{z_1}$ equals the exact 4-vector span from `Manuscript.tex:702`, `Papers.arxiv_2303_00432.ex_corollary2_condition` proves $\bar{\mathcal{C}}_1 + \bar{\mathcal{C}}_2 \subseteq \bar{\mathcal{C}}_{z_1}$, `Papers.arxiv_2303_00432.ex_direct_sum_R3` proves $\mathcal{C}_1 \vec{\oplus} \mathcal{C}_{2^*} = \mathbb{R}^3$, and `Papers.arxiv_2303_00432.ex_transient_realizable` proves transient realizability via Corollary 1.

## Source & Attribution

- **Title**: *Realization of the transient dynamics of dimension-varying control systems*
- **Author(s)**: Naqi Fan, Lijun Zhang
- **Copyright**: Copyright © 2023 Naqi Fan, Lijun Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.00432 (`arXiv:2303.00432v1`); arXiv math.OC (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

- `Papers/arxiv_2303_00432/` — Top-level umbrella re-exporting all five paper modules.
- `Papers/arxiv_2303_00432/QuotientSpaces.lean` — Section 2.1 (Definitions 1–4): vector equivalence $\vec{\leftrightarrow}$, irreducible representatives, quotient vector space $\Omega$ (via `PaperLib.Analysis.LocallyConvex.CrossDimensionalSpace`), matrix $\mathbf{J}$-equivalence $\sim_{\mathbf{J}}$, and the second semi-tensor matrix product $\hat{A} \vec{\circ} \hat{B}$ (via `PaperLib.LinearAlgebra.SemiTensorProduct.Basic`).
- `Papers/arxiv_2303_00432/QuotientActions.lean` — Sections 2.1–2.2 (Definitions 5–9): matrix vector-equivalence $\bar{B}$, quotient actions $\hat{A} \vec{\circ} \bar{x}$ and $\hat{A} \vec{\circ} \bar{B}$, projecting linear control systems onto $\Omega$, lifting equivalence of control systems, and transient realizability on $\Omega$.
- `Papers/arxiv_2303_00432/ControllabilityAndTransform.lean` — Section 3 (Lemma 1, Definition 10, Lemmas 2–3): continuous-time Gramian characterization of controllability on $\bar{\mathcal{C}}$ (via `PaperLib.Optimization.Control.Controllability.ContinuousGramian` and `PaperLib.LinearAlgebra.KalmanObservability.Decomposition`), quotient controllable subspace, pseudo-coordinate transformations $\langle T_\Lambda \rangle$, and trajectory/subspace covariance.
- `Papers/arxiv_2303_00432/TransientRealization.lean` — Section 4 (Definitions 11–12, Theorem 1, Corollary 1): cross-dimensional subspace sum $|\vec{+}$, embedded direct sum $\vec{\oplus}$, zero-padded auxiliary system $\Sigma_3$, Kalman block coordinate transformation, and transient realization theorems on $\Omega$ (`theorem1_transient_realization`) and Euclidean space (`corollary1_euclidean_realization`).
- `Papers/arxiv_2303_00432/TransientModelingAndExample.lean` — Section 5 (Corollary 2, Proposition 1 refutation/repair, Remark 1, Example 1): necessary and sufficient subspace condition $\bar{\mathcal{C}}_1 + \bar{\mathcal{C}}_2 \le \bar{\mathcal{C}}_z$ (`corollary2_necessary_condition`, `corollary2_sufficient_for_C1_C2_steering`), lifted transient model $(\mathbf{A}_z, \mathbf{B}_z)$, refutation and repair of Proposition 1, Remark 1 (`remark1_generalized_transient_steering`), and full symbolic verification of Example 1 (`ex_controllabilitySubspace_z1`, `ex_corollary2_condition`, `ex_direct_sum_R3`, `ex_transient_realizable`, plus printed matrix entry formalization notes `ex_Cz1_erratum_entry_2_1` and `ex_Cz1_erratum_entry_4_2`).

## Scope

- Every theorem in `Papers.arxiv_2303_00432` is proved using only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- Figure 1 (`clutch.jpg`) in Section 1 is a schematic physical illustration of the vehicle clutch system; all mathematical definitions, lemmas, theorems, corollaries, remarks, and algebraic/control-theoretic claims of Example 1 are formalized (with Proposition 1 refuted and repaired as documented in `## Formalization Notes`).
