# Elastic Bounds for Anisotropic Layers (`arXiv:2309.04512v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Paolo Vannucci, *"Elastic bounds for anisotropic layers"* (`arXiv:2309.04512v2`, *Proc. R. Soc. A* **480**, 20230662, DOI `10.1098/rspa.2023.0662`).

## Scope

All definitions, necessary and sufficient thermodynamic positive-definiteness bounds, polar-invariant characterizations, technical-constant criteria, and material-symmetry specializations across Sections 1–4 of `arXiv:2309.04512v2` (Equations (1)–(64)) are formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and no additional axioms. Where the source preprint contains minor algebraic or typographical slips (Equations (6), (10)/(19), (24), (25), and (38)), both the exact amended statements and explicit Lean counterexamples to the unamended formulas are provided; see `## Formalization Notes`.

## Module Map

- [`Papers/arxiv_2309_04512/`](Papers/arxiv_2309_04512/) — Top-level entry point re-exporting all submodules under `namespace Papers.arxiv_2309_04512`.
- [`Papers/arxiv_2309_04512/KelvinPolarBasics.lean`](Papers/arxiv_2309_04512/KelvinPolarBasics.lean) — Section 1 (Equations (1)–(8): 3D Kelvin representation, isotropic Lamé relations, triclinic necessary bounds, weighted and equal-modulus Lekhnitskii Poisson-ratio sum bounds, and 3D orthotropic bounds) and Section 2a (Equations (9)–(11): 2D Kelvin notation, Frobenius inner-product isometry, polar representation of planar stiffness/compliance tensors, converse polar invariant formulas, and polar material-symmetry predicates).
- [`Papers/arxiv_2309_04512/PolarBounds.lean`](Papers/arxiv_2309_04512/PolarBounds.lean) — Section 2b (Equations (12)–(18): polar strain energy density, frame-invariant universal positivity equivalence, reduction of the directional trigonometric quadratic form to explicit necessary and sufficient polar-invariant inequalities, and positivity of isotropy invariants).
- [`Papers/arxiv_2309_04512/TechnicalBounds.lean`](Papers/arxiv_2309_04512/TechnicalBounds.lean) — Section 3 (Equations (19)–(35): polar compliance representation, determinant identity via invariant `c₁`, Cartesian and Sylvester leading-principal-minor bounds, technical-constant compliance matrix `[S]` with mutual-influence reciprocity, invariant/Sylvester/practical laboratory bounds, and counterexamples for Equations (24) and (25)).
- [`Papers/arxiv_2309_04512/MaterialSymmetries.lean`](Papers/arxiv_2309_04512/MaterialSymmetries.lean) — Section 4 (Equations (36)–(64): specializations of the polar, Cartesian, and technical-constant bounds to isotropy, ordinary orthotropy, square symmetry, `R₀`-orthotropy of stiffness `[C]` and its compliance inverse, and `r₀`-orthotropy of compliance `[S]`, together with non-degenerate positive-definite witnesses for every symmetry class and counterexamples for Equations (6), (10), and (38)).

## Formalization Notes

The notes below record minor mathematical discrepancies identified in the compiled LaTeX source (`article.tex`) of Paolo Vannucci, *"Elastic bounds for anisotropic layers"* (`arXiv:2309.04512v2`), together with the repaired Lean 4 statements and compiling counterexamples in `namespace Papers.arxiv_2309_04512`.

1. **Section 1, Equation (6) (`article.tex`, line 181) — Unweighted Poisson-ratio sum bound**:
   - *Printed statement*: For a general 3D orthotropic or anisotropic elastic material, the paper states $\nu_{12} + \nu_{23} + \nu_{31} < 3/2$.
   - *Discrepancy*: Without equal Young's moduli ($E_1 = E_2 = E_3$), the unweighted sum $\nu_{12} + \nu_{23} + \nu_{31}$ can exceed $3/2$ for positive-definite compliance matrices because the individual bounds $|\nu_{ij}| < \sqrt{E_i / E_j}$ allow $\nu_{ij} > 1$ when $E_i \gg E_j$.
   - *Repair & counterexample*: The valid inequality following from Sylvester's criterion on the 3D normal compliance block is the modulus-weighted bound
     $$\nu_{12}\sqrt{\frac{E_2}{E_1}} + \nu_{23}\sqrt{\frac{E_3}{E_2}} + \nu_{31}\sqrt{\frac{E_1}{E_3}} < \frac{3}{2},$$
     proved in `lekhnitskii_weighted_poisson_sum_bound` (and `lekhnitskii_poisson_sum_bound_of_equal_moduli` when $E_1 = E_2 = E_3$). A positive-definite orthotropic compliance matrix violating $\nu_{12} + \nu_{23} + \nu_{31} < 3/2$ ($E_1 = 100, E_2 = 1, E_3 = 100, \nu_{12} = 5, \nu_{23} = 0, \nu_{31} = 0$) is verified in `eq6_lekhnitskii_counterexample`.

