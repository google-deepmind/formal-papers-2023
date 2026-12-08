# Geometry of a Weak Para-$f$-Structure (`arXiv:2306.03062v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Geometry of a weak para-$f$-structure*
- **Author(s)**: Vladimir Rovenski
- **Copyright**: Copyright © 2023 Vladimir Rovenski (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.03062 (`arXiv:2306.03062v1`); arXiv math.DG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Overview

This directory contains a complete Lean 4 formalization of Vladimir Rovenski, *Geometry of a weak
para-$f$-structure* (`arXiv:2306.03062v1`), verified from the standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero `sorry`s, zero raw `axiom`s, and zero `megatheorem`s
(with five discrepancies in the source preprint — including the failure of Theorem 5.1 for $p \ge 2$
and of non-metric Proposition 1.1(a) — formally witnessed by concrete counterexamples and proved in
sharply repaired form as documented under `## Formalization Notes` below).

A **metric weak para-$f$-structure** on a smooth pseudo-Riemannian manifold $(M, g)$ generalizes
classical para-$f$-structures ($f^3 - f = 0$, $p$ characteristic vector fields) and metric weak
almost paracontact structures ($p = 1$) by replacing the identity on $f(TM)$ with a smooth
nonsingular $(1,1)$-tensor field $Q$ satisfying:
$$f^3 - fQ = 0, \qquad Q|_{\ker f} = \operatorname{id}, \qquad
  f^2 = Q - \sum_{i=1}^p \eta^i \otimes \xi_i, \qquad \eta^i(\xi_j) = \delta^i_j,$$
$$g(fX, fY) = -g(X, QY) + \sum_{i=1}^p \eta^i(X)\eta^i(Y).$$

---

## Canonical Differential-Geometric Carriers

All manifold, bundle, connection, differential-form, Lie-derivative, and curvature operations are
grounded directly in `Mathlib`, `TauCeti`, and `PaperLib`:

- **Smooth manifolds and vector bundles**: `IsManifold I ∞ M`, `TangentSpace I x`, `ContMDiff` /
  `MDiffAt` sections (`Mathlib.Geometry.Manifold`).
- **Pseudo-Riemannian metrics & Levi-Civita connection**:
  `TauCeti.Manifold.ContMDiffNondegenerateMetric`, `leviCivitaConnection`, `koszul`,
  `IsLeviCivitaConnection`, `IsMetricCompatible`, `CovariantDerivative.hom`.
- **Paracontact & foliation carriers**:
  `TauCeti.ParacontactStructure`, `TauCeti.ParacontactMetric`
  (`PaperLib.Geometry.Contact.Paracontact`), `TauCeti.Manifold.IsInvolutiveDistribution`,
  `TauCeti.Manifold.IsDistributionFrameOn`, `TauCeti.Manifold.IsContMDiffDistribution`.
- **Differential forms, exterior derivatives, symplectic & orientation carriers, and curvature**:
  `TauCeti.SmoothForm`, `SmoothForm.mextDeriv_apply_one` / `mextDeriv_apply_two`, `mlieBracket`,
  `TauCeti.SymplecticForm` (`exists_isDarbouxBasis`, `exists_isDarbouxBasis_of_finrank_eq`),
  `TauCeti.Manifold.Orientation.ofTopForm`, `TauCeti.Orientable`,
  `TauCeti.Manifold.ContMDiffNondegenerateMetric.sectionalCurvature`,
  `TauCeti.Manifold.CovariantDerivative.curvatureTensor`
  (`PaperLib.Geometry.PseudoRiemannian.Curvature`).

---

## Module Architecture & TeX-to-Lean Map

| Module | Contents & Source Items (`arXiv:2306.03062v1`) |
| :--- | :--- |
| `Papers/arxiv_2306_03062/` | Umbrella module publicly re-exporting all ten submodules. |
| `Defs.lean` | Core Section 1 structures (`WeakAlmostParaFPointwise`, `WeakParaF`, `WeakAlmostParaF`, `MetricWeakParaF`) and pointwise bundle operators (`f`, `Q`, `Qtilde`, `QEquiv`, `Qinv`, `horizProj`, `vertProj`, `kerDist`, `imgDist`). |
| `PointwiseAlgebra.lean` | Section 1 algebraic & metric identities: **Proposition 1.1** (`WeakAlmostParaFPointwise.proposition_1_1`, `WeakAlmostParaF.proposition_1_1`, `MetricWeakParaF.proposition_1_1`, `WeakAlmostParaF.{f_ξ, Q_ξ, η_Q, Q_f_comm}`, `MetricWeakParaF.{f_ξ, Q_apply_ξ, η_f, η_Q, Q_f_comm, metric_f_left, metric_Q_left}`), **Remark 1.2** (`compatibleMetricAt_of_skewFrame`, `compatibleMetricAt_of_totalSkewFrame`), **Remark 1.3** (`isCompl_imgDist_kerDist`, `eigenspace_f_isCompl_and_finrank_eq`, `eigenspace_f_decomp_of_posDef_Q`), **Remark 1.4** (`prodBarF`, `prodBarQ`, `prodBarF_sq_eq_prodBarQ`, `prodBarFPaper`), Eq. (3) (`f_mem_imgDist`), `TauCeti` paracontact bridges (`toParacontactStructure`, `toParacontactMetric`), and smoothness/differentiability helpers. |
| `Tensors.lean` | Fundamental $2$-form $\Phi$ (`Phi`, `PhiForm`), characteristic $1$-forms (`etaForm`), **Remark 1.1** Cartan bridges (`mextDeriv_etaForm_eq_two_mul_dEta`, `mextDeriv_PhiForm_eq_three_mul_dPhi`), Nijenhuis torsion `[f, f]`, structural tensors $N^{(1)}, N^{(2)}_i, N^{(3)}_i, N^{(4)}_{ij}$, printed `N5Paper` and repaired `N5`, $h_i$, $h_i^*$, Levi-Civita connection `cov`, `covDerivFTensor`, and all classes in **Definition 1.1** (`IsWeakParaK`, `IsWeakAlmostParaS`, `IsWeakParaS`, `IsWeakAlmostParaC`, `IsWeakParaC`, `IsParaS`, `IsTotallyGeodesicDist`, `IsRiemannianFoliation`). |
| `Geometry.lean` | Repaired Eq. (11) (`nijenhuis_xi_eq_repaired`), **Proposition 2.1** (`proposition_2_1`), **Theorem 2.1** (`theorem_2_1`), **Theorem 2.2** (`theorem_2_2`), **Theorem 2.3** (`theorem_2_3`). |
| `CovDerivFormula.lean` | **Proposition 2.2** (`proposition_2_2`, Eq. (34)), skew-symmetry & $C^\infty$-tensoriality of $N^{(5)}$ (`N5_skew`, `N5_congr_of_apply_eq`, `N5_smul_first/second/third`), **Remark 2.1** (`N5_xi_mid`, `N5_xi_right`, `N5_xi_left`, `N5_xi_left_eq_metric_lieDerivEnd_Qtilde`), **Corollary 2.1** (`corollary_2_1`, Eqs. (38), (39), (30)). |
| `TensorH.lean` | Section 3 properties of $h_i = \frac{1}{2}N^{(3)}_i$: Eqs. (40), (41), (50), **Proposition 3.1** (`proposition_3_1`: Eqs. (42), (43), sign-repaired Eq. (44)), **Remark 3.1** (`hOpTensor_mem_imgDist_of_isWeakAlmostParaS`, `hOpStar_xi_eq_zero_of_isWeakAlmostParaS`), **Corollary 3.1** (`corollary_3_1`, Eq. (55)). |
| `RigidityParaS.lean` | Section 4 rigidity: **Proposition 4.1** (`proposition_4_1`, Eq. (56)), **Remark 4.1** (`metric_f_cov_xi_of_isWeakParaS`, `f_cov_xi_of_isWeakParaS`, `cov_xi_eq_neg_f_of_isParaS`), **Theorem 4.1** (`theorem_4_1`: `IsWeakParaS ↔ IsParaS`), **Corollary 4.1** (`corollary_4_1`), **Corollary 4.2** (`corollary_4_2`). |
| `WeakParaC.lean` | Section 5 weak para-$C$-structures: **Proposition 5.1** (`proposition_5_1`, Eqs. (62)–(64)), repaired **Theorem 5.1** (`theorem_5_1_repaired`), **Corollary 5.1** (`corollary_5_1`), **Corollary 5.2** (`corollary_5_2`), **Example 5.1** (`example5_1`, `isWeakParaC_example5_1`, `example5_1_nonclassical_witness`, `example5_1_f_coords`, `example5_1_Q_coords`). |
| `Counterexamples.lean` | Curved 3D Heisenberg smooth family (`heisenbergWeakParaS`, `heisenbergParaS`, `heisenbergExp`), flat $\mathbb{R}^4$ rotated-frame manifold (`rotatedFlat4`), concrete non-degenerate witnesses for every structural class, and formal standard-Lean-axioms disproofs for all five source discrepancies documented below. |
| `VolumeForm.lean` | Symplectic restriction `phiSymp`, even horizontal rank (`even_finrank_imgDist`, `finrank_kerDist`, `finrank_imgDist_eq_two_mul`, `main.tex:129`), non-vanishing top form $\eta^1 \wedge \dots \wedge \eta^p \wedge \Phi^n \neq 0$ (`etaPrefix`, `volumeForm`, `volumeForm_apply_darboux`, `volumeForm_ne_zero`, `main.tex:293`), canonical manifold orientation & orientability (`orientation`, `orientable`, `main.tex:295`), and `remark_and_volume_witnesses`. |

---

## Formalization Notes

Five discrepancies in `main.tex` (`arXiv:2306.03062v1`) — ranging from sign and omitted-term errors
to missing hypotheses in Proposition 1.1(a) and Theorem 5.1 — were identified during formalization.
Each is formally witnessed by a concrete standard-Lean-axioms counterexample in
`Counterexamples.lean` and paired with a proved sharp repair preserving all downstream results:

1. **Non-metric Proposition 1.1(a) without $\eta^i|_{f(TM)} = 0$ (`main.tex:141, 204–208`, `arXiv:2306.03062v1`)**:
   In the non-metric setting, Eq. (1) and Eq. (2) with $Q$ nonsingular and
   $\ker f = \operatorname{span}\{\xi_i\}$ do not force $\eta^i \circ f = 0$, $\eta^i \circ Q = \eta^i$,
   or $[Q, f] = 0$ because $Q - f^2$ may carry an $\operatorname{im}(\eta^i \circ f) \otimes \xi_i$
   shear. Formal counterexample: `Papers.arxiv_2306_03062.disproof_nonmetric_prop_1_1a`
   (`Counterexamples.lean`). Repair: adding $\eta^i \circ f = 0$ (`WeakAlmostParaFPointwise.η_f`,
   `WeakAlmostParaF.η_f`) recovers all conclusions of Proposition 1.1(a), while in the metric
   setting (`MetricWeakParaF`) metric compatibility (Eq. (8)) proves `MetricWeakParaF.η_f`
   unconditionally without extra assumptions (`PointwiseAlgebra.lean`).
2. **Sign in Remark 1.4 product endomorphism (`main.tex:355, 363`, `arXiv:2306.03062v1`)**:
   Because a weak para-$f$-structure satisfies $f^2 = +Q - \sum_i \eta^i \otimes \xi_i$, the
   printed formula $\bar f(X, \sum a^i\partial_i) = (fX - \sum a^i\xi_i, \sum \eta^j(X)\partial_j)$
   (`WeakAlmostParaFPointwise.prodBarFPaper`) satisfies neither $\bar f^2 = -\bar Q$ nor
   $\bar f^2 = +\bar Q$: `Papers.arxiv_2306_03062.disproof_remark_1_4_prodBarFPaper`
   (`Counterexamples.lean`). Replacing $-\sum a^i\xi_i$ by $+\sum a^i\xi_i$
   (`WeakAlmostParaFPointwise.prodBarF`) yields `prodBarF_sq_eq_prodBarQ` ($\bar f^2 = +\bar Q$).
3. **Omitted $+X(g(fY, \widetilde{Q}Z))$ term in $N^{(5)}$ (`main.tex:616–617, 650, 667`, `arXiv:2306.03062v1`)**:
   In Proposition 2.2, expanding $X(\Phi(fY, fZ))$ in $-3\,d\Phi(X, fY, fZ)$ when
   $Q \neq \operatorname{id}$ produces $-X(g(fY, \widetilde{Q}Z))$ (`MetricWeakParaF.Phi_f_f`), so
   $N^{(5)}$ requires the balancing term $+X(g(fY, \widetilde{Q}Z))$ (`MetricWeakParaF.N5`).
   Without it, `MetricWeakParaF.N5Paper` fails $C^\infty$-linearity in its third slot
   (`Papers.arxiv_2306_03062.disproof_N5Paper_non_tensorial`) and falsifies Eq. (34)
   (Proposition 2.2), Eqs. (38) & (39) (Corollary 2.1), and Eq. (42)
   (Proposition 3.1) on the curved 3D manifold `heisenbergExp`
   (`Papers.arxiv_2306_03062.disproof_N5Paper_formulas`). With `MetricWeakParaF.N5`,
   `proposition_2_2`, `N5_skew`, `N5_congr_of_apply_eq`, `N5_smul_first/second/third`, Remark 2.1
   (`N5_xi_left` incorporating $+\xi_i(g(fY, \widetilde{Q}Z))$), `corollary_2_1`, `proposition_3_1`,
   `corollary_3_1`, `proposition_4_1`, and `proposition_5_1` all hold unconditionally.
4. **Sign in Proposition 3.1, Eq. (44) (`main.tex:753, 850`, `arXiv:2306.03062v1`)**:
   The printed sign $-\frac{1}{2}\pounds_{\xi_i}\widetilde{Q}$ is $+\frac{1}{2}\pounds_{\xi_i}\widetilde{Q}$
   (`∇_{ξ_i}\widetilde{Q}` enters positively when differentiating $f^2 = \operatorname{id} + \widetilde{Q} - \sum_j \eta^j \otimes \xi_j$).
   Formal counterexample on `heisenbergExp`: `Papers.arxiv_2306_03062.disproof_prop_3_1_E31A_neg_sign`.
   Repaired identity: `MetricWeakParaF.hOp_f_add_f_hOp_of_isWeakAlmostParaS` and `proposition_3_1`
   (`TensorH.lean`).
5. **Missing outer $f$ in Eq. (11) and condition Eq. (67) in Theorem 5.1 for $p \ge 2$ (`main.tex:285, 1102–1110`, `arXiv:2306.03062v1`)**:
   Since $[f, f](X, \xi_i) = f(N^{(3)}_i(X))$, Eq. (11) reads
   $[f, f](X, \xi_i) = f((\nabla_{\xi_i}f)X) - f(\nabla_{fX}\xi_i - f(\nabla_X\xi_i))$
   (`MetricWeakParaF.nijenhuis_xi_eq_repaired`). Consequently, for $p \ge 2$, $\nabla f = 0$ and
   $[\xi_i, \xi_j]^\bot = 0$ (Eq. (66)) do not imply $\nabla_{fX}\xi_i = f(\nabla_X\xi_i)$
   (Eq. (67)), $d\eta^i = 0$, normality, or `IsWeakParaC`, as witnessed on flat
   $\mathbb{R}^4$ (`rotatedFlat4`, $p = 2$, $Q = \operatorname{id}$) by
   `Papers.arxiv_2306_03062.disproof_eq_4_NNxi_and_theorem_5_1` (`Counterexamples.lean`). Adding
   Eq. (67) yields `MetricWeakParaF.theorem_5_1_repaired` for all $p$ (and covers
   `isWeakParaC_example5_1`), while `corollary_5_1` and `corollary_5_2` ($p = 1$, where
   Eq. (67) holds automatically) hold unconditionally as stated (`WeakParaC.lean`).
