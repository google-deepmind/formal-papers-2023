# Dual Systolic Graphs (`arXiv:2304.05456`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Daniel Carmon and Amir Yehudayoff, *"Dual Systolic Graphs"*
(`arXiv:2304.05456`), inside `namespace Papers.arxiv_2304_05456`, proved completely under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and
zero external axioms.

## Formalization Notes

- `isoProfile : WithTop ℝ` yields `⊤` when no vertex subset of size `s` exists, avoiding vacuous
  infimum defaults; `isoProfileReal : ℝ` includes the explicit existence witness `∃ U, U.card = s`.
- Size lower bounds (`cliqueProductSize_le_card_of_isWeaklyDualSystolic`) assume `[Nonempty V]`,
  reflecting the standard graph-theoretic convention of a nonempty vertex set.
- Minor source typographical conventions noted during formalization (see also `## Formalization Notes`):
  - `main.tex:1330` prints `g'(m)` for `g'(s)`.
  - `main.tex:1368-1370` writes `c_0 = 1` before bounding `c_ℓ ≤ 4ℓ`; indexing with `c_1 = 1`
    matches the stated bound `g_ℓ(s) = 4ℓ \log^{1/ℓ} s` in `main.tex:1388` for all `ℓ ≥ 1`.

## Source & Attribution

