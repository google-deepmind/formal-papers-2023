# Stability and Approximations for Decorated Reeb Spaces

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Stability and Approximations for Decorated Reeb Spaces* (`arXiv:2312.01982`, SoCG 2024 proceedings source `socg_submission.tex`) strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external pillar axioms.

## Source & Attribution

- **Title**: *Stability and Approximations for Decorated Reeb Spaces*
- **Author(s)**: Justin Curry, Washington Mio, Tom Needham, Osman Berat Okutan, Florian Russold
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (`\Copyright{Justin Curry, Washington Mio, Tom Needham, Osman Okutan, Florian Russold}` in `socg_submission.tex`).
- **Source**: https://arxiv.org/abs/2312.01982 (`arXiv:2312.01982v2`); SoCG 2024 proceedings source (`socg_submission.tex`), arXiv `math.MG` (2023-12-04).
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Formalization Notes

- **Axiomatic basis**: Every declaration in `Papers.arxiv_2312_01982` uses only standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). All declarations live inside `namespace Papers.arxiv_2312_01982`, and the extended interleaving pseudometric on `PersistenceModule1D` is scoped (`scoped instance`) to that namespace.
- **Explicit Hausdorff and positive-slope guards**: Lemma 3, Theorem 2, Proposition 4(ii), and Definition 6 (`ReebSpace.lean`) include `[T2Space X]` explicitly so compact intersections in `TauCeti.isConnected_iInter_of_directed` (Engelking Corollary 6.1.19) are closed; Proposition 21, Theorem 22, Corollary 26, and Proposition 31 include `0 < lam` (`hlam : 0 < lam`) to guard division by $\lambda$.
- **Persistence-module formulation (Remark 9)**: In Section 2.4 (`socg_submission.tex`, lines 343–345), the authors note that pointwise finite dimensionality may fail in general and that the stability results hold when $B_{f,k}^{\lambda,c}([x])$ is treated as a 1-parameter persistence module equipped with interleaving distance rather than a barcode with bottleneck distance. Accordingly, `PersistenceSlice.lean` and `BarcodeStability.lean` represent 1-parameter and 2-parameter persistence modules functorially as `PersistenceModule1D C` and `CategoryTheory.Preorder.Diagram (ℝ≥0 × ℝ≥0) C` with extended interleaving distances (`nnrealInterleavingDist` and `CategoryTheory.interleavingDist`).
- **Repaired statement discrepancies**: Two bounds stated in the source preprint require factor-of-2 adjustments and are formalized in repaired form alongside compiling genuine-carrier counterexamples to the original statements (documented in `README.md#formalization-notes`):
  1. Proposition 24: repaired from $(3L + 1)\delta + \varepsilon$ to $(3L + 1)\delta + 2\varepsilon$.
  2. Remark 28 (representative sensitivity of $d_g^\varepsilon$): repaired from $\varepsilon$ to $2\varepsilon$.
- **Illustrative computational examples (Section 4.4)**: Section 4.4 ("Computational Examples", lines 666–711) presents empirical synthetic/mesh point-cloud experiments, persistence images, Fused Gromov–Wasserstein approximations, and MDS plots with no mathematical theorem statements. Throughout the formalization, concrete non-vacuity and sharpness benchmarks verify joint satisfiability of the formalized hypotheses on $[0, 1]$, $\{0, 1\}$, `Fin 3`, and `Fin 4` graphs over `ModuleCat (ZMod 2)`.

## Module Map

