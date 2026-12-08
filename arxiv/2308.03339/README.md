# Formalization of `arxiv-2308.03339`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A Lean 4 (`v4.36.0`, `module` system) formalization under standard Lean axioms of Michiya Mori's note *On the Scottish Book Problem 155 by Mazur and Sternbach* (`main.tex`).

## Formalization Notes

This section documents two minor statement slips in Michiya Mori's *On the Scottish Book Problem 155 by Mazur and Sternbach* (`main.tex`) together with their counterexamples and amended formalizations.

### Note 1a — Codomain Typo in Lemma 1

1. **Source location**: `main.tex`, `lines 95–99` (Lemma 1).
2. **Mathematical counterexample**: Line 98 states: *"If $g \colon D \to Y$ is an isometry satisfying $g(x) = x$ for every $x \in B(x_0, r)$, then $g(x) = x$ holds for every $x \in D \cap B(x_0, 2r)$."* Because the codomain $Y$ need not equal $X$ (the ambient text at line 73 merely assumes $X$ and $Y$ are two real Banach spaces), the equation $g(x) = x$ is ill-typed unless $X$ is identified with a subspace of $Y$ via a linear isometric embedding $\iota \colon X \to Y$. Even with such an identification $\iota \colon X \to_{\mathrm{li}} Y$, the doubling rigidity claim is false whenever $X \subsetneq Y$: taking $X = \mathbb{R}$, $Y = \mathbb{R} \times \mathbb{R}$ (with the $\ell^\infty$ product norm), $\iota(t) = (t, 0)$, $x_0 = 0$, $r = 1$, $D = \mathbb{R}$, and
   $$g(t) = (t, \max(0, t - 1)),$$
   every hypothesis holds ($g$ is a global isometry since $\lvert \max(0, t_1 - 1) - \max(0, t_2 - 1) \rvert \le \lvert t_1 - t_2 \rvert$, and $g(t) = (t, 0) = \iota(t)$ on $[-1, 1]$), yet at $2 \in [-2, 2]$ we have $g(2) = (2, 1) \neq (2, 0) = \iota(2)$. Notice also that the proof of Lemma 1 in `main.tex` (`lines 108–122`) implicitly sets $\widehat{C}_n = g(C_n) \subset X$, confirming that $Y = X$ was intended.
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2308_03339.NormedSpace.erratum_lemma1_codomain_counterexample` in `Papers/arxiv_2308_03339/BallRigidity.lean` (explicitly formalizing and giving a counterexample to the literal `g : D → Y` statement even for Banach spaces equipped with a linear isometric embedding `ι : X →ₗᵢ[ℝ] Y`).
4. **Sharp amended theorem**: `Papers.arxiv_2308_03339.NormedSpace.eqOn_closedBall_double_of_eqOn_closedBall` in `Papers/arxiv_2308_03339/BallRigidity.lean` (setting the codomain of `g` to `X`, and generalizing to arbitrary real normed spaces without completeness).

### Note 1b — Omitted Nontriviality Hypothesis in Remark 4

1. **Source location**: `main.tex`, `lines 180–183` (Remark 4).
2. **Mathematical counterexample**: Asking whether every bijection $U \colon X \to Y$ that is locally isometric on spheres $S(x_0, \varepsilon)$ is a global isometry, Remark 4 asserts: *"The answer is NO. To see this, consider an arbitrary $X$ and assume $X = Y$. Let $U \colon X \to X$ be ANY mapping with the properties that $U$ restricts to a bijection on $B(0, 1)$ and that $U(x) = x$ for every $x \in X \setminus B(0, 1)$."* When $X = \{0\}$ (`Subsingleton X`, e.g. `Fin 0 → ℝ`), the unit ball $B(0, 1) = \{0\}$ has only one point, so no wild non-isometric bijection exists: every self-map $U \colon \{0\} \to \{0\}$ is trivially the identity and a global isometry.
3. **Lean 4 counterexample and formalization**: `Papers.arxiv_2308_03339.NormedSpace.erratum_remark_r_subsingleton_all_isometry` in `Papers/arxiv_2308_03339/ScottishBook155.lean` (counterexample to existence of such a non-isometry across all Banach spaces `X` via `Fin 0 → ℝ`).
4. **Sharp amended theorems**:
   - `Papers.arxiv_2308_03339.NormedSpace.bijective_and_local_sphere_isometry_of_closedUnitBall` in `Papers/arxiv_2308_03339/ScottishBook155.lean` holds for **all** real normed spaces `X` (proving `Bijective U` and local sphere-isometry without nontriviality), and
   - `Papers.arxiv_2308_03339.NormedSpace.exists_bijective_local_sphere_isometry_not_isometry` adds the exact sharp hypothesis `[Nontrivial X]` to produce a concrete non-isometry `Equiv.swap 0 (‖w‖⁻¹ • w)`.

## Source & Attribution

- **Title**: *On the Scottish Book Problem 155 by Mazur and Sternbach*
- **Author(s)**: Michiya Mori
- **Source**: [https://arxiv.org/abs/2308.03339](https://arxiv.org/abs/2308.03339) (latest arXiv record: [`arXiv:2308.03339v1`](https://arxiv.org/abs/2308.03339v1), 2023-08-07)
- **Copyright**: Copyright © 2023 Michiya Mori (retained by the original author(s) / copyright holder(s) under CC BY 4.0).
- **Source Paper License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/) ([legal code](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The original preprint is provided under CC BY 4.0 subject to its disclaimer of warranties and limitation of liability (Section 5 of [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2308_03339/` and `Papers/arxiv-2308.03339/**/*.lean`) and accompanying `README.md` is a modified, adapted work generated autonomously by AI from the source preprint: informal definitions, lemmas, and theorems were translated into Lean 4 declarations with machine-checked proofs (and any formalization discrepancies recorded in `## Formalization Notes`). Nothing in this formalization implies endorsement by, or affiliation with, the original authors or copyright holders.

