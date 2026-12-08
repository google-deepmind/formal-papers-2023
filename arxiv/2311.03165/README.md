# Mathematical Model of Thermal Phenomena of Closure Electrical Contact with Joule Heat Source and Nonlinear Thermal Coefficients

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of:

- **Authors**: Julieta Bollati, Adriana C. Briozzo, Stanislav N. Kharin, Targyn A. Nauryz
- **Title**: *Mathematical model of thermal phenomena of closure electrical contact with Joule heat source and nonlinear thermal coefficients*
- **Source**: `arXiv:2311.03165v1` (`2023-11-06`, staged source `BoBrKhaNa-Arxiv-6-11-2023-JouleSource.tex`; published in *International Journal of Non-Linear Mechanics* 158 (2024), 104568)

## Formalization Notes

All citations below refer to the compiled text (prior to `\end{document}`) of Julieta Bollati, Adriana C. Briozzo, Stanislav N. Kharin, and Targyn A. Nauryz, *Mathematical model of thermal phenomena of closure electrical contact with Joule heat source and nonlinear thermal coefficients*, `arXiv:2311.03165v1` (`2023-11-06`, staged source `BoBrKhaNa-Arxiv-6-11-2023-JouleSource.tex`). Each item is backed by a compiling counterexample on genuine function-space carriers satisfying the paper's standing assumptions, together with the repaired Lean statement.

---

### 1. Boundary flux derivative at the vapor–liquid interface (Equation (1.6), line 206)

- **Source statement**: Equation (1.6) writes
  $$\lambda_1(\theta_1(\alpha(t), t)) \left.\frac{\partial \theta_1}{\partial t}\right|_{r = \alpha(t)} = -\left.\frac{P \exp\big(-\frac{r^2}{4 a^2 t}\big)}{2 a \sqrt{\pi t}}\right|_{r = \alpha(t)}, \qquad t > 0.$$
- **Note**: In Equations (2.9) (line 262) and (2.20) (line 306), the spatial derivative $\partial T_1 / \partial r$ (respectively $u_1'(\alpha_0)$) is used. For the similarity field $\theta_1^*(r, t) = \theta_m u_1^*(r / (2 a \sqrt{t})) + \theta_m$ satisfying Equation (2.20), holding $r = \alpha(t) = 2 a \alpha_0 \sqrt{t}$ fixed and differentiating in $t$ yields $\lambda_1(\theta_1^*(\alpha(t), t)) \partial_t \theta_1^*(\alpha(t), t) = \frac{P \alpha_0 e^{-\alpha_0^2}}{2 \sqrt{\pi}\,t} > 0$, whereas the right-hand side of Equation (1.6) is strictly negative and scales as $t^{-1/2}$.
- **Counterexample**: `StefanJoule.eq8_time_vs_space_deriv_counterexample` in [`Errata.lean`](Papers/arxiv_2311_03165/Errata.lean).
- **Amended formalization**: `StefanJoule.IsStefanPDESolution` in [`SimilarityModel.lean`](Papers/arxiv_2311_03165/SimilarityModel.lean) uses the spatial flux `derivWithin (fun x ↦ θ₁ x t) (Set.Icc (α t) (β t)) (α t)`.

---

### 2. Dimensionless arc power parameter in Equations (2.26) and (3.1) (lines 328, 375)

- **Source statement**: Equation (2.26) (line 328) and the operator $V$ in Equation (3.1) (line 375) write $\alpha_0^2 P (\chi_1(\xi, u_1, \alpha_0) - \chi_1(\eta, u_1, \alpha_0))$ using $P$ rather than $P^* = \frac{P e^{-\alpha_0^2}}{\sqrt{\pi}\,\theta_m}$.
- **Note**: Differentiating Equation (2.26) at $\eta = \alpha_0$ gives $L_1^*(u_1(\alpha_0)) u_1'(\alpha_0) = -P$, which conflicts with Equation (2.20) ($L_1^*(u_1(\alpha_0)) u_1'(\alpha_0) = -P^*$) whenever $P^* \neq P$.
- **Counterexample**: `StefanJoule.eq33_eq40_power_parameter_counterexample` in [`Errata.lean`](Papers/arxiv_2311_03165/Errata.lean).
- **Amended formalization**: `StefanJoule.IsIntegralSystemSolution` in [`SimilarityModel.lean`](Papers/arxiv_2311_03165/SimilarityModel.lean) and `StefanJoule.liquidOp` in [`LiquidModuli.lean`](Papers/arxiv_2311_03165/LiquidModuli.lean) use `Pstar`.

