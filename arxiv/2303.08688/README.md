# Formalization of `arXiv:2303.08688`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ali Abkar, *Polyanalytic Besov spaces and approximation by dilatations* (`arXiv:2303.08688`, 2023).

## Scope

- Every compiled definition, representation theorem, dilatation convergence theorem, polynomial density theorem, corollary, and example from `main.tex` is formalized in `namespace Papers.arxiv_2303_08688` under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no extra axioms or megatheorems.
- One minor arithmetic discrepancy in Example 3.4(c) (`main.tex:378-379`, an omitted factor $|z|$ in $\frac{d}{dr}(r^2 e^{|z|/r})$) is documented in [Formalization Notes](#formalization-notes) together with formal counterexamples and the sharp repair. All eight main theorems and Corollary 3.2 hold as stated and are proved in full.
- In Sections 2–4, the paper's proofs invoke a change of variables under condition (2) ($r^k w(z/r) \le C w(z)$ for an arbitrary $C > 0$); the formalization completes the convergence proofs rigorously for every $C > 0$ via a compact-core and tail-annulus decomposition. In Theorem 4.4 (`main.tex:452-456`), iterating $r_0^k \omega(s/r_0) \le C \omega(s)$ from $\int_0^1 s \omega(s)\,ds < \infty$ yields $\int_0^R s \omega(s)\,ds < \infty$ for every $R > 0$, establishing local integrability on $\mathbb{C}^+$ and reducing Theorem 4.4 to Theorem 3.3.

## Module Map

- `Papers/arxiv_2303_08688/`: umbrella export module.
- `Papers/arxiv-2303.08688/Defs.lean`: domains `unitDisk` ($\mathbb{D}$) and `upperHalfPlane` ($\mathbb{C}^+$), polar angle `angle2Pi`, Wirtinger operators `delZ` and `delBar` (via `TauCeti.Analysis.Complex.Wirtinger.Basic`), $q$-analyticity `IsPolyanalyticOn`, $q$-analytic polynomials `IsPolyanalyticPoly`, radial dilatations `dilatation`, weight conditions (`SatisfiesDiskWeightCond`, `SatisfiesUHPWeightCond`, `SatisfiesRadialDiskCond`, `SatisfiesRadialUHPCond`), weighted polyanalytic Bergman, Dirichlet, and Besov spaces/norms on $\mathbb{D}$ and $\mathbb{C}^+$, and the $0 < p < \infty$ quasi-triangle inequality `norm_sub_rpow_le`.
- `Papers/arxiv-2303.08688/Polyanalytic.lean`: Wirtinger calculus, scaling laws `delZ_dilatation` and `delBar_dilatation`, characterization of $1$-analytic functions `isPolyanalyticOn_one_iff`, Balk's polyanalytic representation theorem `isPolyanalyticOn_iff_exists_holomorphic_sum` (eq. (1)), and uniform polynomial approximation `exists_polyanalyticPoly_uniform_approx_dilatation` of dilatations $f_r$ and their Wirtinger derivatives on $\mathbb{D}$.
- `Papers/arxiv-2303.08688/UnitDisk.lean`: Section 2 — `tendsto_integral_dilatation_disk_general`, `tendsto_polyDirichletDiskNorm_dilatation`, `theorem_2_1_polyanalytic_poly_dense_dirichletDisk` (Theorem 2.1), `tendsto_polyBesovDiskNorm_dilatation`, and `theorem_2_2_polyanalytic_poly_dense_besovDisk` (Theorem 2.2).
- `Papers/arxiv-2303.08688/UpperHalfPlane.lean`: Section 3 — `tendsto_integral_dilatation_uhp_general`, `theorem_3_1_dilatation_dirichletUHP` (Theorem 3.1), `corollary_3_2_dilatation_bergmanUHP` (Corollary 3.2), `theorem_3_3_dilatation_besovUHP` (Theorem 3.3), and Example 3.4(a)–(c) (`example_3_4_a_*`, `example_3_4_b_*`, `example_3_4_c_*`) including the counterexamples and sharp repair for Example 3.4(c).
- `Papers/arxiv-2303.08688/AngularWeights.lean`: Section 4 — polar-coordinate integrability lemmas (`integrableOn_radial_angular_disk`, `integrableOn_angular_disk`, `integrableOn_radial_angular_uhp_ball`, `locallyIntegrableOn_radial_angular_uhp_of_cond`), `theorem_4_1_angular_poly_dense_besovDisk` (Theorem 4.1), `theorem_4_2_radial_angular_poly_dense_besovDisk` (Theorem 4.2), `theorem_4_3_angular_dilatation_dirichletUHP` (Theorem 4.3), `theorem_4_4_radial_angular_dilatation_besovUHP` (Theorem 4.4), the angular weight example `example_4_0_angular_weight_disk`, and non-holomorphic $2$-analytic non-vacuity witnesses `nonvacuity_disk_polyanalytic` and `nonvacuity_uhp_polyanalytic`.

## Paper-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2303_08688.*`) |
|---|---|
| Eq. (1) (`main.tex:148-150`, Balk representation) | `isPolyanalyticOn_iff_exists_holomorphic_sum` |
| Theorem 2.1 (`main.tex:209-212`, $\mathcal{D}^p_{q,w}$ on $\mathbb{D}$) | `theorem_2_1_polyanalytic_poly_dense_dirichletDisk`, `tendsto_polyDirichletDiskNorm_dilatation` |
| Theorem 2.2 (`main.tex:242-245`, $\mathcal{B}^p_{q,w}$ on $\mathbb{D}$) | `theorem_2_2_polyanalytic_poly_dense_besovDisk`, `tendsto_polyBesovDiskNorm_dilatation` |
| Theorem 3.1 (`main.tex:293-296`, $\mathcal{D}^p_{q,w}(\mathbb{C}^+)$) | `theorem_3_1_dilatation_dirichletUHP` |
| Corollary 3.2 (`main.tex:321-324`, $\mathcal{A}^p_{q,w}(\mathbb{C}^+)$) | `corollary_3_2_dilatation_bergmanUHP` |
| Theorem 3.3 (`main.tex:346-349`, $\mathcal{B}^p_{q,w}(\mathbb{C}^+)$) | `theorem_3_3_dilatation_besovUHP` |
| Example 3.4(a)–(c) (`main.tex:368-380`) | `example_3_4_a_disk_cond`, `example_3_4_a_uhp_cond`, `example_3_4_b_disk_cond`, `example_3_4_b_uhp_cond`, `example_3_4_c_disk_cond`, `example_3_4_c_hasDerivAt_r_sq_mul_w`, `example_3_4_c_r_sq_strictMonoOn_disk`, `example_3_4_c_printed_deriv_counterexample`, `example_3_4_c_uhp_not_mono_counterexample` |
| Section 4 angular weight example (`main.tex:387`) | `example_4_0_angular_weight_disk` |
| Theorem 4.1 (`main.tex:390-394`, angular weights on $\mathbb{D}$) | `theorem_4_1_angular_poly_dense_besovDisk`, `theorem_4_1_angular_dilatation_besovDisk` |
| Theorem 4.2 (`main.tex:407-412`, radial–angular weights on $\mathbb{D}$) | `theorem_4_2_radial_angular_poly_dense_besovDisk`, `theorem_4_2_radial_angular_dilatation_besovDisk` |
| Theorem 4.3 (`main.tex:426-430`, angular weights on $\mathbb{C}^+$) | `theorem_4_3_angular_dilatation_dirichletUHP` |
| Theorem 4.4 (`main.tex:452-456`, radial–angular weights on $\mathbb{C}^+$) | `theorem_4_4_radial_angular_dilatation_besovUHP` |

## Source & Attribution

- **Title**: *Polyanalytic Besov spaces and approximation by dilatations*
- **Author(s)**: Ali Abkar
- **Copyright**: Copyright © 2023 Ali Abkar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.08688 (`arXiv:2303.08688v1`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

Paper: Ali Abkar, *Polyanalytic Besov spaces and approximation by dilatations* (`arXiv:2303.08688`).

### 1. Derivative and monotonicity remark in Example 3.4(c) (`main.tex:378-379`)

- **Compiled claim**: In Example 3.4(c) (Section 3, `main.tex:378-379`), for $w(z) = \exp(|z|)$, the paper writes:
  > Note also that $r^2 e^{|z|/r}$ is increasing for $r > 1/2$ since
  > $$\frac{d}{dr}(r^2 e^{|z|/r}) = 2r e^{|z|/r} + r^2\left(\frac{-1}{r^2} e^{|z|/r}\right) = (2r - 1) e^{|z|/r} > 0.$$
- **Discrepancy**: By the chain rule, $\frac{d}{dr}(|z|/r) = -|z|/r^2$ (not $-1/r^2$), so the factor $|z|$ was omitted in the differentiation step. The actual derivative for $r \neq 0$ is
  $$\frac{d}{dr}\!\left(r^2 e^{|z|/r}\right) = (2r - |z|) e^{|z|/r}.$$
  Consequently:
  1. The displayed derivative identity $(2r - 1)e^{|z|/r}$ fails whenever $|z| \neq 1$.
  2. For $z \in \mathbb{D}$ ($|z| < 1$), we still have $2r - |z| > 2r - 1 > 0$ for all $r > 1/2$, so $r \mapsto r^2 e^{|z|/r}$ is indeed strictly increasing on $(1/2, \infty)$ for $z \in \mathbb{D}$.
  3. For $z \in \mathbb{C}^+$ with $|z| > 1$ (for instance $z = 2i$), the derivative $(2r - 2) e^{2/r}$ is negative on $(1/2, 1)$, so $r \mapsto r^2 e^{|z|/r}$ is not increasing on $(1/2, \infty)$ without restricting $|z| \le 1$.
- **Formalized counterexamples and sharp repair** (all in `Papers/arxiv-2303.08688/UpperHalfPlane.lean`, under standard Lean axioms):
  - `Papers.arxiv_2303_08688.example_3_4_c_printed_deriv_counterexample`: disproves the printed derivative identity at $z = 0, r = 1$ (LHS $= 2 \neq 1 =$ RHS).
  - `Papers.arxiv_2303_08688.example_3_4_c_uhp_not_mono_counterexample`: proves $2i \in \mathbb{C}^+$ and $\neg\,\mathrm{MonotoneOn}\,(r \mapsto r^2 e^{|2i|/r})\,(1/2, \infty)$.
  - `Papers.arxiv_2303_08688.example_3_4_c_hasDerivAt_r_sq_mul_w`: proves the sharp derivative identity $\frac{d}{dr}(r^2 e^{|z|/r}) = (2r - |z|) e^{|z|/r}$ for all $z \in \mathbb{C}$ and $r \neq 0$.
  - `Papers.arxiv_2303_08688.example_3_4_c_r_sq_strictMonoOn_disk`: proves that for every $z \in \mathbb{D}$, $r \mapsto r^2 e^{|z|/r}$ is strictly increasing on $(1/2, \infty)$.
- **Impact on downstream results**: None. All eight theorems and Corollary 3.2 in `arXiv:2303.08688` hold in full as stated and are proved under standard Lean axioms.
