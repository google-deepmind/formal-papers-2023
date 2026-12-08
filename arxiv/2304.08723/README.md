# Formalization of `arXiv:2304.08723v3`: Root-$T\overline{T}$ Deformed Boundary Conditions in Holography

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This section logs verified statement discrepancies identified while formalizing Stephen Ebert, Christian Ferko, and Zhengdi Sun, *Root-$T \overline{T}$ Deformed Boundary Conditions in Holography*, `arXiv:2304.08723v3` (`Phys. Rev. D 107 (2023) 12, 126022`). Every item below is accompanied by a formal counterexample theorem under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) and a sharp amended theorem in `Papers.arxiv_2304_08723`.

---

### 1. Determinant Formula for $\mathcal{R}^{(0)}$ with Lowered Indices

- **Source location**: Section 1, Eq. (1.10) ($\mathcal{R}^{(0)} = \sqrt{-\det(\widetilde{T}_{\alpha\beta}^{(0)})}$).
- **Note**: In two dimensions, the scalar invariant satisfies
  $$\bigl(\mathcal{R}^{(0)}\bigr)^2 = -\det\bigl((\gamma^{(0)})^{-1} \widetilde{T}^{(0)}\bigr) = -\frac{\det(\widetilde{T}^{(0)})}{\det(\gamma^{(0)})}.$$
  Consequently, $\sqrt{-\det(\widetilde{T}_{\alpha\beta}^{(0)})}$ agrees with $\mathcal{R}^{(0)}$ only when $\det(\gamma^{(0)}) = 1$ (in standard $(-,+)$ signature with $\det(\gamma^{(0)}) = -1$, one instead has $\mathcal{R}^{(0)} = \sqrt{+\det(\widetilde{T}^{(0)})}$). On the paper's own Bañados boundary metric $ds^2 = du\,dv$ (Section 4.1), $\det(\gamma^{(0)}) = -1/4$, so $-\det(\widetilde{T}^{(0)})$ is negative for generic traceless Lorentzian stress tensors.
- **Formal counterexample**: `Papers.arxiv_2304_08723.erratum_rootTT_det_down_counterexample` (`Papers/arxiv_2304_08723/MetricAlgebra.lean`) constructs the Lorentzian metric $\gamma = \begin{pmatrix} 0 & 1/2 \\ 1/2 & 0 \end{pmatrix}$ (`IsLorentzianMatrix2 γ`, $\det \gamma = -1/4$) and traceless symmetric stress tensor $T = \begin{pmatrix} 1/2 & 0 \\ 0 & 1/2 \end{pmatrix}$, proving `rootTTOperator γ T = 1` while `-(tracelessPart γ T).det = -1/4` and `Real.sqrt (-(tracelessPart γ T).det) ≠ rootTTOperator γ T`.
- **Formalization**: `Papers.arxiv_2304_08723.rootTTOperator_eq_sqrt_neg_det_mixed` (`MetricAlgebra.lean`) establishes $\mathcal{R} = \sqrt{-\det(\gamma^{-1}\widetilde{T})}$ for every nonsingular $2\times 2$ metric $\gamma$, together with `rootTTOpSq_eq_neg_det_div_det`, `rootTTOperator_eq_sqrt_neg_det_of_det_eq_one`, and `rootTTOperator_eq_sqrt_det_of_det_eq_neg_one`.

---

### 2. Missing $1/R$ Factor in Doubly-Deformed CFT Cylinder Energy Levels

- **Source location**: Section 3.2 (doubly-deformed CFT cylinder energy formula).
- **Note**: The paper writes the doubly-deformed CFT energy level as
  $$E_n(R, \mu, \lambda) = \frac{R}{2\lambda} \left( \sqrt{1 + 4\lambda \left( \cosh(\mu) E_n^{(0)} + \sinh(\mu) \sqrt{(E_n^{(0)})^2 - P_n^2} \right) + \frac{4\lambda^2}{R^2} P_n^2} - 1 \right),$$
  and claims in Section 3.2 that it solves both the root-$T\overline{T}$ energy flow PDE and the $T\overline{T}$ inviscid Burgers' equation $\partial_\lambda E_n - E_n \partial_R E_n - P_n^2 / R = 0$. In fact, substituting the root-$T\overline{T}$-deformed seed $E_n(R, \mu)$ into the $T\overline{T}$ energy formula in Section 3.2 requires $4\lambda E_n(R, \mu) / R$ rather than $4\lambda E_n(R, \mu)$ (omitting a factor of $1/R$ needed both dimensionally and for the Burgers' PDE whenever $R \neq 1$).
