# Hiding Functions within Functions: Steganography by Implicit Neural Representations

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical framework and core properties of **StegaINR** from Jia Liu, Peng Luo, Yan Ke, Dang Qian, Zhang Minqing, and Mu Dejun, *Hiding Functions within Functions: Steganography by Implicit Neural Representations* (`arXiv:2312.04743`).

## Source & Attribution

- **Title**: *Hiding Functions within Functions: Steganography by Implicit Neural Representations*
- **Author(s)**: Jia Liu, Peng Luo, Yan Ke, Dang Qian, Zhang Minqing, Mu Dejun
- **Copyright**: Copyright © 2023 Jia Liu, Peng Luo, Yan Ke, Dang Qian, Zhang Minqing, Mu Dejun (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.04743 (`arXiv:2312.04743`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, algebraic identities, invariance and recovery theorems, optimization guarantees, capacity bounds, architectural benchmarks, and formalization-note counterexamples in this package are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), building directly on canonical upstream carriers from `Mathlib`, `TauCeti.Geometry.Neuromanifold.MLP`, and `CslibFrontier.MachineLearning`.

Section VI of `arXiv:2312.04743` additionally reports empirical PyTorch training runs (PSNR curves on CelebA-HQ, COCO, DIV2K, and ERA5 climate datasets, together with SVM steganalysis experiments in Table 2 and cross-method experimental summaries in Table 3); those empirical benchmark measurements lie outside formal proof scope, while the mathematical statements of Section VI—including exact parameter counts, expansion rates `e = N_stego / N_secret ≥ 1`, zero bit error rate (`BER = 0`) on the Table 1 architectures, and the clean-vs-stego optimal loss fidelity comparison—are formally verified.

## Module Structure

- [Papers/arxiv_2312_04743/](Papers/arxiv_2312_04743/): top-level re-export umbrella for `Papers.arxiv_2312_04743`.
- [Papers/arxiv_2312_04743/INR.lean](Papers/arxiv_2312_04743/INR.lean): coordinate-feature datasets, general and image squared-error INR losses (Eqs. (1)–(2)), link to `Cslib.MachineLearning.empiricalRisk`, subset-sampling loss monotonicity (Section IV-B), Random Fourier Features (RFF) encoding (Eq. (3)) with constant-norm and shift-invariant cosine-kernel identities, continuity of MLP and RFF-MLP realizations, and resolution-independent sampling (`INR_s`, Eqs. (8), (18)).
- [Papers/arxiv_2312_04743/Expansion.lean](Papers/arxiv_2312_04743/Expansion.lean): Cardan-grille keys (`CardanKey`), Horizontal / Vertical / Mixed function expansion strategies (Section V-B), computable binary gradient mask `v^k` (Eq. (14)), hiding (`Hide`, Eq. (5)) and recovery (`Recover`, Eqs. (7), (16)), raw and nonzero-filtered structure recovery (Eq. (17)), expansion-rate capacity bounds (`e ≥ 1`, Section VI-B-4), horizontal composition via `TauCeti.Neuromanifold.MLPSpec.append`, and vertical parallel-branch additive residual decomposition.
- [Papers/arxiv_2312_04743/Training.lean](Papers/arxiv_2312_04743/Training.lean): masked gradient descent and SGD (Eq. (15)), orthogonal Pythagorean projection onto the secret-parameter affine subspace (`Cslib.MachineLearning.OnlineLearning.OCO.IsPythagoreanProjection`), exact iterate-by-iterate equivalence with projected OGD (`OCO.ogd`) and projected SGD (`Cslib.MachineLearning.sgd`), OGD regret bound, smooth masked-subspace descent lemma, end-to-end lossless secret recovery and extraction, `BER = 0` via `Mathlib.InformationTheory.Hamming.hammingDist`, and clean-vs-stego optimal fidelity comparison (Section VI-B-3).
- [Papers/arxiv_2312_04743/Examples.lean](Papers/arxiv_2312_04743/Examples.lean): unconditional non-degenerate witnesses on the paper's Fig. 3(c) key `{00, 1010, 1010101, 1101, 000}`, vertical-expansion + RFF and horizontal-expansion witnesses, strict clean-vs-stego fidelity-gap witness, exact Table 1 parameter counts / `e > 1` / `BER = 0` verification, and compiling counterexamples for literal Eqs. (16) and (17).

## Source-to-Lean Correspondence

| Paper reference (`main.tex`) | Lean declaration(s) in `Papers.arxiv_2312_04743` |
| :--- | :--- |
| Eq. (1) (`main.tex:132`), Image INR loss | `imageSquaredErrorLoss`, `imageSquaredErrorLoss_eq_squaredErrorLoss` |
| Eq. (2) & §IV-B (`main.tex:139, 187`), Coordinate-feature loss & subsampling | `CoordinateDataset`, `squaredErrorLoss`, `squaredErrorLoss_eq_card_mul_empiricalRisk`, `squaredErrorLoss_eq_zero_iff`, `squaredErrorLoss_subsample_le` |
| Eq. (3) (`main.tex:151`), Random Fourier Features `γ_B(x)` | `rffEncode`, `rffEncode_norm_sq`, `rffEncode_inner`, `continuous_rffEncode`, `continuous_rff_mlp_realize` |
| Eqs. (4)–(8), (18) (`main.tex:161-182, 308`), StegaINR pipeline & extraction | `inrSample`, `inrSampleRFF`, `stegoTrainGD`, `stegoTrainSGD`, `inrSample_recover_stegoTrainGD`, `inrSampleRFF_recover_stegoTrainGD` |
| Eqs. (9)–(10) (`main.tex:195-200`), MLP representation | `TauCeti.Neuromanifold.MLPSpec`, `continuous_mlp_realize`, `paramCount_eq_sum` |
| §V-B (`main.tex:216-257`), Horizontal / Vertical / Mixed expansion & Cardan grille | `CardanKey`, `CardanKey.IsHorizontal`, `CardanKey.IsVertical`, `CardanKey.horizontalAppendKey`, `CardanKey.verticalKey`, `realize_horizontalAppendHide`, `realize_vertical_decoupled`, `fig3cKey` |
| Eq. (14) (`main.tex:265-271`), Binary parameter mask `v^k` | `CardanKey.isSecretParam`, `CardanKey.maskVec`, `CardanKey.isSecretParam_eq_true_iff_mem_range`, `CardanKey.maskVec_paramEmb`, `CardanKey.maskVec_of_not_mem_range` |
| Eq. (15) (`main.tex:277`), Masked gradient descent | `maskGrad`, `maskedGDStep`, `maskedGD`, `maskedSGD`, `isPythagoreanProjection_stegoProj`, `maskedGD_eq_ogd`, `maskedSGD_eq_sgd`, `maskedGD_regret_le`, `smooth_maskedGDStep_le` |
| Eq. (16) (`main.tex:295`), Secret parameter recovery | `CardanKey.recoverParams`, `CardanKey.recoverParams_hideParams`, `recoverParams_stegoTrainGD`, `recoverParams_stegoTrainSGD`, `weightOnlyRecover_ne_realize_of_nonzero_bias` |
| Eq. (17) (`main.tex:301`), Secret structure recovery | `CardanKey.rawRecoveredStructure`, `CardanKey.recoveredStructure`, `CardanKey.rawRecoveredStructure_eq_of_isVertical`, `CardanKey.recoveredStructure_eq_specStructure`, `rawRecoveredStructure_fig3c_ne_specStructure` |
| §VI-B-2 & Table 1 (`main.tex:353-375`), Zero BER recoverability | `paramErrorRate`, `bitErrorRate`, `bitErrorRate_recover_stegoTrainGD`, `bitErrorRate_recover_stegoTrainSGD`, `table1_recover_and_capacity` |
| §VI-B-3 (`main.tex:378, 390`), Clean-vs-stego fidelity comparison | `sInf_cleanLoss_le_sInf_stegoLoss`, `sInf_cleanCoverLoss_le_stegoCoverLoss`, `strict_clean_stego_fidelity_gap` |
| §VI-B-4 (`main.tex:409-411`), Parameter expansion rate `e ≥ 1` | `paramCount`, `paramCount_stego_eq_add`, `expansionRate`, `one_le_expansionRate`, `expansionRate_eq_one_iff`, `secretParamFraction_anti` |

## Formalization Notes

1. **Zero-count layers in structure recovery (Eq. (17), `main.tex:257, 301`, `arXiv:2312.04743`).**
   Eq. (17) writes the recovered secret model structure as the layerwise count of `1`-bits over all `L_c` stego layers, $S_\theta^m = \{\mathrm{count}_{\mathrm{nonzero}}(k_i)\}_{i=1:L_c}$. Under vertical expansion (`CardanKey.IsVertical`), every stego layer hosts secret neurons, so the raw list recovers `specStructure A` verbatim (`Papers.arxiv_2312_04743.CardanKey.rawRecoveredStructure_eq_of_isVertical`). Under horizontal or mixed expansion, however, added layers carry all-zero keys: on the paper's own Fig. 3(c) key $k = \{00, 1010, 1010101, 1101, 000\}$ (`main.tex:257`), the raw list evaluates to `[0, 2, 4, 3, 0]` rather than `[2, 4, 3]` (verified in `Papers.arxiv_2312_04743.rawRecoveredStructure_fig3c_ne_specStructure`). Filtering out zero-count entries (`CardanKey.recoveredStructure`) restores exact structure recovery for all positive-width MLPs under horizontal, vertical, and mixed expansion (`Papers.arxiv_2312_04743.CardanKey.recoveredStructure_eq_specStructure` and `Papers.arxiv_2312_04743.recoveredStructure_fig3c_eq_specStructure`).

2. **Bias vector extraction during secret function recovery (Eq. (16), `main.tex:200, 295`, `arXiv:2312.04743`).**
   Section V-A (`main.tex:200`, Eq. (9)) includes both weight matrices $W^l$ and bias vectors $b^l$ in an MLP's parameter set $P = \{W^l, b^l\}$, whereas Eq. (16) (`main.tex:295`) writes only the extracted weight submatrices $W_l^\theta$. When the secret network is bias-free, weight-only recovery is exact (`Papers.arxiv_2312_04743.CardanKey.weightOnlyRecoverParams_hideParams_zeroBias`). When secret biases are nonzero, omitting them yields distinct parameters and changes the realized continuous function (verified on a concrete ReLU MLP in `Papers.arxiv_2312_04743.weightOnlyRecover_ne_realize_of_nonzero_bias`). Extracting both the secret weight submatrices and the secret bias subvectors at active transitions (`CardanKey.recoverParams`) ensures lossless parameter and function recovery (`Papers.arxiv_2312_04743.CardanKey.recoverParams_hideParams`, `Papers.arxiv_2312_04743.recoverParams_stegoTrainGD`).

3. **Layer-transition indexing convention (`main.tex:200`, `arXiv:2312.04743`).**
   An MLP with $L + 1$ node layers (widths $d_0, \dots, d_L$, such as `[2, 64, 64, 64, 3]` on `main.tex:319`) has $L$ affine transitions between consecutive layers; this formalization uses `TauCeti.Neuromanifold.MLPSpec ℝ L`, indexing node layers by `Fin (L + 1)` and affine weight/bias transitions by `Fin L`.
