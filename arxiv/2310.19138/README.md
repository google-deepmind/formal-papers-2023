# Backward and Forward Inference in Interacting Independent-Cascade Processes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Nouman Khan, Kangle Mu, Mehrdad Moharrami, and Vijay Subramanian, *"Backward and Forward Inference in Interacting Independent-Cascade Processes: A Scalable and Convergent Message-Passing Approach"* (`arXiv:2310.19138v1`, `CC BY 4.0`), strictly inside `namespace Papers.arxiv_2310_19138` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Formalization notes on statement discrepancies observed in Nouman Khan, Kangle Mu, Mehrdad Moharrami, and Vijay Subramanian, *"Backward and Forward Inference in Interacting Independent-Cascade Processes: A Scalable and Convergent Message-Passing Approach"* (`arXiv:2310.19138v1`, `CC BY 4.0`), together with verified counterexamples and sharp amended theorems in [Convergence.lean](Papers/arxiv_2310_19138/Convergence.lean) and [ModelSpecializations.lean](Papers/arxiv_2310_19138/ModelSpecializations.lean).

### 1. Symmetry of Factor Strengths when $|N(f)| \ge 3$

- **Compiled location**: Section VI, Definition 1 (`Sections/convergence.tex:39`), stating:
  *"Note that $M(f; v, u)$ is symmetric, i.e., $M(f; v, u) = M(f; u, v)$."*
- **Issue**: In equation `\eqref{eq:mfvu}`, the variation over `zv` compares distinct pairs `zv ≠ zv'` across two configurations `(zw, zw')` of the remaining factor scope `r(f) \ (S_u ∪ S_v)`, while the first argument of `M(f; v, u)` fixes the cross-ratio roles of `S_v` (`zv ≠ zv'`) and `S_u \ S_v` (`zu ≠ zu'`). When a factor has `|N(f)| ≥ 3`, the potential may depend on `S_v` and `r(f) \ (S_u ∪ S_v)` while ignoring `S_u` (making every `(zw, zw')` cross-ratio symmetric when swapped across `(zv, zv')` for `M(f; u, v)`, yet non-zero for `M(f; v, u)`).
- **Counterexample**: On the 3-variable, 1-factor disjoint-neighbor graph `asymStrengthFG` with nonnegative potential `asymStrengthPotential` (satisfying `HasPosFactorSlices`, theorem `hasPosFactorSlices_asymStrengthFG`), theorem [`factorStrength_asymStrengthFG_ne`](Papers/arxiv_2310_19138/Convergence.lean) proves `factorStrength asymStrengthFG asymStrengthPotential () 0 1 = 1` while `factorStrength asymStrengthFG asymStrengthPotential () 1 0 = 0`.
- **Formalization**: Theorem [`factorStrength_symm`](Papers/arxiv_2310_19138/Convergence.lean) proves `factorStrength G φ f v u = factorStrength G φ f u v` whenever `Disjoint (G.varScope u) (G.varScope v)` and `Subsingleton (ScopedCfg α (G.factorScope f \ (G.varScope u ∪ G.varScope v)))` (covering all pairwise factors with `N(f) = {u, v}`).

### 2. Overlapping Cluster Scopes and Slice Positivity in Proposition 1

- **Compiled location**: Section VI, Proposition 1 (`Sections/convergence.tex:51-58`).
- **Issues**:
  1. **Overlapping neighbor scopes**: When distinct neighbors `u ≠ v` of a factor node `f` share variables (`S_u ∩ S_v ≠ ∅`), the set `S_u \ S_v` used in `M(f; v, u)` may collapse (in particular when `S_u ⊆ S_v`), causing `factorStrength G φ f v u = 0` and `perronRoot (factorStrengthMatrix G φ) = 0 < 1 / η` even while incoming messages along `(g, u)` depend strongly on variables in `S_u ∩ S_v`.
  2. **Positive factor slices**: The proof notes (`Sections/convergence.tex:55-58`) treat the slice condition $\sum_{\mathbf{z}_{r(f)\setminus r(v)}} f(\mathbf{z}_{r(f)}) > 0$ (`HasPosFactorSlices`) as benign and omit it from Proposition 1, whereas zero slices make `normalizeTable` undefined on the denominator.
