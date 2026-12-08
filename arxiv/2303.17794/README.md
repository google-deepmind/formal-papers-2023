# Projective transformations of convex bodies and volume product (`arXiv:2303.17794v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Florent Balacheff, Gil Solanes, and Kroum Tzanev, *Projective transformations of convex bodies and volume product* (`arXiv:2303.17794v1`, submitted 2023-03-31).

## Scope

Every numbered definition, lemma, proposition, theorem, and corollary in the compiled source (`ProjectiveActions.tex`) is formalized and proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s:

- **Section 1 & Section 2**: the shifted-polar functional $\mathcal{F}_K(x, \xi) = \mathrm{vp}((K^\circ + \xi)^\circ + x)$, its smoothness, first variation (Proposition 2.1), second variation / block Hessian at a critical point (Proposition 2.2), Schur-complement positive-semidefiniteness equivalence and repaired determinant formula (Proposition 2.3), and Klartag's covariance inequality for local minimizers of the volume product (Theorem 1.1).
- **Section 3**: the real projective linear group $\mathrm{PGL}_{n+1}(\mathbb{R})$ as an analytic manifold, the affine coordinate chart $F : \mathbb{R}^n \to \mathbb{R}\mathbb{P}^n \setminus H_0$, preservation of origin-interior convex bodies under small projective transformations (Proposition 3.1), and the smooth three-factor reparameterization factoring the volume product of projective images through $\mathcal{F}_K$ (Proposition 3.2).
- **Section 4 & Theorem 1.2**: the two-parameter axially symmetric pentagon family $P_{q, b}$, self-duality $P_{q, b}^\circ = -P_{q, b}$ (Lemma 4.1), triangle inertia formula (Lemma 4.4), area and barycenter criterion $f(q, b) = 1$ (Lemma 4.2), concrete critical examples (equilateral triangle, dual triangle, regular pentagon, saddle pentagon), smooth strictly decreasing critical curve $b(q)$ on $[-1/\sqrt{2}, 1/\sqrt{2}]$ (Lemma 4.3), Hausdorff-continuous $1$-parameter deformation $P_q$, projective criticality of all $P_q$, saddle-point property of $P_0$, and the trace inequality $\mathrm{tr}[\mathrm{cov}(P_q)\mathrm{cov}(P_q^\circ)] > \mathrm{tr}[\mathrm{cov}(\Delta)\mathrm{cov}(\Delta^\circ)] = 1/8$ near $\Delta = P_{-1/\sqrt{2}}$ (Theorem 1.2).

The concluding paragraph of Section 4 (`ProjectiveActions.tex:603–605`) discusses a numerical plot (`graph_qtr.pdf`) computed in Python/SciPy across $[-1/\sqrt{2}, 1/\sqrt{2}]$; that numerical illustration is non-theorem prose and is outside the mathematical theorem inventory. Minor typographical and algebraic discrepancies in intermediate displayed formulas of `arXiv:2303.17794v1` are recorded under `## Formalization Notes` below.

## Module Map

All paper declarations live in `namespace Papers.arxiv_2303_17794` under `Papers/arxiv_2303_17794/`:

