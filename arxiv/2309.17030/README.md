# Formalization of *A return-to-home model with commuting people and workers*

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Pierre Magal, *"A return-to-home model with commuting people and workers"*
(`arXiv:2309.17030v1`, `Magal-article.tex`), proved under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero megatheorems.

## Source & Attribution

- **Title**: *A return-to-home model with commuting people and workers*
- **Author(s)**: Pierre Magal
- **Copyright**: Copyright © 2023 Pierre Magal (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.17030 (`arXiv:2309.17030v1`); arXiv math.AP
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an
  AI-generated mathematical formalization adapted from the source preprint. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Module Map

All paper declarations live inside `namespace Papers.arxiv_2309_17030`, exported via
`Papers/arxiv_2309_17030/`:

| Module | Paper Sections / Labels | Key Declarations |
| --- | --- | --- |
| `Basic.lean` | Sections 2–3 (`ASS3.3`) | `R2`, `L1R2`, `LInfR2`, `l1PosCone`, `l1Mass`, `homeGaussian`, `homeGaussianLp`, `divR2`, `IsAdmissibleVelocity`, `IsC1W11` |
| `Diffusion.lean` | Section 3.1 (`LE3.2`) | `diffSemigroup`, `diffOp`, `diffGen`, `diffOp_mapsTo_posCone`, `l1Mass_diffOp`, `closure_laplacianCc2Graph_eq_diffGen_graph`, `diffSemigroup_irreducible` |
| `ConvectionFlow.lean` | Section 3.2 (`LE3.4`) | `charFlow`, `det_fderiv_charFlow`, `det_fderiv_charFlow_neg`, `integral_convOpFun_over_set` |
| `Convection.lean` | Section 3.2 (`LE3.5`) | `convSemigroup`, `convOp`, `convGen`, `convOp_mapsTo_posCone`, `l1Mass_convOp`, `norm_convOp_eq` |
| `ConvectionCore.lean` | Section 3.2 | `convCc1Graph`, `closure_convCc1Graph_eq_convGen_graph` |
| `ConvectionSmoothing.lean` | Section 3.3 (`LE3.6`) | `le3_6`, `convCompDiffOpFun`, `norm_convCompDiffOpFun_le` |
| `MildPerturbation.lean` | Section 3.3 (`PROP3.7`, `DE3.8`) | `prop3_7_inclusion_false`, `domain_diffGen_le_convGen`, `norm_convGen_diffResolvent_le`, `diffConvGen`, `IsFullMildSol` |
| `MildPerturbationFixedPt.lean` | Section 3.3 (`(3.22)`) | `WeightedL1`, `convDiffContractK`, `convDiffFixedMap`, `fullConvFixPt`, `fullMildSol`, `isFullMildSol_fullMildSol` |
| `MildPerturbationSemigroup.lean` | Section 3.3 (`TH3.9`, `LE3.10`) | `fullSemigroup`, `fullOp`, `fullSemigroup_complexify_isAnalyticSemigroup`, `fullSemigroup_generator`, `existsUnique_isFullMildSol`, `mem_resolventSet_diffConvGen`, `le3_10_hasSum`, `smul_sub_diffConvGen_eq_iff` |
| `PositivityMass.lean` | Section 3.4 (`TH3.9`, `LE3.11`, `TH3.12`, Cor. `3.32`, `TH3.14`) | `fullMildSol_eqOn_fullOp`, `th3_9`, `convYosida`, `le3_11_tendstoUniformlyOn`, `le3_11`, `th3_12`, `cor3_32`, `th3_14`, `norm_fullOp_le_one` |
| `OmegaLimitMetzler.lean` | Section 4 (`(4.12)`, `LE4.7`) | `isCompact_closure_orbit_of_essentialGrowthBound_lt_zero`, `omegaLimit_singleton_nonempty_isCompact_of_essentialGrowthBound_lt_zero`, `homeWorkOdeMatrix`, `homeWorkOdeEquilibrium`, `le4_7_uniform`, `le4_7` |
| `SystemSemigroup.lean` | Section 4.1 (`(4.1)–(4.5)`) | `SystemSpace`, `systemPosCone`, `systemMass`, `diagSysGen`, `diagSysSemigroup`, `compactCouplingOp` |
| `SystemWellPosedness.lean` | Section 4.1 (`TH4.1`, `TH4.2`, `TH4.3`, `DE4.4`, `LE4.5`) | `fullSysGen`, `fullSysSemigroup`, `fullSysOp`, `th4_1`, `th4_2`, `th4_3_ode`, `th4_3_mass`, `norm_fullSysOp_le_one`, `essentialSeminorm`, `le4_5`, `le4_5_literal_false_forall`, `le4_5_literal_false` |
| `Asymptotics.lean` | Sections 4.1–4.3 & 5 (`(4.12)–(4.24)`, `TH4.8`, `ASS5.1`, `ASS5.2`, `CO5.3`) | `prop4_6`, `eqRateTau`, `eqU`, `eqV`, `eqW`, `systemEquilibrium`, `eqV_eq_integral`, `fullSysGen_systemEquilibrium`, `eq_systemEquilibrium_of_fullSysGen_eq_zero`, `th4_8`, `th4_8_systemSpace`, `omegaLimit_fullSysOp_eq_singleton`, `hybridSol`, `hybridEquilibrium`, `co5_3`, `remark5_2_countable_examples`, `nontrivialVelocity`, `nontrivial_joint_nonvacuity` |
| `BoundedDomain.lean` | Appendices A–B | `rectDomain`, `rectHomeNormConst`, `rectHomeKernel`, `integral_rectHomeKernel_eq_one`, `gridEquiv`, `neumann1DMatrix`, `neumann2DMatrix`, `neumann2DMatrixA5`, `neumann2DMatrixA5_ne_and_breaks_col_sum`, `semiImplicitStep`, `discreteMass_semiImplicitStep` |

## Scope

- Every mathematical definition, assumption, lemma, proposition, theorem, and corollary in Sections
  2–5 and Appendices A–B of `arXiv:2309.17030v1` is formalized and proved under standard Lean
  axioms.
- Section 6 (`Magal-article.tex:1621-1746`) presents numerical simulation plots on `[0, 1]²` and
  Section 7 (`Magal-article.tex:1747-1788`) gives concluding remarks, both with no theorem
  statements; the bounded-domain model from Appendix A (`Magal-article.tex:1795-1845`) and the
  matrix semi-implicit finite-difference scheme from Appendix B (`Magal-article.tex:1848-1931`)
  underlying those simulations are formalized in `BoundedDomain.lean`.
- Minor notational clarifications preserved identically in Lean: Definition 4.4 (`DE4.4`) uses the
  Hausdorff ball-covering formula (`essentialSeminorm`) though the prose calls it Kuratowski's
  measure of noncompactness (both yield the same essential growth bound), and Proposition 3.7's
  resolvent estimate `(3.21)` evaluates the Laplace integral explicitly in closed form
  (`norm_convGen_diffResolvent_le`).

## Formalization Notes

Three minor source slips in `arXiv:2309.17030v1` (`Magal-article.tex`)
were proved false in their literal form under standard Lean axioms and formalized via their sharp
repaired statements supporting all downstream proofs:

1. **Reversed domain inclusion in `PROP3.7` (`(3.20)`, `Magal-article.tex:855`, `arXiv:2309.17030v1`)**:
   Equation `(3.20)` prints $D(B_y) \subset D(A)$ (repeated in prose at `Magal-article.tex:882`),
   whereas `(λ I - A)⁻¹ (L¹(ℝ²)) = D(A)` and the Hille–Yosida integral in the proof establish
   $D(A) \subset D(B_y)$. For `C = 0`, `D(B_y) = L¹(ℝ²)` while `D(A) ≠ L¹(ℝ²)`, refuting
   $D(B_y) \subset D(A)$ (`Papers.arxiv_2309_17030.prop3_7_inclusion_false`). The sharp valid
   inclusion $D(A) \le D(B_y)$ (`Papers.arxiv_2309_17030.domain_diffGen_le_convGen`), the
   resolvent estimate `(3.21)` (`Papers.arxiv_2309_17030.norm_convGen_diffResolvent_le`), and all
   downstream theorems (`TH3.9`, `LE3.10`, `LE3.11`, `TH3.12`, Corollary `3.32`, `TH3.14`, and
   Sections 4–5) are proved unconditionally under `ASS3.3`.
2. **Missing logarithm in `LE4.5` (`Magal-article.tex:1324`, `arXiv:2309.17030v1`)**:
   The display writes $\omega_{\mathrm{ess}}(\mathcal{A}_y + \mathcal{C}_y) := \lim_{t \to \infty}
   \|T_{\mathcal{A}_y + \mathcal{C}_y}(t)(B_X(0,1))\|_{\mathrm{ess}} \le -\min(\gamma, \alpha, \chi)$.
   Because the essential growth bound $\omega_{\mathrm{ess}}$ measures the exponential decay rate
   rather than the unlogged seminorm limit, whenever $\gamma, \alpha, \chi > 0$ we have
   $\|T_{\mathcal{A}_y + \mathcal{C}_y}(t)\|_{\mathrm{ess}} \to 0$ as $t \to \infty$
   (`Papers.arxiv_2309_17030.tendsto_essentialSeminorm_fullSysOp_zero`), so no limit
   $L \le -\min(\gamma, \alpha, \chi) < 0$ exists
   (`Papers.arxiv_2309_17030.le4_5_literal_false_forall`, concrete witness
   `Papers.arxiv_2309_17030.le4_5_literal_false`). The sharp bound
   $\omega_{\mathrm{ess}}(\mathcal{A}_y + \mathcal{C}_y) \le -\min(\gamma, \alpha, \chi) < 0$ is
   proved in `Papers.arxiv_2309_17030.le4_5`, supporting all downstream Section 4–5 results
   (`prop4_6`, `th4_8`, `co5_3`).
3. **Off-diagonal block factor in `(A.5)` vs `(A.3)` (Appendix B, `Magal-article.tex:1907`, `arXiv:2309.17030v1`)**:
   Rewriting the discrete 2D Neumann Laplacian `(A.3)` (`Magal-article.tex:1876-1886`) into `(A.5)`
   (`Magal-article.tex:1900-1908`) prints $2I / \Delta x_2^2$ instead of $I / \Delta x_2^2$ in the
   $(n_2, n_2 - 1)$ off-diagonal block (`Magal-article.tex:1907`). Whenever $n_1 \ge 1$, $n_2 \ge 2$,
   and $\Delta x_2 \ne 0$, the literal `(A.5)` matrix differs from `(A.3)` and fails zero column
   sums (`Papers.arxiv_2309_17030.neumann2DMatrixA5_ne_and_breaks_col_sum`). `BoundedDomain.lean`
   formalizes `(A.3)` (`Papers.arxiv_2309_17030.neumann2DMatrix`), proving zero column sums
   (`Papers.arxiv_2309_17030.sum_neumann2DMatrix_col`) and discrete mass conservation for `(A.9)`
   (`Papers.arxiv_2309_17030.discreteMass_semiImplicitStep`).
