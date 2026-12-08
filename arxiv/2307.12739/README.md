# Formalization of `arXiv:2307.12739`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

> **Notice on Refuted Claims:** Several key theorems, propositions, and a remark in `arXiv:2307.12739` are false as stated. All sound definitions, lemmas, propositions, theorems, examples, and remarks in the paper are formally proved in Lean 4 under standard Lean axioms, and each false claim is formally refuted by explicit, standard-Lean-axioms counterexample theorems together with non-vacuity witnesses and sharp repairs (where valid). One downstream corollary (**Corollary 3.1** in complex dimension $n \ge 2$) depends directly on the refuted **Theorem 3.2** and is therefore omitted; its valid $n = 1$ case is proved unconditionally. See [Formalization Notes](#formalization-notes) below for exact citations and mathematical details.

## Source & Attribution

- **Title**: *Riemann-Poisson and K\"ahler-Poisson complex manifolds and structures*
- **Author(s)**: Ibrahima Hamidine, Mahamane Saminou Ali
- **Copyright**: Copyright © 2023 Ibrahima Hamidine, Mahamane Saminou Ali (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.12739v1 (`arXiv:2307.12739v1`); arXiv math.DG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure & TeX Correspondence

All declarations live inside `namespace Papers.arxiv_2307_12739` under [`Papers/arxiv_2307_12739/`](Papers/arxiv_2307_12739/).

| Module | Paper Section | Key Declarations |
| --- | --- | --- |
| `ComplexManifold.lean` | §2.1 (Def. 2.1, Prop. 2.1, Cor. 2.1) | `holomorphicTangentSpace`, `IsCRHolomorphicTangent`, `isCRHolomorphicTangent_ofComplexManifold`, `mdifferentiableOn_mlieBracket`, `mlieBracket_skew`, `mholoLieDeriv_mlieBracket`, `differentiableOn_lieBracket`, `lieBracket_coord` |
| `ContravariantConnection.lean` | §2.2 (Thm. 2.1) & §4 (Def. 4.1, Rem. 4.2, Prop. 4.2) | `ContravariantConnection`, `leviCivitaContravariant`, `koszul_formula`, `existsUnique_leviCivitaContravariant`, `IsRiemannPoisson`, `IsPseudoRiemannPoisson`, `covDerivBivector_cyclic_sum`, `covDerivBivector_eq_neg_mextDeriv_sub`, `prop_4_2_riemannPoisson_tfae`, `isRiemannPoisson_darboux_euclideanPlane` |
| `ComplexPoisson.lean` | §3 (local coordinates: Thm. 3.1, Prop. 3.1, Ex. 3.1, Thm. 3.2, Cor. 3.1 [$n=1$], Prop. 3.2, Rem. 3.2) | `bivectorBracket`, `theorem_3_1_skew`, `theorem_3_1_leibniz`, `theorem_3_1_refuted`, `bivectorJacobiator_eq_zero_dim_one`, `isRealBivector_iff_skewHermitian`, `prop_3_1_hermitian_not_real`, `example31Bivector_isReal`, `example31Bivector_jacobi`, `theorem_3_2_both_directions_false`, `theorem_3_2_dim_one`, `cor_3_1_dim_one`, `prop_3_2_J_invariant`, `hamiltonianSplitField_apply` |
| `ComplexPoissonManifold.lean` | §3 (manifold level: Def. 3.1, Dolbeault $d=\partial+\bar{\partial}$, Rem. 3.1, Thm. 3.1(1)--(2), Prop. 3.2, Rem. 3.2 & coordinate bridge) | `OneOneForm`, `complexManifold_mextDerivₗ_eq_del_add_delBar`, `OneOneBivector`, `OneOneBivector.bracket_skew`, `OneOneBivector.bracket_leibniz`, `OneOneBivector.J_invariant`, `OneOneBivector.bracket_eq_zero_of_holomorphic`, `OneOneBivector.hamiltonianDeriv_mul`, `OneOneBivector.ofMatrix_bracket`, `remark_3_1_literal_false`, `remark_3_1_scalar_false`, `remark_3_1_repaired_dim_one` |
| `HermitianKahler.lean` | §4 (Lem. 4.1, Rem. 4.1, Prop. 4.1, Thm. 4.1) | `sesquilinear_J_invariant`, `lemma_4_1_complexified_J_invariant_iff_vanish_cross`, `remark_4_1_hermitian_decomp_fundamental`, `prop_4_1_isKahler_of_isSymplectic_compatible`, `prop_4_1_isKahler_and_integrable`, `theorem_4_1_hermitian_not_kahler`, `hermitian_nonvacuity_witnesses`, `isKahler_of_isHermitian_dim_one` |
| `KahlerPoisson.lean` | §4 (Thm. 4.2) | `IsRiemannianMetric`, `IsHermitianRiemannianMetric`, `IsClassicalKahlerPoisson`, `isHermitian_of_fundamentalForm`, `isClassicalKahlerPoisson_complex_std`, `theorem_4_2_riemannPoisson_not_hermitian`, `theorem_4_2_hermitian_riemannPoisson_not_classicalKahler` |
| `PuncturedPlaneExample.lean` | §5 (Prop. 5.1 & $\mathbb{C}^*$ Poisson vector fields) | `PuncturedPlane`, `puncturedPlaneMetric`, `puncturedPlaneBracket`, `isRiemannPoisson_diagCometric_iff`, `isPseudoRiemannPoisson_puncturedPlaneMetric_iff`, `prop_5_1_refuted`, `prop_5_1_example_2i_refuted`, `paperLiteralCometric`, `isRiemannPoisson_paperLiteralCometric_iff`, `isPoissonSplitVecField_paperBivector_holomorphic_iff`, `isPoissonSplitVecField_trueRPBivector_holomorphic_iff` |

## Formalization Notes

### Mathematical Errata for `arXiv:2307.12739`

This document records mathematical discrepancies found in the compiled source `main.tex` of Ibrahima Hamidine and Mahamane Saminou Ali, *Riemann-Poisson and Kähler-Poisson complex manifolds and structures* (`arXiv:2307.12739`), together with the corresponding Lean 4 disproofs, non-vacuity witnesses, and sharp repairs in `Papers.arxiv_2307_12739`. All disproofs and repairs are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### 1. Theorem 2.1(1) — Typographical Error in Metric Compatibility (`main.tex:160`, `arXiv:2307.12739`)

- **Compiled statement (`main.tex:160`):**
  $$\pi_\#(\alpha) \cdot g^*(\beta, \gamma) = g^*(D_\alpha \beta, \gamma) + g^*(\beta, D_\alpha \beta).$$
- **Issue:** The final argument of the second term is written as $D_\alpha \beta$ instead of $D_\alpha \gamma$.
- **Resolution:** Using the standard metric-compatibility condition $\pi_\#(\alpha) \cdot g^*(\beta, \gamma) = g^*(D_\alpha \beta, \gamma) + g^*(\beta, D_\alpha \gamma)$ (which matches the Koszul formula immediately following at `main.tex:166-168`), existence and uniqueness of the Levi-Civita contravariant connection are proved in `Papers.arxiv_2307_12739.existsUnique_leviCivitaContravariant`, `Papers.arxiv_2307_12739.existsUnique_leviCivitaContravariant_of_metric`, and `Papers.arxiv_2307_12739.koszul_formula` (`ContravariantConnection.lean`).

---

### 2. Remark 3.1 — Erroneous Volume-Form Identity and Bidegree (`main.tex:202-208`, `arXiv:2307.12739`)

- **Compiled statement (`main.tex:202-208`):** The remark states that the $(1,1)$-form
  $$\frac{1}{(2i\pi)^2} \bigwedge_{j=1}^n dz_j \wedge dz_j = \bigwedge_{k=1}^n (dx_k \wedge dy_k)$$
  is a volume form.
- **Issues:** (a) Literally as printed, $dz_j \wedge dz_j = 0$, so the left-hand side vanishes identically while $\bigwedge_{k=1}^n (dx_k \wedge dy_k) \neq 0$; (b) even if the second factor is corrected to $d\bar{z}_j$, since $dz_j \wedge d\bar{z}_j = -2i\,(dx_j \wedge dy_j)$, the scalar prefactor needed to recover $dx_j \wedge dy_j$ is $(i/2)^n$ rather than $1/(2i\pi)^2$; and (c) for $n \ge 2$, the resulting volume form has bidegree $(n, n)$ and total degree $2n \neq 2$, so it is not a $(1,1)$-form.
- **Formal disproofs & sharp repair (`ComplexPoissonManifold.lean`):**
  - Disproofs: `Papers.arxiv_2307_12739.dz_wedge_dz_eq_zero`, `Papers.arxiv_2307_12739.dx_wedge_dy_ne_zero`, `Papers.arxiv_2307_12739.remark_3_1_literal_false`, `Papers.arxiv_2307_12739.remark_3_1_scalar_false`, and `Papers.arxiv_2307_12739.remark_3_1_degree_mismatch`.
  - Sharp dimension-$1$ identity: `Papers.arxiv_2307_12739.dz_wedge_dzBar_eq` proves $dz \wedge d\bar{z} = -2i\,(dx \wedge dy)$, `Papers.arxiv_2307_12739.dz_wedge_dzBar_mem_oneOneForm` certifies $dz \wedge d\bar{z} \in \Omega^{1,1}(\mathbb{C})$, and `Papers.arxiv_2307_12739.remark_3_1_repaired_dim_one` proves $\frac{i}{2}(dz \wedge d\bar{z}) = dx \wedge dy$.

---

### 3. Theorem 3.1(3) — Failure of the Jacobi Identity for General $(1,1)$-Bivectors (`main.tex:213-220`, proof `main.tex:241-269`, `arXiv:2307.12739`)

- **Compiled statement (`main.tex:213-220`):** For an arbitrary $(1,1)$-bivector $\pi = \sum_{j,k=1}^n \pi_{jk} \partial_{z_j} \wedge \partial_{\bar{z}_k}$, the bracket $\{f, g\} = \pi(df, dg)$ defines a Poisson structure on $M$; in particular, part (3) asserts that it satisfies the Jacobi identity.
- **Issue:** While skew-symmetry (part 1) and the Leibniz rule (part 2) hold for any $(1,1)$-bivector, the Jacobi identity is equivalent to the vanishing of the Schouten bracket $[\pi, \pi] = 0$, which is a nontrivial system of quadratic first-order PDEs in complex dimension $n \ge 2$. The calculation at `main.tex:243-262` retains the first-order derivatives $\partial_{z_k} \pi_{pq}$ and $\partial_{\bar{z}_k} \pi_{pq}$ in Equations `(3.2)–(3.4)`, but errs at `main.tex:263-266` by asserting without hypothesis that their cyclic sum vanishes identically.
- **Formal disproof (`ComplexPoisson.lean` & `ComplexPoissonManifold.lean`):**
  - Counterexample bivector: `Papers.arxiv_2307_12739.nonPoissonBivector` on $\mathbb{C}^2$ (lifted to `OneOneBivector` as `nonPoissonOneOneBivector`), given by
    $$\pi(z_1, z_2) = i(1 + |z_2|^2)\,\partial_{z_1} \wedge \partial_{\bar{z}_1} + i\,\partial_{z_2} \wedge \partial_{\bar{z}_2},$$
    which is smooth (`nonPoissonBivector_smooth`), real/skew-Hermitian (`nonPoissonBivector_skewHermitian`, `nonPoissonBivector_isReal`), and globally non-degenerate (`nonPoissonBivector_det_ne_zero`, `det ≠ 0`).
  - Disproofs: `Papers.arxiv_2307_12739.theorem_3_1_jacobi_false` (and `Papers.arxiv_2307_12739.nonPoissonOneOneBivector_jacobi_ne_zero`) evaluates the Jacobiator on $f(z) = z_1$, $g(z) = \bar{z}_1$, $h(z) = z_2$ at $(0, 1)$ and obtains $-1 \neq 0$; `Papers.arxiv_2307_12739.theorem_3_1_refuted` negates the universal Jacobi claim for smooth, skew-Hermitian, globally non-degenerate $(1,1)$-bivectors on $\mathbb{C}^2$.
- **Valid parts & positive cases:** Skew-symmetry (`Papers.arxiv_2307_12739.OneOneBivector.bracket_skew`, `Papers.arxiv_2307_12739.theorem_3_1_skew`) and the Leibniz rule (`Papers.arxiv_2307_12739.OneOneBivector.bracket_leibniz`, `Papers.arxiv_2307_12739.theorem_3_1_leibniz`) hold unconditionally on every complex manifold; the Jacobi identity holds automatically in complex dimension $n = 1$ (`Papers.arxiv_2307_12739.bivectorJacobiator_eq_zero_dim_one`) and for all constant $(1,1)$-bivectors in any dimension (`Papers.arxiv_2307_12739.bivectorJacobiator_eq_zero_of_const`).

---

### 4. Proposition 3.1 — Sign Error in the Reality Condition (`main.tex:274-276`, proof `main.tex:278-285`, `arXiv:2307.12739`)

- **Compiled statement (`main.tex:274-276`):** If the matrix $(\pi_{jk})$ is Hermitian ($\overline{\pi_{jk}} = \pi_{kj}$), then $\pi = \sum_{j,k} \pi_{jk} \partial_{z_j} \wedge \partial_{\bar{z}_k}$ is real ($\bar{\pi} = \pi$).
- **Issue:** Under complex conjugation, $\overline{\partial_{z_j} \wedge \partial_{\bar{z}_k}} = \partial_{\bar{z}_j} \wedge \partial_{z_k} = -\partial_{z_k} \wedge \partial_{\bar{z}_j}$, introducing a minus sign that is omitted in `main.tex:280-283`. Thus $\bar{\pi} = \sum_{j,k} (-\overline{\pi_{kj}})\,\partial_{z_j} \wedge \partial_{\bar{z}_k}$. (Notably, Example 3.1 immediately following at `main.tex:287-301` uses $\pi_{jk} = 2i z_j \bar{z}_k$, which is skew-Hermitian rather than Hermitian.)
- **Formal disproof & sharp repair (`ComplexPoisson.lean`):**
  - Disproof: `Papers.arxiv_2307_12739.prop_3_1_hermitian_not_real` proves that for every $n \ge 1$, the constant identity matrix is Hermitian yet fails `IsRealBivector`.
  - Sharp repair: `Papers.arxiv_2307_12739.isRealBivector_iff_skewHermitian` and `Papers.arxiv_2307_12739.isRealBivector_iff_entries` prove `IsRealBivector π ↔ ∀ z, (π z)ᴴ = -(π z)` (i.e., $\pi$ is real if and only if $(\pi_{jk})$ is skew-Hermitian, $\pi^H = -\pi$). Example 3.1 is verified to be real and Poisson in `example31Bivector_isReal`, `example31Bivector_jacobi`, and `example31OneOneBivector_jacobi`.

---

### 5. Theorem 3.2 & Corollary 3.1 — Failure of the Uncoupled Componentwise Poisson Vector Field Equation in Dimension $n \ge 2$ (`main.tex:308-351`, `arXiv:2307.12739`)

- **Compiled statement (`main.tex:308-313`):** On a complex Poisson manifold with $(1,1)$-bivector $\pi = \sum_{j,k} \pi_{jk} \partial_{z_j} \wedge \partial_{\bar{z}_k}$, a vector field $X = \sum_j a_j \partial_{z_j} + \sum_k b_k \partial_{\bar{z}_k}$ is a Poisson vector field ($[X, \pi] = 0$) if and only if for all $j, k$,
  $$\partial_{z_j}\!\left(\frac{a_j}{\pi_{jk}}\right) + \partial_{\bar{z}_k}\!\left(\frac{b_k}{\pi_{jk}}\right) = 0 \qquad \text{(Equation (3.5))}.$$
- **Issue:** In dimension $n \ge 2$, the $(j, k)$-component of the Lie derivative $[X, \pi]$ couples off-diagonal derivatives across all indices $r \in \{1, \dots, n\}$:
  $$([X, \pi])_{jk} = \sum_r \bigl(a_r \partial_{z_r}\pi_{jk} + b_r \partial_{\bar{z}_r}\pi_{jk} - \pi_{rk}\partial_{z_r}a_j - \pi_{jr}\partial_{\bar{z}_r}b_k\bigr).$$
  The proof at `main.tex:315-343` drops the summation over $r \neq j, k$, so the claimed componentwise equation is neither necessary nor sufficient when $n \ge 2$.
- **Formal disproof & non-vacuity (`ComplexPoisson.lean`):**
  - Witness: `Papers.arxiv_2307_12739.thm32CounterexampleBivector` ($\pi = \begin{pmatrix} 2i & i \\ i & 2i \end{pmatrix}$ on $\mathbb{C}^2$, lifted as `thm32CounterexampleOneOneBivector`), certified in `Papers.arxiv_2307_12739.thm32CounterexampleBivector_valid` to be constant, real (skew-Hermitian), globally non-degenerate ($\det = -3 \neq 0$), entrywise nonzero, and Poisson (zero Jacobiator).
  - Disproof: `Papers.arxiv_2307_12739.theorem_3_2_both_directions_false` exhibits two explicit **real** split vector fields $(X_{\mathrm{hol}}, X_{\mathrm{anti}})$ with $X_{\mathrm{anti}}(z) = \overline{X_{\mathrm{hol}}(z)}$ on $\mathbb{C}^2$:
    - (a) $X_{\mathrm{hol}}(z) = (z_2, 0)$, $X_{\mathrm{anti}}(z) = (\bar{z}_2, 0)$ (i.e. $X_1 = z_2 \partial_{z_1} + \bar{z}_2 \partial_{\bar{z}_1}$), which satisfies Equation (3.5) identically yet has $[X_1, \pi] \neq 0$ (not Poisson); and
    - (b) $X_{\mathrm{hol}}(z) = (-z_1 + 2 z_2, -2 z_1 + z_2)$, $X_{\mathrm{anti}}(z) = (-\bar{z}_1 + 2 \bar{z}_2, -2 \bar{z}_1 + \bar{z}_2)$ (i.e. $X_2 = (-z_1 + 2 z_2)\partial_{z_1} + (-2 z_1 + z_2)\partial_{z_2} + \text{c.c.}$), which satisfies $[X_2, \pi] = 0$ (Poisson) yet violates Equation (3.5).
- **Positive $n = 1$ case & omitted downstream dependent:** In complex dimension $n = 1$, there are no off-diagonal indices, so Theorem 3.2 and Corollary 3.1 hold and are proved in `Papers.arxiv_2307_12739.theorem_3_2_dim_one`, `Papers.arxiv_2307_12739.cor_3_1_dim_one`, and `Papers.arxiv_2307_12739.cor_3_1_dim_one_anti`. Because Corollary 3.1 for $n \ge 2$ (`main.tex:345-351`) directly depends on the refuted Theorem 3.2, Corollary 3.1 for $n \ge 2$ is not formalized.

---

### 6. Theorem 4.1 — Not Every Hermitian Manifold Is Kähler (`main.tex:462-464`, proof `main.tex:465-467`, `arXiv:2307.12739`)

- **Compiled statement (`main.tex:462-464`):** Any Hermitian manifold is a complex Riemann-Kähler (Kähler) manifold.
- **Issue:** On a Hermitian manifold $(M, J, h = g + i\omega)$, the fundamental 2-form $\omega$ is compatible with $J$ and non-degenerate, but it need not be closed ($d\omega = 0$) in complex dimension $n \ge 2$. The proof at `main.tex:465-467` invokes Proposition 4.1 without verifying that $\omega$ is symplectic (closed).
- **Formal disproof & non-vacuity (`HermitianKahler.lean`):**
  - Counterexample: `Papers.arxiv_2307_12739.theorem_4_1_hermitian_not_kahler` uses the canonical non-Kähler Hermitian form `TauCeti.complexTwoSpaceNonKahlerHermitianForm` on $\mathbb{C} \times \mathbb{C}$ (conformally rescaled by $1 + |z_1|^2$), which satisfies `TauCeti.SmoothTwoForm.IsHermitian (ℂ × ℂ)` while failing `IsKahler (ℂ × ℂ)` (`TauCeti.isHermitian_and_not_isKahler_complexTwoSpaceNonKahlerHermitianForm`).
  - Non-vacuity & sharp $n = 1$ case: `Papers.arxiv_2307_12739.hermitian_nonvacuity_witnesses` certifies genuine Hermitian and Kähler examples on $\mathbb{C}$ and $\mathbb{C} \times \mathbb{C}$, and `Papers.arxiv_2307_12739.isKahler_of_isHermitian_dim_one` and `Papers.arxiv_2307_12739.isKahler_iff_isHermitian_dim_one` prove that every Hermitian manifold of complex dimension $1$ is Kähler.

---

### 7. Theorem 4.2 — Complex Riemann-Poisson Manifolds Need Not Be Kähler-Poisson (`main.tex:529-535`, proof `main.tex:536-538`, `arXiv:2307.12739`)

- **Compiled statement (`main.tex:529-535`):** Let $(M, g)$ be a complex manifold endowed with a Riemannian metric $g$ and a Poisson tensor $\pi$; if $(M, g, \pi)$ is a complex Riemann-Poisson manifold ($D\pi = 0$), then $(M, g, \pi)$ is a Kähler-Poisson manifold.
- **Issue:** The compatibility condition $D\pi = 0$ neither forces $g$ to be $J$-invariant (Hermitian) nor forces the fundamental 2-form $\omega$ of a Hermitian metric $g$ to be closed ($d\omega = 0$). (The cited result in [AV] concerns symplectic/Kähler compatibility under additional hypotheses not assumed here.)
- **Formal disproofs & non-vacuity (`KahlerPoisson.lean`):**
  - Non-vacuity: `Papers.arxiv_2307_12739.isClassicalKahlerPoisson_complex_std` proves that $(\mathbb{C}, g_{\mathrm{std}}, \pi_{\mathrm{Darboux}})$ is a nontrivial classical Kähler-Poisson manifold.
  - Disproof 1 (non-Hermitian metric on $\mathbb{C}$): `Papers.arxiv_2307_12739.theorem_4_2_riemannPoisson_not_hermitian` proves that $(\mathbb{C}, dx^2 + 2\,dy^2, \pi_{\mathrm{Darboux}})$ (Riemannian metric `anisotropicMetric` with `complexDarbouxBracket`) is Riemannian and nontrivial Riemann-Poisson, yet $g$ is not $J$-invariant (`not_isHermitianRiemannianMetric_anisotropicMetric`).
  - Disproof 2 (Hermitian metric with $d\omega \neq 0$ on $\mathbb{C} \times \mathbb{C}$): `Papers.arxiv_2307_12739.theorem_4_2_hermitian_riemannPoisson_not_classicalKahler` proves that $(\mathbb{C} \times \mathbb{C}, (1 + (\operatorname{Re} z_2)^2)|dz_1|^2 + |dz_2|^2, \pi_1)$ (Hermitian Riemannian metric `warpedHermitianMetric` with `firstFactorDarbouxBracket`) is a nontrivial Hermitian Riemann-Poisson manifold whose fundamental 2-form is Hermitian (`isHermitian_warpedHermitianForm`) yet has exterior derivative $2 \neq 0$ (`mextDeriv_warpedHermitianForm_apply`, `not_isKahler_warpedHermitianForm`) and is therefore not Kähler.

---

### 8. Proposition 5.1 — Dual Cometric Error on $\mathbb{C}^*$ (`main.tex:540-590`, `arXiv:2307.12739`)

- **Compiled statement (`main.tex:540-554`, `590`):** On $\mathbb{C}^*$ with the Hermitian Riemannian metric $g = z\bar{z}\,dz \otimes d\bar{z}$ (real metric $|z|^2(dx^2 + dy^2)$), the dual cometric is written at `main.tex:544-545` as
  $$g^*(dz, dz) = g^*(d\bar{z}, d\bar{z}) = z\bar{z}, \qquad g^*(dz, d\bar{z}) = g^*(d\bar{z}, dz) = 0,$$
  and Proposition 5.1 (`main.tex:552-554`) asserts that $(\mathbb{C}^*, g, \pi)$ with $\pi = \pi_{11}\,\partial_z \wedge \partial_{\bar{z}}$ is complex Riemann-Poisson if and only if $\pi_{11} = c|z|^2$ ($c \in \mathbb{C}^*$, illustrated at `main.tex:590` by $c = 2i$).
- **Issue:** For the conformal Riemannian metric $g = |z|^2(dx^2 + dy^2)$, the true dual cometric on $T^*\mathbb{C}^*$ is $g^* = |z|^{-2}(\partial_x^2 + \partial_y^2)$, whose $\mathbb{C}$-bilinear extension satisfies
  $$g^*(dz, dz) = g^*(d\bar{z}, d\bar{z}) = 0, \qquad g^*(dz, d\bar{z}) = g^*(d\bar{z}, dz) = \frac{2}{|z|^2}$$
  (`complexifiedCometric_puncturedPlaneMetric_dz_dz`, `complexifiedCometric_puncturedPlaneMetric_dz_dzBar`). In contrast, the equations displayed at `main.tex:544-545` define the **indefinite Lorentzian** cometric $\tilde{g}^* = \frac{|z|^2}{2}(\partial_x^2 - \partial_y^2)$ (`Papers.arxiv_2307_12739.paperLiteralCometric`), which has the opposite scaling power ($|z|^2$ instead of $|z|^{-2}$) and Lorentzian signature.
- **Formal disproof, sharp repair & literal-cometric reconciliation (`PuncturedPlaneExample.lean`):**
  - Disproof of Proposition 5.1 for the true Riemannian metric $g$: `Papers.arxiv_2307_12739.prop_5_1_refuted` proves that for every $c \neq 0$, the Poisson bracket with coefficient $\phi(z) = c|z|^2$ fails `IsPseudoRiemannPoisson` for `puncturedPlaneMetric` (in particular, no nonzero multiple $\phi(z) = c|z|^2$ satisfies $D\pi = 0$); `Papers.arxiv_2307_12739.prop_5_1_example_2i_refuted` refutes the explicit $c = 2i$ ($\phi = -|z|^2$) example at `main.tex:590`.
  - Sharp repair for $g = |z|^2(dx^2 + dy^2)$: `Papers.arxiv_2307_12739.isPseudoRiemannPoisson_puncturedPlaneMetric_iff` proves that $(\mathbb{C}^*, g, \pi)$ is Riemann-Poisson if and only if $\phi(z) = c / |z|^2$ for some $c \in \mathbb{R}$ (with non-vacuity witness `Papers.arxiv_2307_12739.isPseudoRiemannPoisson_invNormSq_puncturedPlaneMetric`).
  - Literal cometric analysis: `Papers.arxiv_2307_12739.paperLiteralCometric_ne_puncturedPlaneMetric_cometric` and `paperLiteralCometric_indefinite` certify that the cometric written at `main.tex:544-545` is indefinite and differs from $g^*$, and `Papers.arxiv_2307_12739.isRiemannPoisson_paperLiteralCometric_iff` proves that it satisfies $D\pi = 0$ if and only if $\phi(z) = c|z|^2$, explaining how the paper arrived at $c|z|^2$.
  - Poisson vector fields on $\mathbb{C}^*$ (`main.tex:592-604`): holomorphic and antiholomorphic Poisson vector fields are classified both for the paper's $\pi = c|z|^2 \partial_z \wedge \partial_{\bar{z}}$ ($a(z) = kz$, $b(z) = k\bar{z}$ in `isPoissonSplitVecField_paperBivector_{holomorphic,antiholomorphic}_iff`) and for the repaired $\pi = (c/|z|^2)\partial_z \wedge \partial_{\bar{z}}$ ($a(z) = k/z$, $b(z) = k/\bar{z}$ in `isPoissonSplitVecField_trueRPBivector_{holomorphic,antiholomorphic}_iff`).
