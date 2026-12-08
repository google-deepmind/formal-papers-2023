# Rellich Inequality via Radial Dissipativity (`arXiv:2305.05539v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of
Yi C. Huang, *Rellich Inequality via Radial Dissipativity* (`arXiv:2305.05539v1`, 2023).

## Formalization Notes

None.

## Source & Attribution

- **Title**: *Rellich Inequality via Radial Dissipativity*
- **Author(s)**: Yi C. Huang
- **Copyright**: Copyright © 2023 Yi C. Huang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.05539 (`arXiv:2305.05539v1`); arXiv math.CA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, operator decompositions, norm-square equalities, main
theorems, half-line dissipativity arguments, and remarks of `arXiv:2305.05539v1` unconditionally
under standard Lean axioms, with zero external axiom pillars and zero open-conjecture hypotheses.
All declarations are generic over real or complex scalar fields (`[RCLike 𝕜]`) on Euclidean space
`EuclideanSpace ℝ (Fin n)` and bundled punctured-space test functions `𝓓(puncturedSpace n, 𝕜)` (as
well as unbundled `ContDiff` maps with compact support in `{0}ᶜ`), inside
`namespace Papers.arxiv_2305_05539`:

- **Radial-spherical decomposition of the Euclidean Laplacian**: definitions of the radial
  derivative $\partial_r f = \frac{x}{|x|}\cdot\nabla f$, radial Laplacian
  $\Delta_r = \partial_r^2 + \frac{n - 1}{|x|}\partial_r$, spherical derivatives
  $L_j = \partial_j - \frac{x_j}{|x|}\partial_r$, spherical Laplacian
  $\Delta_s = \sum_{j=1}^n L_j^2$, sphere Laplace–Beltrami operator
  $\Delta_{\mathbb{S}^{n-1}} = |x|^2 \sum_{j=1}^n L_j^2$, and remainder operator
  $f_* = \partial_r f + \frac{n - 4}{2}\frac{f}{|x|}$; pointwise identity
  $\Delta f = \Delta_r f + |x|^{-2}\Delta_{\mathbb{S}^{n-1}} f = \Delta_r f + \Delta_s f$ against
  Mathlib's `Laplacian.laplacian`; and $L^2(\mathbb{R}^n)$ symmetry and non-negativity of
  $-\sum_{j=1}^n L_j^2$.
- **Weighted half-line radial dissipativity (Section 2)**: dissipativity of $\frac{\mathrm{d}}{\mathrm{d}r}$
  on $L^2(\mathbb{R}_+, r^\alpha\,\mathrm{d}r)$ for $\alpha \ge 0$, the pairing inequalities
  $\mathrm{Re}\langle r^{-1}\partial_r g, r^{-2} g\rangle_{L^2(\mathbb{R}_+, r^{n-1}\,\mathrm{d}r)} \le 0$
  ($n \ge 4$) and
  $\mathrm{Re}\langle (\partial_r^2 + \frac{(n-2)-1}{r}\partial_r) g, r^{-2} g\rangle_{L^2(\mathbb{R}_+, r^{n-1}\,\mathrm{d}r)} \le 0$,
  and the radial-Laplacian change-of-dimension dissipativity identity on $\mathbb{R}^{n-2}$.
- **Evans–Lewis radial-spherical positivity and Hilbert-space angle (Theorem 1.1 & Abstract)**:
  direct proof from half-line radial dissipativity (independent of $f_*$ and the explicit
  norm-square remainder equality) that for $n \ge 4$ and $f \in C_0^\infty(\mathbb{R}^n \setminus \{0\})$,
  $$\mathrm{Re}\langle \Delta_r f, \Delta_s f\rangle \ge 0 \qquad \text{and} \qquad
  \|\Delta f\|_2^2 \ge \|\Delta_r f\|_2^2 + \|\Delta_s f\|_2^2,$$
  together with the Hilbert-space angle bound
  $\angle(\Delta_r f, \Delta_s f) \in [0, \pi / 2]$ in `MeasureTheory.Lp 𝕜 2 MeasureTheory.volume`
  and explicit spherical-harmonic eigenmode synthesis.