| Module | Contents | Source correspondence |
| :--- | :--- | :--- |
| `Papers.arxiv_2303_17794.AffineChart` | Affine chart $F, F^{-1}$, projective image, nested-ball open family $\mathcal{V}$ | Section 3 |
| `Papers.arxiv_2303_17794.ProjectiveFactorization` | Small projective perturbations preserving $\mathcal{K}_0^n$ and smooth factorization through $\mathcal{F}_K$ | Propositions 3.1, 3.2 |
| `Papers.arxiv_2303_17794.VariationalStudy` | Smoothness, first/second variation, block Hessian, Schur complement, and Klartag's covariance inequality | Propositions 2.1, 2.2, 2.3, Theorem 1.1 |
| `Papers.arxiv_2303_17794.PentagonGeometry` | Family $P_{q, b}$, convexity/interior, axial symmetry, self-duality $P_{q, b}^\circ = -P_{q, b}$ | Section 4, Lemma 4.1 |
| `Papers.arxiv_2303_17794.PentagonMoments` | Triangle inertia matrix, area, barycenter polynomial $f(q, b) = 1$, $I_{xx}$, $I_{yy}$, concrete critical examples | Lemma 4.4, Eqs. (4.1), (4.2), (4.3), Lemma 4.2 |
| `Papers.arxiv_2303_17794.PentagonCurve` | Smooth strictly decreasing implicit curve $b(q)$ on $[-1/\sqrt{2}, 1/\sqrt{2}]$ and $b'(-1/\sqrt{2}) = -6$ | Lemma 4.3 |
| `Papers.arxiv_2303_17794.PentagonAnalysis` | Explicit smooth functionals, saddle evaluation at $(0, 3^{-1/4})$, endpoint derivatives at $(-1/\sqrt{2}, \sqrt{2})$, Section 4 discrepancy witnesses | Section 4 |
| `Papers.arxiv_2303_17794.MainTheorems` | Hausdorff-continuous family $P_q$, criticality, saddle point, trace inequality, unified Theorem 1.2, determinant discrepancy witnesses | Theorem 1.2 (`i)`, `ii)`, `iii)`) |

### Supporting Library Modules

Reusable, paper-independent infrastructure developed alongside this formalization:

