# Pairs of Associated Yamabe Almost Solitons with Vertical Potential on Almost Contact Complex Riemannian Manifolds

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Pairs of associated Yamabe almost solitons with vertical potential on almost contact complex Riemannian manifolds*
- **Author(s)**: Mancho Manev
- **Copyright**: Copyright © 2023 Mancho Manev (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.17508 (`arXiv:2305.17508v1`); DOI: https://doi.org/10.3390/math11132870; Mathematics, 2023, 11(13), 2870, 12 pp
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all definitions, intermediate equations, lemmas, propositions, theorems, corollaries, and Section 6 warped-cone constructions and soliton families from `arXiv:2305.17508v1`. Every declaration is proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiomatized theorems.

All results are stated on smooth finite-dimensional manifolds equipped with canonical almost contact B-metric structures (`TauCeti.Manifold.AlmostContactBMetricStructure`), smooth nondegenerate metrics (`ContMDiffNondegenerateMetric`), smooth almost complex Norden structures (`Manifold.NordenStructure`), and semi-Riemannian warped products (`warpedNondegenerateMetric`).

In Section 6, three interrelated statement divergences arise between the assumption that the 3-dimensional cone belongs to the Ganchev–Mihova–Gribachev class $\mathcal{F}_5$ and the allowance of arbitrary constant sectional curvature $k'$ (including $k' = 1$) on the 2-dimensional Norden base manifold. Each divergence is documented collegially in [`## Formalization Notes`](#formalization-notes) with compiling counterexamples and sharp repairs proved across `ConeGeometry.lean`, `ConeCurvature.lean`, `ConformalNorden.lean`, `ConeSolitons.lean`, and `ConeWitnesses.lean`.

## Formalization Notes

All numbered results in Sections 1–5 (Theorems 4.1, 4.3, 5.2, 5.4; Lemma 4.2; Corollaries 5.3, 5.5; Remark 5.1; and all accompanying tensor, curvature, and class-$\mathcal{F}_5$ identities) hold as stated under the paper's standing assumptions ($n \ge 1$, i.e., $\dim \mathcal{M} = 2n + 1 \ge 3$, and $\mathcal{M}$ nonempty; moreover, Corollaries 5.3 and 5.5 yield vanishing generating $1$-form $\gamma = 0$, so the vertical potential is concircular as well as torqued).

In Section 6 (*Example: The cone over a 2-dimensional complex space form with Norden metric*, `main.tex`, lines 792–952 of `arXiv:2305.17508v1`), three interrelated statement divergences arise for 2-dimensional almost complex Norden manifolds $(\mathcal{N}, J, g')$ and their 3-dimensional cones $\mathcal{C}(\mathcal{N}) = \mathbb{R}^+ \times_t \mathcal{N}$:

1. **Constant sectional curvature is not automatic for 2-dimensional almost complex Norden manifolds (`main.tex:801–805`, `arXiv:2305.17508v1`)**:
   - *Compiled statement*: Lines 801–805 introduce an arbitrary 2-dimensional almost complex manifold with Norden metric $(\mathcal{N}, J, g')$ and state that $(\mathcal{N}, J, g')$ is a complex space form with constant sectional curvature $k'$.
   - *Counterexample*: Every conformal metric $g'_{(x, y)} = e^{2u(x, y)}(\mathrm{d}x^2 - \mathrm{d}y^2)$ on $\mathbb{R}^2$ paired with $J(\partial_x) = \partial_y$, $J(\partial_y) = -\partial_x$ satisfies $g'(Jx', Jy') = -g'(x', y')$ and has sectional curvature $K'(x, y) = -e^{-2u(x, y)}(u_{xx} - u_{yy})$ (`Papers.arxiv_2305_17508.conformalNordenSurface_sectionalCurvature`). Taking $u(x, y) = \frac{1}{2} x^2$ (`Papers.arxiv_2305_17508.nonConstCurvNordenSurface`) gives $K'(0, 0) = -1 \ne -e^{-1} = K'(1, 0)$, proved in `Papers.arxiv_2305_17508.not_exists_constSectionalCurvature_nonConstCurvNordenSurface`.
   - *Repair*: Constant sectional curvature $k'$ is included explicitly as `Papers.arxiv_2305_17508.HasConstSectionalCurvature S2 k'` in the curvature and soliton theorems (`ConeGeometry.lean`, `ConeCurvature.lean`, `ConeSolitons.lean`).

2. **A 3-dimensional $\mathcal{F}_5$-cone over a 2-dimensional Norden manifold forces $k' = 0$ and cannot be flat (`main.tex:821–825, 838–848`, `arXiv:2305.17508v1`)**:
   - *Compiled statement*: Lines 821–823 assume $(\mathcal{C}(\mathcal{N}), \varphi, \xi, \eta, g) \in \mathcal{F}_5$ (noting that this holds iff $\nabla' J = 0$), while lines 838–847 retain arbitrary constant sectional curvature $k'$ with $R_{1212} = \frac{1}{t^2}(k' - 1)$, $\tau = \frac{2}{t^2}(k' - 1)$, and assert flatness iff $k' = 1$.
   - *Disproofs and witnesses*: In 2 dimensions, $\nabla' J = 0$ (`S2.IsW0`) forces every curvature operator $R'(u, v)$ to be both $g'$-skew-adjoint and $J$-linear, which in a Norden basis $\{e_1, e_2\}$ ($J e_1 = e_2$, $g'(e_1, e_1) = 1$, $g'(e_2, e_2) = -1$, $g'(e_1, e_2) = 0$) forces $R' = 0$ and $k' = 0$ (`Papers.arxiv_2305_17508.curvatureTensor_eq_zero_of_isW0_of_dim_two`, `Papers.arxiv_2305_17508.eq_zero_of_hasConstSectionalCurvature_of_isW0_of_dim_two`). Hence every $\mathcal{F}_5$-cone has $k' = 0$ (`Papers.arxiv_2305_17508.eq_zero_of_coneBMetric_isF5_hasConstSectionalCurvature`), $\tau = -\frac{2}{t^2}$, and $R_p \ne 0$ (`Papers.arxiv_2305_17508.coneBMetric_not_flat_of_isF5`). Concrete witnesses:
     - `Papers.arxiv_2305_17508.flatNordenSurface` ($\mathbb{R}^{1, 1}$, $k' = 0$) yields a genuine $\mathcal{F}_5^0$-cone carrying the associated soliton pair with $k' = 0$ (`Papers.arxiv_2305_17508.coneBMetric_flatNordenSurface_isF5Zero`, `Papers.arxiv_2305_17508.coneBMetric_flatNordenSurface_solitonPair`).
     - `Papers.arxiv_2305_17508.deSitterNordenSurface` ($g' = \mathrm{sech}^2(x)(\mathrm{d}x^2 - \mathrm{d}y^2)$, $k' = 1$, $\tilde{k}' = 0$) yields a flat cone in $(\mathcal{F}_1 \oplus \mathcal{F}_5) \setminus \mathcal{F}_5$ (`Papers.arxiv_2305_17508.coneBMetric_deSitterNordenSurface_flat`, `Papers.arxiv_2305_17508.coneBMetric_deSitterNordenSurface_not_isF5`, `Papers.arxiv_2305_17508.coneBMetric_deSitterNordenSurface_yamabeSoliton`).
   - *Repair*: The general curvature, Ricci, $\tau$, $\tau^* = 0$, and base-soliton formulas for arbitrary constant $k'$ (including flatness iff $k' = 1$, `Papers.arxiv_2305_17508.coneBMetric_curvatureTensor_eq_zero_iff`) are proved on $\mathcal{F}_1 \oplus \mathcal{F}_5$ under `HasConstSectionalCurvature S2 k'`, while the $\mathcal{F}_5$ / $\mathcal{F}_5^0$ specialization fixes $k' = 0$ and $\tau = \tilde{\tau} = -\frac{2}{t^2}$.

3. **Outside $\mathcal{F}_5$, constant base curvature $k' = 1$ does not imply $\tilde{\tau} = -\frac{2}{t^2}$ (`main.tex:850–857`, `arXiv:2305.17508v1`)**:
   - *Compiled statement*: Lines 850–857 apply the $\mathcal{F}_5^0$ identity (47) to obtain $\tilde{\tau} = -\frac{2}{t^2}$ alongside general $k'$.
   - *Counterexample*: For general $(\mathcal{N}, J, g')$, the associated cone metric $\tilde{g}$ is the warped cone over $(J, \tilde{g}')$ (`Papers.arxiv_2305_17508.coneBMetric_associatedMetric_eq`), so $\tilde{\tau} = \frac{2}{t^2}(\tilde{k}' - 1)$ whenever $\tilde{g}'$ has constant sectional curvature $\tilde{k}'$. Taking $u(x, y) = -\ln\cosh(\frac{5}{4}x + \frac{3}{4}y)$ (`Papers.arxiv_2305_17508.tiltedDeSitterNordenSurface`) gives $k' = 1$ (`Papers.arxiv_2305_17508.tiltedDeSitterNordenSurface_hasConstSectionalCurvature_one`) and $\tilde{k}' = -\frac{15}{8}$ (`Papers.arxiv_2305_17508.tiltedDeSitterNordenSurface_twin_hasConstSectionalCurvature`), yielding $\tilde{\tau}(t, p) = -\frac{23}{4 t^2} \ne -\frac{2}{t^2}$ (`Papers.arxiv_2305_17508.coneBMetric_tiltedDeSitterNordenSurface_associatedScalarCurvature_ne`).
   - *Repair*: `Papers.arxiv_2305_17508.coneBMetric_associatedScalarCurvature_of_twin_hasConstSectionalCurvature` proves $\tilde{\tau} = \frac{2}{t^2}(\tilde{k}' - 1)$ and `Papers.arxiv_2305_17508.isYamabeAlmostSoliton_associated_conePotential` constructs the associated Yamabe almost soliton with $\tilde{\lambda} = \frac{2}{t^2}(\tilde{k}' - 1) - \tilde{c}$, specializing to $\tilde{\tau} = -\frac{2}{t^2}$ and $\tilde{\lambda} = -\frac{2}{t^2} - \tilde{c}$ on every $\mathcal{F}_5$-cone (`Papers.arxiv_2305_17508.coneBMetric_associatedScalarCurvature_of_isF5`, `Papers.arxiv_2305_17508.isAssociatedYamabeAlmostSolitonPair_of_isF5`).

## Module Map

| Module | Source section(s) | Main contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2305_17508/` | All | Umbrella re-exporting all nine submodules. |
| `Papers/arxiv_2305_17508/Defs.lean` | Sections 1–3, Remark 5.1 | `IsYamabeAlmostSoliton`, `IsYamabeSoliton`, `IsAssociatedYamabeAlmostSolitonPair`, `IsVerticalPotential`, vertical Lie derivative formulas, torqued/concircular/concurrent/recurrent/parallel predicates, `toAssociatedStructure` bridges, `associatedTensorF`, `IsF5Zero`, and metric-trace helpers. |
| `Papers/arxiv_2305_17508/AssociatedConnection.lean` | Sections 4–5 | General Koszul connection difference (`∇̃ - ∇`), associated fundamental tensor `F̃`, `𝓕₅`/`𝓕₅⁰` closed-Lee-form characterization, and associated curvature, Ricci, and scalar-curvature formulas on `𝓕₅`. |
| `Papers/arxiv_2305_17508/SasakiLike.lean` | Section 4 | Theorem 4.1 (`g`-soliton non-existence), Lemma 4.2 (`∇̃_x ξ = -φ x`), Theorem 4.3 (`g̃`-soliton non-existence), pair non-existence, and a 3-dimensional Sasaki-like semidirect-product witness. |
| `Papers/arxiv_2305_17508/TorseForming.lean` | Section 5 | Vertical torse-forming identities, non-constant `h = f / k` curvature and Ricci formulas, Theorem 5.2 (`τ = f + λ`), Corollary 5.3 (torqued and concircular potential), Theorem 5.4 (`τ̃ = f̃ + λ̃`), Corollary 5.5, and `𝓕₅` ratio and associated scalar-curvature identities. |
| `Papers/arxiv_2305_17508/ConeGeometry.lean` | Section 6 (geometry) | 2D `Manifold.NordenStructure` adapted basis and Kähler–Norden flatness theorem, warped cone `coneBMetric` on `PosReal × N`, Levi-Civita connections (equations (55) and (61)), `θ^*(ξ) = 2 / t`, and GMG classification (`𝓕₁ ⊕ 𝓕₅`, `𝓕₅ ↔ ∇' J = 0`, `𝓕₅⁰`). |
| `Papers/arxiv_2305_17508/ConeCurvature.lean` | Section 6 (curvature) | General warped-cone curvature tensor, constant-sectional-curvature cone curvature, Ricci, `τ`, `τ^* = 0`, and `τ̃` formulas, and `𝓕₅` non-flatness theorems. |
| `Papers/arxiv_2305_17508/ConformalNorden.lean` | Section 6 (surfaces) | Conformal 2D Norden surface family `(ℝ², J_std, e^{2 u} (dx² - dy²))`, Levi-Civita connections `∇'` and `∇̃'`, sectional curvatures `K'` and `K̃'`, and constant-curvature criterion. |
| `Papers/arxiv_2305_17508/ConeSolitons.lean` | Section 6 (solitons) | ODE characterization `k = c t` and `k̃ = c̃ t`, explicit pairs of associated Yamabe almost solitons with concircular/concurrent potentials, and generalized constant-curvature vs. `𝓕₅` soliton theorems. |
| `Papers/arxiv_2305_17508/ConeWitnesses.lean` | Section 6 (witnesses) | Concrete conformal 2D Norden witnesses (`flatNordenSurface`, `nonConstCurvNordenSurface`, `deSitterNordenSurface`, `tiltedDeSitterNordenSurface`), joint non-vacuity witnesses, and Section 6 counterexamples. |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system Papers.arxiv_2305_17508
```