| Module | Source Coverage (`socg_submission.tex`) | Key Formalized Results |
| :--- | :--- | :--- |
| [`Papers/arxiv_2312_01982/`](Papers/arxiv_2312_01982/) | Full paper umbrella | Publicly re-exports all eight modules below. |
| [`ReebSpace.lean`](Papers/arxiv_2312_01982/ReebSpace.lean) | Sec. 2.1–2.4 (Def. 1, Thm. 2, Lem. 3, Prop. 4, Rmk. 5, Def. 6, Fig. 2) | `TopologicalField`, `ReebSpace`, `ThickenedSpace`, `ReebSmoothing`, `reebRadius`, `bauerReebDist`, Lemma 3, Theorem 2, Proposition 4, `instMetricSpaceReebSpace`, bi-Lipschitz equivalence with `bauerReebMetric`, `filtrationDecorationTop`, asymmetry witness. |
| [`PersistenceSlice.lean`](Papers/arxiv_2312_01982/PersistenceSlice.lean) | Sec. 2.4 Rmk. 9 & Sec. 3.3 (Defs. 17–18, Prop. 19, Def. 20, Prop. 21) | `twoParamVRFiltration`, `SimplicialHomotopyInterleaving`, `simplicialHomotopyInterleavingOfCorrespondence`, singular homology homotopy invariance bridge, `PersistenceModule1D`, `sliceBarcode`, `edist_sliceBarcode_le`, `oneParamVRSublevelPH_eq_sliceBarcode`, sharpness and 2-point benchmarks. |
| [`MetricFields.lean`](Papers/arxiv_2312_01982/MetricFields.lean) | Sec. 2.4 Def. 7 & Sec. 3.1 (Defs. 10–12) | `MetricField`, `IsFieldCorrespondence`, `fieldEGHDist`/`fieldGHDist`, singleton reduction to `GromovHausdorff.ghDist`, `filtrationDecoration`, `IsTripleCorrespondence`, `hatEGHDist`/`hatGHDist`. |
| [`DecoratedStability.lean`](Papers/arxiv_2312_01982/DecoratedStability.lean) | Sec. 3.2 (Def. 13, Ex. 14, Thm. 15, Cor. 16) | `HasLEConnectivity`, `hasLEConnectivity_of_isGeodesicSpace`, `reebCorrespondence`, `abs_reebRadius_sub_le_of_isFieldCorrespondence`, `isTripleCorrespondence_filtrationDecoration`, `hatGHDist_filtrationDecoration_le`. |
| [`BarcodeStability.lean`](Papers/arxiv_2312_01982/BarcodeStability.lean) | Sec. 2.4 Def. 8, Sec. 3.3 (Thm. 22, Rmk. 23), Sec. 4 intro | `barcodeDecoration`, `isFieldCorrespondence_barcodeDecoration`, `fieldGHDist_barcodeDecoration_le`, point-codomain collapse and classical VR stability (`edist_fullVRPH_le_two_mul_ghDist`), `graphFiltrationDecoration`, `graphBarcodeDecoration`, `[0, 1]` benchmark. |
| [`GraphAlgorithm.lean`](Papers/arxiv_2312_01982/GraphAlgorithm.lean) | Sec. 4 intro, Sec. 4.1 (Alg. 1), Appendix (Prop. 32) | `walkReebCost`, `graphReebRadius`, `GraphReebSpace`, `instMetricSpaceGraphReebSpace`, `algInit`/`algStep`/`algRun`, `algPredWalk`, `algRun_rad_eq_graphReebRadius`, `algRun_popped_length`, `algRun_neighborChecks_eq`, `algComplexity_bound` ($O(\lvert E\rvert + \lvert V\rvert \log \lvert V\rvert)$), `Fin 3` example. |
| [`FiniteApproximation.lean`](Papers/arxiv_2312_01982/FiniteApproximation.lean) | Sec. 4.2 (Prop. 24, Thm. 25, Cor. 26) | `proximityGraph`, `connected_proximityGraph`, repaired `abs_reebRadius_sub_graphReebRadius_le` and `[0, 1]` counterexample (`graphReebRadius_stated_bound_counterexample`), `isTripleCorrespondence_finiteApproximation`, `hatGHDist_finiteApproximation_le`, `fieldGHDist_finiteBarcodeApproximation_le`. |
| [`GraphSmoothing.lean`](Papers/arxiv_2312_01982/GraphSmoothing.lean) | Sec. 4.3 (Def. 27, Rmk. 28, Prop. 31) | `graphSmoothingRel`, `GraphSmoothingVertex`, `graphSmoothingGraph`, `GraphSmoothingRepSpace`, `graphSmoothingBarcodeDecoration`, sharp $2\varepsilon$ representative sensitivity and `Fin 4` counterexample (`graphSmoothingRep_sensitivity_counterexample`), injective preservation, `fieldGHDist_graphSmoothing_le`, `Fin 4` benchmark. |

## Formalization Notes