- **Formal counterexample**: `Papers.arxiv_2304_08723.erratum_doublyDeformedEnergyCFT_literal_counterexample` (`Papers/arxiv_2304_08723/CylinderUniqueness.lean`) proves that at $R = 2, \mu = 0, \lambda = 1$ with CFT seed $E_n^{(0)} = 1/R$ and $P_n = 0$, the literal formula `doublyDeformedEnergyCFTSourceLiteral` fails the inviscid Burgers' equation (`dE_dlam ≠ E * dE_dR + P^2 / R`).
- **Formalization**: `Papers.arxiv_2304_08723.doublyDeformedEnergyCFT` (`CylinderUniqueness.lean`) restores the $1/R$ factor (`ttEnergyCFT (rootTTEnergyCFT E0 P0 mu) P0 R lam`), coincides with the printed expression at $R = 1$ (`doublyDeformedEnergyCFT_eq_literal_at_unit_radius`), and satisfies both commuting flow equations for all $R > 0$, $\lambda \neq 0$, $|p| \le |a|$, and positive square-root discriminants (`doublyDeformedEnergyCFT_solves_both`).

---

### 3. Missing Factor of $2$ in the Covariant Chern-Simons Boundary Stress Tensor

- **Source location**: Section 4.2 (covariant Chern-Simons boundary stress tensor under the vielbein normalization conventions of Section 4.2).
- **Note**: Under the paper's normalization $\gamma_{ij} = 2 e_i^a \eta_{ab} e_j^b$, $\epsilon_{ab} = \begin{bmatrix} 0 & 1 \\ -1 & 0 \end{bmatrix}$, $\epsilon^{ij} = \frac{1}{2e} \begin{bmatrix} 0 & 1 \\ -1 & 0 \end{bmatrix}$, $T^i_a = \frac{1}{4\pi G} \epsilon_{ab} \epsilon^{ij} f_j^b$, and the flat seed $e_i^a, f_i^a$ in Section 4.2, lowering indices via $T_{ij} = T^k_a e_j^a g_{ki}$ produces $\frac{1}{2} \begin{bmatrix} T_{zz} & T_{z\bar{z}} \\ T_{z\bar{z}} & T_{\bar{z}\bar{z}} \end{bmatrix}$ rather than $\begin{bmatrix} T_{zz} & T_{z\bar{z}} \\ T_{z\bar{z}} & T_{\bar{z}\bar{z}} \end{bmatrix}$, because $\epsilon^{ij}$ includes a factor of $1/2$ while $\gamma_{ki}$ includes a factor of $2$ (which cancels in the mixed contractions differently from the convention without factor $2$).
- **Formal counterexample**: `Papers.arxiv_2304_08723.erratum_covariant_stress_factor_half` (`Papers/arxiv_2304_08723/ChernSimons.lean`) shows for every $G \neq 0$ and every nonzero $(T_{zz}, T_{z\bar{z}}, T_{\bar{z}\bar{z}})$ that `covStressPaper (flatExpectation G Tzz Tzzb Tzbzb) flatVielbein G` equals `(1 / 2 : ℝ) • !![Tzz, Tzzb; Tzzb, Tzbzb]` and is strictly unequal to `!![Tzz, Tzzb; Tzzb, Tzbzb]`. Joint satisfiability on non-degenerate conformal and non-conformal seeds is proved in `covariant_errata_nonvacuous`.
- **Formalization**: `Papers.arxiv_2304_08723.covStress` (`ChernSimons.lean`) sets $T_{ij} = 2 T^k_a e_j^a g_{ki}$, recovering `!![Tzz, Tzzb; Tzzb, Tzbzb]` together with $g^{ij} T_{ij} = -2 T_{z\bar{z}}$ and $T^{ij} T_{ij} = 2(T_{zz} T_{\bar{z}\bar{z}} + T_{z\bar{z}}^2)$ (`covStress_flat`).

