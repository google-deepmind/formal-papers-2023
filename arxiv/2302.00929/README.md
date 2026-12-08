# A Hook Formula for Eigenvalues of the $k$-Point Fixing Graph (`arXiv:2302.00929v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Mahdi Ebrahimi**, *"A hook formula for eigenvalues of $k$-point fixing
graph"*, `arXiv:2302.00929v1` (`main.tex`).

## Scope

Every compiled definition, lemma, theorem, and corollary in `arXiv:2302.00929v1` is formalized
inside `namespace Papers.arxiv_2302_00929` (exported via `Papers/arxiv_2302_00929/`) on
canonical shared `Mathlib`, `TauCeti`, and `PaperLib` carriers, with zero `sorry`s and zero
megatheorem axioms.

- All cited prerequisites — including Zieschang's normal Cayley spectrum,
  one-step and iterated symmetric-group branching, the
  Frame–Robinson–Thrall straight hook-length formula, Naruse's skew hook-length
  formula (, bridged from `PaperLib.Combinatorics.Young.SkewHookLength`),
  Renteln's alternating skew-tableau formula, and the Renteln / Ku–Wong
  least-eigenvalue theorem for the derangement graph — are proved under standard Lean
  axioms.
- One parity-sign refinement $(-1)^{n - k - 1}$ in Corollary 1.5(c) (, line 119)
  is documented with compiling witnesses (`(n, k) = (3, 0)` and `(n, k) = (4, 1)`) under
  `## Formalization Notes` below.

## Formalization Notes

- **Parity sign factor $(-1)^{n - k - 1}$ in Corollary 1.5(c) (`main.tex:119`, `arXiv:2302.00929v1`)**:
  Under the standing hypothesis $0 \le k < n$ (`main.tex:112`), line 119 displays
  $\eta_{(1^n)}(k) = -(n - k - 1)\binom{n}{k}$. For the sign character $\chi^{(1^n)} = \mathrm{sgn}$,
  restricting to the $n - k$ non-fixed points gives
  $$\eta_{(1^n)}(k) = \binom{n}{k} \sum_{\tau \in D_{n - k}} \mathrm{sgn}(\tau) = (-1)^{n - k - 1}(n - k - 1)\binom{n}{k},$$
  since $\sum_{\tau \in D_m} \mathrm{sgn}(\tau) = \det(J_m - I_m) = (-1)^{m - 1}(m - 1)$ for
  $m \ge 1$. When $n - k$ is even (as in part (d), where $n - k \in \{2, 4\}$, so part (d) holds as
  stated), $(-1)^{n - k - 1} = -1$; when $n - k$ is odd, $(-1)^{n - k - 1} = +1$.
  - **Counterexamples**: `Papers.arxiv_2302_00929.baund_c_parity_counterexample` proves under
    standard Lean axioms that $\eta_{(1^3)}(0) = 2 \ne -(3 - 0 - 1)\binom{3}{0} = -2$ (where
    $0 \le k < n$) and $\eta_{(1^4)}(1) = 8 \ne -(4 - 1 - 1)\binom{4}{1} = -8$ (where $1 \le k$ and
    $k + 1 < n$).
  - **Repaired identity & downstream results**: `Papers.arxiv_2302_00929.pointFixingEigenval_ones`
    proves $\eta_{(1^n)}(k) = (-1)^{n - k - 1}(n - k - 1)\binom{n}{k}$ for all $k < n$, and
    `Papers.arxiv_2302_00929.pointFixingEigenval_ones_eq_neg_div_of_sub_two_or_four` and
    `Papers.arxiv_2302_00929.isLeast_spectrumMultiset_pointFixingGraph_of_sub_two_or_four` verify
    Corollary 1.5(d) in full.

## Source & Attribution

