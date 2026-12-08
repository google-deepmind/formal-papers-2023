# Extension of Convex Functions from a Hyperplane to a Half-Space (`arXiv:2311.02671v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of John M. Ball and Christopher L. Horner, *"Extension of convex functions from a hyperplane to a half-space"*, proving that every proper lower semicontinuous convex function $\Phi : \mathbb{R}^n \to (-\infty, \infty]$ extends to a lower semicontinuous convex function $\varphi : [0, \infty) \times \mathbb{R}^n \to (-\infty, \infty]$ that is finite and $C^\infty$ on $(0, \infty) \times \mathbb{R}^n$, converges to $\Phi(y)$ as $x \to 0+$, and preserves nonnegativity, continuity on $[0, \infty) \times \mathbb{R}^n$, and strict convexity, together with applications to polyconvexity in 3D nonlinear elasticity.

## Formalization Notes

All notes below refer to the compiled LaTeX source of John M. Ball and Christopher L. Horner, *"Extension of convex functions from a hyperplane to a half-space"*, `arXiv:2311.02671v2` (`main.tex`).

### 1. Lower Semicontinuity of the Piecewise Representation in Example 3

- **Source location**: Section 3, Example 3, equation (41) (`main.tex` lines 588–597).
- **Note**: For the free-energy density $\psi(A) = |A|^2 / \det A$ on $M^{3\times 3}_+$, equation (41) defines
  $$g(A, H, \delta) = \begin{cases} \frac{|A|^2}{\delta}, & A, H \in M^{3\times 3},\ \delta > 0, \\ 0, & (A, H, \delta) = (0, 0, 0), \\ \infty, & \text{otherwise}, \end{cases}$$
  and states that $g$ is convex and lower semicontinuous. While $g$ is indeed convex and represents $\psi$ on $M^{3\times 3}_+$, it is not lower semicontinuous on $M^{3\times 3} \times M^{3\times 3} \times [0, \infty)$: for any nonzero matrix $H \neq 0$ (such as $H = \mathbf{1}$), the sequence $(0, H, \delta_k)$ with $\delta_k \to 0+$ satisfies $g(0, H, \delta_k) = 0$ for all $k$, whereas $g(0, H, 0) = \infty$.
- **Counterexample and formalization**:
  - `Papers.arxiv_2311_02671.fiexRep` formalizes the literal formula (41), and `Papers.arxiv_2311_02671.not_lowerSemicontinuousOn_fiexRep` (along with `Papers.arxiv_2311_02671.not_lowerSemicontinuous_fiexRep`) proves that `Papers.arxiv_2311_02671.fiexRep` fails lower semicontinuity on $M^{3\times 3} \times M^{3\times 3} \times [0, \infty)$ at $(0, \mathbf{1}, 0)$.
  - `Papers.arxiv_2311_02671.fiexRepLsc` provides the lower semicontinuous convex regularization setting $g_{\mathrm{lsc}}(0, H, 0) = 0$ for all $H \in M^{3\times 3}$, and `Papers.arxiv_2311_02671.lowerSemicontinuous_fiexRepLsc` / `Papers.arxiv_2311_02671.fiexEnergy_properties` verify that `Papers.arxiv_2311_02671.fiexRepLsc` is convex, lower semicontinuous, nonnegative, and represents $\psi(A) = \|A\|^2 / \det A$.

### 2. Factor of $2$ in the Explicit $SO(3)$ Matrices Averaging to $0$

- **Source location**: Section 3, equation (45) (`main.tex` line 615).
- **Note**: To exhibit $0$ in the convex hull of $SO(3)$, line 615 writes $0 = \frac{1}{4}\sum_{i=0}^3 R_i$ with $R_0 = \mathbf{1}$ and $R_i = -\mathbf{1} + e_i \otimes e_i$ for $i = 1, 2, 3$, omitting a factor of $2$ in the rank-one terms. For $R_i^{\mathrm{paper}} = -\mathbf{1} + e_i \otimes e_i$, the $i$-th diagonal entry is $0$, so $\det R_i^{\mathrm{paper}} = 0$ (hence $R_i^{\mathrm{paper}} \notin SO(3)$) and $\frac{1}{4}\bigl(\mathbf{1} + \sum_{i=1}^3 R_i^{\mathrm{paper}}\bigr) = -\frac{1}{4}\mathbf{1} \neq 0$.
- **Counterexample and formalization**:
  - `Papers.arxiv_2311_02671.paperRot` formalizes $R_i^{\mathrm{paper}} = -\mathbf{1} + e_i \otimes e_i$, and `Papers.arxiv_2311_02671.paper_rot_formula_counterexample` proves $\det R_i^{\mathrm{paper}} = 0$, $R_i^{\mathrm{paper}} \notin SO(3)$, and $\frac{1}{4}\bigl(\mathbf{1} + \sum_{i=1}^3 R_i^{\mathrm{paper}}\bigr) = -\frac{1}{4}\mathbf{1} \neq 0$.
  - `Papers.arxiv_2311_02671.axisHalfTurn` defines the coordinate half-turns $R_i = -\mathbf{1} + 2 e_i \otimes e_i \in SO(3)$ (rotations by $\pi$ around the coordinate axes), and `Papers.arxiv_2311_02671.avg_axisHalfTurn_eq_zero` / `Papers.arxiv_2311_02671.zero_mem_convexHull_so3` prove $\frac{1}{4}\bigl(\mathbf{1} + \sum_{i=1}^3 R_i\bigr) = 0 \in \mathrm{co}(SO(3))$.

