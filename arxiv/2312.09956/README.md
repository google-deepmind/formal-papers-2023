# Formalization of `arXiv:2312.09956`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, cryptanalytic invariants, twist-index
properties, statistical features, and feedforward neural network architecture in *An artificial
neural network approach to finding the key length of the Vigenère cipher* by Christian Millichap
and Yeeka Yau (`arXiv:2312.09956`).

## Source & Attribution

- **Title**: *An artificial neural network approach to finding the key length of the Vigenère cipher*
- **Author(s)**: Christian Millichap, Yeeka Yau
- **Copyright**: Copyright © 2023 Christian Millichap, Yeeka Yau (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09956 (`arXiv:2312.09956`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All formalized definitions and theorems are proved under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2312_09956`.

Because `arXiv:2312.09956` is primarily an experimental cryptanalysis study, its empirical
Sections 3.2–3.5—data generation from Project Gutenberg (`doi:10.5281/zenodo.10363051`),
TensorFlow/Keras neural-network training on 332,605 samples, iterative feature-ablation
benchmarks (Tables 2–3), test-set accuracy comparisons (Table 5), and accuracy plots
(Figures 2–5)—report experimental measurements rather than formal mathematical theorems and are
outside formal proof scope. This package formalizes every mathematical definition, formula,
network architecture specification, and structural mathematical claim appearing in Sections 1–3
of `main.tex`.

## Module Structure

- `Papers/arxiv_2312_09956/`: top-level umbrella module re-exporting all submodules.
- `Papers/arxiv_2312_09956/Defs.lean`: Vigenère encryption/decryption (`vigenereEncrypt`,
  `vigenereDecrypt`), Caesar shifts (`caesarShift`), modular coset partitions (`cosetLen`,
  `coset`), letter counts (`letterCount`), and relative frequencies (`relFreq`) over `ZMod 26`,
  including exact invertibility, Vigenère coset shift reduction (`coset_vigenereEncrypt_of_dvd`),
  substitution equivariance, and sub-coset count/frequency partitioning.
- `Papers/arxiv_2312_09956/IndexOfCoincidence.lean`: Babbage–Kasiski repeated `n`-gram alignment
  and GCD divisibility (`babbage_kasiski_repetition`, `babbage_kasiski_gcd_dvd`), Index of
  Coincidence Equation (1) (`indexOfCoincidence`) with distinct-pair probability equivalence,
  `[0, 1]` bounds, constant-text characterization, Cauchy–Schwarz lower bound, shift and
  Vigenère coset invariance, average coset IC (`avgCosetIC`), and Friedman's Equation (2)
  key-length estimator (`friedmanKeyLengthEstimate`) with exact algebraic recovery.
- `Papers/arxiv_2312_09956/Twist.lean`: Ascending and descending sample signatures
  (`sortedRelFreq`, `sortedRelFreqDesc`), twist (`twist`, `twistDesc`), variational top-`k`
  characterization (`sum_relFreq_le_topKSum`, `exists_topK_finset`), Definitions 2.1–2.3
  (`twistIndex`, `twistPlusIndex`, `twistPlusPlusIndex` and maximizer predicates), tail
  saturation (`twistIndex_eq_100_of_gt_quot12`) and tail vanishing
  (`twistPlusPlusIndex_eq_zero_of_gt_quot12_succ`), discrete second-difference telescoping for
  `T⁺⁺`, divisible multiple-monotonicity (`twistIndex_le_mul_of_dvd`), and an infinite family of
  non-divisible counterexamples (`twistIndex_mul_counterexample_family`).
- `Papers/arxiv_2312_09956/Features.lean`: Matthews's `H` and `Δ` (`matthewsH`, `matthewsDelta`),
  Shannon's first-order entropy `H₁` (`shannonEntropy1`) with `[0, log₂ 26]` Gibbs bounds and
  constant/uniform extrema, Equation (3) neuron activation (`neuronActivation`, `denseLayer`),
  ReLU, Softmax simplex properties, categorical cross-entropy nonnegativity, the final
  77–128–128–23 classifier `KeyLengthFFNN`, the 77-dimensional Table 4 feature map
  `finalFeatureVector` with Caesar-shift invariance, and an end-to-end non-degenerate Vigenère
  pipeline witness (`nondegenerate_vigenere_pipeline_witness`).

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2312_09956` |
| :--- | :--- |
| §1 (`L89`) Vigenère cipher & cosets | `vigenereEncrypt`, `vigenereDecrypt`, `coset`, `vigenereDecrypt_vigenereEncrypt`, `coset_vigenereEncrypt_of_dvd` |
| §2.1 (`L111`) Babbage–Kasiski test | `HasRepeatedNGram`, `hasRepeatedSeq`, `babbage_kasiski_repetition`, `babbage_kasiski_gcd_dvd` |
| §2.2 (`L120–122`) Eq. (1) Index of Coincidence | `indexOfCoincidence`, `indexOfCoincidence_eq_prob_distinct_pairs`, `indexOfCoincidence_cauchy_schwarz_lower_bound` |
| §2.2 (`L128`) Eq. (2) Friedman key-length estimate | `friedmanKeyLengthEstimate`, `friedmanKeyLengthEstimate_exact_recovery` |
| §2.2 (`L131`) Shift & coset IC invariance | `indexOfCoincidence_caesarShift`, `indexOfCoincidence_coset_vigenereEncrypt`, `avgCosetIC_vigenereEncrypt_of_dvd` |
| §2.3 (`L144`) Sample signature & twist `diamond C` | `sortedRelFreq`, `twist`, `twistDesc_eq_neg_twist`, `twist_comp_equiv`, `twist_eq_one_of_le_13` |
| §2.3 (`L150–153`) Definition 2.1: Twist index `T` | `twistIndex`, `IsTwistMaximizer`, `exists_isTwistMaximizer`, `twistIndex_vigenereEncrypt_of_dvd` |
| §2.3 (`L155`) & §3.4 (`L441`) Multiple monotonicity | `twistIndex_le_mul_of_dvd`, `twistIndex_mul_counterexample_family`, `twistIndex_mul_counterexample_small`, `twistIndex_mul_counterexample_paper_regime` |
| §2.3 (`L158–161`) Definition 2.2 (`defnTwistPlus`): `T⁺` | `twistPlusIndex`, `IsTwistPlusMaximizer`, `exists_isTwistPlusMaximizer`, `twistPlusIndex_antitone_on_saturated_tail` |
| §2.3 (`L165–169`) Definition 2.3: `T⁺⁺` & domain | `twistPlusPlusIndex`, `twistPlusPlusDomain`, `IsTwistPlusPlusMaximizer`, `exists_isTwistPlusPlusMaximizer`, `sum_twistPlusPlusIndex_Icc` |
| §2.3 (`L171`) Saturation `T(ℳ, m) = 100` for `m > q` | `twistIndex_eq_100_of_le_mul_13`, `twistIndex_eq_100_of_gt_quot12`, `twistPlusPlusIndex_eq_zero_of_gt_quot12_succ` |
| §2.4 (`L181`) Matthews's `H` and `Δ` | `matthewsH`, `matthewsDelta`, `matthewsDelta_nonneg`, `matthewsH_le_100`, `matthewsDelta_eq_100_of_le_7` |
| §2.4 (`L184`) Shannon first-order entropy `H₁` | `shannonEntropy1`, `shannonEntropy1_nonneg`, `shannonEntropy1_le_logb_26`, `shannonEntropy1_eq_logb_26_of_uniform` |
| §3.1 (`L212–214`) Eq. (3) Neuron activation | `neuronActivation`, `denseLayer`, `relu`, `softmax`, `softmax_sum_eq_one`, `categoricalCrossEntropy` |
| §3.3 (`L388–405`) Final 77–128–128–23 ANN & Table 4 | `KeyLengthFFNN`, `KeyLengthFFNN.eval`, `predictedKeyLength`, `finalFeatureVector`, `KeyLengthFFNN.eval_finalFeatureVector_caesarShift`, `nondegenerate_vigenere_pipeline_witness` |

## Formalization Notes

1. **Sample signature ordering (`main.tex:144`, `arXiv:2312.09956`)**: The prose in §2.3
   describes `f_i` as the frequency of the "`i`-th most common letter" immediately before writing
   `diamond C = ∑_{i=14}^{26} c_i - ∑_{i=1}^{13} c_i`. Under descending order,
   `Papers.arxiv_2312_09956.twistDesc_eq_neg_twist` and `twistDesc_nonpos` show that this
   difference equals `-twist M ≤ 0` (giving `-100` on short cosets), whereas the Barr–Simoson
   ascending convention (`c₁ ≤ … ≤ c₂₆`) yields `0 ≤ twist M ≤ 1` and agrees with `T(ℳ, m) = 100`
   in `main.tex:171` and `main.tex:450`. Accordingly, `sortedRelFreq` and `twist` use ascending
   order.
2. **Coset description typo (`main.tex:147`, `arXiv:2312.09956`)**: Section 2.3 writes "(conjectured)
   key of length `N`" where the conjectured key length `m` is intended (`coset` partitions a text
   of length `N` into `m` cosets).
3. **Coset nonemptiness in tail saturation (`main.tex:171`, `arXiv:2312.09956`)**: Section 2.3
   states that for `m > q` (where `N = 12q + r`), `T(ℳ, m) = 100`. Because cosets with index
   `j ≥ N` are empty when `m > N`, `twistIndex_eq_100_of_gt_quot12` requires `N / 12 < m ≤ N`
   (and `twistIndex_eq_100_of_le_mul_13` proves the exact threshold `0 < m ≤ N ≤ 13 * m`).
4. **Divisibility condition for twist multiple-monotonicity (`main.tex:155,441`,
   `arXiv:2312.09956`)**: Section 3.4 recalls `T(ℳ, m) ≤ T(ℳ, λ m)` for `λ ∈ ℕ` (citing
   `[PaKiChYu2020]` and noting that `[MYPC2023]` proved a special case alongside experimental
   verification). `twistIndex_le_mul_of_dvd` proves this inequality unconditionally whenever
   `(λ * m) ∣ N` (equal sub-coset lengths). Without divisibility, unequal sub-coset lengths can
   reverse the inequality: `twistIndex_mul_counterexample_family` proves that for every `m > 0`
   and `r > 0`, there exists a text of length `N = m * (52 * r + 1)` satisfying
   `T(ℳ, 2m) = 50 < 100 * (26 * r + 1) / (52 * r + 1) ≤ T(ℳ, m)`, instantiated concretely at
   `N = 53, m = 1` (`twistIndex_mul_counterexample_small`) and inside the paper's parameter range
   at `N = 315 ∈ [200, 500], m = 3 ∈ [3, 25]` (`twistIndex_mul_counterexample_paper_regime`).
