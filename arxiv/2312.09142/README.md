# Formalization of `arXiv:2312.09142v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of Omar Benslimane and Nazih Abderrazzak Gadhi, *"Comments on 'Necessary optimality conditions of an optimization problem governed by a double phase PDE'"* (`arXiv:2312.09142v1`).

## Formalization Notes

Two minor typographical/mathematical discrepancies appear in the compiled LaTeX source `main.tex` of `arXiv:2312.09142v1` (*Comments on "Necessary optimality conditions of an optimization problem governed by a double phase PDE"*, Omar Benslimane and Nazih Abderrazzak Gadhi):

1. **Dimension $n = 1$ vs. exponent $p = 1$ (`main.tex`, line 262)**
   - **Compiled claim**: Line 262 states: *"In the case $p=1$, the operators $\widetilde{\Delta}_p$ and $\Delta_p$ coincide. Specifically, we have $\widetilde{\Delta}_p u = \Delta_p u = (|u'|^{p-2}u')' = (p-1)|u'|^{p-2}u''$."*
   - **Details**: The displayed identity on lines 263–267 holds in spatial dimension $n = 1$ for general $p \in \mathbb{R}$, not for $p = 1$ in dimension $n \ge 2$. In dimension $n = 2$ at $p = 1$, on the smooth function $u(x_0, x_1) = x_0^2 + x_1$ at the point $x = (1, 1)$ (where $\nabla u(1, 1) = (2, 1) \ne (0, 0)$), one has $\widetilde{\Delta}_1 u(1, 1) = 0$ whereas $\Delta_1 u(1, 1) = 2 / 5^{3/2} \ne 0$.
   - **Formalized counterexample and repair**:
     - Counterexample: `Papers.arxiv_2312_09142.pseudoPLaplacian_ne_standardPLaplacian_twoDim_p_eq_one` in `Papers/arxiv_2312_09142/OperatorComparison.lean`.
     - Adjusted formulation ($n = 1$, general $p \in \mathbb{R}$): `Papers.arxiv_2312_09142.pseudoPLaplacian_eq_standardPLaplacian_oneDim` and `Papers.arxiv_2312_09142.pseudoPLaplacian_oneDim_eq_mul_secondDeriv` in `Papers/arxiv_2312_09142/OperatorComparison.lean`.

2. **Pointwise domain vs. Sobolev space in Assumption 1 (`main.tex`, line 290)**
   - **Compiled claim**: Line 290 writes $0 \le \mu(x) \le \tilde{\mu}$ *"for all $x \in \mathcal{W}_0^{1,q}(\Omega)$"*, whereas the weight function $\mu : \overline{\Omega} \to [0, \infty)$ is evaluated at spatial points $x \in \overline{\Omega}$ (`main.tex` line 133).
   - **Formalization**: `Papers.arxiv_2312_09142.DoublePhaseWeightBound` in `Papers/arxiv_2312_09142/Hyperconvexity.lean` states the pointwise bound $0 \le \mu(x) \le \tilde{\mu}$ for all $x \in \overline{\Omega}$.

## Source & Attribution

