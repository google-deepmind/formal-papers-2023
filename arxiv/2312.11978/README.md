# The Mystery of Carleson Frames (`arXiv:2312.11978`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Title**: *The mystery of Carleson frames*
- **Authors**: Ole Christensen, Marzieh Hasannasab, Friedrich Philipp, Diana Stoeva
- **Source**: [arXiv:2312.11978v1](https://arxiv.org/abs/2312.11978) (`main.tex`)
- **Publication**: *Applied and Computational Harmonic Analysis* (2024), DOI: [10.1016/j.acha.2024.101659](https://doi.org/10.1016/j.acha.2024.101659)
- **License**: CC0 1.0 Universal (`CC0-1.0`)
- **Lean Namespace**: `Papers.arxiv_2312_11978` (root umbrella: [`Papers/arxiv_2312_11978/`](Papers/arxiv_2312_11978/))

## Overview

This package formalizes every compiled definition, lemma, proposition, theorem, and example from *The mystery of Carleson frames* by Ole Christensen, Marzieh Hasannasab, Friedrich Philipp, and Diana Stoeva. All results are proved in Lean 4 under standard Lean axioms without new megatheorem axioms:

1. **Carleson condition & Carleson frames (Section 1)**:
   - The 1-based Carleson separation condition on $\mathbb{D}$ (`carlesonCondition`) and its equivalence with `Complex.IsUniformlySeparatedSeq`.
   - **Theorem `19408bf`** (`theorem_19408bf`): for any Carleson sequence $\{\lambda_k\}_{k=1}^\infty \subset \mathbb{D}$, orthonormal basis $\{e_k\}_{k=1}^\infty$ of a separable complex Hilbert space $\mathcal{H}$, bounded diagonal operator $T e_k = \lambda_k e_k$, and scalars $0 < C_1 \le |m_k| \le C_2 < \infty$, the orbit $\{T^k \varphi\}_{k=0}^\infty$ of $\varphi = \sum_{k=1}^\infty m_k \sqrt{1 - |\lambda_k|^2}\, e_k$ forms a Hilbert frame for $\mathcal{H}$.
   - **Proposition `1406a`** (`prop_1406a`, `prop_1406a_i`–`prop_1406a_iv`): Hayman–Newman radial ratio sufficiency and necessity for increasing positive sequences, boundary convergence $|\lambda_k| \to 1$, and invariance under finite index shifts.

2. **Subsampling, tail weaving, and counterexamples (Section 2)**:
   - **Theorem `19408b`** (`carlesonCondition_pow`, `theorem_19408b_i`–`theorem_19408b_iii`, `theorem_19408b`): when $\{|\lambda_k|\}_{k=1}^\infty$ is strictly increasing and satisfies the Carleson condition, $\{\lambda_k^N\}_{k=1}^\infty$ satisfies the Carleson condition for every $N \in \mathbb{N}_+$, $\{T^{Nk} \varphi\}_{k=0}^\infty$ is a frame for every $N \in \mathbb{N}_+$, and when $\lambda_1 \neq 0$, both $\{T^{Nk} \varphi\}_{k=K}^\infty$ ($K \in \mathbb{N}_0$) and $\{T^{j + Nk} \varphi\}_{k=0}^\infty$ ($j \in \{0, \dots, N-1\}$) are frames.
   - **Example 1** (`example_one_geometricSeq`, `example_one_carlesonFrame_of_gt_one`, `example_one_carlesonFrame`): $\lambda_k = 1 - \alpha^{-k}$ ($\alpha > 1$) satisfies all hypotheses of Theorem `19408b`.
   - **Example 2** (`alternatingPrependSeq`, `example_two_carleson_not_sq`, `example_two_witness`): prepending $\{q, -q\}$ to a Carleson sequence avoiding $\pm q$ preserves the Carleson condition while $\{\lambda_k^2\}_{k=1}^\infty$ fails it.
   - **Lemma `10918c` & Theorem `10918f`** (`lemma_10918c`, `theorem_10918f`, `theorem_10918f_weave_two`): for positive strictly increasing $\{\lambda_k\}_{k=1}^\infty$, $\sum_{k=0}^\infty \|T^{Nk}\varphi - T^{Nk + j_k}\varphi\|^2 < \infty$ for any selector $j_k \in \{0, \dots, N-1\}$, and replacing $\{T^{Nk}\varphi\}_{k \ge J}$ by $\{T^{Nk + j_k}\varphi\}_{k \ge J}$ preserves the frame property for sufficiently large $J$. The $J = 0$ weaving conjecture (`carlesonFrameWeavingConjecture`) is recorded as an explicit `Prop` hypothesis (`theorem_10918f_zero_of_weavingConjecture`).
   - **Example 3** (`example_three_gabor_subsampling`, `example_three_gaborLp_subsampling`, `example_three_gaborLp_subsampling_reindexed`, `example_three_indicator_Ico_witness`): Gabor frames on $L^2(\mathbb{R})$ fail to remain frames under sufficiently coarse translation or modulation subsampling ($Na > 1/b$ or $Nb > 1/a$).
   - **Example 4** (`example_four_arbitrary_parameters`, `example_four_calderon_inequality`, `example_four_bandLimited_wavelet_subsampling`, `example_four_bandLimited_witness`): wavelet frames exist for all $a > 1, b > 0$ and satisfy Calderón's admissibility inequality $bA \le \sum_{j \in \mathbb{Z}} |\widehat{\psi}(a^j \gamma)|^2 \le bB$ a.e., yet band-limited wavelet frames fail under sufficiently coarse dilation subsampling $a \mapsto a^N$.
   - **Proposition `81206b`** (`proposition_81206b`, `proposition_81206b_subset`, `proposition_81206b_nat`, `proposition_81206b_witness`): no frame in an infinite-dimensional Hilbert space retains the frame property on every infinite subsequence.

## Module Structure & Source Mapping

| Lean Module | Source Reference (`main.tex`) | Key Declarations (`Papers.arxiv_2312_11978`) |
| --- | --- | --- |
| [`Defs.lean`](Papers/arxiv_2312_11978/Defs.lean) | `\label{carleson}`, `917-922` | `carlesonCondition`, `carlesonDiagCLM`, `carlesonSeedVector`, `diagMultiplierCLE`, `carlesonFrameWeavingConjecture` |
| [`SeedOperator.lean`](Papers/arxiv_2312_11978/SeedOperator.lean) | `688-695`, `750-758` | `pow_apply_basis_of_eigen`, `surjective_pow_of_basis_eigen`, `hasSum_carlesonSeedVector`, `diagMultiplierCLE_carlesonSeedVector_unit`, `isHilbertFrame_pow_carlesonSeedVector_unit_of_isUniformlySeparatedSeq` |
| [`CarlesonSeq.lean`](Papers/arxiv_2312_11978/CarlesonSeq.lean) | Proposition `1406a` (`718-730`), Example 2 (`848-853`) | `prop_1406a_i`–`prop_1406a_iv`, `prop_1406a`, `alternatingPrependSeq`, `example_two_carleson_not_sq`, `example_two_witness` |
| [`CarlesonSubsampling.lean`](Papers/arxiv_2312_11978/CarlesonSubsampling.lean) | Theorem `19408bf` (`688-695`), Theorem `19408b` (`750-766`), Example 1 (`835`) | `theorem_19408bf`, `carlesonCondition_pow`, `theorem_19408b_i`–`theorem_19408b_iii`, `theorem_19408b`, `example_one_geometricSeq`, `example_one_carlesonFrame_of_gt_one`, `example_one_carlesonFrame` |
| [`TailWeaving.lean`](Papers/arxiv_2312_11978/TailWeaving.lean) | Lemma `10918c` (`870-876`), Theorem `10918f` (`889-894`), `911-922` | `lemma_10918c`, `theorem_10918f`, `theorem_10918f_weave_two`, `theorem_10918f_zero_of_weavingConjecture` |
| [`GaborWaveletSubseq.lean`](Papers/arxiv_2312_11978/GaborWaveletSubseq.lean) | Example 3 (`938-944`), Example 4 (`946-970`) | `gaborSystemLp_subsample_left`, `gaborSystemLp_subsample_right`, `example_three_gabor_subsampling`, `example_three_gaborLp_subsampling_reindexed`, `example_three_indicator_Ico_witness`, `waveletSystemLp_subsample`, `example_four_calderon_inequality`, `example_four_arbitrary_parameters`, `example_four_bandLimited_wavelet_subsampling`, `example_four_bandLimited_witness` |
| [`GeneralFrameSubseq.lean`](Papers/arxiv_2312_11978/GeneralFrameSubseq.lean) | Proposition `81206b` (`980-1029`) | `proposition_81206b`, `exists_strictMono_not_isHilbertFrame_iff_exists_infinite_subset`, `proposition_81206b_subset`, `proposition_81206b_nat`, `proposition_81206b_witness` |

Supporting paper-independent library modules added under `PaperLib/`:

- [`PaperLib/Analysis/Complex/BlochCarleson/CarlesonTail.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/Complex/BlochCarleson/CarlesonTail.lean): boundary accumulation, cofinite/index-shift stability, and power stability for uniformly separated sequences in $\mathbb{D}$.
- [`PaperLib/Analysis/InnerProductSpace/FrameOperator.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/InnerProductSpace/FrameOperator.lean): frame-bound monotonicity, canonical dual diagonal bounds, and surjective operator images of Hilbert frames.
- [`PaperLib/Analysis/WaveletMRA/CalderonInequality.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/WaveletMRA/CalderonInequality.lean): affine wavelet systems and Calderón's admissibility inequality in $L^2(\mathbb{R}, \mathbb{C})$.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** `Papers.arxiv_2312_11978.carlesonFrameWeavingConjecture` ([`Papers/arxiv_2312_11978/Defs.lean`](Papers/arxiv_2312_11978/Defs.lean)), formalizing the Section 2 tail-weaving conjecture (`main.tex:917-922`, $J = 0$ in Theorem `10918f`) as an explicit `Prop` hypothesis in `Papers.arxiv_2312_11978.theorem_10918f_zero_of_weavingConjecture`.

## Formalization Notes

None.

## Source & Attribution

- **Title**: *The mystery of Carleson frames*
- **Author(s)**: Ole Christensen, Marzieh Hasannasab, Friedrich Philipp, Diana Stoeva
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2312.11978 (`arXiv:2312.11978`); DOI: https://doi.org/10.1016/j.acha.2024.101659; Applied and Computational Harmonic Analysis (Rank #167)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