## Modules and Exported Declarations

- `Papers/arxiv_2308_03339/` (`Papers.arxiv_2308_03339`): umbrella module re-exporting both submodules below.
- `Papers/arxiv_2308_03339/BallRigidity.lean` (inside `namespace Papers.arxiv_2308_03339`):
  - `AffineMap.eq_of_eqOn_open`: open-set uniqueness for real-affine maps between normed/real vector spaces.
  - `NormedSpace.eqOn_closedBall_double_of_eqOn_closedBall`: doubling rigidity on centered closed balls (Lemma 1 with repaired codomain `X`, generalized without completeness).
  - `NormedSpace.erratum_lemma1_codomain_counterexample`: Formalization Note 1a disproof on `(ℝ, ℝ × ℝ)`.
  - `NormedSpace.existsUnique_affineIsometryEquiv_of_closedBall`: unique extension of a closed-ball isometry with nonempty interior in its range to an affine surjective isometry `X ≃ᵃⁱ[ℝ] Y` (Lemma 2, generalized without completeness via Layer 3 `PaperLib.Analysis.Normed.Mankiewicz`).
- `Papers/arxiv_2308_03339/ScottishBook155.lean` (inside `namespace Papers.arxiv_2308_03339`):
  - `NormedSpace.exists_affineIsometryEquiv_of_surjective_local_isometry`, `NormedSpace.isometry_of_surjective_local_isometry`: Theorem 3 (`lines 151–158`, Lindelöf cover + Baire category + connectedness gluing via Lemma 2).
  - `NormedSpace.bijective_and_local_sphere_isometry_of_closedUnitBall`, `NormedSpace.exists_bijective_local_sphere_isometry_not_isometry`, `NormedSpace.erratum_remark_r_subsingleton_all_isometry`: Remark 4 (`lines 176–183`) and Formalization Note 1b disproof in `Fin 0 → ℝ`.
  - Scottish Book remarks (`lines 184–189`):
    - `U⁻¹` continuous (arbitrary real normed spaces): `NormedSpace.exists_affineIsometryEquiv_of_local_isometry_continuous_symm`, `NormedSpace.isometry_of_local_isometry_continuous_symm`.
    - `dim Y < ∞` (generalized without completeness of `X` or separability): `NormedSpace.exists_affineIsometryEquiv_of_finiteDimensional_target`, `NormedSpace.isometry_of_surjective_local_isometry_finiteDimensional_target`, `NormedSpace.continuous_symm_of_bijective_local_isometry_finiteDimensional`.
    - `Y` strictly convex (generalized even without surjectivity or completeness): `NormedSpace.exists_affineIsometry_of_local_isometry_strictConvexSpace`, `NormedSpace.isometry_of_local_isometry_strictConvexSpace`, `NormedSpace.exists_affineIsometryEquiv_of_bijective_local_isometry_strictConvex`, `NormedSpace.continuous_symm_of_bijective_local_isometry_strictConvex`.
  - Infinite-dimensional separable Hilbert witnesses (`lp (fun _ : ℕ ↦ ℝ) 2`, using Layer 2 `TauCeti.Analysis.Normed.Lp.Basic`):
    - `NormedSpace.exists_lpTwo_surjective_local_isometry_witness`
    - `NormedSpace.exists_lpTwo_bijective_local_sphere_isometry_not_isometry`

## Supporting Infrastructure

- **`PaperLib` reuse**: Lemma 2 builds directly on `IsometryEquiv.extendOfClosedBall` (`PaperLib/Analysis/Normed/Mankiewicz.lean`).
- **Statement discrepancies**: Two minor source slips (codomain `Y` instead of `X` in Lemma 1, and omitted `[Nontrivial X]` in Remark 4) are documented with counterexamples and sharp amended theorems in `## Formalization Notes`.