This document records mathematical statement discrepancies identified against the compiled SoCG 2024 source `socg_submission.tex` (`arXiv:2312.01982`) together with their repaired formalized statements and compiling counterexamples.

### 1. Proposition 24 (, lines 567–581)

- **Stated claim**: For $(X, f) \in \mathcal{MF}_M^{L, \varepsilon}$, $\delta > 0$, a finite subspace $V \subset X$ satisfying $\forall x \in X, \exists v \in V,\, d_X(x, v) < \delta \land d_M(f(x), f(v)) \le \delta$, and the proximity graph $G$ with edges $[v, w] \in E$ for $d_X(v, w) \le 3\delta$ and restriction $g = f|_V$, the paper states
  $$|\rho_f(v, w) - \rho_g(v, w)| \le (3L + 1)\delta + \varepsilon.$$
- **Source of discrepancy**: On line 576 of the proof, $(L, \varepsilon)$-connectivity is applied across an edge $[v_i, v_{i+1}]$ of length at most $3\delta$ as $\rho_f(v_i, v_{i+1}) \le 3L\delta + \varepsilon$, omitting the factor of $2$ in Definition 13 ($\rho_f(x, y) \le L\,d_X(x, y) + 2\varepsilon$, line 400).
- **Repaired theorem**: `abs_reebRadius_sub_graphReebRadius_le` in [`FiniteApproximation.lean`](Papers/arxiv_2312_01982/FiniteApproximation.lean) proves the sharp bound
  $$|\rho_f(v, w) - \rho_g(v, w)| \le (3L + 1)\delta + 2\varepsilon$$
  from the one-sided bounds $\rho_g(v, w) \le \rho_f(v, w) + \delta$ (`graphReebRadius_le_reebRadius_add`) and $\rho_f(v, w) \le \rho_g(v, w) + 3L\delta + 2\varepsilon$ (`reebRadius_le_graphReebRadius_add`).
- **Counterexample (`graphReebRadius_stated_bound_counterexample`)**: Take $X = [0, 1]$, $M = \mathbb{R}$, $L = 0$, $\varepsilon = 1$, $\delta = 1/4$, $f(t) = \max(0, 2 - 32|t - 1/2|)$, and the 11-point $(\delta, \delta)$-net
  $$V = \{0, 7/16, 29/64, 15/32, 31/64, 1/2, 33/64, 17/32, 35/64, 9/16, 1\}.$$
  Then $(X, f) \in \mathcal{MF}_{\mathbb{R}}^{0, 1}$ and $V$ satisfies every net hypothesis, while $\rho_f(0, 1) = 2$ (every continuous path from $0$ to $1$ passes through $1/2$) and $\rho_g(0, 1) = 0$ (the graph walk $0 \sim 7/16 \sim 9/16 \sim 1$ has $g \equiv 0$). Thus $|\rho_f(0, 1) - \rho_g(0, 1)| = 2 > 5/4 = (3L + 1)\delta + \varepsilon$.

### 2. Remark 28 (`socg_submission.tex`, lines 619–621)