---

### 4. Signs and $4\pi G$ Factors in Covariant Chern-Simons Root-$T\overline{T}$ Boundary Conditions

- **Source location**: Section 4.2 (covariant Chern-Simons root-$T\overline{T}$ boundary conditions for conformal and non-conformal seeds; note also that the text's cross-reference to the $T\overline{T}$ Chern-Simons mixed boundary conditions in Appendix A.2 was intended to refer to the root-$T\overline{T}$ deformed boundary conditions in Eq. (1.9)).
- **Note**: For a CFT seed, Section 4.2 writes
  $$e_i^a(\mu) = \cosh\left(\frac{\mu}{2}\right) e_i^a(0) + \frac{\sinh(\mu/2)}{\mathcal{R}^{(0)}} f_i^a(0), \qquad f_i^a(\mu) = \cosh\left(\frac{\mu}{2}\right) f_i^a(0) + \sinh\left(\frac{\mu}{2}\right) \mathcal{R}^{(0)} e_i^a(0),$$
  and states that replacing $f_i^a$ with $\widetilde{f}_i^a$ covers non-conformal seeds and reproduces the deformed metric and stress tensor. Under the conventions of Section 4.2:
  1. $f_i^a$ carries a factor of $4\pi G$ relative to $T_{ij}$ whereas $\mathcal{R}^{(0)}$ does not, so $\mathcal{R}^{(0)}$ must appear as $4\pi G \mathcal{R}^{(0)}$.
  2. The $+\sinh(\mu/2)$ signs reverse the sign of $\mu$ (even when $4\pi G = 1$), producing $\gamma^{(-\mu)}$ and $\widetilde{T}^{(-\mu)}$ instead of $\gamma^{(\mu)}$ and $\widetilde{T}^{(\mu)}$.
  3. On non-conformal seeds, replacing $f_i^a$ by $\widetilde{f}_i^a$ yields the traceless component $\widetilde{f}_i^a(\mu)$; the full deformed expectation value $f_i^a(\mu)$ requires adding the trace piece $4\pi G (e_j^b T^j_b)\, e_i^a(\mu)$.
- **Formal counterexamples**: `Papers.arxiv_2304_08723.erratum_covariant_rootTT_bcs_sign`, `Papers.arxiv_2304_08723.erratum_covariant_rootTT_expectation_sign`, and `Papers.arxiv_2304_08723.erratum_covariant_rootTT_bcs` (`Papers/arxiv_2304_08723/ChernSimons.lean`), jointly witnessed as non-vacuous in `covariant_errata_nonvacuous`.
- **Formalization**: `Papers.arxiv_2304_08723.covRootTTVielbein`, `Papers.arxiv_2304_08723.covRootTTTracelessExpectation`, and `Papers.arxiv_2304_08723.covRootTTExpectation` (`ChernSimons.lean`) use $-\sinh(\mu/2)$, $4\pi G \mathcal{R}^{(0)}$, and the restored trace term, reproducing `rootTTDeformedMetric`, `rootTTDeformedTraceless`, and `rootTTDeformedStress` for arbitrary conformal and non-conformal Lorentzian seeds (`covRootTT_reproduces_metric_and_stress`) and matching the coordinate-approach Bañados connections (`covRootTT_banados_matches_coord`).

## Source & Attribution

- **Title**: *Root-$T \overline{T}$ Deformed Boundary Conditions in Holography*
- **Author(s)**: Stephen Ebert, Christian Ferko, Zhengdi Sun
- **Copyright**: Copyright © 2023 Stephen Ebert, Christian Ferko, Zhengdi Sun (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.08723 (`arXiv:2304.08723v3`); DOI: https://doi.org/10.1103/PhysRevD.107.126022; Phys.Rev.D 107 (2023) 12, 126022
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope

This formalization covers all mathematical definitions, algebraic identities, variational derivations, consistency and uniqueness theorems, Bañados metric-formalism and Chern-Simons calculations, Cardy entropy scaling, and Appendix A $T\overline{T}$ counterparts in Sections 1–5 and Appendices A.1–A.2 of `arXiv:2304.08723v3`.

- **Namespace**: All declarations are placed inside `namespace Papers.arxiv_2304_08723`.
- **Figures and diagrams**: The Euclidean cylinder geometry (Section 3.2) and its stress tensor are formalized in `CylinderUniqueness.lean` (`cylinderStressTensor`); the $T\overline{T}$ / root-$T\overline{T}$ commutativity diagram (Section 3.1) is formalized on deformed boundary conditions in `Consistency.lean` (`ttbar_rootTT_commute_metric`, `ttbar_rootTT_commute_stress`) and on cylinder energies in `CylinderUniqueness.lean` (`doublyDeformedEnergyCFT_solves_both`).
- **Source discrepancies**: Four statement discrepancies in the source preprint are formally counterexampled under standard Lean axioms and amended in [Formalization Notes](#formalization-notes):
  1. Lowered-index determinant formula for $\mathcal{R}^{(0)}$ (Section 1, Eq. (1.10)) — `erratum_rootTT_det_down_counterexample` and repair `rootTTOperator_eq_sqrt_neg_det_mixed` (`MetricAlgebra.lean`).
  2. Missing $1/R$ factor in the doubly-deformed cylinder energy formula (Section 3.2) — `erratum_doublyDeformedEnergyCFT_literal_counterexample` and repair `doublyDeformedEnergyCFT_solves_both` (`CylinderUniqueness.lean`).
  3. Missing factor of $2$ in the covariant Chern-Simons stress tensor (Section 4.2) — `erratum_covariant_stress_factor_half` and repair `covStress_flat` (`ChernSimons.lean`).
  4. Sign of $\sinh(\mu/2)$, missing $4\pi G$ factors, and trace-term restoration in covariant Chern-Simons root-$T\overline{T}$ boundary conditions (Section 4.2) — `erratum_covariant_rootTT_bcs_sign`, `erratum_covariant_rootTT_expectation_sign`, `erratum_covariant_rootTT_bcs`, and repairs `covRootTT_reproduces_metric_and_stress` / `covRootTT_banados_matches_coord` (`ChernSimons.lean`).
- **Conclusion outlook remarks**: In Section 5 (*Conclusion and Outlook*), the Cardy entropy inversion and effective central charge scaling $c_{\mathrm{eff}} = c e^{-\mu}$ are formalized in `MetricGravity.lean`, while the open outlook discussions of perturbative correlation functions and the modular torus partition-function flow equation (deferred by the authors to future work) are speculative conjectures left unproved in the paper itself.

---

## Module Map

Root umbrella module: `Papers/arxiv_2304_08723/`.

| Module | Source Coverage | Key Formalized Results |
|:--- |:--- |:--- |
| [`MetricAlgebra.lean`](Papers/arxiv_2304_08723/MetricAlgebra.lean) | Sec. 1–3 | `IsLorentzianMatrix2`, invariants `stressTrace` ($x_1$) and `stressSqTrace` ($x_2$), `ttbarOperator`, `rootTTOperator`, $2\times 2$ Cayley-Hamilton reductions (`fin2_cayleyHamilton`, `traceless_sq_eq_rootTTOpSq_smul`, `stress_sq_decomp`), Note 1 counterexample & repair |
| [`BoundaryConditions.lean`](Papers/arxiv_2304_08723/BoundaryConditions.lean) | Sec. 1, 2.3, App. A.1 | `ttDeformedMetric`, `ttDeformedStress`, $T\overline{T}$ ODE system (`ttDeformed_ode_metric`, `ttDeformed_ode_traceRev`, `ttDeformed_ode_sq`), `rootTTDeformedMetric`, `rootTTDeformedStress`, determinant and $\mathcal{R}$ invariances |
| [`GeneratingFunctional.lean`](Papers/arxiv_2304_08723/GeneratingFunctional.lean) | Sec. 2.1–2.3 | Multi-trace variational shift (`multiTraceDeformed_first_variation`, `doubleTrace_generating_shift`), Gaussian Hubbard-Stratonovich identity (`hubbardStratonovich_gaussian_identity`, `hubbardStratonovich_saddle_point`), weighted Euler homogeneity PDE and CFT limit uniqueness |
| [`VariationalFlow.lean`](Papers/arxiv_2304_08723/VariationalFlow.lean) | Sec. 2.3 | $T\overline{T}$ variational flow for arbitrary $\lambda$ (`ttbar_variational_flow`, `ttbar_variational_flow_at_zero`), matrix-inverse derivative (`hasDerivAt_matrix_inv`), root-$T\overline{T}$ variational invariance & differential flow (`rootTT_variation_trace_identity`, `rootTTDeformed_variational_invariant`, `rootTTDeformed_variational_deriv_zero`) |
| [`Consistency.lean`](Papers/arxiv_2304_08723/Consistency.lean) | Sec. 3.1 | Conformal-seed ansatz ODE/functional uniqueness (`conformalSeed_f12_ode_unique`, `conformalSeed_f12_functional_unique`, `conformalSeed_eq_rootTTDeformed`), additive group laws (`rootTTDeformedMetric_add`, `rootTTDeformedStress_add`), $T\overline{T}$ / root-$T\overline{T}$ commutativity and uniqueness (`ttbar_rootTT_commute_metric`, `ttbar_rootTT_commute_stress`, `commutativity_forces_eq_one`) |
| [`CylinderUniqueness.lean`](Papers/arxiv_2304_08723/CylinderUniqueness.lean) | Sec. 3.2 | Cylinder deformed spectra (`ttEnergyCFT`, `rootTTEnergyCFT`, `doublyDeformedEnergyCFT`), Note 2 counterexample & repair (`doublyDeformedEnergyCFT_solves_both`), `cylinderStressTensor`, mixed second partials (`mixed_partials_eq_1245`, `mixed_partials_split_eqs`), uniqueness PDE (`uniqueness_pde_recover_rootTT`) |
| [`MetricGravity.lean`](Papers/arxiv_2304_08723/MetricGravity.lean) | Sec. 4.1, Sec. 5 | Canonical `banadosMetric` (`ContMDiffNondegenerateMetric`, `IsLorentzianMetric 2`), Fefferman-Graham termination, root-$T\overline{T}$ deformed Bañados geometry & energy spectrum (`rootTT_energy_spectrum`), superluminal propagation (`rootTTFlatMetric`, `rootTTFlat_superluminal_of_neg` relative to `minkowskiMetric2`), Cardy entropy scaling (`cardy_exponent_scaling`, `cardy_effective_central_charge`) |
| [`TTGravity.lean`](Papers/arxiv_2304_08723/TTGravity.lean) | App. A.1 | $T\overline{T}$-deformed Bañados Fefferman-Graham expansion, state-dependent coordinates, conservation and trace-flow (`ttDeformedStressUV_trace_flow`, `ttDeformedStressUV_conserved`), horizon matching (`tt_matching`), holographic $T\overline{T}$ energy spectrum (`tt_energy_spectrum`) |
| [`ChernSimons.lean`](Papers/arxiv_2304_08723/ChernSimons.lean) | Sec. 4.2 | $\mathfrak{sl}(2, \mathbb{R})$ Bañados connections via `TauCeti.slFinTwoBasis`, flatness & radial gauge (`banadosConn_flat`, `banadosConnU_eq_radialGauge`), coordinate root-$T\overline{T}$ diagonalization/entropy/variation/energy, covariant formalism, Formalization notes 3 & 4 counterexamples, adjusted formulations (`covRootTT_reproduces_metric_and_stress`), and coordinate equivalence (`covRootTT_banados_matches_coord`) |
| [`TTChernSimons.lean`](Papers/arxiv_2304_08723/TTChernSimons.lean) | App. A.2 | $T\overline{T}$-deformed bulk/boundary Chern-Simons connections, diagonalization (`ttBdry_diag`), entropy (`tt_cs_entropy`), first variation (`tt_cs_boundary_variation`), and boundary action agreement with $E_\lambda$ (`tt_cs_boundary_action_eq_energy`) |

---

## Verification

Verified on a frozen git commit with zero `sorry`s under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):
- `lake build`
- `lake exe runLinter --no-build` (and all submodules)
- `lake exe module-system Papers.arxiv_2304_08723` (and all submodules)
- `lake exe axioms --module Papers.arxiv_2304_08723` (and all submodules)
