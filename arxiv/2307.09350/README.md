# The Role of Dimension in the Online Chasing Problem (`arXiv:2307.09350`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Hristo Papazov, *"The Role of Dimension in the Online Chasing
Problem"* (`arXiv:2307.09350`), proved unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *The Role of Dimension in the Online Chasing Problem*
- **Author(s)**: Hristo Papazov
- **Copyright**: Copyright © 2023 Hristo Papazov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.09350 (`arXiv:2307.09350v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules & Main Results

All declarations live under `namespace Papers.arxiv_2307_09350` and are re-exported by
`Papers/arxiv_2307_09350/`. Upstream `TauCeti` results reused directly include
`TauCeti.Analysis.Normed.Module.BanachMazur` (Banach–Mazur distance and John's upper bound
`d_BM(E, ℓ₂^d) ≤ √d`) and `TauCeti.Analysis.InnerProductSpace.JohnEllipsoid` (existence of the
maximum-volume ellipsoid and isotropic contact decomposition).

| Paper Reference (`main.tex`) | Module | Lean Declaration(s) |
| :--- | :--- | :--- |
| Def. 1.1 (`main.tex:186`) | `Chasing` | `ChasingAlgorithm`, `NestedChasingAlgorithm`, `competitiveRatio`, `nestedCompetitiveRatio`, `chasingRatio`, `nestedChasingRatio` |
| Thm. 1.2 `\label{lower_bounds}` (`main.tex:206`) | `ConvexBodyLowerBounds` | `lower_bounds`, `nestedChasingRatio_lp_lower_bound`, `nestedChasingRatio_convexBody_ge_sqrt`, `nestedChasingRatio_convexBody_ge_sixth` |
| Def. 1.3 (`main.tex:213`) | `Chasing` | `ballFamily`, `convexBodyFamily` |
| Thm. 1.4 `\label{doubling}` (`main.tex:222`) | `BallChasing` | `doubling` (for `ρ ≥ 1`), `doubling_small_rho_counterexample` |
| Thm. 1.5 `\label{assouad}` (`main.tex:230`) | `AssouadHardness` | `assouad`, `nonvacuity_chasing_witness` |
| Lem. 2.1 `\label{transfer}` (`main.tex:238`) | `Chasing` | `transfer_competitiveRatio`, `transfer_nestedCompetitiveRatio` |
| Eq. `\label{metric_distortion}` (`main.tex:271`) | `Chasing` | `chasingRatio_le_distortion_mul`, `nestedChasingRatio_le_distortion_mul` |
| Eq. `\label{vector_distortion}` (`main.tex:283`) | `Chasing` | `chasingRatio_le_banachMazurDist_mul`, `nestedChasingRatio_le_banachMazurDist_mul` |
| Def. 3.1 (`main.tex:308`) | `MetricDimension` | `openCoveringNumber`, `gammaCoverConst`, `gammaCoverDim`, `IsDoublingSpace` |
| Lem. 3.2 `\label{doubling_vector}` (`main.tex:327`) | `MetricDimension` | `doubling_vector` |
| Lem. 3.3 `\label{doubling_submetric}` (`main.tex:333`) | `MetricDimension` | `doubling_submetric` |
| Lem. 3.4 `\label{doubling_union}` (`main.tex:339`) | `MetricDimension` | `doubling_union`, `doubling_union_unconditional`, `doubling_union_singleton_counterexample` |
| Def. 3.5 (`main.tex:344`) | `MetricDimension` | `assouadDim` |
| Lem. 3.6 `\label{doubling_assouad}` (`main.tex:354`) | `MetricDimension` | `doubling_assouad`, `assouadDim_le_gammaCoverDim` |
| Lem. 3.7 `\label{assouad_vector}` (`main.tex:360`) | `MetricDimension` | `assouad_vector` |
| Thm. 3.8 `\label{ivp}` (`main.tex:366`) | `AssouadTree`, `AssouadIVP` | `assouad_ivp_countable`, `assouad_ivp`, `assouadDim_mono_set`, `assouadDim_union` |
| Thm. 5.1 `\label{greedy}` (`main.tex:438`) | `BallChasing` | `problemSpaceSet`, `greedy` |
| Def. A.1 (`main.tex:520`) | `MetricDimension` | `IsEpsNet`, `exists_isEpsNet` |

Notes on standard conventions used in the statements:
- In Theorem 1.2 (`lower_bounds`), `ℓ_p^d` is a normed space for `p ∈ [1, ∞]` (matching
  `main.tex:196`, whereas `main.tex:198–199, 207` prints `[0, ∞]`).
- In Theorem 5.1 (`greedy`), the problem-space set `problemSpaceSet x₀ ks` is the open ball
  `Metric.ball x₀ (optCost x₀ ks)` directly matching `main.tex:432, 448`.
- In Theorem 3.8 (`assouad_ivp_countable`), the countable intermediate-value property is proved
  unconditionally for arbitrary (not necessarily bounded) doubling spaces via dyadic bucket
  homogenization and Sturmian log-power pruning (`AssouadTree.lean`, `AssouadIVP.lean`).

## Formalization Notes

Two edge-case boundary conditions in the compiled `arXiv:2307.09350` statements require sharp
side conditions; in both cases we prove a compiling counterexample theorem under standard Lean
axioms together with the sharp repaired statement used downstream:

1. **Lemma 3.4 (`\label{doubling_union}`, `main.tex:339`, `arXiv:2307.09350`)**: The stated
   identity `dim_γ(Z) = max(dim_γ(X), dim_γ(Y))` for a bounded well-separated union `Z = X ∪ Y`
   with `d(X, Y) ≥ 2γ max(diam(X), diam(Y))` assumes implicitly that at least one component has at
   least two points. When `X = {0}` and `Y = {1}` are singletons in `{0, 1} ⊆ ℝ`, both have
   `diam = 0` and `dim_γ = 0`, while `Z = {0, 1}` is nontrivial and has `dim_γ(Z) = log_γ 2 > 0`.
   - Counterexample: `Papers.arxiv_2307_09350.doubling_union_singleton_counterexample`
   - Sharp unconditional identity: `Papers.arxiv_2307_09350.doubling_union_unconditional`
     (`dim_γ(Z) = max(max(dim_γ(X), dim_γ(Y)), log_γ 2)` for `d(X, Y) > 0`)
   - Repaired statement: `Papers.arxiv_2307_09350.doubling_union` (assuming
     `Nontrivial X ∨ Nontrivial Y`), which holds for all applications in Sections 4 and 6.

2. **Theorem 1.4 (`\label{doubling}`, `main.tex:222`, `arXiv:2307.09350`)**: The statement at
   `main.tex:222` quantifies over `ρ, N > 0` while asserting `dim_γ(X) = Θ_γ(ρ)` and `R̂(X) ≥ N`.
   However, any metric space `(X, d)` with `R̂(X) ≥ 2` must contain at least two distinct points,
   forcing `dim_γ(X) ≥ log_γ 2 > 0`, so no upper bound `C_γ · ρ` can hold for arbitrarily small
   `ρ > 0`. This aligns with the remark at `main.tex:426` (which restricts to `ρ ≥ 1`) and the
   proof in Section 4 (which sets `k = ⌈ρ⌉ ≥ 1`).
   - Counterexample: `Papers.arxiv_2307_09350.doubling_small_rho_counterexample`
   - Repaired statement: `Papers.arxiv_2307_09350.doubling` (for `ρ ≥ 1`, `N > 0`, `γ > 1`),
     which supplies all inputs required in Section 6.