## Source & Attribution

- **Title**: Extension of convex functions from a hyperplane to a half-space
- **Authors**: John M. Ball and Christopher L. Horner
- **Copyright**: Copyright © 2023–2024 John M. Ball and Christopher L. Horner
- **Preprint & Publication**:
  - arXiv: `arXiv:2311.02671v2`, <https://arxiv.org/abs/2311.02671v2>
  - Journal: *Calculus of Variations and Partial Differential Equations* (2024), <https://doi.org/10.1007/s00526-024-02719-3>
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: Provided without warranties (Section 5 of CC BY 4.0).
- **Modification / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2311_02671/` and `Papers/arxiv_2311_02671/`, together with `README.md`, are an AI-generated formalization adapted from the source preprint.
- **Non-Endorsement Notice**: No endorsement by the original authors is implied.

## Mathematical Scope

All formalizable definitions, propositions, lemmas, theorems, corollaries, remarks, and explicit examples in `arXiv:2311.02671v2` are formalized in Lean 4 using only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero custom axioms:

1. **Quadratic perspective function & finite half-space extensions (Section 2)**:
   - Explicit quadratic perspective kernel $\theta(x, y) = \|y\|^2 / x$ (`Papers.arxiv_2311_02671.benamouBrenierQuad`), its algebraic convexity identity (`Papers.arxiv_2311_02671.benamouBrenierQuad_convex_identity`), epigraph convexity, and lower semicontinuity.
   - Both proofs of Proposition 1: via superlinearly penalized affine minorants (`Papers.arxiv_2311_02671.affineSupExtension`, `Papers.arxiv_2311_02671.exists_finiteExtension_firstProof`) and via infimal convolution with $\theta$ (`Papers.arxiv_2311_02671.infConvQuadExtension`, `Papers.arxiv_2311_02671.exists_finiteExtension_secondProof`).
   - Strict convexity preservation (`Papers.arxiv_2311_02671.strictConvexOn_add_fst`, `Papers.arxiv_2311_02671.existsUnique_min_infConvQuad`, `Papers.arxiv_2311_02671.strictConvexOn_snd_infConvQuadExtension`, `Papers.arxiv_2311_02671.exists_strictConvex_finiteExtension`).
2. **Smooth extension & smooth convex approximation (Sections 1–2)**:
   - Theorem 1 (`Papers.arxiv_2311_02671.exists_smooth_convex_halfSpace_extension`) via $x$-dependent mollification (`Papers.arxiv_2311_02671.smoothHalfSpaceExtension`) of $(\Phi \mathbin{\square} \theta)(x, y) + x^2$ with a smooth compactly supported bump supported in $(0, 1) \times \mathbb{R}^n$, including Fatou-lemma lower semicontinuity, change-of-variables $C^\infty$ regularity on $(0, \infty) \times \mathbb{R}^n$, nonnegativity preservation, continuity on $[0, \infty) \times \mathbb{R}^n$ via multidimensional Rockafellar convergence (`ConvexOn.tendstoLocallyUniformlyOn_of_tendsto`), and strict convexity on $(0, \infty) \times \mathbb{R}^n$.
   - Corollary 1 (`Papers.arxiv_2311_02671.exists_smooth_convex_seq_tendsto`) constructing a sequence $\Phi^{(j)}$ of globally $C^\infty$ finite convex functions converging pointwise to $\Phi$.
3. **Remarks and explicit examples (Section 2)**:
   - Moreau's subdifferential integration theorem on real Hilbert spaces (`Papers.arxiv_2311_02671.moreau_eq_add_const_of_subdifferential_subset`) and exact affine minorant representation (`Papers.arxiv_2311_02671.exactAffineSup_eq_self`, Remark 1).
   - Rigidity of finite convex extensions of $\Phi = 0$ and failure of strict convexity for $n \ge 1$ (`Papers.arxiv_2311_02671.eq_of_convex_epigraph_zero_boundary`, `Papers.arxiv_2311_02671.not_strictConvexOn_of_zero_boundary`, Remark 3).
   - Interpolable boundary pairs $(\Phi_0, \Phi_1)$ on $[0, 1] \times \mathbb{R}^n$, convexity of interpolable pairs, constancy of $\Phi_1$ when $\Phi_0 = 0$, and interpolability of $(i_{\{0\}}, \Phi_1)$ for superlinear convex $\Phi_1$ (`Papers.arxiv_2311_02671.IsInterpolablePair`, Remark 4).
   - Explicit power and perspective extensions of $i_{\{0\}}$ (`Papers.arxiv_2311_02671.powerIndicatorExt`, `Papers.arxiv_2311_02671.iSup_power_dual_eq`, `Papers.arxiv_2311_02671.contDiffOn_powerIndicatorExt_even`, `Papers.arxiv_2311_02671.perspectiveIndicatorExt`, Example 1) and the explicit quadratic infimal convolution of $-\ln y$ on $(0, \infty)$ (`Papers.arxiv_2311_02671.negLogEReal`, `Papers.arxiv_2311_02671.negLogQuadExt`, `Papers.arxiv_2311_02671.infConv_negLogEReal_eq`, Example 2).
4. **Polyconvexity in 3D nonlinear elasticity (Section 3)**:
   - Theorem 2 (`Papers.arxiv_2311_02671.exists_smooth_polyconvex_blowup_with_finite_boundary_rep`): construction of a smooth, polyconvex, nonnegative free-energy density $\psi : M^{3\times 3}_+ \to [0, \infty)$ satisfying $\psi(A) \ge \|A\|^2$ and $\psi(A) \to \infty$ as $\det A \to 0+$ whose convex representation $g$ is continuous on $M^{3\times 3} \times M^{3\times 3} \times [0, \infty)$ and satisfies $g(\mathbf{1}, \mathbf{1}, 0) < \infty$.
   - Hadamard's inequality $3^{3/2} \det A \le \|A\|^3$ and the frame-indifferent, isotropic example $\psi(A) = \|A\|^2 / \det A$ (Example 3, `Papers.arxiv_2311_02671.fiexEnergy`, `Papers.arxiv_2311_02671.fiexRep`, `Papers.arxiv_2311_02671.fiexRepLsc`).
   - Normalized Haar-measure averaging over $SO(3)$ (`Papers.arxiv_2311_02671.haarAvgSO3`, `Papers.arxiv_2311_02671.exists_so3Invariant_polyconvex_rep`), the convex-hull representation $0 = \frac{1}{4}(\mathbf{1} + \sum_{i=1}^3 R_i) \in \mathrm{co}(SO(3))$ (`Papers.arxiv_2311_02671.axisHalfTurn`, `Papers.arxiv_2311_02671.zero_mem_convexHull_so3`), the boundary minimum inequality $\tilde{g}(0, 0, 0) \le \tilde{g}(A, H, 0)$ (`Papers.arxiv_2311_02671.so3Invariant_zero_le`), and the obstruction ruling out open-set finiteness at $\delta = 0$ for $SO(3)$-left-invariant convex representations when $\psi(A) \to \infty$ as $\det A \to 0+$ (`Papers.arxiv_2311_02671.not_blowsUpAsDetTendstoZero_of_so3Invariant_finite_on_open`).

## Module Map

| Module | Contents |
|:--- |:--- |
| [`Papers/arxiv_2311_02671/`](Papers/arxiv_2311_02671/) | Umbrella module re-exporting all formalization modules |
| [`Papers/arxiv_2311_02671/FiniteExtension.lean`](Papers/arxiv_2311_02671/FiniteExtension.lean) | Section 2: `benamouBrenierQuad`, Proposition 1 (both proofs), Lemma 1, Corollary 2 |
| [`Papers/arxiv_2311_02671/SmoothExtension.lean`](Papers/arxiv_2311_02671/SmoothExtension.lean) | Sections 1–2: $x$-dependent mollification, Theorem 1, Corollary 1 |
| [`Papers/arxiv_2311_02671/RemarksExamples.lean`](Papers/arxiv_2311_02671/RemarksExamples.lean) | Section 2: Remarks 1, 3, 4 and Examples 1, 2 |
| [`Papers/arxiv_2311_02671/PolyconvexityExamples.lean`](Papers/arxiv_2311_02671/PolyconvexityExamples.lean) | Section 3: 3D elasticity definitions, Hadamard's inequality, Example 3 |
| [`Papers/arxiv_2311_02671/PolyconvexityTheorem.lean`](Papers/arxiv_2311_02671/PolyconvexityTheorem.lean) | Section 3: Theorem 2 (continuous polyconvex representation finite at $(\mathbf{1}, \mathbf{1}, 0)$ with $\psi(A) \to \infty$ as $\det A \to 0+$) |
| [`Papers/arxiv_2311_02671/SO3Obstruction.lean`](Papers/arxiv_2311_02671/SO3Obstruction.lean) | Section 3: $SO(3)$ Haar averaging, $0 \in \mathrm{co}(SO(3))$, and open-set finiteness obstruction at $\delta = 0$ |