- `PaperLib.Geometry.Manifold.ProjectiveLinearGroup`: real and complex analytic manifold structure on $\mathrm{PGL}_{n+1}(\mathbb{K})$ via its open embedding into projective space.
- `PaperLib.Geometry.Manifold.ProjectiveLinearCell`: top-left affine cell $\{[g] \in \mathrm{PGL}_{n+1}(\mathbb{K}) \mid g_{00} \ne 0\}$, global three-factor block diffeomorphism, and affine-chart action formula.
- `PaperLib.Geometry.Convex.VolumeProduct`: pointed polar volume product $P(K) = |K| \cdot |K^\circ|$ (`Convex.polarVolumeProduct`), $\mathrm{GL}(E)$-invariance, projective-polarity shift integral formula, and Hausdorff continuity of translation and polarity on $\mathcal{K}_0^n$.
- `PaperLib.Geometry.Convex.SantaloVariation`: $C^\infty$ smoothness and exact first/second Fréchet variations of parametric polar integrals and translated polar volumes (Santaló's formula).

## Formalization Notes

All discrepancies noted below are minor typographical or algebraic slips in intermediate expressions of `arXiv:2303.17794v1` (`ProjectiveActions.tex`); none affects the main theorems (Theorems 1.1 and 1.2):

1. **Scalar prefactor exponent in the Hessian determinant (`ProjectiveActions.tex:238`, Proposition 2.3 Eq. (2.1), and `ProjectiveActions.tex:564`, Section 4, `arXiv:2303.17794v1`)**:
   - *Printed statement*:
     $$\det(\mathrm{Hess}_{(0,0)}\mathcal{F}_K) = (n + 1)^n \mathrm{vp}(K)^n \det\bigl[(n + 2)^2 \mathrm{cov}(K^\circ)\mathrm{cov}(K) - I_n\bigr],$$
     and for $n = 2$ and $P = P_q$,
     $$s(q, b) \coloneqq \det\bigl(|P|^2 I_2 - 16 I(P)^2\bigr) = \frac{1}{9}\det(\mathrm{Hess}_{(0,0)}\mathcal{F}_P).$$
   - *Note*: Because $\mathrm{Hess}_{(0,0)}\mathcal{F}_K$ is a $2n \times 2n$ block matrix equal to $(n + 1)\mathrm{vp}(K) \begin{pmatrix} (n + 2)\mathrm{cov}(K^\circ) & -I_n \\ -I_n & (n + 2)\mathrm{cov}(K) \end{pmatrix}$, factoring out $(n + 1)\mathrm{vp}(K)$ raises it to the power $2n$, not $n$. For $n = 2$ and self-dual $P_q$ (where $|P_q^\circ| = |P_q|$, $\mathrm{vp}(P_q) = |P_q|^2$, and $\mathrm{cov}(P_q) = |P_q|^{-1} I(P_q)$), the exact proportionality is $\det(\mathrm{Hess}_{(0,0)}\mathcal{F}_{P_q}) = (3 |P_q|^2)^4 \cdot |P_q|^{-4} s(q, b(q)) = 81 |P_q|^4 s(q, b(q))$ rather than $9\,s(q, b(q))$.
   - *Counterexamples and repairs*:
     - `Papers.arxiv_2303_17794.det_shiftedPolarHessianMatrix_paper_formula_false` (`Papers/arxiv-2303.17794/MainTheorems.lean`) disproves the $(n+1)^n\mathrm{vp}(K)^n$ prefactor on $P_0$.
     - `Papers.arxiv_2303_17794.pentagonS_paper_hessian_coeff_false` (`Papers/arxiv-2303.17794/MainTheorems.lean`) disproves $\frac{1}{9}\det(\mathrm{Hess}_{(0,0)}\mathcal{F}_{P_0}) = s(0, b(0))$.
     - `Papers.arxiv_2303_17794.det_shiftedPolarHessianMatrix` (`Papers/arxiv-2303.17794/VariationalStudy.lean`) and `Papers.arxiv_2303_17794.det_shiftedPolarHessianMatrix_criticalPentagon` (`Papers/arxiv-2303.17794/MainTheorems.lean`) prove the exact prefactors $(n + 1)^{2n}\mathrm{vp}(K)^{2n}$ and $81 |P_q|^4 > 0$, preserving the negative sign and Theorem 1.2 item `ii)`.

2. **Sign typo in the first term of $I_{xx}(P)$ (`ProjectiveActions.tex:558`, Eq. (4.2), `arXiv:2303.17794v1`)**:
   - *Printed statement*: the first factor in the sum for $I_{xx}(P)$ is printed as `(-b^{-2} + -b^{-1}q + q^2)`.
   - *Note*: By Lemma 4.4, the triangle with vertices $(0, 0)$, $(q, r)$, and $(-b^{-1}, 0)$ contributes $x_1^2 + x_1 x_2 + x_2^2 = q^2 - b^{-1} q + b^{-2}$ with $+b^{-2}$ instead of $-b^{-2}$. Downstream evaluations on lines 575 and 589 already use the positive sign.
   - *Counterexample and repair*: `Papers.arxiv_2303_17794.inertiaXX_paper_formula_false` (`Papers/arxiv-2303.17794/PentagonAnalysis.lean`) disproves the printed formula at $(0, 3^{-1/4})$, and `Papers.arxiv_2303_17794.inertiaXX_criticalPentagonSet` (`Papers/arxiv-2303.17794/PentagonMoments.lean`) proves the corrected identity.

3. **Partial derivative $\frac{\partial}{\partial b} I_{xx}(P_q)$ at the equilateral endpoint (`ProjectiveActions.tex:589`, Section 4, `arXiv:2303.17794v1`)**:
   - *Printed statement*: at $(q_0, b_0) = (-1/\sqrt{2}, \sqrt{2})$, the table states $\frac{\partial}{\partial b} I_{xx}(P_q) = -\frac{\sqrt{6}}{4}$.
   - *Note*: Differentiating $I_{xx}(P_{q, b})$ with respect to $b$ at $(-1/\sqrt{2}, \sqrt{2})$ gives $-\frac{\sqrt{6}}{8}$ rather than $-\frac{\sqrt{6}}{4}$. The downstream values $\left.\frac{\partial t}{\partial b}\right|_{(q_0, b_0)} = \frac{9\sqrt{2}}{8}$ and $\left.\frac{d}{dq}\right|_{q_0} t(q, b(q)) = -9\sqrt{2}$ (`ProjectiveActions.tex:594`) already use $-\frac{\sqrt{6}}{8}$, so Theorem 1.2 item `iii)` holds unchanged.
   - *Counterexample and repair*: `Papers.arxiv_2303_17794.deriv_pentagonIxxFun_snd_equilateral_paper_formula_false` (`Papers/arxiv-2303.17794/PentagonAnalysis.lean`) disproves $-\frac{\sqrt{6}}{4}$, and `Papers.arxiv_2303_17794.hasFDerivAt_pentagonIxxFun_equilateral` (`Papers/arxiv-2303.17794/PentagonAnalysis.lean`) proves the exact Fréchet derivative $\bigl(\frac{\sqrt{6}}{2}, -\frac{\sqrt{6}}{8}\bigr)$.

4. **Sign typo in the saddle-point parameter $(0, -1/\sqrt[4]{3})$ (`ProjectiveActions.tex:572, 580`, Section 4, `arXiv:2303.17794v1`)**:
   - *Printed statement*: the saddle-point parameter pair is printed as $(q, b) = (0, -1/\sqrt[4]{3})$ and evaluated as $s(0, -1/\sqrt[4]{3})$.
   - *Note*: By $b > 0$ (`ProjectiveActions.tex:431`) and Lemma 4.3 ($b(q) \in [1/\sqrt{2}, \sqrt{2}]$), the unique critical parameter at $q = 0$ is $b(0) = +1/\sqrt[4]{3} > 0$, and all displayed evaluations on lines 574–580 are computed at $(0, 3^{-1/4})$.
   - *Counterexample and repair*: `Papers.arxiv_2303_17794.criticalCurve_zero_ne_neg` (`Papers/arxiv-2303.17794/PentagonAnalysis.lean`) proves $b(0) \ne -1/\sqrt[4]{3}$, while `Papers.arxiv_2303_17794.criticalCurve_zero` (`Papers/arxiv-2303.17794/PentagonCurve.lean`) and `Papers.arxiv_2303_17794.pentagonS_saddle` (`Papers/arxiv-2303.17794/PentagonAnalysis.lean`) prove $b(0) = 3^{-1/4}$ and $s(0, 3^{-1/4}) = \frac{1}{729}(12\sqrt{3} + 17)(4\sqrt{3} - 13) < 0$.

5. **Open polar interior notation in Proposition 3.1 (`ProjectiveActions.tex:312`, Section 3, `arXiv:2303.17794v1`)**:
   - *Note*: In the proof of Proposition 3.1, the open neighborhood $\mathcal{U}$ is described via $-\xi \in B_2^\circ$ for the open ball $B_2 = B(0, r_2)$, meaning the open polar $\mathrm{int}(B_2^\circ) = B(0, r_2^{-1})$ (needed for openness of $\mathcal{U}$ in $\mathrm{PGL}_{n+1}(\mathbb{R})$). `Papers.arxiv_2303_17794.projBodyNeighbourhood` (`Papers/arxiv-2303.17794/ProjectiveFactorization.lean`) uses `‖ξ‖ < r₂⁻¹` and `‖M⁻¹ x‖ < r₁`, satisfying both openness and all conclusions of Propositions 3.1 and 3.2.

## Source & Attribution

- **Title**: *Projective transformations of convex bodies and volume product*
- **Author(s)**: Florent Balacheff, Gil Solanes, Kroum Tzanev
- **Copyright**: Copyright © 2023 Florent Balacheff, Gil Solanes, Kroum Tzanev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.17794 (`arXiv:2303.17794v1`); DOI: https://doi.org/10.1093/imrn/rnad310; arXiv math.MG
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