- **Machihara–Ozawa–Wadade / Bez–Machihara–Ozawa equality & Rellich inequality (Equations (1.1)–(1.2)
  & Remark 2.1)**: full proof of the norm-square identity for $n \ge 2$,
  $$\|\Delta f\|_2^2 = \|\Delta_r f\|_2^2 + \left\|\sum_{j=1}^n L_j^2 f\right\|_2^2 +
  2\mathbf{R}_n \sum_{j=1}^n \left\|\frac{L_j f}{|x|}\right\|_2^2 +
  2\left\langle -\sum_{j=1}^n L_j^2 f_*, f_*\right\rangle,$$
  polar-coordinate Fubini reduction of $\|\Delta_r f\|_2^2 \ge \mathbf{R}_n^2 \|f / |x|^2\|_2^2$ to
  weighted half-line Rellich inequalities, the Euclidean Rellich inequality
  $\mathbf{R}_n^2 \|f / |x|^2\|_2^2 \le \|\Delta f\|_2^2$ for $n \ge 4$ (with
  $\mathbf{R}_n = \frac{n(n - 4)}{4}$), and non-degenerate complex-valued test-function witnesses
  for $n \ge 5$.
- **Three-dimensional Bez–Machihara–Ozawa bounds & dimensional sharpness (Remark 1.2)**: spherical
  Bochner first-eigenvalue inequality $(n - 1) \sum_{j=1}^n \|L_j f / |x|\|_2^2 \le \|\Delta_s f\|_2^2$
  for $n \ge 3$, proofs of $\|\Delta f\|_2^2 \ge \|\Delta_r f\|_2^2$ and
  $\|\Delta f\|_2^2 \ge (5 / 8)^2 \|\Delta_s f\|_2^2$ for $n = 3$, and explicit three-dimensional
  test functions with $\mathrm{Re}\langle \Delta_r f, \Delta_s f\rangle < 0$ showing sharpness of
  $n \ge 4$ in Theorem 1.1.

## Section-to-Module Mapping

| Paper section / item (`Hua-RellichRadialDissipa.ltx`) | Lean module | Main declarations (`Papers.arxiv_2305_05539`) |
|:--- |:--- |:--- |
| §1 Radial-spherical operators, $\Delta = \Delta_r + |x|^{-2}\Delta_{\mathbb{S}^{n-1}}$, and $-\sum L_j^2 \ge 0$ | `Papers/arxiv_2305_05539/RadialSpherical.lean` | `puncturedSpace`, `radialDeriv`, `radialLaplacian`, `sphericalDeriv`, `sphericalLaplacian`, `sphereLaplaceBeltrami`, `rellichStar`, `laplacian_eq_radialLaplacian_add_sphericalLaplacian`, `integral_inner_neg_sphericalLaplacian_self` |
| §2 Weighted half-line dissipativity, pairing inequalities, and $\mathbb{R}^{n-2}$ radial Laplacian | `Papers/arxiv_2305_05539/HalfLineDissipativity.lean` | `re_weightedHalfLineInner_deriv_self_nonpos`, `re_weightedHalfLineInner_inv_deriv_inv_sq_nonpos`, `re_weightedHalfLineInner_shifted_radialLaplacian_inv_sq_nonpos`, `re_integral_inner_laplacian_comp_norm_nonpos`, `re_weightedHalfLineInner_radialLaplacian_inv_sq_nonpos` |
| Abstract, §1 Eq. (1.1)–(1.2), Theorem 1.1, §2 spherical modes, and Remark 2.1–2.2 | `Papers/arxiv_2305_05539/RellichInequality.lean` | `evansLewis_radial_spherical_testFunction`, `angle_radialLaplacianToL2_sphericalLaplacianToL2_mem_Icc`, `re_inner_radialLaplacian_sphericalLaplacian_sphericalModeTestFun_nonneg`, `machiharaOzawaWadade_equality_L2`, `radial_rellich_inequality_testFunction`, `rellich_inequality_L2`, `exists_nondegenerate_testFunction_rellich_witness` |
| §1 Remark 1.2 ($n = 3$ bounds) and dimensional sharpness of $n \ge 4$ | `Papers/arxiv_2305_05539/DimensionThree.lean` | `spherical_bochner_spectral_gap_testFunction`, `bezMachiharaOzawa_fin_three_testFunction`, `rellich_inequality_fin_three_testFunction`, `exists_testFunction_fin_three_re_inner_lt_zero` |
| Umbrella re-export | `Papers/arxiv_2305_05539/` | Re-exports all four modules above |