- **Title**: *Dual Systolic Graphs*
- **Author(s)**: Daniel Carmon, Amir Yehudayoff
- **Copyright**: Copyright © 2023 Daniel Carmon, Amir Yehudayoff (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.05456 (`arXiv:2304.05456v2`); arXiv math.CO
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  files are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- [`Papers/arxiv_2304_05456/`](Papers/arxiv_2304_05456/) — Umbrella entry point importing all six
  submodules.
- [`Defs.lean`](Papers/arxiv_2304_05456/Defs.lean) — Edge expansion (`edgeExpansion`), isoperimetric profiles (`isoProfile`
  in `WithTop ℝ`, `isoProfileReal` in `ℝ`), disjoint-union cut formula, `deleteColor`,
  `prefixColorSubgraph`, and contracted multigraph `contractExceptColor` on `Mathlib`'s `Graph`,
  including looplessness (single-color cycle obstruction) and simplicity characterizations.
- [`WeakDefs.lean`](Papers/arxiv_2304_05456/WeakDefs.lean) — `IsPseudoCube` (with $\chi(E_v) = [d]$ characterization),
  `IsDualSystolic`, `restrictColoringLast`, `existsUnique_color_neighbor`,
  `isRegularOfDegree_toSimpleGraph_deleteColor`, inductive `IsWeakPseudoCube` (and equivalence with
  weak color independence), `IsWeaklyDualSystolic`, and isomorphism transport lemmas.
- [`PseudoCubeIso.lean`](Papers/arxiv_2304_05456/PseudoCubeIso.lean) — Reductions `IsPseudoCube.isWeakPseudoCube` and
  `IsDualSystolic.isWeaklyDualSystolic` (`1 ≤ d`), plus the information-theoretic `d - log₂ s`
  small-set expansion theorem (`thm:weakIso` and Theorem 1, including `d = 0` for pseudo-cubes).
- [`CliqueProduct.lean`](Papers/arxiv_2304_05456/CliqueProduct.lean) — Recursive clique products `cliqueProduct d` (`CP^{(d)}`)
  with vertex counts `cliqueProductSize d` (`n^{(d)}`), weak dual systolicity (`clm:H`), minimal
  size recurrence (`simple_rec`), strict doubly-exponential growth (`(n^{(d-k)})^{2^k} < n^{(d)}`),
  block decomposition (`cliqueProductBlockEquiv`), `CP^{(3)}` failing color independence (`fig:clique_prod`),
  and Boolean hypercube `Q_d` properties (pseudo-cube, `2^{d-1}` edges per color, not dual systolic
  for `d ≥ 2`).
- [`DualSystolicIso.lean`](Papers/arxiv_2304_05456/DualSystolicIso.lean) — Dimension-independent bounding functions
  `IsDimIndepBoundingFn`, bootstrapping operator `bootstrapOp`, `bootstrap_mechanism`, logarithmic-root
  iteration (`log_roots`), coefficient bound `logRootCoeff ℓ ≤ 4 ℓ`, and double-logarithmic
  isoperimetric bounds (`theta_loglog_weak` and `theta_loglog`, including `d = 0` for dual systolic
  graphs).
- [`ThresholdRank.lean`](Papers/arxiv_2304_05456/ThresholdRank.lean) — Normalized adjacency `(1 - ε)`-threshold rank
  `thresholdRank`, lower bound `thresholdRank_cliqueProduct_ge` (`thm:trhRk`), and explicit joint
  non-vacuity witness `exists_thresholdRank_cliqueProduct_witness` at `d = 3`, `k = 1`, `ε = 2 / 3`
  (`n^{(3)} = 42`).

## Source Correspondence

| Compiled Source Item (`main.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Definition (`main.tex:180-193`): pseudo-cube | `IsPseudoCube`, `isPseudoCube_iff_range_eq` |
| `main.tex:197-200`: cycle characterization of color independence | `loopless_contractExceptColor_iff_no_single_color_cycle` |
| `main.tex:205-210`, `727-731`: Boolean hypercube `Q_d` | `hypercubeColoring`, `hypercube_isPseudoCube`, `ncard_color_edges_hypercube`, `not_isDualSystolic_hypercube_of_two_le` |
| Definition `\label{dualsystolic}` (`main.tex:668-673`): dual systolic | `IsDualSystolic`, `simple_contractExceptColor_iff` |
| `main.tex:750-756`: edge expansion and isoperimetric profile | `edgeExpansion`, `isoProfile`, `isoProfileReal` |
| Theorem 1 (`main.tex:763-766`): `P_G(s) ≥ d - log₂ s` for pseudo-cubes | `edgeExpansion_ge_sub_logb_of_isPseudoCube`, `isoProfile_ge_sub_logb_of_isPseudoCube`, `isoProfileReal_ge_sub_logb_of_isPseudoCube` |
| Theorem `\label{theta_loglog}` (`main.tex:792-797`): dual systolic `d - 8(1 + log₂ log₂ s)` | `edgeExpansion_ge_sub_loglog_of_isDualSystolic`, `isoProfile_ge_sub_loglog_of_isDualSystolic`, `isoProfileReal_ge_sub_loglog_of_isDualSystolic` |
| Definition (`main.tex:845-860`): weak pseudo-cube | `IsWeakPseudoCube`, `isWeakPseudoCube_iff_weakColorIndep` |
| Theorem `\label{thm:weakIso}` (`main.tex:866-870`, proof `1091-1146`): weak pseudo-cube `d - log₂ s` | `edgeExpansion_ge_sub_logb_of_isWeakPseudoCube`, `isoProfile_ge_sub_logb_of_isWeakPseudoCube`, `isoProfileReal_ge_sub_logb_of_isWeakPseudoCube` |
| Definition (`main.tex:874-883`): weakly dual systolic | `IsWeaklyDualSystolic`, `IsWeaklyDualSystolic.iso` |
| Theorem `\label{theta_loglog_weak}` (`main.tex:888-893`, proof `1363-1407`): weak dual systolic `d - 8(1 + log₂ log₂ s)` | `edgeExpansion_ge_sub_loglog_of_isWeaklyDualSystolic`, `isoProfile_ge_sub_loglog_of_isWeaklyDualSystolic`, `isoProfileReal_ge_sub_loglog_of_isWeaklyDualSystolic` |
| Recurrence `\eqref{simple_rec}` (`main.tex:906-914`, `957-960`) | `cliqueProductSize_le_card_of_isWeaklyDualSystolic` |
| Claim `\label{clm:H}` (`main.tex:916-922`, proof `968-977`): clique product `CP^{(d)}` | `cliqueProductSize`, `cliqueProduct`, `cliqueProductColoring`, `cliqueProduct_isWeaklyDualSystolic` |
| Figure `\label{fig:clique_prod}` (`main.tex:940-942`): `CP^{(3)}` non-pseudo-cube | `not_isPseudoCube_cliqueProduct_three` |
| `main.tex:986-991`: threshold rank `TR_{1 - ε}(G)` | `thresholdRank` |
| Theorem `\label{thm:trhRk}` (`main.tex:1010-1019`, proof `1412-1497`): `CP^{(d)}` threshold rank | `thresholdRank_cliqueProduct_ge`, `thresholdRank_cliqueProduct_ge_of_le_half` |
| Definition (`main.tex:1197-1202`) & operator (`1205-1206`) | `IsDimIndepBoundingFn`, `bootstrapOp` |
| Lemma `\label{bootstrap_mechanism}` (`main.tex:1209-1215`, proof `1217-1307`) | `bootstrap_mechanism` |
| Lemma `\label{log_roots}` (`main.tex:1325-1336`, proof `1337-1361`) | `nextLogRootCoeff`, `log_roots`, `logRootCoeff_le_four_mul` |
