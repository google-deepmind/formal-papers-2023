# `arXiv:2305.02717v1`: A Cesàro-like operator from Besov spaces to some spaces of analytic functions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *A Cesàro-like operator from Besov spaces to some spaces of analytic functions*
- **Author(s)**: Fangmei Sun, Fangqin Ye, Liuchang Zhou
- **Copyright**: Copyright © 2023 Fangmei Sun, Fangqin Ye, Liuchang Zhou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.02717 (`arXiv:2305.02717v1`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, characterizations, counterexamples, and main theorems of `main.tex` (`arXiv:2305.02717v1`). Every theorem and lemma is verified in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with all paper-specific declarations scoped inside `namespace Papers.arxiv_2305_02717`.

## Module Map

- [Papers/arxiv_2305_02717/](Papers/arxiv_2305_02717/): root module re-exporting the formalization.
- [MomentCharacterization.lean](Papers/arxiv_2305_02717/MomentCharacterization.lean): moment $O(\cdot)/o(\cdot)$ characterizations of $(\alpha, s)$- and vanishing $(\alpha, s)$-logarithmic Carleson measures on $[0, 1)$, and the non-radial weighted area measure counterexample.
- [KernelCharacterization.lean](Papers/arxiv_2305_02717/KernelCharacterization.lean): four-way reproducing-kernel characterizations on $[0, 1)$ for bounded and vanishing logarithmic Carleson measures.
- [QLogCounterexample.lean](Papers/arxiv_2305_02717/QLogCounterexample.lean): non-radial disc counterexample in $\mathcal{Q}_{\log}^s \setminus \mathcal{Q}_{\log}^t$ together with an explicit lacunary witness in $\mathcal{Q}_{\log}^{3/4} \setminus \mathcal{Q}_{\log}^{1/8}$.
- [CesaroRadialEstimates.lean](Papers/arxiv_2305_02717/CesaroRadialEstimates.lean): ball-congruence identity and weighted $L^s$ radial-mean derivative bounds for $\mathcal{C}_\mu$.
- [CesaroBoundedness.lean](Papers/arxiv_2305_02717/CesaroBoundedness.lean): Taylor/integral representation of $\mathcal{C}_\mu$, boundedness characterization on $B_p(\mathbb{D}) \to X$ ($\Lambda^s_{1/s} \subseteq X \subseteq \mathcal{B}$), and the $p = s = 2$ Dirichlet-space specialization.
- [CesaroCompactness.lean](Papers/arxiv_2305_02717/CesaroCompactness.lean): compactness characterization on $B_p(\mathbb{D}) \to X$, the non-inclusion $\log(1 - z) \in \Lambda^s_{1/s}(\mathbb{D}) \setminus B_p(\mathbb{D})$, and joint non-vacuity witnesses.

Foundational carriers and background theorems shared across papers live in `PaperLib.Analysis.Complex.*`:
- `PaperLib.Analysis.Complex.DiskBanach.Inclusion` (`Complex.IsDiskAnalyticBanachSpace`, closed-graph inclusion maps, Montel/sequential compactness criterion)
- `PaperLib.Analysis.Complex.LogarithmicCarleson.Defs` & `Kernel` (logarithmic Carleson and vanishing Carleson measures on $\mathbb{D}$ and $[0, 1)$, Pau–Zhao kernel characterization, non-radial area counterexample)
- `PaperLib.Analysis.Complex.MobiusBesov.Space` & `Growth` (`Complex.DiskBesovSpace p`, isomorphism $B_2(\mathbb{D}) \simeq \mathcal{D}_2(\mathbb{D})$, Bloch embedding, logarithmic growth bound, normalized logarithmic test functions, Montel extraction, and $\log(1 - z) \notin B_p$)
- `PaperLib.Analysis.Complex.MeanLipschitz.Space` (`Complex.DiskMeanLipschitzSpace p α`, embedding $\Lambda^s_{1/s} \hookrightarrow \mathcal{B}$, $\log(1 - z) \in \Lambda^s_{1/s}$)
- `PaperLib.Analysis.Complex.CesaroOperator.Basic` (`MeasureTheory.measureMoment`, `Complex.cesaroLikeOp`, holomorphicity, Taylor series, Minkowski integral inequality for radial means)

## Source-to-Lean Correspondence

| Compiled source item (`main.tex`) | Lean declaration(s) | Module / library |
| :--- | :--- | :--- |
| Theorem A (`\label{GGMMTh7}`, L173–185) | `theorem_A_ggmm_of_theorem_3_1`, `theorem_A_ggmm_part_i`, `theorem_A_ggmm_part_ii`, `cesaroOpBoundedDirichletInto_iff_besovTwo` | [CesaroBoundedness.lean](Papers/arxiv_2305_02717/CesaroBoundedness.lean) |
| Proposition 2.1 (`\label{prop un}`, L202–248) | `prop_2_1_bounded_iff_forall`, `prop_2_1_bounded`, `prop_2_1_vanishing` | [MomentCharacterization.lean](Papers/arxiv_2305_02717/MomentCharacterization.lean) |
| Remark 1 (L251–253) | Historical literature note (no formal claim) | — |
| Remark 2 (L257–268) | `remark_2_counterexample` | [MomentCharacterization.lean](Papers/arxiv_2305_02717/MomentCharacterization.lean) |
| Lemma B (`\label{PZ}`, L277–289) | `Complex.isLogCarlesonMeasure_iff_kernel`, `Complex.isVanishingLogCarlesonMeasure_iff_kernel` | `PaperLib.Analysis.Complex.LogarithmicCarleson.Kernel` |
| Proposition 2.2 (`\label{LemA}`, L294–392) | `Prop22CondII`/`III`/`IV`, `prop_2_2_tfae`, `prop_2_2_i_iff_ii`/`iii`/`iv` | [KernelCharacterization.lean](Papers/arxiv_2305_02717/KernelCharacterization.lean) |
| Remark 3 (L395–402) | `InQLogSpace`, `remark_3_unbounded_kernel`, `exists_mem_qLogSpace_diff` | [QLogCounterexample.lean](Papers/arxiv_2305_02717/QLogCounterexample.lean) |
| Proposition 2.3 (`\label{LemB}`, L405–425) | `Prop23CondII`/`III`/`IV`, `prop_2_3_tfae`, `prop_2_3_i_iff_ii`/`iii`/`iv` | [KernelCharacterization.lean](Papers/arxiv_2305_02717/KernelCharacterization.lean) |
| Lemma C (`\label{inter re}`, L437–442) | `lemma_C_integral_rep` | [CesaroBoundedness.lean](Papers/arxiv_2305_02717/CesaroBoundedness.lean) |
| Theorem 3.1 (`\label{th3.1}`, L445–531) | `CesaroOpBoundedInto`, `cesaroMeanLipschitzOp`, `unitIntervalLogCarlesonRatio_le_of_bloch_logTest`, `theorem_3_1` | [CesaroBoundedness.lean](Papers/arxiv_2305_02717/CesaroBoundedness.lean) |
| Theorem 3.2 (L536–600) | `CesaroOpCompactInto`, `theorem_3_2` | [CesaroCompactness.lean](Papers/arxiv_2305_02717/CesaroCompactness.lean) |
| Closing observation (L602–604) | `log_one_sub_mem_meanLipschitz_not_besov`, `exists_banach_between_meanLipschitz_bloch`, `exists_nontrivial_vanishing_logCarleson_joint` | [CesaroCompactness.lean](Papers/arxiv_2305_02717/CesaroCompactness.lean) |

## Formalization Notes

All compiled statements in Fangmei Sun, Fangqin Ye, and Liuchang Zhou, *"A Cesàro-like operator from Besov spaces to some spaces of analytic functions"* (`arXiv:2305.02717v1`), hold as formalized in `Papers/arxiv_2305_02717/` under standard Lean axioms.
