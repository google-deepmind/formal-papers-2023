# Linear Optimal Partial Transport Embedding (`arXiv:2302.03232v5`)

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Linear Optimal Partial Transport Embedding*
- **Author(s)**: Yikun Bai, Ivan Medri, Rocio Diaz Martin, Rana Muhammad Shahroz Khan, Soheil Kolouri
- **Copyright**: Copyright © 2023 Yikun Bai, Ivan Medri, Rocio Diaz Martin, Rana Muhammad Shahroz Khan, Soheil Kolouri (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.03232 (`arXiv:2302.03232v5`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete Lean 4 formalization of the mathematical definitions, lemmas, propositions, theorems, and proofs in `arXiv:2302.03232v5` (`arxiv.tex`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Experimental benchmarks and empirical plots in Section 4 and Appendix H (`Applications`, figures `pic/*`) are outside the theorem scope of the paper.

In particular:
- **Dynamic OPT signed forcing measure (Eq. (25), Eq. (26), `arxiv.tex:L384-393`)**: `arxiv.tex:L387` specifies $\zeta \in \mathcal{M}([0,1]\times\Omega)$ (signed Borel measures), formalized via `MeasureTheory.IsContinuityEquationWithSignedSource`. The theorem `Papers.arxiv_2302_03232.exists_not_isContinuityEquationWithSource_pure_destruction` verifies why signed forcing measures are essential: for $\mu^0 = \delta_0$ and $\mu^1 = 0$, no nonnegative forcing measure solves the continuity equation, whereas the signed dynamic curve attains $\mathrm{OPT}_1(\delta_0, 0) = 1$.
- **LOPT discrepancy (Definition 3.3, Eq. (35), `arxiv.tex:L446-451`) and Proposition 3.7 (`arxiv.tex:L502-508`)**: `Papers.arxiv_2302_03232.loptDiscrepancy` formalizes $\|u^i - u^j\|^2_{\bar{\mu}^i \wedge \bar{\mu}^j, 2\lambda} + \lambda(|\bar{\mu}^i - \bar{\mu}^j| + |\nu^i| + |\nu^j|)$, and `Papers.arxiv_2302_03232.loptDiscrepancy_eq_barycentric_add_mass_diff` proves Proposition 3.7 unconditionally (including with overlapping created masses, as witnessed by `exists_proposition_3_7_overlapping_witness`).

## Module Map

All paper declarations live in `namespace Papers.arxiv_2302_03232` under `Papers/arxiv_2302_03232/`:

- **`Papers/arxiv-2302.03232/Defs.lean`** — Core definitions and API lemmas for squared Euclidean OT, continuous and discrete LOT embeddings/discrepancies, static OPT, truncated tangent norms, LOPT embeddings (Definition 3.2, Eq. (33), `arxiv.tex:L428-434`), LOPT discrepancy (Definition 3.3, Eq. (35), `arxiv.tex:L446-451`), discrete OPT barycentric projections (Definition 3.4, Eqs. (36)–(38)), and OPT/LOPT interpolating curves (Section 3.5).
- **`Papers/arxiv-2302.03232/DiscreteLOT.lean`** — Section 2 and Appendices B–C: continuous Benamou–Brenier and Monge-map LOT identities, primal attainment and compact-support finiteness, discrete OT geodesic (Eq. (20)), matrix–measure OT equivalence, Lemma 2.1 (`arxiv.tex:L304-307`), Lemma C.1 (`arxiv.tex:L1022-1025`), Proposition 2.2 (`arxiv.tex:L351-356`), and 2D mass-splitting and non-injectivity witnesses.
- **`Papers/arxiv-2302.03232/DynamicOPT.lean`** — Sections 3.1–3.2 and Appendix D: static OPT primal attainment and `2λ` support truncation/restriction, Lemmas D.1–D.5, and Proposition 3.1 (Eq. (25) and Eq. (32), `arxiv.tex:L396-423`).
- **`Papers/arxiv-2302.03232/ContinuousLOPT.lean`** — Section 3.3 continuous LOPT recovery (Definition 3.2 / Eq. (33), Eq. (34), and Definition 3.3 / Eq. (35): `loptEmbeddingOfPlan_self`, `optCost_eq_truncTangentNormSq_add_tvDist_add_createdMass`, `loptDiscrepancy_ref_eq_optCost`), signed-source necessity witness (`exists_not_isContinuityEquationWithSource_pure_destruction`), and 2D Proposition 3.1 non-vacuity witnesses (`exists_optDynamic_witness_twoD`, `exists_optDynamic_standing_witness_twoD`).
- **`Papers/arxiv-2302.03232/DiscreteOPT.lean`** — Section 3.4 matrix–measure sub-coupling equivalence (Section 3.4 unnumbered empirical OPT display) and Theorem 3.5 / Appendix E (`arxiv.tex:L482-485`: optimality and convex domain preservation of the discrete OPT barycentric projection in matrix, measure, and Monge-map forms).
- **`Papers/arxiv-2302.03232/DiscreteLOPT.lean`** — Section 3.4 Theorem 3.6 / Appendix F (`arxiv.tex:L489-494`: OPT cost recovery, Eq. (39)), discrete LOPT embedding (Eq. (40)), discrete discrepancy (Eq. (42)), unconditional Proposition 3.7 / Appendix G (`arxiv.tex:L502-508, L1566-1577`: Eq. (41), `loptDiscrepancy_eq_barycentric_add_mass_diff`, `loptDiscrepancy_eq_discreteBarycentricLOPT_add_mass_diff`), and overlapping created-mass witness (`exists_proposition_3_7_overlapping_witness`).
- **`Papers/arxiv-2302.03232/DiscreteLOPTWitness.lean`** — Concrete 2D discrete LOPT discrepancy non-vacuity witness (`exists_discreteLOPT_witness`).
- **`Papers/arxiv-2302.03232/OPTInterpolation.lean`** — Section 3.5: narrow continuity and dynamic action-plus-source optimality of the discrete OPT interpolating curve (`isContinuityEquationWithSignedSource_optInterpolatingCurve`, `optInterpolatingCurve_eq_optDynamicCurve`), and endpoint and narrow-continuity properties of the Definition 3.8 LOPT interpolating curve (`loptInterpolatingCurve_barycentric_zero`, `loptInterpolatingCurve_barycentric_one`, `continuousOn_loptInterpolatingCurve`).
- **`Papers/arxiv-2302.03232/OPTInterpolationWitnesses.lean`** — Concrete 2D joint non-vacuity witness (`exists_optAndLoptInterpolatingCurve_witness`).

## Shared Mathematical Prerequisites

Reusable paper-independent measure-theoretic optimal transport theory in `PaperLib/`:

- **`PaperLib/MeasureTheory/OptimalTransport/OptimalSubCoupling.lean`** — `MeasureTheory.unbalancedPlanCost`, `MeasureTheory.IsOptimalSubCoupling`, marginal and balanced optimality, `2λ` support truncation and residual separation, Caffarelli–McCann reservoir augmentation, Polish primal attainment (`MeasureTheory.exists_isOptimalSubCoupling`), and bounded-potential strong unbalanced Kantorovich duality.
- **`PaperLib/MeasureTheory/OptimalTransport/DynamicUnbalancedTransport.lean`** — `MeasureTheory.IsContinuityEquationWithSignedSource`, Giry measurability of Hahn–Jordan superposition, affine signed-source interpolation, weak time-derivative and boundary-time calculus, and the Chizat–Peyré–Schmitzer–Vialard dynamic action-plus-source lower bound on `MeasureTheory.unbalancedTransportCost`.
