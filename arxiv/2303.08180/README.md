# Transposed Poisson Structures on the Schrödinger Algebra in $(n+1)$-Dimensional Space-Time

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yang Yang, Xiaomin Tang, and Abror Khudoyberdiyev,
*Transposed Poisson structures on Schrödinger algebra in $(n+1)$-dimensional space-time*.

## Formalization Notes

This document records mathematical statement discrepancies identified while formalizing
`main.tex` (`arXiv:2303.08180`, dated `2023-03-02`).

### 1. Typographical misprint in the displayed Hom-Jacobi identity

- **Source location**: Section 3, unnumbered `Definition` of a $\mathrm{Hom}$-Lie structure
  (`main.tex`, lines 837–843), followed by lines 846–848 citing
  `\eqref{dern=2}` and Filippov's theorem (`[fil1, Theorem 1]`).
- **Note**: The displayed condition defining a $\mathrm{Hom}$-Lie structure
  $(\mathcal{L}, [\cdot, \cdot], \varphi)$ is printed as
  $$[\varphi(x), [y, z]] + [\varphi(y), [z, y]] + [\varphi(z), [x, y]] = 0,$$
  with $[z, y]$ in the middle summand rather than the standard cyclic bracket $[z, x]$:
  $$[\varphi(x), [y, z]] + [\varphi(y), [z, x]] + [\varphi(z), [x, y]] = 0.$$
  Under the literal $[z, y]$ equation, even the identity endomorphism $\mathrm{id}_{\mathcal{S}_2}$
  — and, more generally, every $\frac{1}{2}$-derivation $\varphi = \theta\,\mathrm{id}_{\mathcal{S}_2}
  + \beta\,\Re$ from `\eqref{dern=2}` with $\theta \neq 0$ — fails the condition on a Lie algebra,
  contradicting the claim on lines 846–848 linking `\eqref{dern=2}` and Filippov's theorem.
  (The specific map $\Re$ happens to satisfy both equations because
  $\mathrm{im}(\Re) \subseteq \mathbb{C}z \subseteq Z(\mathcal{S}_2)$.)
- **Lean counterexample**: In `Papers/arxiv_2303_08180/MainResults.lean`,
  `Papers.arxiv_2303_08180.LiteralLine841HomLieCondition` formalizes the literal printed equation,
  and `Papers.arxiv_2303_08180.not_literalLine841HomLieCondition_smul_id_add_reMap` (together
  with `Papers.arxiv_2303_08180.not_literalLine841HomLieCondition_id`) proves on the genuine
  $9$-dimensional complex Schrödinger Lie algebra `Schrodinger 2 ℂ` that for every $\theta \neq 0$
  and $\beta \in \mathbb{C}$, the map $\theta\,\mathrm{id} + \beta\,\Re$ is a
  $\frac{1}{2}$-derivation (`IsDeltaDerivation (2⁻¹)`) and satisfies the standard Hom-Jacobi
  identity (`LieAlgebra.IsHomLieStructure`), yet fails `LiteralLine841HomLieCondition` at
  $(0, e, f)$, where $[\varphi(0), [e, f]] + [\varphi(e), [f, e]] + [\varphi(f), [0, e]] = [\theta e, -h] = 2\theta e \neq 0$.
- **Amended formalization**: Using the cyclic Hom-Jacobi identity `LieAlgebra.IsHomLieStructure`
  (in `PaperLib/Algebra/TransposedPoisson/LieStructure.lean`), Filippov's theorem
  (`LieAlgebra.IsDeltaDerivation.isHomLieStructure`) holds for every $\delta$-derivation with
  $\delta \notin \{0, 1\}$, every $\theta\,\mathrm{id} + \beta\,\Re$ satisfies
  `IsHomLieStructure`, and `Papers.arxiv_2303_08180.reMap ℂ` yields a nontrivial Hom-Lie
  structure (`Papers.arxiv_2303_08180.exists_isNontrivialHomLieStructure_schrodinger_two_complex`
  and `Papers.arxiv_2303_08180.exists_isNontrivialHomLieStructure_schrodinger_two_of_filippov`).

## Source & Attribution

