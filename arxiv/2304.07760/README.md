# Lipschitz Continuity of Solutions to Dirichlet Problems for Invariant Laplacians (`arXiv:2304.07760v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Congwen Liu and Heng Xu, *"Lipschitz continuity of the solutions to the Dirichlet problems for the invariant laplacians"* (`arXiv:2304.07760v1`, *Journal of Mathematical Analysis and Applications*).

## Source & Attribution

- **Title**: *Lipschitz continuity of the solutions to the Dirichlet problems for the invariant Laplacians*
- **Author(s)**: Congwen Liu, Heng Xu
- **Copyright**: Copyright © 2024 Congwen Liu, Heng Xu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.07760 (`arXiv:2304.07760v1`); DOI: https://doi.org/10.1016/j.jmaa.2024.128447; Journal of Mathematical Analysis and Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized definitions, lemmas, counterexamples, and theorems—covering Sections 1–4 of the paper, including **Theorem 1.1** (Parts (i) and (ii)), **Remark 1** (hyperbolic Laplacian threshold $n \ge 3$), **Lemmas 2.1–2.5**, **Section 3** counterexamples and **Remark 2** ($n = 3$), and **Section 4** gradient estimates—are proved completely with zero `sorry`s **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with one minor intermediate-proof repair in Section 4 Case 2 logged in [Formalization Notes](#formalization-notes): the displayed expressions $I_2, I_3, I_4$ in `main.tex` (lines 574–579 of `arXiv:2304.07760v1`) omit the factor $|\zeta - e_1|$ from $|\phi(\zeta) - \phi(e_1)| \le L|\zeta - e_1|$ and diverge as printed (`printed_section4_I2_I3_I4_unbounded`), while restoring $|\zeta - e_1|$ preserves the Claim and all downstream theorems as stated.

All declarations in `Papers/arxiv_2304_07760/` reside strictly inside `namespace Papers.arxiv_2304_07760` and use canonical shared carriers (`EuclideanSpace ℝ (Fin n)`, `Metric.ball`, `Metric.closedBall`, `Metric.sphere`, `InnerProductSpace.laplacianWithin`, `ordinaryHypergeometric`, and `TauCeti.Probability.uniformSphereMeasure`). The introductory motivation in Section 1 mentioning general Möbius covariance is contextual background; the orthogonal invariances used in the proofs are formalized directly.

## Module Map

| Module | Contents & Source Mapping |
| :--- | :--- |
| [`Papers/arxiv_2304_07760/`](Papers/arxiv_2304_07760/) | Top-level export aggregating all six paper modules |
| [`Basic.lean`](Papers/arxiv_2304_07760/Basic.lean) | Invariant Laplacian `invLaplacian` ($\Delta_\vartheta$), hyperbolic Laplacian `hypLaplacian` ($\Delta_h$), classical Dirichlet predicate `IsInvHarmonicDirichletSol`, special cases $\vartheta = 0$ and $\vartheta = n/2 - 1$, orthogonal invariance, and ground-state drift maximum principle |
| [`PoissonKernel.lean`](Papers/arxiv_2304_07760/PoissonKernel.lean) | Normalizing constant `poissonConst`, kernel `invPoissonKernel` ($P_\vartheta$), Poisson integral `invPoissonIntegral` ($\mathcal{P}_\vartheta[\phi]$), `invPoissonExtension`, smoothness and $\Delta_\vartheta$-harmonicity, coordinate derivative formula (Lemma 2.2), hypergeometric spherical integrals (Lemma 2.3), and boundedness for $\vartheta > 0$ (Lemma 2.4) |
| [`DirichletExistence.lean`](Papers/arxiv_2304_07760/DirichletExistence.lean) | Boundary convergence, existence, and uniqueness of `invPoissonExtension` for $n \ge 2$ and $\vartheta > -1/2$ (Lemma 2.1, existence and uniqueness) |
| [`DirichletProblem.lean`](Papers/arxiv_2304_07760/DirichletProblem.lean) | Spherical radial averaging and ODE comparison proving non-existence for $\vartheta \le -1/2$ and full characterization of solvability (Lemma 2.1) |
| [`Counterexamples.lean`](Papers/arxiv_2304_07760/Counterexamples.lean) | Logarithmic counterexample for $\vartheta = 0$, boundary radial blowup at rate $(1 - \lVert x\rVert^2)^{2\vartheta}$ for $-1/2 < \vartheta < 0$, closed-form radial expression for $n = 3$ (Remark 2), and **Theorem 1.1(i)** |
| [`LipschitzRegularity.lean`](Papers/arxiv_2304_07760/LipschitzRegularity.lean) | Orthogonal reduction to the $e_1$-axis, partial-derivative Claim, disproof of the un-weighted printed Section 4 $I_2$–$I_4$ expressions, uniform gradient bound for $\vartheta > 0$, **Theorem 1.1(ii)** (`lipschitzOn_of_isInvHarmonicDirichletSol_of_pos`), combined **Theorem 1.1** (`lipschitz_dirichlet_iff_pos`), **Remark 1** (`hyperbolic_lipschitz_dirichlet_iff`), and non-vacuity witnesses |