- **Title**: *Comments on "Necessary optimality conditions of an optimization problem governed by a double phase PDE"*
- **Author(s)**: Omar Benslimane, Nazih Abderrazzak Gadhi
- **Copyright**: Copyright © 2023 Omar Benslimane, Nazih Abderrazzak Gadhi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09142 (`arXiv:2312.09142v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Summary

The paper analyzes an optimal control problem governed by a double-phase partial differential equation on a bounded domain $\Omega \subset \mathbb{R}^n$ with exponents $1 < q < p < \infty$, nonnegative weight $\mu$, and source term $f$, identifying and repairing four mathematical issues in the earlier work of Benslimane and Gadhi (2023):

1. **Sobolev space ordering ($q < p$ vs. $p < q$)**: Since $1 < q < p < \infty$, one has $\mathcal{W}_0^{1,p}(\Omega) \subset \mathcal{W}_0^{1,q}(\Omega)$ rather than $\mathcal{W}_0^{1,q}(\Omega) \subset \mathcal{W}_0^{1,p}(\Omega)$, so the energy functional $\mathcal{J}$ is well-defined on $\mathcal{W}_0^{1,p}(\Omega)$.
2. **Euler--Lagrange PDE (`\widetilde{\Delta}_p` vs. `\Delta_p`)**: The Gâteaux derivative of $\mathcal{J}$ on $\mathcal{W}_0^{1,p}(\Omega)$ yields the anisotropic pseudo-double phase operator $-\sum_{i=1}^n \partial_{x_i}(|\partial_{x_i} u|^{p-2}\partial_{x_i} u + \mu(x)|\partial_{x_i} u|^{q-2}\partial_{x_i} u) = f$, which agrees with the isotropic double-phase operator $-\mathrm{div}(|\nabla u|^{p-2}\nabla u + \mu(x)|\nabla u|^{q-2}\nabla u)$ in dimension $n = 1$ but differs in higher dimensions $n \ge 2$.
3. **Hyperconvexity inequality**: The auxiliary estimate and the $\gamma$-hyperconvexity constant for $\mathcal{J}$ require the corrected factor $\gamma = \min\{2^{1-p}, 2^{1-q}\} = 2^{1-p}$ (since $q < p$) rather than $2^{2-p}$.
4. **Integrability of the source pairing**: Well-definedness of $\int_\Omega f(x) u(x)\,dx$ on $\mathcal{W}_0^{1,p}(\Omega)$ requires either $f \in L^{p'}(\Omega)$ with $1/p + 1/p' \le 1$ or the Sobolev embedding exponent $f \in L^{(p^*)'}(\Omega)$ when $1 < p < n$.

## Module Map

All declarations live in `namespace Papers.arxiv_2312_09142` under `Papers/arxiv_2312_09142/`:

- **`Papers/arxiv_2312_09142/Hyperconvexity.lean`**: Defines `IsGammaHyperconvex` (revised Definition 1, `main.tex` lines 284–285) and `DoublePhaseWeightBound` (revised Assumption 1, lines 286–297), proves closure under addition and nonnegative scaling, establishes the two-exponent inequality `two_exponent_hyperconvex_bound` (`main.tex` lines 299–317), and verifies hyperconvexity on concrete real power functions.
- **`Papers/arxiv_2312_09142/EnergyFunctional.lean`**: Defines weak partial derivatives (`weakPartialDeriv`), the homogeneous $\mathcal{W}_0^{1,p}(\Omega)$ gradient norm (`sobolevW1p0GradNorm`, lines 144–147), and the double-phase energy functional (`doublePhaseEnergy`, lines 165–170); proves well-definedness of $\mathcal{J}$ on $\mathcal{W}_0^{1,p}(\Omega)$ for $q \le p$ under both $1/p + 1/r \le 1$ (`doublePhaseEnergy_well_defined_of_inv_add_le_one`) and the Sobolev exponent regime (`doublePhaseEnergy_well_defined_of_sobolevExponent`, lines 193–200); and constructs counterexamples on $(0, 1)$ showing that $L^p(\Omega)$ does not embed into $L^q(\Omega)$ when $q > p$ (`exists_memLp_not_memLp_unitInterval_of_lt`).
- **`Papers/arxiv_2312_09142/EnergyHyperconvexity.lean`**: Formalizes the auxiliary integrand bound `lemma7AuxIntegrand_ge` (`main.tex` lines 201–215), proves `lemma7AuxIntegrand_old_factor_fails` showing that the unrevised factor $2^{2-p}$ fails, and proves $\gamma$-hyperconvexity of the double-phase energy functional (`doublePhaseEnergy_two_exponent_hyperconvex_ineq` and `doublePhaseEnergy_hyperconvex_ineq`, lines 171–172 and 299–317).
- **`Papers/arxiv_2312_09142/PseudoDoublePhase.lean`**: Defines the signed power `signedRpow`, the weak pseudo-double phase formulation (`IsWeakPseudoDoublePhaseSol`, equations (2) and (3)), the nontrivial solution set `pseudoDoublePhaseSolSet` ($\psi(f)$, lines 122–123), and the weak standard double-phase formulation (`IsWeakStandardDoublePhaseSol`, equation (1)); proves Gâteaux differentiability of $\mathcal{J}$ (`hasDerivAt_doublePhaseEnergy`, lines 161–189) and the Euler--Lagrange necessary optimality condition (`isWeakPseudoDoublePhaseSol_of_isMinOn`, lines 246–248).
- **`Papers/arxiv_2312_09142/OperatorComparison.lean`**: Defines the strong operators `pseudoPLaplacian` ($\widetilde{\Delta}_p$), `standardPLaplacian` ($\Delta_p$), `pseudoDoublePhaseOp`, and `standardDoublePhaseOp`; proves Green's integration-by-parts identity against test functions (`pseudoDoublePhaseOp_green_testFunction`, lines 234–248); establishes 1D coincidence (`pseudoPLaplacian_eq_standardPLaplacian_oneDim`, `pseudoPLaplacian_oneDim_eq_mul_secondDeriv`, and `isWeakPseudoDoublePhaseSol_iff_isWeakStandardDoublePhaseSol_oneDim`, lines 261–267); and constructs explicit 2D counterexamples (`pseudoPLaplacian_ne_standardPLaplacian_twoDim` for $p = 4$ and `pseudoPLaplacian_ne_standardPLaplacian_twoDim_p_eq_one` for $p = 1$, lines 250–282).
- **`Papers/arxiv_2312_09142/WeakSolutionWitness.lean`**: Constructs an explicit nontrivial weak solution $u(x) = x(1 - x) \in \mathcal{W}_0^{1,3}((0, 1)) \setminus \{0\}$ (`exists_nontrivial_weakPseudoDoublePhaseSol_unitInterval`, lines 231–245) demonstrating non-vacuity of `IsWeakPseudoDoublePhaseSol` and `pseudoDoublePhaseSolSet`.

## Scope

`main.tex` states its mathematical claims, corrections, and counterexamples in prose and displayed equations rather than formal theorem, lemma, or definition environments. Every substantive mathematical claim, correction, weak-solution witness, and counterexample in `main.tex` (including the revised versions of Definition 1, Assumption 1, Lemma 5, and Lemma 7 of Benslimane and Gadhi (2023) discussed therein) is formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axioms.