- **Title**: Transposed Poisson structures on Schrödinger algebra in $(n+1)$-dimensional space-time
- **Authors**: Yang Yang, Xiaomin Tang, and Abror Khudoyberdiyev
- **Copyright**: Copyright © 2023 the authors (retained under CC BY 4.0).
- **Source**: `arXiv:2303.08180v1` (2023-03-02), <https://arxiv.org/abs/2303.08180>
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  <https://creativecommons.org/licenses/by/4.0/> (legal code:
  <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Disclaimer of Warranties**: The source work and this adapted formalization are provided without
  warranties of any kind, as set forth in Section 5 of the CC BY 4.0 license
  (<https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2303_08180/`,
  `Papers/arxiv_2303_08180/*.lean`, and `README.md`) is an AI-generated adaptation
  translating and formalizing the mathematical definitions, lemmas, theorems, and proofs of the
  source preprint into Lean 4.
- **Non-Endorsement Notice**: No endorsement by or affiliation with the original authors or
  copyright holders is implied.

## Mathematical Scope & Verification Summary

- **Carriers**: The $(2n+1)$-dimensional Heisenberg Lie algebra $\mathfrak{h}_n$ is imported from
  `PaperLib.Algebra.Lie.Heisenberg.Basic` (`LieAlgebra.Heisenberg`, realized as a Lie subalgebra
  of $(1 + n + 1) \times (1 + n + 1)$ matrices and proved isomorphic to `TauCeti.heisenberg` at
  $n = 1$), and the Schrödinger Lie algebra $\mathcal{S}_n$ is realized canonically as the
  semidirect sum $\mathfrak{h}_n \rtimes (\mathfrak{sl}_2 \oplus \mathfrak{so}_n)$ via
  `LieAlgebra.SemiDirectSum` (`Papers.arxiv_2303_08180.Schrodinger`).
- **Repaired source misprint**: The displayed Hom-Jacobi identity at line 841 of the source TeX
  contains a typographical misprint (`[z, y]` for `[z, x]`); the formalization uses the standard
  cyclic Hom-Jacobi identity and verifies the counterexample to the literal misprint in
  `## Formalization Notes`.

## Modules

- `Papers.arxiv-2303.08180`: public entry module re-exporting all package modules.
- `Papers.arxiv-2303.08180.Heisenberg`: canonical `PaperLib` Heisenberg carrier
  (`LieAlgebra.Heisenberg`) and `sl₂ × soₙ` derivation action `schrodingerAction`.
- `Papers.arxiv-2303.08180.Schrodinger`: semidirect-sum Schrödinger Lie algebra `Schrodinger n R`,
  generators `eEl`..`sEl`, complete bracket table, `n = 1, 2` specializations, and coordinate
  functionals `eCoeff`..`sCoeff`.
- `Papers.arxiv-2303.08180.Grading`: canonical basis `schrodingerBasis`, dimension
  `finrank_schrodinger`, `ZMod 2`-grading `schrodingerGrading`, finite generation, and `reMap`.
- `Papers.arxiv-2303.08180.EvenHalfDeriv`: classification of even-degree `1/2`-derivations
  (`n = 1`, `n = 2`, and `n ≥ 3`).
- `Papers.arxiv-2303.08180.OddHalfDeriv`: vanishing of odd-degree `1/2`-derivations (`n ≥ 1`).
- `Papers.arxiv-2303.08180.MainResults`: unified `1/2`-derivation classification, transposed Poisson
  classification and uniqueness up to isomorphism, Hom-Lie corollary, and `n = 1, 2, 3` sanity
  checks over `ℂ`.

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration(s) | Module |
|:--- |:--- |:--- |
| Def. `\ref{d1}` ($\mathcal{S}_n$), Rmk. `\ref{rmk1}`, `\ref{rmk2}` | `Papers.arxiv_2303_08180.Schrodinger`, `schrodingerBasis`, `lie_*`, `sEl_fin_one_eq_zero`, `lie_sEl_zero_one_*` | `Papers/arxiv_2303_08180/{Schrodinger,Grading}.lean` |
| Lemma `\ref{grad111}` ($\mathbb{Z}_2$-grading) | `Papers.arxiv_2303_08180.schrodingerGrading`, `instGradedLieAlgebraSchrodingerGrading`, `lieSpan_schrodingerBasis_eq_top` | `Papers/arxiv_2303_08180/Grading.lean` |
| Def. `\ref{d2}`, `\ref{d2222}` (transposed Poisson) | `LieAlgebra.IsTransposedPoissonMul`, `LieAlgebra.IsTransposedPoissonAlgebra`, `LieAlgebra.TransposedPoissonEquiv` | `PaperLib/Algebra/TransposedPoisson/LieStructure.lean` |
| Def. `\ref{d3}` ($\frac{1}{2}$-derivations) | `LieAlgebra.IsDeltaDerivation`, `LieAlgebra.IsHomogeneousDeltaDerivation` | `PaperLib/Algebra/Lie/DeltaDerivation/{Basic,Graded}.lean` |
| Lemma `\ref{l01}` (graded decomposition) | `LieAlgebra.isInternal_homogeneousDeltaDerivationSubmodule`, `IsDeltaDerivation.exists_even_odd_decomp` | `PaperLib/Algebra/Lie/DeltaDerivation/Graded.lean` |
| Lemma `\ref{l1}` ($l_z$ is a $\frac{1}{2}$-derivation) | `LieAlgebra.IsTransposedPoissonMul.isDeltaDerivation_mulLeft` | `PaperLib/Algebra/TransposedPoisson/LieStructure.lean` |
| Lemma `\ref{t1}` (rigidity from trivial $\frac{1}{2}$-derivations) | `LieAlgebra.IsTransposedPoissonMul.eq_zero_of_nonabelian_of_forall_isDeltaDerivation_eq_smul_id` | `PaperLib/Algebra/TransposedPoisson/LieStructure.lean` |
| Def. `\eqref{ders2}` ($\Re$ on $\mathcal{S}_2$) | `Papers.arxiv_2303_08180.reMap`, `isDeltaDerivation_reMap` | `Papers/arxiv_2303_08180/Grading.lean` |
| Lemma `\ref{12}` (even $\frac{1}{2}$-derivations, $n \ge 3$) | `Papers.arxiv_2303_08180.even_halfDeriv_eq_smul_id_of_three_le`, `even_halfDeriv_eq_smul_id_of_three_le_of_maps` | `Papers/arxiv_2303_08180/EvenHalfDeriv.lean` |
| Lemma `\ref{13}` (odd $\frac{1}{2}$-derivations, $n \ge 3$) | `Papers.arxiv_2303_08180.odd_halfDeriv_eq_zero`, `odd_halfDeriv_eq_zero_of_three_le`, `odd_halfDeriv_eq_zero_of_maps` | `Papers/arxiv_2303_08180/OddHalfDeriv.lean` |
| Lemma `\ref{lma3}` ($n \neq 2$ $\frac{1}{2}$-derivations) | `Papers.arxiv_2303_08180.halfDeriv_eq_smul_id_of_ne_two`, `isDeltaDerivation_of_ne_two_iff` | `Papers/arxiv_2303_08180/MainResults.lean` |
| Lemma `\ref{lmtang}` ($n = 2$ $\frac{1}{2}$-derivations) | `Papers.arxiv_2303_08180.isDeltaDerivation_fin_two_iff`, `isDeltaDerivation_fin_two_iff_coords` | `Papers/arxiv_2303_08180/MainResults.lean` |
| Theorem `\ref{th}` ($\triangle(\mathcal{S}_n)$ & dimensions) | `Papers.arxiv_2303_08180.halfDeriv_classification`, `finrank_halfDerivSubmodule` | `Papers/arxiv_2303_08180/MainResults.lean` |
| Main Theorem (lines 826–830, transposed Poisson on $\mathcal{S}_n$) | `Papers.arxiv_2303_08180.main_transposedPoisson_classification_complex`, `canonicalTransposedMul`, `isTransposedPoissonAlgebra_fin_two_iff_exists_equiv_complex` | `Papers/arxiv_2303_08180/MainResults.lean` |
| Hom-Lie Def. (line 837, repaired) & Filippov's Theorem | `LieAlgebra.IsHomLieStructure`, `LieAlgebra.IsDeltaDerivation.isHomLieStructure` | `PaperLib/Algebra/TransposedPoisson/LieStructure.lean` |
| Hom-Lie Corollary (line 851) | `Papers.arxiv_2303_08180.exists_isNontrivialHomLieStructure_schrodinger_two_of_filippov`, `exists_isNontrivialHomLieStructure_schrodinger_two_complex` | `Papers/arxiv_2303_08180/MainResults.lean` |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2303_08180'
```