- **Title**: *A hook formula for eigenvalues of k-point fixing graph*
- **Author(s)**: Mahdi Ebrahimi
- **Copyright**: Copyright © 2023 Mahdi Ebrahimi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.00929 (`arXiv:2302.00929v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module & Theorem Map

| Module | Source Reference (`main.tex`) | Key Declarations (`namespace Papers.arxiv_2302_00929`) |
| :--- | :--- | :--- |
| `PointFixingGraph.lean` | Sec. 1 (lines 41–70, 99–100), Theorem 1.1 | `arrangementGraph`, `isRegularOfDegree_arrangementGraph`, `pointFixingGraph`, `pointFixingGraphIsoArrangement`, `pointFixingGraph_sub_two_eq_transpositionGraph`, `normalCayley_spectrumMultiset`, `normalCayley_eigenvalueMultiplicity`, `mem_spectrumMultiset_normalCayley_iff_exists_isIrreducible`, `pointFixingEigenval`, `spectrumMultiset_pointFixingGraph`, `eigenvalueMultiplicity_pointFixingGraph`, `exists_int_eq_of_mem_spectrumMultiset_pointFixingGraph` |
| `SkewBranching.lean` | Sec. 2 (lines 128–170), Lemmas 2.1–2.3 | `card_skewStandardYoungTableau_eq_sum_corners`, `spechtChar_finCastSuccHom_eq_sum_corners`, `spechtChar_embedOfEmbedding_eq_sum_filter`, `standardCount_ofPartition_eq_sum_skew_mul`, `nonempty_iso_res_spechtModuleℂ_embedOfEmbedding`, `finrank_spechtModuleℂ_eq_factorial_div_prod_hookLength` |
| `SkewNaruseBridge.lean` | Sec. 1 (lines 76–82), Sec. 2 Lemma 2.4 | `skewStandardYoungTableauEquivSkewSYT`, `excitedDiagrams_of_not_le`, `card_skewStandardYoungTableau_eq_naruse_div`, `excitedDiagrams_eq_singleton_of_notMem_one_one`, `excitedDiagrams_horizontal_one`, `excitedDiagrams_horizontal_two`, `sum_prod_excitedDiagrams_horizontal_two` |
| `DerangementReduction.lean` | Sec. 2 Lemma 2.6, Sec. 3 (lines 221–225) | `sum_spechtChar_embedOfEmbedding`, `sum_derangements_spechtChar`, `pointFixingEigenval_zero_eq_renteln`, `sum_rencontres_spechtChar_eq_choose_mul`, `pointFixingEigenval_eq_choose_mul_sum_skew` |
| `MainTheorem.lean` | Sec. 1 & Sec. 3: Lemma 3.1, Theorem 1.2, Lemma 3.2, Corollary 1.4 | `pointFixingEigenval_zero_eq_excited_sum`, `pointFixingEigenval_eq_excited_hook_formula`, `spectrumMultiset_pointFixingGraph_eq_hook_formula`, `spectrumMultiset_pointFixingGraph_eq_excited_hook_formula`, `eigenvalueMultiplicity_pointFixingGraph_eq_hook_formula`, `eigenvalueMultiplicity_pointFixingGraph_eq_excited_hook_formula`, `choose_eq_sum_excited_hook_div_prod_hookLength`, `pointFixingEigenval_sub_two_eq_hook_pairs`, `eigenvalueMultiplicity_transpositionGraph_eq_hook_pairs` |
| `SpectralBounds.lean` | Sec. 1 & Sec. 3: Lemma 2.7, $M_k(\lambda)$, Corollary 1.5 ( (a)–(d)) | `isLeast_spectrumMultiset_pointFixingGraph_zero`, `maxSubDerangementEigenval`, `abs_pointFixingEigenval_le_choose_mul_maxSubDerangementEigenval`, `pointFixingEigenval_mem_Icc`, `mem_Icc_of_mem_spectrumMultiset_pointFixingGraph`, `pointFixingEigenval_indiscrete`, `pointFixingEigenval_ones`, `baund_c_parity_counterexample`, `isLeast_spectrumMultiset_pointFixingGraph_of_sub_two_or_four` |
| `HookPartition.lean` | Sec. 1 & Sec. 3: Corollary 1.5 ( (e)) | `pointFixingEigenval_hookPartition` (on `Nat.Partition.hookPartition`), `intended_domain_f41_and_f51_witness` |

### Shared `PaperLib` Prerequisites Added / Used

- `PaperLib.Combinatorics.SpectralGraph.DerangementSpectrum` (added): exact signed derangement sum
  $\sum_{\sigma \in D_n} \mathrm{sgn}(\sigma) = (-1)^{n-1}(n - 1)$ and an elementary proof of the
  Renteln / Ku–Wong extremal-eigenvalue theorem for the derangement graph under standard Lean
  axioms.
- `PaperLib.Combinatorics.Young.SkewExcited` and
  `PaperLib.Combinatorics.Young.SkewHookLength` (reused): excited diagrams
  `YoungDiagram.excitedDiagrams` and Naruse's skew hook-length formula under standard Lean axioms.