- **Stated claim**: Choosing different class representatives in $V_g^\varepsilon$ changes the induced metric $d_g^\varepsilon$ by at most $\varepsilon$.
- **Source of discrepancy**: Under $v \sim_\varepsilon v'$ ($g(v) = g(v')$ and $\rho_g(v, v') \le \varepsilon$), the Reeb radius $\rho_g(v, w)$ itself shifts by at most $\varepsilon$ (`abs_graphReebRadius_sub_le_of_smoothingRel` in [`GraphSmoothing.lean`](Papers/arxiv_2312_01982/GraphSmoothing.lean)). Because $d_g([v], [w]) = 2\max(\rho_g(v, w), \rho_g(w, v))$ carries a factor of $2$, the induced metric $d_g^\varepsilon$ can change by up to $2\varepsilon$.
- **Repaired theorem**: `abs_dist_graphSmoothingRep_sub_le` and `abs_dist_graphSmoothingRepSpace_sub_le` in [`GraphSmoothing.lean`](Papers/arxiv_2312_01982/GraphSmoothing.lean) prove the sharp upper bound
  $$|d_g([\mathrm{rep}_1(q_1)], [\mathrm{rep}_1(q_2)]) - d_g([\mathrm{rep}_2(q_1)], [\mathrm{rep}_2(q_2)])| \le 2\varepsilon.$$
- **Counterexample (`graphSmoothingRep_sensitivity_counterexample`)**: On the 4-vertex connected path graph `3 — 0 — 1 — 2` (`pathGraph4`) with $g(0) = 0$, $g(1) = -1$, $g(2) = 0$, $g(3) = 1/2$ (`pathHeight4`) and $\varepsilon = 1$, vertices $0$ and $2$ satisfy $g(0) = g(2)$ and $\rho_g(0, 2) = 1 \le \varepsilon$, so they represent the same class $[0] = [2] \in V_g^1$. However, $d_g([0], [3]) = 1$ whereas $d_g([2], [3]) \ge 3$ (since every walk from $3$ to $2$ passes through $1$, forcing $\rho_g(3, 2) \ge 3/2$), yielding $|d_g([0], [3]) - d_g([2], [3])| \ge 2 > 1 = \varepsilon$.

### Minor Typographical and Proof-Step Notes

The following typographical slips in `socg_submission.tex` do not invalidate the stated theorems, which are formalized faithfully in the corresponding Lean modules:

- **Definition 12 (line 387)**: Writes "$D_X(x)$ and $D_X(y)$" for "$D_X(x)$ and $D_Y(y)$" and phrases the inner condition using $\mathcal{R}$ rather than an $(s, t)$-correspondence between $D_A(a)$ and $D_B(b)$ (matching line 443; formalized in `IsTripleCorrespondence` in [`MetricFields.lean`](Papers/arxiv_2312_01982/MetricFields.lean)).
- **Proof of Theorem 15 (lines 432, 437, 441)**: Contains minor variable/factor typos ($d_f$ and missing $2$ on line 432, $g(x)$ on line 437, $\rho_f(y, y')$ on line 441); Theorem 15 and Corollary 16 hold as stated and are proved in [`DecoratedStability.lean`](Papers/arxiv_2312_01982/DecoratedStability.lean).
- **Proof of Theorem 25 (lines 588–595)**: The proof forms $\mathcal{R}$ using only $d_X(x, v) \le \delta$ and invokes Proposition 24. Using the $(\delta, \delta)$-net relation $d_X(x, v) \le \delta \land d_M(f(x), f(v)) \le \delta$ (`finiteApproxRel`) and bypassing the endpoint graph edges yields $|\rho_f(x, y) - \rho_g(v, w)| \le (4L + 1)\delta + 2\varepsilon \le (5L + 1)\delta + 3\varepsilon$, establishing Theorem 25 as stated (`isTripleCorrespondence_finiteApproximation` in [`FiniteApproximation.lean`](Papers/arxiv_2312_01982/FiniteApproximation.lean)).
- **Corollary 26 (line 599)**: Writes $\hat{d}_{\mathrm{GH}}$ by typographical error for $d_{\mathrm{GH}}$ (cf. Theorem 22, line 498); formalized in `fieldGHDist_finiteBarcodeApproximation_le` in [`FiniteApproximation.lean`](Papers/arxiv_2312_01982/FiniteApproximation.lean).
- **Definition 27 (line 612)**: Writes $f(v) = f(w)$ for $g(v) = g(w)$.
- **Proof of Proposition 31 (lines 657, 660)**: Line 660 writes $|d_g - d_h| \le 2\delta$ and $|d_g([v], [w]) - d_h([v'], [w'])| \le 2\delta + 4\varepsilon$ (and line 657 writes $(\delta + 2\varepsilon, 0, (2\delta + \varepsilon)/\lambda)$), whereas true metric distortion gives $|d_g - d_h| \le 4\delta$ and $|d_g([v], [w]) - d_h([v'], [w'])| \le 4\delta + 2\varepsilon$, yielding a $(2\delta + \varepsilon, (2\delta + \varepsilon)/\lambda)$-correspondence (`isFieldCorrespondence_graphSmoothing` in [`GraphSmoothing.lean`](Papers/arxiv_2312_01982/GraphSmoothing.lean)). Proposition 31's bound $2\max(1, 1/\lambda)(\delta + \varepsilon)$ holds as stated (`fieldGHDist_graphSmoothing_le`).