- **Verified counterexamples**:
  - [`oscillatingOverlapFG_counterexample`](Papers/arxiv_2310_19138/Convergence.lean) constructs the connected 4-cycle factor graph `K_{2,2}` (`oscillatingOverlapFG`, `varScope _ = Set.univ`, `φ ≡ 1`), proves `perronRoot (factorStrengthMatrix oscillatingOverlapFG φ) = 0 < 1`, and exhibits two distinct strictly positive fixed points `p₁ ≠ p₂` plus a strictly positive message `m₀` oscillating with exact period `2` under `discountedBPStep oscillatingOverlapFG φ 1`.
  - [`k23OverlapFG_half_discount_counterexample`](Papers/arxiv_2310_19138/Convergence.lean) shows on `K_{2,3}` (`k23OverlapFG`, `φ ≡ 1`) that even for strict discounting `η = 1 / 2 ∈ (0, 1)` where `perronRoot (factorStrengthMatrix k23OverlapFG φ) = 0 < 2 = 1 / η`, infinitely many strictly positive normalized fixed points exist (`q₁ ≠ q₂`).
- **Adjusted formulations**:
  - Under disjoint factor-neighbor scopes `G.HasDisjointFactorNeighbors` and `HasPosFactorSlices G φ`, theorems [`existsUnique_fixedPoint_and_tendsto_of_hasDisjointFactorNeighbors`](Papers/arxiv_2310_19138/Convergence.lean) and [`existsUnique_fixedPoint_and_tendsto_of_perronRoot_lt_inv`](Papers/arxiv_2310_19138/Convergence.lean) prove existence and uniqueness of a strictly positive fixed point and global convergence from any positive message initialization whenever `η * perronRoot (factorStrengthMatrix G φ) < 1`.
  - Allowing arbitrary overlapping cluster scopes under `HasPosFactorSlices G φ`, theorem [`existsUnique_fixedPoint_and_tendsto_discountedBPStep`](Papers/arxiv_2310_19138/Convergence.lean) establishes the same global uniqueness and convergence theorem using the overlap-aware edge matrix `overlapFactorStrengthMatrix G φ` whenever `η * perronRoot (overlapFactorStrengthMatrix G φ) < 1`, yielding an explicit positive threshold `ηStar ∈ (0, 1]` in [`exists_pos_discount_threshold`](Papers/arxiv_2310_19138/Convergence.lean).

### 3. Choice of `T_max` on Cyclic Components

- **Compiled location**: Section VII-D (`Sections/discussion.tex:58-61`), asserting that for strictly positive transmission probabilities, choosing `T_max ≥ max_{C ∈ 𝒞} d_C` ensures consistency of the `T_max`-truncated support with the observed snapshot `𝒪_n`.
- **Issue**: Along a cycle, the longest simple directed path of infection can have length strictly greater than the undirected graph diameter `d_C`, so realizations consistent with `𝒪_n` can have finite infection times strictly exceeding `d_C`, making `obsEvent xTilde ∩ tmaxEvent G T_max` have zero probability even when `obsEvent xTilde` has strictly positive probability under `diffusionMeasure`.
- **Counterexample**: Theorems [`diam_cycle5`](Papers/arxiv_2310_19138/ModelSpecializations.lean) and [`cycle5_obsEvent_pos_inter_tmaxEvent_zero`](Papers/arxiv_2310_19138/ModelSpecializations.lean) construct a diffusion model on `cycleGraph 5` (which has diameter `2`, no isolated vertices, and all edge activation probabilities equal to `1 / 2 > 0`) together with initial source `cycle5Init` at vertex `0` and snapshot `cycle5Obs` infecting `{0, 1, 2, 3}`, proving `0 < diffusionMeasure ... (obsEvent cycle5Obs)` while `diffusionMeasure ... (obsEvent cycle5Obs ∩ tmaxEvent (cycleGraph 5) 2) = 0`.
- **Adjusted formulations**:
  - When `G.IsAcyclic` and `T_max ≥ max_C d_C`, [`tmaxEvent_eq_univ_of_diam_le`](Papers/arxiv_2310_19138/ModelSpecializations.lean) and [`resampledMeasure_eq_diffusionMeasure_of_diam_le`](Papers/arxiv_2310_19138/ModelSpecializations.lean) prove `tmaxEvent G T_max = Set.univ` and `resampledMeasure = diffusionMeasure`.
  - For arbitrary graphs (including cycles) when `T_max ≥ max_C (|V_C| - 1)`, [`tmaxEvent_eq_univ_of_card_sub_one_le`](Papers/arxiv_2310_19138/ModelSpecializations.lean) and [`resampledMeasure_eq_diffusionMeasure_of_card_sub_one_le`](Papers/arxiv_2310_19138/ModelSpecializations.lean) establish `tmaxEvent G T_max = Set.univ` and `resampledMeasure = diffusionMeasure`.

