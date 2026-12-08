# Asymptotically Equicontinuous Sequences of Operators and a Banach–Steinhaus Type Theorem

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Javad Mashreghi and Thomas Ransford, *Asymptotically equicontinuous sequences of operators and a Banach–Steinhaus type theorem* (`arXiv:2302.06722v1`, staged version `arXiv:2302.06722v1`).

## Source & Attribution

- **Title**: *Asymptotically equicontinuous sequences of operators and a Banach-Steinhaus type theorem*
- **Author(s)**: Javad Mashreghi, Thomas Ransford
- **Copyright**: Copyright © 2023 Javad Mashreghi, Thomas Ransford (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.06722 (`arXiv:2302.06722v1`, `arXiv:2302.06722v1`); arXiv math.FA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, propositions, lemmas, theorems, corollaries, and separating examples from `main.tex` (`arXiv:2302.06722v1`) are formalized and proved in full generality. One minor intermediate claim in Example 1.5 (`T_n(U) = \mathbb{R}` for *all* $n$ rather than *some* $n$) is formalized with both a compiling counterexample and a sharp repair; see `## Formalization Notes` below.

## Formalization Notes

1. **Image of a weak-$*$ $0$-neighborhood under coordinate functionals in Example 1.5 (`main.tex:165–169`, , `arXiv:2302.06722v1`)**:
   - **Compiled statement**: For $X = \ell^2$, $Y = \mathbb{R}$, and $T_n = \pi_n$ (the $n$-th coordinate functional), the text states that if $U$ is any weak-$*$ $0$-neighborhood in $\ell^2$, then $U$ contains a non-zero subspace of $\ell^2$, and concludes that $T_n(U) = \mathbb{R}$ for *all* $n$.
   - **Counterexample**: While every weak-$*$ $0$-neighborhood $U$ in $(\ell^2)^* \cong \ell^2$ does contain a non-zero linear subspace $W$ (`Papers.arxiv_2302_06722.weakStarLp2_nhds_contains_nonzero_submodule`), the equality $T_n(U) = \mathbb{R}$ need not hold for every $n$: for the weak-$*$ $0$-neighborhood $U_0 = \{ \varphi \in (\ell^2)^* : |\varphi(e_0)| < 1 \}$ containing the non-zero subspace $\{ \varphi : \varphi(e_0) = 0 \}$, one has $T_0(U_0) = (-1, 1) \neq \mathbb{R}$. This is formalized under standard Lean axioms in `Papers.arxiv_2302_06722.erratum_weakStarLp2_nhds_image_eq_Ioo`, `Papers.arxiv_2302_06722.erratum_weakStarLp2_nhds_not_forall_image_univ`, and `Papers.arxiv_2302_06722.not_forall_weakStarLp2_nhds_forall_image_univ`.
   - **Sharp repair and downstream conclusion**: Choosing any non-zero $w \in W$ yields an index $n \in \mathbb{N}$ with $w(e_n) \neq 0$, whence $T_n(U) \supseteq T_n(\mathbb{R} w) = \mathbb{R}$ (`Papers.arxiv_2302_06722.weakStarLp2_nhds_exists_image_univ`). This sharp existential statement already suffices to show that $(T_n)$ is not weak-$*$ equicontinuous (`Papers.arxiv_2302_06722.not_equicontinuous_weakStarLp2Coord`, `Papers.arxiv_2302_06722.not_equicontinuous_weakStarLp2Coord_weakDual`, and `Papers.arxiv_2302_06722.weakStarLp2Coord_counterexample`).

## Module Map

- `Papers/arxiv_2302_06722/`: top-level umbrella module exporting the formalization under `Papers.arxiv_2302_06722`.
- `Papers/arxiv_2302_06722/AsymptoticEquicontinuity.lean`: sequential and directed-net set lower limits (`liminfSeq`, `liminfNet`), sequential and net asymptotic equicontinuity (`IsAsymptoticallyEquicontinuousSeq`, `IsAsymptoticallyEquicontinuousNet`), equicontinuity and Banach-space equivalences, the addition lemma, the main Banach–Steinhaus convergence theorems on topological vector spaces, and an unconditional non-degenerate joint witness (`witness_asymptoticEquicontinuousSeq_and_net`).
- `Papers/arxiv_2302_06722/NormAndWeakBanachSteinhaus.lean`: norm Banach–Steinhaus dense-convergence theorem (`tendsto_iff_tendsto_dense_and_bddAbove_norm`), weak-topology dense-convergence corollary (`tendsto_weakSpace_iff_tendsto_dense_and_bddAbove_norm`) via weak-vs-norm closure of linear spans (`dense_span_of_dense_weakSpace`), weak-$*$ equicontinuous dense convergence (`tendsto_weakDual_of_dense_of_isEquicontinuousAtZero`, `tendsto_weakDual_of_dense_of_equicontinuous`), and an unconditional non-degenerate joint witness (`witness_normAndWeakBanachSteinhaus`).
- `Papers/arxiv_2302_06722/IncompleteCounterexample.lean`: separating example on the incomplete sup-norm space $c_{00}$ (`c00Submodule`, `c00Real`, `not_completeSpace_c00Real`, `incompleteOperators`, `incompleteOperators_counterexample`).
- `Papers/arxiv_2302_06722/WeakStarCounterexamples.lean`: separating examples on the weak-$*$ dual of $\ell^1$ (`WeakDual ℝ (lp (fun _ : ℕ ↦ ℝ) 1)`) and the weak-$*$ topology on $\ell^2$ (`WeakDual ℝ (lp (fun _ : ℕ ↦ ℝ) 2)`), including the counterexample (`erratum_weakStarLp2_nhds_not_forall_image_univ`, `not_forall_weakStarLp2_nhds_forall_image_univ`), sharp repair (`weakStarLp2_nhds_exists_image_univ`), and summary separation theorem (`weakStarLp2Coord_counterexample`) for Example 1.5.
- `Papers/arxiv_2302_06722/Counterexamples.lean`: re-export umbrella for `IncompleteCounterexample` and `WeakStarCounterexamples`.
- `PaperLib/Analysis/LocallyConvex/AsymptoticEquicontinuity.lean`: reusable filter-based theory of equicontinuity at zero and asymptotic equicontinuity on topological additive groups, topological vector spaces, weak-$*$ dual spaces, and Banach spaces.

## Source Correspondence

| Source item (`main.tex`) | Lean declaration (`Papers.arxiv_2302_06722`) |
| :--- | :--- |
| Theorem 1.1 (, lines 75–83) & lines 91–92 | `tendsto_iff_tendsto_dense_and_bddAbove_norm`, `tendsto_iff_tendsto_dense_and_bddAbove_norm_one_based` |
| Example 1.2 (, lines 97–105) & lines 217–220 | `c00Submodule`, `c00Real`, `not_completeSpace_c00Real`, `c00BasisVec`, `c00CoordFunctional`, `incompleteOperators`, `norm_incompleteOperators`, `incompleteOperators_eventually_zero`, `incompleteOperators_tendsto_zero`, `not_bddAbove_norm_incompleteOperators`, `incompleteOperators_asymptotic_not_equicontinuous`, `incompleteOperators_counterexample` |
| Corollary 1.3 (, lines 109–131) | `dense_span_of_dense_weakSpace`, `bddAbove_norm_of_forall_tendsto_weakSpace`, `tendsto_weakSpace_iff_tendsto_dense_and_bddAbove_norm`, `tendsto_weakSpace_iff_tendsto_dense_and_bddAbove_norm_one_based` |
| Example 1.4 (, lines 139–151) | `toWeakDualLp1`, `weakStarLp1Coord`, `lpInftyCoordFunctional`, `norm_lpInftyCoordFunctional`, `ciSup_norm_lpInftyCoordFunctional`, `strongDualLp1Coord`, `norm_strongDualLp1Coord`, `ciSup_norm_strongDualLp1Coord`, `c0InWeakDualLp1`, `dense_c0InWeakDualLp1`, `weakStarLp1Coord_tendsto_zero_on_c0`, `weakStarLp1Coord_counterexample` |
| Weak-$*$ equicontinuous remark (lines 155–158) | `tendsto_weakDual_of_dense_of_isEquicontinuousAtZero`, `tendsto_weakDual_of_dense_of_equicontinuous` |
| Example 1.5 (, lines 159–171) | `toWeakDualLp2`, `weakStarLp2Coord`, `weakStarLp2Coord_tendsto_zero`, `erratum_weakStarLp2_nhds_image_eq_Ioo`, `erratum_weakStarLp2_nhds_not_forall_image_univ`, `not_forall_weakStarLp2_nhds_forall_image_univ`, `weakStarLp2_nhds_contains_nonzero_submodule`, `weakStarLp2_nhds_exists_image_univ`, `weakDualRealEquiv`, `not_equicontinuous_weakStarLp2Coord`, `not_equicontinuous_weakStarLp2Coord_weakDual`, `weakStarLp2Coord_counterexample` |
| Definition 2.1 (lines 189–203) | `liminfSeq`, `IsAsymptoticallyEquicontinuousSeq`, `isAsymptoticallyEquicontinuousSeq_iff_nhds` |
| Lines 205–215 | `isAsymptoticallyEquicontinuousSeq_of_equicontinuous`, `IsAsymptoticallyEquicontinuousSeq.pointwise_bddAbove_norm`, `isAsymptoticallyEquicontinuousSeq_iff_bddAbove_norm`, `isAsymptoticallyEquicontinuousSeq_iff_equicontinuous` |
| Theorem 2.2 (, lines 224–234) | `tendsto_iff_tendsto_dense_and_isAsymptoticallyEquicontinuousSeq`, `tendsto_iff_tendsto_dense_and_isAsymptoticallyEquicontinuousSeq_one_based` |
| Lemma 2.3 (, lines 238–254) | `IsAsymptoticallyEquicontinuousSeq.add` |
| Definition 3.1 (lines 305–315) | `liminfNet`, `IsAsymptoticallyEquicontinuousNet`, `isAsymptoticallyEquicontinuousNet_iff_nhds` |
| Lemma 3.2 (lines 319–322) | `IsAsymptoticallyEquicontinuousNet.add` |
| Theorem 3.3 (lines 324–335) | `tendsto_iff_tendsto_dense_and_isAsymptoticallyEquicontinuousNet` |