2. **Section 2, Equation (10), line 6 & Section 3, Equation (19), line 6 (`article.tex`, lines 234 and 328) — Factor of $2$ in $\tan 2\Phi_1$**:
   - *Printed statement*: The converse polar angle formulas write $\tan 2\Phi_1 = \frac{2\sqrt{2}(C_{16} + C_{26})}{C_{11} - C_{22}}$ (and identically with $S_{ij}$ in Equation (19)).
   - *Discrepancy*: From the polar expansion $C_{11} - C_{22} = 8 R_1 \cos 2(\Phi_1 - \theta)$ and $C_{16} + C_{26} = 4\sqrt{2} R_1 \sin 2(\Phi_1 - \theta)$, the ratio is $\frac{C_{16} + C_{26}}{C_{11} - C_{22}} = \frac{1}{\sqrt{2}} \tan 2(\Phi_1 - \theta)$, so the prefactor is $\sqrt{2}$ rather than $2\sqrt{2}$ (and the angle is $2(\Phi_1 - \theta)$ in a frame rotated by $\theta$).
   - *Repair & counterexample*: The exact identity $\frac{\sqrt{2}(C_{16} + C_{26})}{C_{11} - C_{22}} = \tan 2(\Phi_1 - \theta)$ is proved in `polar_tan_angles`, and the discrepancy in the printed factor $2\sqrt{2}$ is verified in `eq10_tan2Phi1_counterexample`.

3. **Section 3, Equation (24) (`article.tex`, line 355) — Sign of $S_{26}^2$ in the Cartesian expression for $c_1$**:
   - *Printed statement*: Equation (24) writes the last term of $c_1$ as $+\frac{1}{8}(S_{11} - S_{22})(S_{16}^2 + S_{26}^2)$.
   - *Discrepancy*: Expanding $c_1 = 8 r_1^2 r_0 \cos 4(\varphi_0 - \varphi_1)$ in Cartesian Kelvin components yields $S_{16}^2 - S_{26}^2$ rather than $S_{16}^2 + S_{26}^2$.
   - *Repair & counterexample*: The corrected Cartesian expression `polarC1` (with `(S 0 0 - S 1 1) * (S 0 2 ^ 2 - S 1 2 ^ 2) / 8`) is proved equal to $8 r_1^2 r_0 \cos 4(\varphi_0 - \varphi_1)$ in `polarC1_eq_polar`, and a counterexample to the printed `+` sign (`eq24_paper_formula`) is verified in `eq24_counterexample`.

4. **Section 3, Equation (25) (`article.tex`, line 360) — Missing factor $t_0$ in the determinant-positivity bound**:
   - *Printed statement*: Equation (25) states $t_1(t_0^2 - r_0^2) > 2 r_1^2 - \frac{c_1}{4}$.
   - *Discrepancy*: Expanding $\det [S] = 16 t_1(t_0^2 - r_0^2) - 32 r_1^2 t_0 + 4 c_1 > 0$ and dividing by $16$ gives $2 r_1^2 t_0$ on the right-hand side; the factor $t_0$ was omitted in Equation (25). Neither direction of the equivalence holds without $t_0$.
   - *Repair & counterexample*: The exact equivalence $S > 0 \iff t_0 > 0 \land t_1 > 0 \land t_0^2 - r_0^2 > 0 \land t_1(t_0^2 - r_0^2) > 2 r_1^2 t_0 - c_1 / 4$ is proved in `eq25_corrected_iff` and `posDef_polarElasticMatrix_iff`. Counterexamples in both directions to the printed inequality (`eq25_counterexample_posDef_violates_paper` and `eq25_counterexample_paper_not_posDef`) are formalized in `TechnicalBounds.lean`.

5. **Section 4, Equation (38) (`article.tex`, line 457) — Denominator in the isotropic formula for $t_0$**:
   - *Printed statement*: For an isotropic compliance matrix with $S_{11} = S_{22} = t_0 + 2 t_1$ and $S_{12} = -t_0 + 2 t_1$, Equation (38) writes $t_0 = \frac{S_{11} - S_{12}}{4}$ alongside $t_1 = \frac{S_{11} + S_{12}}{4}$.
   - *Discrepancy*: Subtracting $S_{12}$ from $S_{11}$ yields $S_{11} - S_{12} = 2 t_0$ (as noted on line 453, $S_{66} = 2 t_0 = S_{11} - S_{12}$), so $t_0 = \frac{S_{11} - S_{12}}{2}$ rather than $\frac{S_{11} - S_{12}}{4}$.
   - *Repair & counterexample*: The exact relations $t_0 = (S_{11} - S_{12})/2$ and $t_1 = (S_{11} + S_{12})/4$ are proved in `posDef_isotropicCartesian_iff`, and a counterexample to $(S_{11} - S_{12})/4 = t_0$ is verified in `eq38_counterexample`.

## Source & Attribution

- **Title**: *Elastic bounds for anisotropic layers*
- **Author(s)**: Paolo Vannucci
- **Copyright**: Copyright © 2023 Paolo Vannucci (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.04512 (`arXiv:2309.04512v2`); DOI: https://doi.org/10.1098/rspa.2023.0662; arXiv `physics.class-ph` (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
