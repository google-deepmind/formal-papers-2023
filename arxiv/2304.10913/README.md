# Formalization of `arXiv:2304.10913v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Elizabeth L. Mansfield, *On discrete analogues of potential vorticity for variational shallow water systems* (`arXiv:2304.10913v1`), compiled from `PotVortPrePr-FEMv2.tex` (lines 1–604, up to `\end{document}`). All declarations are inside `namespace Papers.arxiv_2304_10913` and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Map

* [`Papers/arxiv_2304_10913/`](Papers/arxiv_2304_10913/): Top-level library export re-exporting all fifteen modules below.
* [`Papers/arxiv_2304_10913/VariationalCalculus.lean`](Papers/arxiv_2304_10913/VariationalCalculus.lean): Section 2 — $SE(2) = SO(2) \ltimes \mathbb{R}^2$ action and prolongations on plane curves, infinitesimal generator table and invariance PDEs, and first- and second-order 1D Noether identities and conservation laws (`\label{InfDefsXiPhi}`–`\label{casexyuxx}`).
* [`Papers/arxiv_2304_10913/FiniteElement1D.lean`](Papers/arxiv_2304_10913/FiniteElement1D.lean): Section 3 (first half) — 1D partitioned interval meshes, facet jumps, first variation and Finite Element Euler–Lagrange equations, off-shell 1D Finite Element Noether identity, spatial translation linear momentum, and a continuous piecewise-linear ($P_1$) witness.
* [`Papers/arxiv_2304_10913/Noether3D.lean`](Papers/arxiv_2304_10913/Noether3D.lean): Section 2.1 — $(2+1)$-dimensional variational calculus on `(a, b, t)`, $p$-dimensional Stokes conservation remark, infinitesimal criterion with volume-form divergence, $(2+1)$-dimensional Noether identity and conservation law, area-preserving particle relabelling invariance of $\Delta = x_a y_b - x_b y_a$, and particle-relabelling invariant spatial operators `\label{invDiffOps}` with non-commutativity witness.
* [`Papers/arxiv_2304_10913/SmoothPotentialVorticity.lean`](Papers/arxiv_2304_10913/SmoothPotentialVorticity.lean): Section 2.1.1 — Reduced relabelling-invariant Lagrangians $L_{\mathrm{red}}(x, y, \Delta, x_t, y_t)$, repaired smooth linear momenta identities, cross-differentiation potential vorticity conservation law, invariant-curl potential vorticity conservation law with the restored $\Delta$ factor, and a rotating shallow water witness.
* [`Papers/arxiv_2304_10913/ShallowWaterExamples.lean`](Papers/arxiv_2304_10913/ShallowWaterExamples.lean): Section 2.2 (Example 1) — Incompressibility and continuity (`\label{eq:1.1}`–`\label{eq:1.3}`), rotating shallow water momentum and potential-form systems, Salmon's first-order Lagrangian, shallow water potential vorticity conservation, and a rotating shallow water witness.
* [`Papers/arxiv_2304_10913/SemiGeostrophicFormulation.lean`](Papers/arxiv_2304_10913/SemiGeostrophicFormulation.lean): Section 2.2 (Example 2, formulation) — Semi-geostrophic velocity, momentum, classical, and potential-form systems, semi-geostrophic potential vorticity `\label{eq:1.9}`, and Hydon's four-variable first-order Lagrangian (`\label{eq:7.1}`–`\label{eq:7.2}`).
* [`Papers/arxiv_2304_10913/SemiGeostrophicPV.lean`](Papers/arxiv_2304_10913/SemiGeostrophicPV.lean): Section 2.2 (Example 2, potential vorticity conservation) — Extended reduced 9-variable Lagrangians $L_{\mathrm{ext}}(x, y, \Delta, x_t, y_t, u, v, u_t, v_t)$, 4-field smooth linear momenta and cross-differentiation conservation, Hydon potential vorticity density identity, and conservation of $\Omega^*$.
* [`Papers/arxiv_2304_10913/SemiGeostrophicWitnesses.lean`](Papers/arxiv_2304_10913/SemiGeostrophicWitnesses.lean): Section 2.2 (Example 2, joint non-vacuity witnesses) — Explicit steady parabolic shear flow (`h = 1 + b^2`) and rotating nonlinear vortex (`\partial(u_g,v_g)/\partial(x,y) = 16`) witnesses jointly satisfying `\label{eq:1.8}`, and conservation of $\Omega^*$.
* [`Papers/arxiv_2304_10913/FiniteElementPVDefs.lean`](Papers/arxiv_2304_10913/FiniteElementPVDefs.lean): Section 3 (2-field definitions & calculus) — Streamfunction particle relabelling generators (`\xi^a = \varphi_b`, `\xi^b = -\varphi_a`), space-time embedding, Finite Element residual/momentum integrands, repaired Hamiltonian jump density $L - \Delta L_\Delta$, and interior facet cancellation.
* [`Papers/arxiv_2304_10913/FiniteElementPV.lean`](Papers/arxiv_2304_10913/FiniteElementPV.lean): Section 3 (2-field FE identities) — Off-shell Finite Element potential vorticity identity on 2D conforming simplicial meshes (`FiniteElement.IsConformingMesh`) times time slabs $[t_n, t_{n+1}]$ and integral mean-value continuum limit $t_{n+1} \to t_n$.
* [`Papers/arxiv_2304_10913/FiniteElementPVEquiv.lean`](Papers/arxiv_2304_10913/FiniteElementPVEquiv.lean): Section 3 (2-field weak↔strong equivalence & witness) — Equivalence of the weak semi-discrete identity with strong potential vorticity conservation via compactly supported smooth test functions, plus a conforming simplicial mesh witness on `FiniteElement.refSimplex 2`.
* [`Papers/arxiv_2304_10913/FiniteElementExtPVDefs.lean`](Papers/arxiv_2304_10913/FiniteElementExtPVDefs.lean): Section 3 (4-field definitions & local calculus) — Local simplex divergence and parametric differentiation tools, 4-field residual/momentum/jump integrands for `L_ext`, and pointwise extended Noether identity.
* [`Papers/arxiv_2304_10913/FiniteElementExtPV.lean`](Papers/arxiv_2304_10913/FiniteElementExtPV.lean): Section 3 (4-field FE identities & equivalence) — Extension of `\label{mainFEPV}`, and weak-to-strong equivalence with `\label{potvortsmoothoneSGPOT}` to 4-field extended reduced Lagrangians on conforming simplicial meshes.
* [`Papers/arxiv_2304_10913/FiniteElementExtExamples.lean`](Papers/arxiv_2304_10913/FiniteElementExtExamples.lean): Section 3 (4-field applications) — Specialization of the 4-field Finite Element potential vorticity theorems to Salmon's (`\label{eq:6.1}` → `\label{eq:1.6}`) and Hydon's (`\label{eq:7.1}` → `\label{eq:1.9}`) Lagrangians, plus a joint parabolic shear witness on `FiniteElement.refSimplex 2`.
* [`Papers/arxiv_2304_10913/Errata.lean`](Papers/arxiv_2304_10913/Errata.lean): Compiling counterexamples and sharp repairs for all seven mathematical discrepancies in the compiled source (see [Formalization Notes](#formalization-notes)).

## Scope

All theorems, propositions, lemmas, and corollaries in the compiled source `PotVortPrePr-FEMv2.tex` (lines 1–604, up to `\end{document}`) are formalized and proved under standard Lean axioms. Uncompiled draft material appearing after `\end{document}` (lines 606–896) is excluded. Mathematical discrepancies in the compiled source are documented in [Formalization Notes](#formalization-notes) and verified in [`Papers/arxiv_2304_10913/Errata.lean`](Papers/arxiv_2304_10913/Errata.lean).

## Source & Attribution

* **Title**: *On discrete analogues of potential vorticity for variational shallow water systems*
* **Author**: Elizabeth L. Mansfield
* **Source**: `arXiv:2304.10913v1` (<https://arxiv.org/abs/2304.10913>)
* **Copyright**: Copyright © 2023 Elizabeth L. Mansfield
* **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), canonical URL <https://creativecommons.org/licenses/by/4.0/>, legal code <https://creativecommons.org/licenses/by/4.0/legalcode>
* **Disclaimer of Warranties**: Provided without warranties of any kind in accordance with `CC BY 4.0` Section 5 (Disclaimer of Warranties and Limitation of Liability; see <https://creativecommons.org/licenses/by/4.0/legalcode>).
* **Adaptation Notice**: This directory is an adapted work (AI-generated Lean 4 formalization and companion documentation) created from the original preprint above. All mathematical definitions, theorem statements, proofs, and source discrepancies analyses have been translated into Lean 4.
* **Non-Endorsement**: No endorsement of this formalization by the original author or licensor is implied.

## Formalization Notes

This file documents mathematical discrepancies identified in the compiled LaTeX source (`PotVortPrePr-FEMv2.tex`, lines 1–604, up to `\end{document}`) of Elizabeth L. Mansfield, *On discrete analogues of potential vorticity for variational shallow water systems* (`arXiv:2304.10913v1`). Each entry is backed by a compiling counterexample and sharp repair in [`Papers/arxiv_2304_10913/Errata.lean`](Papers/arxiv_2304_10913/Errata.lean).

---

### 1. Sign of the $\theta$-Infinitesimal Prolongation to $u_{xx}$ under $SE(2)$

* **Location**: Section 2, Example 2.1 continued, infinitesimal table (line 150) and $\theta$-invariance PDE (line 160).
* **Printed statement**: The $\theta$-row entry for $u_{xx}$ is printed as $-3 u_x u_{xx}$, and the corresponding term in the second-order invariance PDE is printed as $-3 u_x u_{xx} \frac{\partial L}{\partial u_{xx}}$.
* **Mathematical issue**: Differentiating the prolonged transformation $\widetilde{u}_{\widetilde{x}\widetilde{x}} = u_{xx} (\cos\theta - u_x \sin\theta)^{-3}$ with respect to $\theta$ at $\theta = 0$ yields
  $$\left.\frac{\mathrm{d}}{\mathrm{d}\theta}\right|_{\theta=0} \widetilde{u}_{\widetilde{x}\widetilde{x}} = -3 u_{xx} (-u_x) = +3 u_x u_{xx}.$$
  With the printed minus sign, the Euclidean curvature 1-form Lagrangian $L(x, u, u_x, u_{xx}) = u_{xx}(1 + u_x^2)^{-1}$ (which is locally $SE(2)$-invariant under $L\,\mathrm{d}x$) fails the $\theta$-invariance PDE.
* **Counterexample & repair**: Verified in `erratum1_se2_prolongation2_counterexample` (`Errata.lean`) on the parabola $u(x) = x^2/2$ at $x = 1$ with $L(x, u, u_x, u_{xx}) = u_{xx}/(1 + u_x^2)$ (where $L$ is locally $SE(2)$-invariant, the repaired $\theta$-PDE vanishes, the printed $-3 u_x u_{xx}$ PDE evaluates to $-3 \neq 0$, and $-3 u_x u_{xx} = -3 \neq 3 = +3 u_x u_{xx}$), and proved in full generality in `se2_infinitesimals_theta` and `se2_invariant_lagrangian_pdes` (`VariationalCalculus.lean`).

---

### 2. Omitted Volume-Form Divergence Term in the $(2+1)$-Dimensional Infinitesimal Criterion

* **Location**: Section 2.1, Example `\ref{SWWone}` (`PotVortPrePr-FEMv2.tex`, lines 227–228).
* **Printed statement**: For a first-order Lagrangian $L\,\mathrm{d}a\,\mathrm{d}b\,\mathrm{d}t$, the infinitesimal criterion of invariance is written without the volume-element divergence term $+ L\left(\frac{\mathrm{d}\xi}{\mathrm{d}a} + \frac{\mathrm{d}\tau}{\mathrm{d}b} + \frac{\mathrm{d}\chi}{\mathrm{d}t}\right)$.
* **Mathematical issue**: When the independent-variable generators $(\xi, \tau, \chi)$ are not divergence-free, varying the volume element $\mathrm{d}\widetilde{a}\,\mathrm{d}\widetilde{b}\,\mathrm{d}\widetilde{t}$ produces $+ L(D_a \xi + D_b \tau + D_t \chi)$, which is required for the rearrangement into Noether's identity `\label{caseabtxy}` (lines 238–242).
* **Counterexample & repair**: Verified in `erratum2_noetherCrit3D_divergence_counterexample` (`Errata.lean`) for $L \equiv 1$, $x(a,b,t) = a$, $y(a,b,t) = b$, and $\xi(a,b,t) = a$, $\tau = \chi = \phi^x = \phi^y = 0$ (where the printed expression evaluates to $0$ while the true variation equals $1$), and proved in `hasDerivAt_oneParam_lag3D_at_zero` and `noether_identity_3D` (`Noether3D.lean`).

---

### 3. Signs in the Smooth Linear Momenta Identities

* **Location**: Section 2.1.1 (`PotVortPrePr-FEMv2.tex`, lines 283–286).
* **Printed statement**: The smooth linear momenta identities are printed as
  $$x_a E^x + y_a E^y = \frac{\mathrm{d}}{\mathrm{d}a}\left(L + \Delta \frac{\partial L}{\partial\Delta}\right) + \frac{\mathrm{d}}{\mathrm{d}t}\left(x_a \frac{\partial L}{\partial x_t} + y_a \frac{\partial L}{\partial y_t}\right)$$
  and the analogous equation with $b$-derivatives.
* **Mathematical issue**: Expanding $D_a(L(x, y, \Delta, x_t, y_t))$ and integrating by parts against $E^x, E^y$ produces minus signs on both $\Delta \frac{\partial L}{\partial\Delta}$ and $\frac{\mathrm{d}}{\mathrm{d}t}(\cdots)$:
  $$x_a E^x + y_a E^y = \frac{\mathrm{d}}{\mathrm{d}a}\left(L - \Delta \frac{\partial L}{\partial\Delta}\right) - \frac{\mathrm{d}}{\mathrm{d}t}\left(x_a \frac{\partial L}{\partial x_t} + y_a \frac{\partial L}{\partial y_t}\right),$$
  and similarly for $b$. Note that when cross-differentiating the two identities to eliminate $L - \Delta \frac{\partial L}{\partial\Delta}$, the overall sign of the time-derivative term cancels, so `\label{potvortsmoothone}` (line 288) remains unaffected.
* **Counterexample & repair**: Verified in `erratum3_smooth_linear_momentum_counterexample` (`Errata.lean`) for $L_{\mathrm{red}}(x, y, \Delta, x_t, y_t) = \frac{1}{2}(x_t^2 + y_t^2) - \Delta$ on $x(a,b,t) = \frac{1}{2} a t^2$, $y(a,b,t) = b$ at $(1, 0, 1)$, and proved in `smooth_linear_momentum_a` and `smooth_linear_momentum_b` (`SmoothPotentialVorticity.lean`).

---

### 4. Dropped Jacobian Factor $\Delta$ in the Invariant-Operator Potential Vorticity Law

* **Location**: Section 2.1.1, lines 290 and 294.
* **Printed statement**: Passing from `\label{potvortsmoothone}` to `\label{potvortsmoothoneTWO}`, the paper writes
  $$\frac{\mathrm{d}}{\mathrm{d}t}\left(\frac{\partial}{\partial y}\frac{\partial L}{\partial x_t} - \frac{\partial}{\partial x}\frac{\partial L}{\partial y_t}\right) = 0,$$
  dropping the spatial Jacobian factor $\Delta = x_a y_b - x_b y_a$.
* **Mathematical issue**: By the chain rule for the invariant derivatives `\label{invDiffOps}`,
  $$\frac{\mathrm{d}}{\mathrm{d}b}\left(x_a \frac{\partial L}{\partial x_t} + y_a \frac{\partial L}{\partial y_t}\right) - \frac{\mathrm{d}}{\mathrm{d}a}\left(x_b \frac{\partial L}{\partial x_t} + y_b \frac{\partial L}{\partial y_t}\right) = \Delta\left(\frac{\partial}{\partial y}\frac{\partial L}{\partial x_t} - \frac{\partial}{\partial x}\frac{\partial L}{\partial y_t}\right).$$
  Because $\Delta$ is non-constant in compressible/divergent shallow water flows ($\Delta = 1/h$), the conserved quantity on particles is $\Delta\left(\partial_y^{\mathrm{inv}} L_{x_t} - \partial_x^{\mathrm{inv}} L_{y_t}\right)$, not the curl without $\Delta$.
* **Counterexample & repair**: Verified in `erratum4_potvortsmoothoneTWO_delta_counterexample` (`Errata.lean`) on the exact rotating, stretching shallow water Euler–Lagrange solution $x(a,b,t) = a(1 + \sin t)$, $y(a,b,t) = a\cos t + b$ for $L_{\mathrm{red}} = \frac{1}{2}(x_t^2 + y_t^2) - y x_t$ at $(0, 0, 0)$ (where the unscaled curl has time derivative $1 \neq 0$, while multiplying by $\Delta = 1 + \sin t$ yields time derivative $0$), and proved in `label_curl_eq_jacDelta_invCurl` and `potvortsmoothoneTWO` (`SmoothPotentialVorticity.lean`).

---

### 5. Sign Error in $\frac{\partial}{\partial x}\frac{\partial L}{\partial \dot{u}_g}$ for Hydon's Lagrangian

* **Location**: Section 2.2, line 444 (evaluating `\label{potvortsmoothoneSGPOT}` using Hydon's Lagrangian `\label{eq:7.1}`).
* **Printed statement**: Computing the semi-geostrophic potential vorticity density from `\label{eq:7.1}`,
  $$\mathcal{L} = (u_g - R)\dot{x} + (v_g + P)\dot{y} - \tfrac{1}{2}(u_g^2 + v_g^2 + gh) - r\dot{u}_g + p\dot{v}_g,$$
  line 444 prints
  $$\frac{\partial}{\partial x}\frac{\partial L}{\partial \dot{u}_g} = \frac{\partial r}{\partial x} = \frac{\partial r}{\partial u_g}\frac{\partial u_g}{\partial x} + \frac{\partial r}{\partial v_g}\frac{\partial v_g}{\partial x}.$$
* **Mathematical issue**: Because `\label{eq:7.1}` contains $-r(u_g, v_g)\dot{u}_g$, differentiating with respect to $\dot{u}_g$ gives $\frac{\partial L}{\partial \dot{u}_g} = -r(u_g, v_g)$ and hence $\frac{\partial}{\partial x}\frac{\partial L}{\partial \dot{u}_g} = -\frac{\partial r}{\partial x}$ (and similarly for $\partial/\partial y$). With the printed $+r$, the $u_g$ and $v_g$ sectors combine via $p_{u_g} - r_{v_g}$ instead of $p_{u_g} + r_{v_g} = 1/f$, which cancels the nonlinear Jacobian term $\frac{1}{f}\frac{\partial(u_g, v_g)}{\partial(x, y)}$ and fails to recover $-\Omega^*$ whenever $\frac{\partial(u_g, v_g)}{\partial(x, y)} \neq 0$. (Note that the classical semi-geostrophic equations `\label{eq:4.1}` at lines 408–412 hold as printed; see `sgClassicalForm_iff_momentum`.)
* **Counterexample & repair**: Verified in `erratum5_hydon_ut_partial_sign_counterexample` (`Errata.lean`) on the exact rotating nonlinear vortex solution (`sg_nonlinear_vortex_witness`, with $f = 1$, $g = 1$, $P = x/2$, $R = y/2$, $p = u_g/2$, $r = v_g/2$ at $(0, 0, 0)$), where $\frac{\partial L}{\partial \dot{u}_g} = -r$, $\partial_x^{\mathrm{inv}}\left(\frac{\partial L}{\partial \dot{u}_g}\right) = -2 \neq 2 = \partial_x^{\mathrm{inv}} r$, and using the printed $+r$ yields cross-differentiated density $-9/2$ (omitting $\frac{1}{f}\frac{\partial(u_g, v_g)}{\partial(x, y)} = 16$) instead of $-\Omega^* = -25/2$, repaired in `hydon_extended_pv_density_eq_neg_sgPV` (`SemiGeostrophicPV.lean`).

---

### 6. Sign Typo in the Streamfunction Relabelling Generator

* **Location**: Section 3 (`PotVortPrePr-FEMv2.tex`, line 512).
* **Printed statement**: The paper sets $\xi^a = \partial_b \varphi = \varphi_b$ and $\xi^b = -\partial_a \varphi = \varphi_a$.
* **Mathematical issue**: The rightmost equality omits the minus sign: $\xi^b = -\partial_a \varphi = -\varphi_a$ is required so that $\partial_a \xi^a + \partial_b \xi^b = \varphi_{ba} - \varphi_{ab} = 0$.
* **Counterexample & repair**: Verified in `erratum6_streamfunction_generator_counterexample` (`Errata.lean`) on $\varphi(a,b) = a b$ (where $\partial_a \xi^a + \partial_b \xi^b = 2 \neq 0$ with $+\varphi_a$, versus $0$ with $-\varphi_a$), and proved in `relabelling_infinitesimals_divergence_free` (`FiniteElementPVDefs.lean`, re-exported in `FiniteElementPV.lean`).

---

### 7. Sign of $\Delta \frac{\partial L}{\partial\Delta}$ in the Finite Element Potential Vorticity Jump Term

* **Location**: Section 3, lines 519 and 541.
* **Printed statement**: The spatial facet jump integrand is written as
  $$\left[\!\left[ L + \Delta \frac{\partial L}{\partial\Delta} \right]\!\right]\Big|_{\gamma_i} \frac{\mathrm{d}}{\mathrm{d}s}\varphi(\gamma_i(s)).$$
* **Mathematical issue**: Contracting the spatial Noether flux components $(A^a, A^b)$ of `\label{caseabtxy}` with $\xi^a = \varphi_b, \xi^b = -\varphi_a, \chi = \phi^x = \phi^y = 0$ and using $\frac{\partial L}{\partial x_a} = y_b \frac{\partial L}{\partial\Delta}$, $\frac{\partial L}{\partial x_b} = -y_a \frac{\partial L}{\partial\Delta}$, $\frac{\partial L}{\partial y_a} = -x_b \frac{\partial L}{\partial\Delta}$, $\frac{\partial L}{\partial y_b} = x_a \frac{\partial L}{\partial\Delta}$ gives
  $$A^a = \varphi_b\left(L - \Delta \frac{\partial L}{\partial\Delta}\right), \qquad A^b = -\varphi_a\left(L - \Delta \frac{\partial L}{\partial\Delta}\right),$$
  matching the smooth linear momenta identities (Section 2.1.1). Thus the jumped scalar quantity across simplex facets is $L - \Delta \frac{\partial L}{\partial\Delta}$, not $L + \Delta \frac{\partial L}{\partial\Delta}$.
* **Counterexample & repair**: Verified in `erratum7_fe_facet_jump_sign_counterexample` (`Errata.lean`) on the shallow water potential energy density $L_{\mathrm{red}} = -g/(2\Delta)$ with $g = 2$ at $\Delta = 1$ (where $L + \Delta L_\Delta = 0 \neq -2 = L - \Delta L_\Delta$), and proved in `fe_relabelling_pv_identity` and `fe_relabelling_pv_continuum_limit` (`FiniteElementPV.lean`).