---

### 3. Denominator of $\mathcal{I}(\xi, u_1, \alpha_0)$ in Equation (2.35) (line 358)

- **Source statement**: Equation (2.35) (line 358) defines
  $$\mathcal{I}(\xi, u_1, \alpha_0) = \int_{\alpha_0}^{\xi} \frac{K_1^*(u_1(s))}{s^2 L_1^*(u_1(s))}\,ds.$$
- **Note**: Multiplying the ODE (2.18) by the integrating factor $1 / E_1(\eta, u_1, \alpha_0)$ yields $\big(L_1^*(u_1(\eta)) \eta^2 u_1'(\eta) / E_1(\eta)\big)' = -\frac{k^2}{16 a^2 \pi^2} \frac{K_1^*(u_1(\eta))}{\eta^2 E_1(\eta)}$. Integrating from $\alpha_0$ to $\xi$ requires $E_1(s, u_1, \alpha_0)$ in the denominator of $\mathcal{I}$ in place of $L_1^*(u_1(s))$; with $L_1^*(u_1(s))$ in the denominator, the algebraic coupling (2.28) disagrees with the interface condition (2.23) whenever $k \neq 0$ and $L_1^*(u_1(s)) \neq E_1(s, u_1, \alpha_0)$.
- **Counterexamples**: `StefanJoule.eqQ_auxI_counterexample` and `StefanJoule.eqQ_eq39_ode_coupling_counterexample` in [`Errata.lean`](Papers/arxiv_2311_03165/Errata.lean).
- **Amended formalization**: `StefanJoule.auxI` and `StefanJoule.isIntegralSystemSolution_iff_isSimilarityODESolution` in [`SimilarityModel.lean`](Papers/arxiv_2311_03165/SimilarityModel.lean).

---

### 4. Liquid-phase Lipschitz modulus (Equations (3.29) and (3.30), Lemma 3.3(1), lines 603–614)

- **Source statement**: Equation (3.30) prints $\exp\!\big(a^2 \frac{N_m}{L_M}(\eta^2 - \alpha_0^2)\big)$ in the first summand and $\big(\frac{K_M}{L_m^2} + \frac{\widetilde{K}_1}{L_m}\widetilde{L}_1\big)$ in the second summand.
- **Note**: Bounding $E_1(s, u_1, \alpha_0)^{-1}$ from above via Equation (3.15) (line 648) requires $\exp\!\big(a^2 \frac{N_M}{L_m}(\eta^2 - \alpha_0^2)\big)$, and combining $H_1$ (line 657) with $C_1$ (line 666) produces $\frac{K_M \widetilde{L}_1}{L_m^2} + \frac{\widetilde{K}_1}{L_m}$ (with $\widetilde{L}_1$ attached to $K_M / L_m^2$, not $\widetilde{K}_1 / L_m$). Under the printed formula, inequality (3.29) fails when $\widetilde{L}_1$ is large relative to $\widetilde{K}_1$ and $K_M > 0$. (Separately, the proof of Lemma 3.4 on lines 748–750 writes an extra factor $2$ before $|\Phi_1(\xi) - \Phi_1(\xi^*)|$ that is absent from Equation (3.33); rewriting $\Phi_1(\xi) - \Phi_1(\eta)$ as a single integral over $[\eta, \xi]$ proves Equation (3.33) without the factor $2$.)
- **Counterexample**: `StefanJoule.tildePhi1_eq62_counterexample` in [`Errata.lean`](Papers/arxiv_2311_03165/Errata.lean).
- **Amended formalization**: `StefanJoule.tildePhi1Rep` in [`LiquidModuli.lean`](Papers/arxiv_2311_03165/LiquidModuli.lean) and `StefanJoule.abs_phi1_sub_le` in [`LiquidEstimates.lean`](Papers/arxiv_2311_03165/LiquidEstimates.lean).

---

### 5. Solid-phase exponential decay assumptions on $K_2^*$ and Lemma 3.3(2) (Equations (3.12), (3.14), lines 435, 442; Equation (3.19), line 478; Equation (3.32), line 625; line 708)

- **Source statement**: Equation (3.12) assumes $K_2^*(u_2(s)) \le K_M \exp(-R s^2)$ for all $u_2 \in \mathcal{K}$ and Equation (3.14) assumes $|K_2^*(u_2(s)) - K_2^*(u_2^*(s))| \le \widetilde{K}_2 \exp(-R s^2) \|u_2 - u_2^*\|$ for all $u_2, u_2^* \in \mathcal{K}$ (with $R \ge a^2 N_M / L_m > 0$). Line 708 in the proof of Lemma 3.3(2) writes $\int_{\xi}^{v} \frac{K_2^*(u_2^*(s))}{s^2 E_2(s, u_2^*, \xi)}\,ds \le \frac{K_M}{\xi} \exp\!\big(-(R - a^2 \frac{N_M}{L_m}) v^2\big)$.
- **Note**:
  1. For any $y \in \mathbb{R}$ and arbitrarily large $s > \xi$, one can choose $u_2 \in \mathcal{K}$ with $u_2(s) = y$; letting $s \to \infty$ forces $K_2^*(y) \le 0$ for all $y \in \mathbb{R}$ (hence $K_2^* \equiv 0$ when $K_2^* \ge 0$), and Equation (3.14) similarly forces $K_2^*$ to be constant on $\mathbb{R}$.
  2. In Equation (3.19) (line 478), $\Phi_2(\eta, u_1, \xi)$ is printed with $u_1$ instead of $u_2$; in Equation (3.32) (line 625), $\widetilde{K}_M$ is printed instead of $\widetilde{K}_2$; in line 683, $|E_2(v, u_2, \xi) - E_2(s, u_2^*, \xi)|$ mixes evaluation points $v$ and $s$; and in line 708, replacing $s^2$ by $v^2$ inside $\exp(-(R - a^2 N_M / L_m) s^2)$ reverses the inequality since $s \le v$ and $R \ge a^2 N_M / L_m$.
- **Counterexamples**: `StefanJoule.eq53_forces_nonpos`, `StefanJoule.eq53_forces_zero`, `StefanJoule.eq55_forces_const`, and `StefanJoule.proof_line708_counterexample` in [`SolidErrata.lean`](Papers/arxiv_2311_03165/SolidErrata.lean).
- **Amended formalization**: [`SolidModuli.lean`](Papers/arxiv_2311_03165/SolidModuli.lean) and [`SolidEstimates.lean`](Papers/arxiv_2311_03165/SolidEstimates.lean) assume uniform bounds $0 \le K_2^* \le K_M$ and global Lipschitz continuity $\widetilde{K}_2$, establishing the unconditional bound `StefanJoule.abs_phi2_sub_le` for `StefanJoule.tildePhi2Rep`.

---

### 6. Omitted Lipschitz factor in Equations (3.34) and (3.35) (Lemma 3.5, lines 780–798)

- **Source statement**: Equation (3.34) (lines 784–785) and Equation (3.35) (lines 790–791) write
  $$\varepsilon_2(z) := 2 \widetilde{\Phi}_2(+\infty, \alpha_0) + \frac{2 L_M \left[\mathcal{G}\!\left(a z \frac{\sqrt{N_m}}{\sqrt{L_M}}\right) \frac{L_M^2}{2 L_m^2 N_m} + \widetilde{L}_2\right]}{L_m^2 \left[1 - \mathcal{G}\!\left(a z \frac{\sqrt{N_M}}{\sqrt{L_m}}\right)\right]} \left(1 + \frac{k^2 K_M}{16 a^2 \pi^2 L_m} \frac{1}{\alpha_0^2}\right).$$
- **Note**: Substituting $\widetilde{\chi}_2(+\infty, \xi)$ (line 556) into $T_2$ (line 817) omits the factor $(L_M \widetilde{N}_2 + N_M \widetilde{L}_2)$ multiplying $\mathcal{G}(a z \sqrt{N_m / L_M}) \frac{L_M^2}{2 L_m^2 N_m}$. When $k = 0$ (so $\widetilde{\Phi}_2 = 0$), $\widetilde{N}_2$ disappears completely from the printed $\varepsilon_2$, allowing $\varepsilon_2(\alpha_0) < 1$ and $\varepsilon_2(\xi) < 1$ even when $W$ is expansive on $\mathcal{K}$.
- **Counterexample**: `StefanJoule.epsilon2_th2_counterexample` in [`SolidErrata.lean`](Papers/arxiv_2311_03165/SolidErrata.lean).
- **Amended formalization**: `StefanJoule.epsilon2Rep` in [`SolidModuli.lean`](Papers/arxiv_2311_03165/SolidModuli.lean) and `StefanJoule.lipschitzWith_solidOp` / `StefanJoule.contractingWith_solidOp` in [`SolidFixedPoint.lean`](Papers/arxiv_2311_03165/SolidFixedPoint.lean).

---

### 7. Free-boundary envelopes $\mathcal{Z}_1, \mathcal{Z}_2$ and endpoint condition (Theorem 3.3, Equation (3.41), lines 856–902)

- **Source statements**:
  1. Line 864 and Equation (3.40) (line 870) define $\mathcal{Z}_1(\xi) := \alpha_0^2 P^* + \frac{K_M k^2}{16 a^2 \pi^2 L_m}\Big(\frac{1}{\alpha_0} + \frac{L_M}{\xi (1 - \mathcal{G}(a \hat{\xi} \sqrt{N_M / L_m}))}\Big)$, factoring $1 / L_m$ out of the liquid term $1 / \alpha_0$ (a consequence of Equation (2.35)); line 881 (Equation (3.42)) also omits $1/\alpha_0$ and multiplies the Joule term by $\exp(-a^2 (N_m/L_M)(\xi^2 - \alpha_0^2))$.
  2. Line 865 defines $\mathcal{Z}_2(\xi) := \alpha_0 P^* \exp\!\big(a^2 \frac{N_M}{L_m}(\xi^2 - \alpha_0^2)\big) - \frac{L_M \xi}{1 - \mathcal{G}(a \xi \sqrt{N_M / L_m})}$, omitting both the exponent $2$ on $\alpha_0$ and the minus sign inside the exponential; Equation (3.41) (line 874) likewise writes $\alpha_0 P^*$ instead of $\alpha_0^2 P^*$; and Equation (3.43) (line 885) writes $N_m / L_M$ in place of $N_M / L_m$.
  3. Even with the amended formula $\mathcal{Z}_2^{\mathrm{rep}}(\xi) = \alpha_0^2 P^* \exp\!\big(-a^2 \frac{N_M}{L_m}(\xi^2 - \alpha_0^2)\big) - \frac{L_M \xi}{1 - \mathcal{G}(a \xi \sqrt{N_M / L_m})}$, allowing non-strict equality $\mathcal{Z}_2^{\mathrm{rep}}(\alpha_0) \ge M \alpha_0^3$ does not rule out equality $\mathcal{Z}(\alpha_0) = M \alpha_0^3$ with $\mathcal{Z}(\xi) < M \xi^3$ for all $\xi > \alpha_0$.
- **Note**:
  1. When $L_m > 1$, $\mathcal{Z}(\xi)$ can strictly exceed the printed $\mathcal{Z}_1(\xi)$ for $\xi \in (\alpha_0, \hat{\xi})$.
  2. With the missing square on $\alpha_0$ and missing minus sign in $\exp$, $\mathcal{Z}(\xi)$ can lie strictly below $\mathcal{Z}_2(\xi)$, and Equation (3.41) can hold while $\mathcal{Z}(\xi) < M \xi^3$ for all $\xi > \alpha_0$.
  3. When $\mathcal{Z}_2^{\mathrm{rep}}(\alpha_0) = M \alpha_0^3$ with constant thermal coefficients, $K_2^* \equiv 0$, and $k^2 K_1^* / (16 a^2 \pi^2 \alpha_0^2) \le 3 M \alpha_0^2$, no solution $\xi^* \in (\alpha_0, \hat{\xi})$ exists.
- **Counterexamples**: `StefanJoule.upperBoundZ1Printed_counterexample`, `StefanJoule.lowerBoundZ2Printed_counterexample`, `StefanJoule.cotaZ2Printed_counterexample`, and `StefanJoule.nonstrict_Z2_counterexample` in [`FreeBoundaryErrata.lean`](Papers/arxiv_2311_03165/FreeBoundaryErrata.lean).
- **Amended formalization**: `StefanJoule.upperBoundZ1Rep`, `StefanJoule.lowerBoundZ2Rep`, and `StefanJoule.exists_xi_freeBoundaryZ` (using strict $M \alpha_0^3 < \mathcal{Z}_2^{\mathrm{rep}}(\alpha_0)$) in [`FreeBoundary.lean`](Papers/arxiv_2311_03165/FreeBoundary.lean).

## Source & Attribution

- **Title**: *Mathematical model of thermal phenomena of closure electrical contact with Joule heat source and nonlinear thermal coefficients*
- **Author(s)**: Julieta Bollati, Adriana C. Briozzo, Stanislav N. Kharin, Targyn A. Nauryz
- **Copyright**: Copyright © 2023 Julieta Bollati, Adriana C. Briozzo, Stanislav N. Kharin, Targyn A. Nauryz (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.03165 (`arXiv:2311.03165`); DOI: https://doi.org/10.1016/j.ijnonlinmec.2023.104568; International Journal of Non Linear Mechanics 158 (2024) 104568
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` form an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Verification

This formalization covers all mathematical definitions, integral kernel estimates, Banach fixed-point theorems, free-boundary existence results, similarity ODE/integral equivalences, and moving-boundary Stefan PDE existence theorems across Sections 1–3 of `arXiv:2311.03165v1`. Every theorem is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external axioms, and zero open-conjecture hypotheses.

Several compiled statements in Sections 1–3 contain typographical or analytical discrepancies under the paper's standing assumptions (documented in `## Formalization Notes`). The formalization proves amended versions of those statements, supplies compiling Lean counterexamples on genuine function-space carriers (`Errata.lean`, `SolidErrata.lean`, `FreeBoundaryErrata.lean`), generalizes unused liquid-phase upper/lower bounds (`L₁ ≤ L_M`, `N_m ≤ N₁`, `K_m ≤ K₁`) and `0 < M`, replaces the self-defeating solid-phase exponential decay condition on $K_2^*$ with uniform boundedness and global Lipschitz continuity, and enforces the sharp strict lower-endpoint condition $M \alpha_0^3 < \mathcal{Z}_2^{\mathrm{rep}}(\alpha_0)$. Joint satisfiability of all main-theorem hypotheses is verified on a concrete non-constant, Joule-heated electrical contact model (`PhysicalWitness.lean`).

## Section-to-Module Mapping

| Source section / results | Lean module | Key declarations |
|:--- |:--- |:--- |
| Auxiliary special functions $\mathcal{G}(x)$, $h(\eta,N,L,z)$, integral bounds, parametric continuity | [`SpecialFun.lean`](Papers/arxiv_2311_03165/SpecialFun.lean) | `StefanJoule.gaussianRatio`, `StefanJoule.auxH`, `StefanJoule.integral_exp_neg_sq_div_sq`, `StefanJoule.integral_Ioi_exp_neg_sq_div_sq`, `StefanJoule.existsUnique_eq_one_of_strictMonoOn_tendsto`, `StefanJoule.continuousOn_fixedPt_of_param` |
| Section 1 (Equations (1.2)–(1.11)) & Section 2 (Equations (2.1)–(2.35)) | [`SimilarityModel.lean`](Papers/arxiv_2311_03165/SimilarityModel.lean) | `StefanJoule.vaporTemp_solves_flux`, `StefanJoule.alpha0`, `StefanJoule.alpha0_sq_eq`, `StefanJoule.strictMonoOn_alpha0`, `StefanJoule.IsSimilarityODESolution`, `StefanJoule.IsIntegralSystemSolution`, `StefanJoule.isIntegralSystemSolution_iff_isSimilarityODESolution`, `StefanJoule.IsStefanPDESolution`, `StefanJoule.isStefanPDESolution_of_isSimilarityODESolution` |
| Section 3 liquid operator $V$, moduli $\widetilde{E}_1$, $\widetilde{\chi}_1$, $\widetilde{\Phi}_1^{\mathrm{rep}}$, $\varepsilon_1^{\mathrm{rep}}$, $\bar{\xi}_1^{\mathrm{rep}}$ | [`LiquidModuli.lean`](Papers/arxiv_2311_03165/LiquidModuli.lean) | `StefanJoule.liquidOp`, `StefanJoule.tildeE1`, `StefanJoule.tildeChi1`, `StefanJoule.tildePhi1Rep`, `StefanJoule.epsilon1Rep`, `StefanJoule.xiBar1Rep`, `StefanJoule.existsUnique_epsilon1Rep_eq_one` |
| Section 3 liquid estimates (Lemma 3.1, Lemma 3.2(1), Lemma 3.3(1)) | [`LiquidEstimates.lean`](Papers/arxiv_2311_03165/LiquidEstimates.lean) | `StefanJoule.integE1_bounds`, `StefanJoule.chi1_le_auxH`, `StefanJoule.abs_integE1_sub_le`, `StefanJoule.abs_chi1_sub_le`, `StefanJoule.abs_phi1_sub_le` |
| Section 3 liquid fixed point (Lemma 3.4, Theorem 3.1) & parametric continuity | [`LiquidFixedPoint.lean`](Papers/arxiv_2311_03165/LiquidFixedPoint.lean) | `StefanJoule.contractingWith_liquidOp`, `StefanJoule.existsUnique_liquidOp_fixedPt`, `StefanJoule.liquidSol`, `StefanJoule.liquidSol_eq`, `StefanJoule.continuousOn_fluxQ_liquidSol` |
| Section 3 solid space $\mathcal{K}$, operator $W$, moduli $\widetilde{E}_2$, $\widetilde{\chi}_2$, $\widetilde{\Phi}_2^{\mathrm{rep}}$, $\varepsilon_2^{\mathrm{rep}}$, $\bar{\xi}_2^{\mathrm{rep}}$ | [`SolidModuli.lean`](Papers/arxiv_2311_03165/SolidModuli.lean) | `StefanJoule.solidSpace`, `StefanJoule.translateSolid`, `StefanJoule.solidOp`, `StefanJoule.tildeE2`, `StefanJoule.tildeChi2`, `StefanJoule.tildePhi2Rep`, `StefanJoule.epsilon2Rep`, `StefanJoule.xiBar2Rep` |
| Section 3 solid estimates (Lemma 3.1, Lemma 3.2(2), Lemma 3.3(2)) | [`SolidEstimates.lean`](Papers/arxiv_2311_03165/SolidEstimates.lean) | `StefanJoule.integE2_bounds`, `StefanJoule.chi2_bounds`, `StefanJoule.chi2Inf_ge`, `StefanJoule.phi2_le`, `StefanJoule.abs_integE2_sub_le`, `StefanJoule.abs_chi2_sub_le`, `StefanJoule.abs_phi2Inf_sub_le` |
| Section 3 solid fixed point (Lemma 3.5, Theorem 3.2) & parametric continuity | [`SolidFixedPoint.lean`](Papers/arxiv_2311_03165/SolidFixedPoint.lean) | `StefanJoule.lipschitzWith_solidOp`, `StefanJoule.contractingWith_solidOp`, `StefanJoule.existsUnique_solidOp_fixedPt`, `StefanJoule.solidSol`, `StefanJoule.continuousOn_chi2Inf_solidSol`, `StefanJoule.continuousOn_phi2Inf_solidSol` |
| Section 3 free-boundary existence (Theorems 3.3–3.5, lines 904–922) | [`FreeBoundary.lean`](Papers/arxiv_2311_03165/FreeBoundary.lean) | `StefanJoule.xiHatRep`, `StefanJoule.freeBoundaryZ`, `StefanJoule.upperBoundZ1Rep`, `StefanJoule.lowerBoundZ2Rep`, `StefanJoule.exists_xi_freeBoundaryZ`, `StefanJoule.exists_integralSystemSolution`, `StefanJoule.exists_stefanPDESolution` |
| Intended-domain physical witness ($k = 1$, non-constant $C^\infty$ coefficients) | [`PhysicalWitness.lean`](Papers/arxiv_2311_03165/PhysicalWitness.lean) | `StefanJoule.exists_stefanPDESolution_physicalWitness` |
| Formalization notes counterexamples | [`Errata.lean`](Papers/arxiv_2311_03165/Errata.lean), [`SolidErrata.lean`](Papers/arxiv_2311_03165/SolidErrata.lean), [`FreeBoundaryErrata.lean`](Papers/arxiv_2311_03165/FreeBoundaryErrata.lean) | `StefanJoule.eq8_time_vs_space_deriv_counterexample`, `StefanJoule.eq33_eq40_power_parameter_counterexample`, `StefanJoule.eqQ_eq39_ode_coupling_counterexample`, `StefanJoule.tildePhi1_eq62_counterexample`, `StefanJoule.eq53_forces_zero`, `StefanJoule.epsilon2_th2_counterexample`, `StefanJoule.upperBoundZ1Printed_counterexample`, `StefanJoule.cotaZ2Printed_counterexample`, `StefanJoule.nonstrict_Z2_counterexample` |
| Root umbrella module | [`Papers/arxiv_2311_03165/`](Papers/arxiv_2311_03165/) | Re-exports all 13 modules |

## Building and Auditing

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module 'Papers.arxiv_2311_03165'
lake exe module-system PaperLib Papers
```