### Reusable Prerequisites in `PaperLib`

- `PaperLib.Analysis.SpecialFunctions.OddBinomial`: odd binomial hypergeometric reduction and Legendre Gamma-ratio identity (supporting Remark 2 in dimension $n = 3$).
- `PaperLib.Analysis.SpecialFunctions.Hypergeometric.GaussQuadratic`: Gauss quadratic transformation for `ordinaryHypergeometric`.
- `PaperLib.Analysis.HarmonicAnalysis.SphereRieszPotential`: spherical Riesz potential hypergeometric evaluation and uniform radial Riesz integral bounds (Lemma 2.5).

## Verification

Build and check axioms for the paper umbrella with:

```bash
lake build
lake exe axioms --module 'Papers.arxiv_2304_07760'
```

## Formalization Notes

1. **Section 4, Case 2, intermediate expressions $I_2$, $I_3$, and $I_4$ (`main.tex`, lines 574–579 of `arXiv:2304.07760v1`)**:
   - **Discrepancy**: In estimating $\left|\int_{\mathbb{S}^{n-1}} \frac{\partial P_\vartheta}{\partial x_1}(r e_1, \zeta)[\phi(\zeta) - \phi(e_1)]\,d\sigma(\zeta)\right|$ using $|\phi(\zeta) - \phi(e_1)| \le L|\zeta - e_1|$ (line 568) and the pointwise derivative bound from lines 563–566, the displayed integrals $I_2$, $I_3$, and $I_4$ omit the factor $|\zeta - e_1|$ (and $I_4$ replaces $(1 - r^2)^{1 + 2\vartheta}(1 - r)$ from line 566 with $(1 - r^2)^{2 + 2\vartheta}$). Line 579 states that $I_2, I_3, I_4$ are bounded on $[0, 1)$ by Lemma 2.5 (`lem:keylem`).
   - **Counterexample (disproof on genuine carriers)**: As literally written without the factor $|\zeta - e_1|$, each of $I_2, I_3, I_4$ diverges at rate $(1 - r)^{-1} \to +\infty$ as $r \to 1^-$ under all standing hypotheses ($n \ge 2$, $\vartheta > 0$). In [`LipschitzRegularity.lean`](Papers/arxiv_2304_07760/LipschitzRegularity.lean), `Papers.arxiv_2304_07760.printed_section4_I2_I3_I4_unbounded` proves at $n = 2, \vartheta = 1$ that for all $r \in [0, 1)$,
     $$I_2(r) = \frac{1 + r^2}{1 - r^2}, \qquad I_4(r) = \frac{1 + 4r^2 + r^4}{1 - r^2},$$
     and proves that none of the printed expressions $I_2$, $I_3$, or $I_4$ admits a uniform upper bound on $r \in [0, 1)$.
   - **Repair**: Retaining the Lipschitz factor $|\zeta - e_1|$ from line 568 (and retaining $(1 - r^2)^{1 + 2\vartheta}(1 - r)$ from line 566 in $I_4$) replaces the exponents by $(q, p) = (1, 2\vartheta + 1)$ for $I_2$, $(q, p) = (2, 2\vartheta + 3)$ for $I_3$, and $(q, p) = (1, 2\vartheta + 3)$ for $I_4$ (with the extra $(1 - r)$ prefactor). Lemma 2.5 then bounds all three repaired terms uniformly on $[0, 1)$, and the Claim (`exists_norm_partial_invPoissonIntegral_single_le`), gradient bound, Theorem 1.1(ii), and Remark 1 all hold as stated.