## Source & Attribution

- **Title**: Backward and Forward Inference in Interacting Independent-Cascade Processes: A Scalable and Convergent Message-Passing Approach
- **Authors**: Nouman Khan, Kangle Mu, Mehrdad Moharrami, Vijay Subramanian
- **Copyright**: Copyright © 2023 Nouman Khan, Kangle Mu, Mehrdad Moharrami, Vijay Subramanian (retained under CC BY 4.0).
- **Source**: `arXiv:2310.19138v1`, <https://arxiv.org/abs/2310.19138> (arXiv `cs.SI`, 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Disclaimer of Warranties**: The original work is provided without warranties under Section 5 of the CC BY 4.0 license; this adaptation is likewise provided without warranties.
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2310_19138/`, `Papers/arxiv_2310_19138/*.lean`, and the accompanying `README.md`) is an AI-generated adaptation translating and proving the mathematical definitions, constructions, and claims of the arXiv preprint in Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Coverage**: All compiled mathematical sections (`sec:problem` through `sec:discussion`, including Appendices `sec:appendix:notation`, `app:getridofd`, `app:messageupdaterules-1`, and `app:messageupdaterules2`) are formalized:
  1. The two-process interacting independent-cascade model, discrete-time dynamics, noisy snapshot observations, truncated geometric observation-time prior, and joint diffusion probability measure (`Defs.lean`).
  2. Relative-timing signs, within-factor separation `psiIn` / `psiDir` / `psiUndirEdge`, global functions `Γ` and `Γ'`, and `T_max`-resampled measure (`FactorKernels.lean`).
  3. Exact marginalization of propagation delays (`claim:getridofd`, `app:getridofd`), longest-path infection-time support bound, and lossless finite observation-time support reduction (`ExactMarginalization.lean`).
  4. Small-instance clustered factor graph $G_\Gamma$, tree equivalence, exact forest posteriors (`eq:posteriorbeliefs`), Algorithm 1 MAP optimality (`alg:sumproductbp`, `eq:argmaxpx0`), and all four Appendix C distributive-law message updates (`SmallFactorGraph.lean`, `SmallBPRules.lean`).
  5. Scalable factor graph $G_{\Gamma'}$ under Assumptions 1 and 2 (`assump:factorizedfx0`, `assump:tmax`), tree equivalence, exact `T_max`-resampled forest posteriors (`eq:posteriorbeliefs_2`), mean-field factorization characterization (`eq:x0meanfield2`), and all five Appendix D distributive-law message updates (`ScalableFactorGraph.lean`, `ScalablePosteriors.lean`, `ScalableNodeRules.lean`, `ScalableEdgeRules.lean`).
  6. Factor-strength matrix (`dfn:factor_strength_matrix`), adjusted formulations and counterexamples for Section VI symmetry (`asymStrengthFG`) and overlapping-scope convergence (`prop:factor_strength` on `K_{2,2}` and `K_{2,3}`), and global convergence via Hilbert's projective metric (`Convergence.lean`).
  7. Additional information structures and tree inconsistency collapse (`ModelExtensions.lean`), together with spread estimation, protector-node anti-contagion dynamics, `T_max` diameter counterexample (`cycleGraph 5`) and repairs, unique-source priors, single/multi-IC complexity reductions, and intended-domain joint witnesses (`ModelSpecializations.lean`).
- **Boundaries & Notes**: The empirical/numerical timing remarks and heuristic neighbor subsampling complexity remark (`Sections/inference_2.tex:193`, `Sections/discussion.tex:90-91`) are modeled through their exact combinatorial domain-size and complexity cardinality bounds rather than hardware benchmarks; three statement discrepancies in the compiled preprint (`Sections/convergence.tex:39`, `prop:factor_strength`, and `Sections/discussion.tex:58-61`) are documented with counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

| Module | Source Sections | Contents |
|:--- |:--- |:--- |
| [Papers/arxiv_2310_19138/](Papers/arxiv_2310_19138/) | Umbrella | Re-exports all 12 formalization modules for `arXiv:2310.19138v1` |
| [Defs.lean](Papers/arxiv_2310_19138/Defs.lean) | `sec:problem`, `sec:map` | Graph assumptions, `icState`, `infectionTime`, `stateFromTimes`, `truncGeomPMF`, `diffusionPMF`, `diffusionMeasure` |
| [FactorKernels.lean](Papers/arxiv_2310_19138/FactorKernels.lean) | `sec:map`, `sec:inference_1`, `sec:inference_2` | `sigmaCmp`, `zetaNode`, `psiIn`, `psiDir`, `psiUndirEdge`, `globalGamma`, `globalGammaPrime`, `resampledMeasure` |
| [ExactMarginalization.lean](Papers/arxiv_2310_19138/ExactMarginalization.lean) | `sec:map`, `app:getridofd` | Longest-path bound, delay elimination (`claim:getridofd`), finite support reduction (`eq:px0_4`) |
| [SmallFactorGraph.lean](Papers/arxiv_2310_19138/SmallFactorGraph.lean) | `sec:inference_1` | `smallClusterFG` ($G_\Gamma$), connectedness, running intersection, tree equivalence, forest posteriors & Algorithm 1 MAP optimality |
| [SmallBPRules.lean](Papers/arxiv_2310_19138/SmallBPRules.lean) | `app:messageupdaterules-1` | All four distributive-law message update rules on $G_\Gamma$ |
| [ScalableFactorGraph.lean](Papers/arxiv_2310_19138/ScalableFactorGraph.lean) | `sec:inference_2` | `scalableClusterFG` ($G_{\Gamma'}$), global weight identity, connectedness, running intersection, tree equivalence |
| [ScalablePosteriors.lean](Papers/arxiv_2310_19138/ScalablePosteriors.lean) | `sec:inference_2`, `app:messageupdaterules2` | Exact forest posteriors on $G_{\Gamma'}$, `resampledMeasure` bridges, mean-field characterization, `scalablePhi` |
| [ScalableNodeRules.lean](Papers/arxiv_2310_19138/ScalableNodeRules.lean) | `app:messageupdaterules2` | Message update rules `(a)` and `(c)` on $G_{\Gamma'}$ |
| [ScalableEdgeRules.lean](Papers/arxiv_2310_19138/ScalableEdgeRules.lean) | `app:messageupdaterules2` | Message update rules `(b)`, `(d)`, and `(e)` on $G_{\Gamma'}$ |
| [Convergence.lean](Papers/arxiv_2310_19138/Convergence.lean) | `sec:convergence` | `factorStrengthMatrix`, symmetry counterexample & criterion, `K_{2,2}`/`K_{2,3}` counterexamples, sharp Proposition 1 repairs |
| [ModelExtensions.lean](Papers/arxiv_2310_19138/ModelExtensions.lean) | `sec:discussion` | Information structures `ℐ₁`, `ℐ₂`, `ℐ₃`, inconsistency characterization, tree collapse, spread estimation |
| [ModelSpecializations.lean](Papers/arxiv_2310_19138/ModelSpecializations.lean) | `sec:discussion` | Protector-node anti-contagion dynamics, `cycleGraph 5` counterexample & `T_max` repairs, unique sources, single/multi-IC, joint witnesses |

## Reusable Infrastructure Added to `PaperLib`

* `PaperLib.Probability.GraphicalModel.FactorGraph` — Universe-polymorphic clustered factor graphs (`ClusterFactorGraph`), scoped configuration algebra (`ScopedCfg`, `glueCfg`, `subRestrictCfg`), `HasRunningIntersection`, `HasDisjointFactorNeighbors`, and sum-product / discounted BP operators (`sumProductFactorStep`, `discountedBPStep`, `clusterBelief`).
* `PaperLib.Probability.GraphicalModel.ClusterTreeExactness` — General finite-step subtree stabilization (`(diam + 1) / 2`) and exact normalized/unnormalized cluster beliefs on clustered factor trees with running intersection.
* `PaperLib.Probability.GraphicalModel.HilbertContraction` — Birkhoff–Bushell contraction in `TauCeti.hilbertProjectiveDist`, row- and column-swapped sum-kernel marginalization bounds, multi-input telescoping inequalities, and subcritical Perron–Frobenius fixed-point convergence via `Matrix.perronRoot`.
