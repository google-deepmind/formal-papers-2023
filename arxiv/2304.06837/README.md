# Independence of Essential Sets in Finite Implication Bases (`arXiv:2304.06837v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Source: Todd Bichoupan, *Independence of Essential Sets in Finite Implication Bases*, `arXiv:2304.06837v2` (2023-04-13), `main.tex`.

### Note

None. Every compiled theorem, lemma, and corollary in `main.tex` (`\label{QuasInc}`, and `\label{OptRight}`) is formalizable verbatim and holds unconditionally on arbitrary finite ground types under standard Lean axioms.

### Formalization Notes

1. **Multiplicity of $\emptyset$-premise implications in the proof of Corollary `\label{OptRight}` (`main.tex:95`)**:
   The corollary statement asserts that for any optimal basis $\Sigma$ of a finite closure system $\langle X, \phi \rangle$ and any essential set $E$, the sum $s = |B_1| + \dots + |B_n|$ of conclusion cardinalities over all implications $(A_i \to B_i) \in \Sigma$ with $\phi(A_i) = E$ is independent of $\Sigma$. That statement holds unconditionally (`optRight` and `optRight_sum_fin` in `Papers/arxiv_2304_06837/OptimalBases.lean`).

   In the proof prose (`main.tex:95`), the text pairs all implications $A_1 \to B_1, \dots, A_n \to B_n$ of $\Sigma$ having $\phi(A_i) = E$ one-to-one with $A_1' \to B_1', \dots, A_n' \to B_n'$ in another optimal basis $\Sigma'$ sharing the same saturations $\sigma(A_i') = \sigma(A_i)$. When $\emptyset$ is not closed in $\langle X, \phi \rangle$, $\emptyset$ is automatically quasi-closed and critical, so $E = \phi(\emptyset)$ is essential and optimal bases may split an implication $\emptyset \to B$ into multiple rules with premise $\emptyset$ without altering total size. On $X = \mathrm{Fin}\,2$ with closed family $F = \{X\}$ (`nonEmptyClosureFin2`), both $\Gamma_1 = \{\emptyset \to X\}$ and $\Gamma_2 = \{\emptyset \to \{0\}, \emptyset \to \{1\}\}$ are optimal bases of total size $2$: their $X$-slices have different cardinalities ($1 \neq 2$), while both have right-side cardinality sum $2$ (`nonEmptyOptBase_fin2_slice_diff_ncard_same_rightSize`). The Lean proof establishes left-side sum invariance directly across optimal bases (`leftSize_implicationSlice_eq_of_isOptimalBasis`) and completes `\label{OptRight}` via `\label{MixBasis}` without assuming equal rule counts $n$.

2. **Bibliography entry for Wild (1994) (`main.tex:95`)**:
   The proof of Corollary `\label{OptRight}` cites `\cite[Theorem 5 (c)]{Wild94}`, which is not listed in the bibliography of `main.tex` (lines 98–106). The needed minimal-premise characterization at critical sets (`IsOptimalBasis.exists_min_premise_of_isCritical`, proved via `Set.IsLeftOptimumBase.exists_min_premise_of_isPseudoClosed` in `PaperLib.Order.ImplicationalBase.Optimality`) is established directly under standard Lean axioms.

## Source & Attribution

- **Title**: *Independence of Essential Sets in Finite Implication Bases*
- **Author(s)**: Todd Bichoupan
- **Copyright**: Copyright © 2023 Todd Bichoupan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.06837 (`arXiv:2304.06837v2`, dated 2023-04-13); arXiv math.LO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, background statements, lemmas, theorems, and corollaries from `main.tex` (`arXiv:2304.06837v2`) are formalized in full without `sorry`.

All declarations live strictly inside `namespace Papers.arxiv_2304_06837` and build directly on Mathlib's `ClosureOperator (Set X)` (`Mathlib.Order.Closure`) and the shared closure-system and implicational-base library (`PaperLib.Order.ImplicationalBase.{Defs, ClosureSystem, Optimality}`).

## Module Inventory

| Module | Source Correspondence (`main.tex`) | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2304_06837/` | Full paper (`arXiv:2304.06837v2`) | Re-exports all three submodules |
| `Papers/arxiv_2304_06837/ClosureAndQuasiClosed.lean` | Lines 39–53 (setup, quasi-closed/critical/essential sets, saturation, Guigues–Duquenne) | `closedSets`, `closureOperatorEquivClosureSystem`, `Obeys`, `IsBasisFor`, `IsQuasiClosedByInter`, `isQuasiClosedByInter_iff_isQuasiClosed`, `essentialSets`, `saturationOp`, `IsCritical`, `guiguesDuquenne_criticalClosureBase`, `guiguesDuquenne_basis_covers_critical` |
| `Papers/arxiv_2304_06837/QuasiClosedBases.lean` | Lemma `\label{QuasInc}`, Lemma `\label{QuasBasis}`, Theorem `\label{MixBasis}` (lines 55–87) | `quasInc`, `quasInc_isQuasiClosed`, `quasBasis`, `quasBasis_isBasisFor`, `mixBasis`, `mixBasis_fin`, `replaceEssentialClass_isBasisFor` |
| `Papers/arxiv_2304_06837/OptimalBases.lean` | Corollary `\label{OptRight}` (lines 88–97) & finite witnesses | `basisSize`, `basisRightSize`, `IsOptimalBasis`, `implicationSlice`, `leftSize_implicationSlice_eq_of_isOptimalBasis`, `optRight`, `optRight_sum_fin`, `quasInc_witness_fin3`, `quasBasis_witness_fin3`, `mixBasis_fin_witness_fin3`, `optRight_chainOptimumBaseFin3`, `nonEmptyOptBase_fin2_slice_diff_ncard_same_rightSize` |

## Verification

Build and check the complete formalization from the repository root with:

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2304_06837'
```
