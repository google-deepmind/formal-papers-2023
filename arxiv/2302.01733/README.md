# Committed Private Information Retrieval (`arXiv:2302.01733`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Quang Cao, Hong Yen Tran, Son Hoang Dau, Xun Yi, Emanuele Viterbo, Chen Feng, Yu-Chih Huang, Jingge Zhu, Stanislav Kruglik, and Han Mao Kiah, *"Committed Private Information Retrieval"* (`arXiv:2302.01733`), verified unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry` and zero megatheorem or cryptographic axioms.

## Source & Attribution

- **Title**: *Committed Private Information Retrieval*
- **Author(s)**: Quang Cao, Hong Yen Tran, Son Hoang Dau, Xun Yi, Emanuele Viterbo, Chen Feng, Yu-Chih Huang, Jingge Zhu, Stanislav Kruglik, Han Mao Kiah
- **Copyright**: Copyright © 2023 Quang Cao, Hong Yen Tran, Son Hoang Dau, Xun Yi, Emanuele Viterbo, Chen Feng, Yu-Chih Huang, Jingge Zhu, Stanislav Kruglik, Han Mao Kiah (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.01733 (`arXiv:2302.01733v3`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Module Structure

All declarations live inside `namespace Papers.arxiv_2302_01733` under `Papers/arxiv_2302_01733/`.

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2302_01733/PIR.lean` | Definitions 1–10 (`PIRScheme`, `LinearPIRScheme`, `BlockPIRScheme`, `ComPIRScheme`, `LMCScheme`, correctness, $t$-privacy, communication costs, download rate, verifiability experiment, function binding), generic Com-PIR construction (`genericComPIR`), Lemma 1 (correctness & $t$-privacy), and the Appendix A event decomposition. |
| `Papers/arxiv_2302_01733/LaiMalavolta.lean` | Prime-order Type-III bilinear group (`BilinearGroup` + canonical `BilinearGroup.std`), polynomial inner-product identity (`coeff_mul_lmPolyC_lmPolyX`), Algorithm 1 (`lmSetup`, `lmCommit`, repaired `lmWitnessGen`, `lmVerify`, `laiMalavoltaLMC`), unconditional correctness (`laiMalavoltaLMC_isCorrect`), counterexample to the literal transposed witness exponent in `main.tex:573` (`laiMalavolta_literal_witnessGen_not_correct`), and algebraic reductions to Definition 10. |
| `Papers/arxiv_2302_01733/BilinearGGMCore.lean` | Type-III generic bilinear group oracle specification, eager/lazy triple-permutation equivalence (`triUniform_interpret_eq_lazy`), symbolic polynomial tables, and Schwartz–Zippel collision bounds (`toOuterMeasure_triCollides_le`). |
| `Papers/arxiv_2302_01733/BilinearGGM.lean` | Master Type-III generic bilinear group query-complexity bound (`succProbability_lmBilinearGame_le`) for adversaries given the Lai–Malavolta public parameters (`LMGGMInput`). |
| `Papers/arxiv_2302_01733/FunctionBinding.lean` | Lemma 3 (`lem:binding`) concrete and asymptotic GBGM function binding (`succProbability_lmFunctionBindingGame_le`, `laiMalavolta_functionBinding_gbgm`), generalized $q$-combination function binding (`succProbability_lmMultiBindingGame_le`, `laiMalavolta_multiBinding_gbgm`), and prime-family witness (`exists_prime_family_inv_negligible`). |
| `Papers/arxiv_2302_01733/Verifiability.lean` | Exponent-level fidelity bridge (`comPIRVerifWinExp_iff_verifWin`), fixed-hash GBGM verifiability reduction (`succProbability_comPIRVerifGameFixedHash_le`) and collision-free `m = 1` corollary (`succProbability_comPIRVerifGameFixedHash_id_le`), combined GBGM + random oracle model concrete bound (`succProbability_comPIRVerifGameROM_le`), and Lemma 2 (`lem:verifiability`) asymptotic $k$-verifiability (`comPIR_k_verifiable`). |
| `Papers/arxiv_2302_01733/CaseStudies.lean` | Section 4 and Appendix B case studies: 2-CKGS + Example 1 (`ex:LMC_Chor`), $k$-CKGS + concrete Lemma 2 witness (`lmCkgs2_verifiability_witness`), Woodruff–Yekhanin (WY) via `TauCeti.LinearAlgebra.Matrix.ConfluentVandermonde` and `Cslib.Crypto.Protocols.SecretSharing.Shamir`, and Bitar–El Rouayheb (BE) via `Mathlib.LinearAlgebra.Vandermonde` + block LM-BE Com-PIR on $(k-t)n$ hashes. |

Both Lemma 3 (`lem:binding`, `main.tex:805-808`) and Lemma 2 (`lem:verifiability`, `main.tex:644-647`, Appendix A `main.tex:810-820`) are proved unconditionally under standard Lean axioms by explicitly modeling the Type-III generic bilinear group oracle (with Lai–Malavolta public parameters) and, for Lemma 2, an independent uniform random oracle `H : (Fin m → ZMod p) → ZMod p` for column hashing, alongside the fixed-hash GBGM reduction (`succProbability_comPIRVerifGameFixedHash_le`), the unconditional `m = 1` collision-free corollary (`succProbability_comPIRVerifGameFixedHash_id_le`), and generalized $q$-combination function binding (`laiMalavolta_multiBinding_gbgm`).

## Paper-to-Lean Correspondence

| Paper item (`main.tex`) | Lean declaration(s) (`namespace Papers.arxiv_2302_01733`) |
| :--- | :--- |
| Definition 1 (`def:pir`, `main.tex:386-394`) & linear PIR (`main.tex:396`) | `PIRScheme`, `LinearPIRScheme`, `BlockPIRScheme` |
| Definition 2 (`def:correctness1`, `main.tex:399-405`) | `PIRScheme.IsCorrect`, `BlockPIRScheme.IsCorrect` |
| Definition 3 (`def:privacy1`, `main.tex:407-408`) | `PIRScheme.IsPrivate`, `BlockPIRScheme.IsPrivate` |
| Definition 4 (`def:comm`, `main.tex:414-434`) | `PIRScheme.uploadCost`, `PIRScheme.downloadCost`, `PIRScheme.commCost`, `PIRScheme.downloadRate` |
| Definition 5 (`def:cpir`, `main.tex:460-476`) | `ComPIRScheme` |
| Definition 6 (`def:correctness2`, `main.tex:483-490`) | `ComPIRScheme.IsCorrect` |
| Definition 7 (`def:privacy2`, `main.tex:492-493`) | `ComPIRScheme.IsPrivate` |
| Definition 8 (`def:verifiability`, `main.tex:497-516`) | `ComPIRScheme.verifWin`, `ComPIRScheme.verifiabilityExp`, `comPIRVerifWinExp_iff_verifWin` |
| Definition 9 (`def:LMC`, `main.tex:534-544`) | `LMCScheme`, `LMCScheme.IsCorrect` |
| Polynomial identity (`main.tex:548`) | `lmPolyC`, `lmPolyX`, `lmPolyC_mul_lmPolyX_eq`, `coeff_mul_lmPolyC_lmPolyX` |
| Algorithm 1 (Lai–Malavolta LMC, `main.tex:551-600`) | `BilinearGroup`, `LMPublicParams`, `lmSetup`, `lmCommit`, `lmWitnessGen`, `lmVerify`, `laiMalavoltaLMC`, `laiMalavoltaLMC_isCorrect` |
| Generic Com-PIR construction (`subsec:generic`, `main.tex:618-633`) | `colHashes`, `genericComPIR` |
| Lemma 1 (`main.tex:634-640`, Correctness & Privacy) | `genericComPIR_isCorrect`, `genericComPIR_isPrivate` |
| Lemma 2 (`lem:verifiability`, `main.tex:644-647`, Appendix A `810-820`) | `genericComPIR_extract_some_ne_dichotomy`, `succProbability_comPIRVerifGameFixedHash_le`, `succProbability_comPIRVerifGameFixedHash_id_le`, `succProbability_comPIRVerifGameROM_le`, `comPIR_k_verifiable`, `lmCkgs2_verifiability_witness` |
| 2-CKGS & Example 1 (`ex:LMC_Chor`, `main.tex:655-669`) | `ckgs2PIR`, `ckgs2PIR_isCorrect`, `ckgs2PIR_isPrivate`, `ckgs2PIR_uploadCost`, `ckgs2PIR_downloadRate`, `example1_lm_ckgs_execution` |
| $k$-CKGS (`main.tex:656`, Table 1 `692-694`) | `ckgsKPIR`, `ckgsKPIR_isCorrect`, `ckgsKPIR_isPrivate`, `ckgsKPIR_uploadCost`, `ckgsKPIR_downloadRate` |
| Woodruff–Yekhanin (`main.tex:672-673`, Appendix B `824-842`) | `exists_wy_encoding`, `WYParams`, `WYParams.toPIRScheme`, `WYParams.evalPoly_linear`, `WYParams.partialDeriv_linear`, `WYParams.linePoly_deriv_beta`, `WYParams.wyPIR_isCorrect`, `WYParams.wyPIR_isPrivate`, `WYParams.wyPIR_uploadCost`, `exists_wyParams_zmod5` |
| Bitar–El Rouayheb (`main.tex:675-676`, Appendix B `844-883`) | `BEParams`, `BEParams.toBlockPIRScheme`, `BEParams.bePIR_isCorrect`, `BEParams.bePIR_isPrivate`, `BEParams.bePIR_uploadCost`, `BEParams.bePIR_downloadRate`, `BlockComPIRScheme`, `lmBeBlockComPIR`, `lmBeBlockComPIR_isCorrect`, `lmBeBlockComPIR_isPrivate`, `exists_beParams_zmod5` |
| Definition 10 (`def:binding`, `main.tex:789-803`) | `LMCScheme.FunctionBindingWin`, `LMCScheme.functionBindingExp`, `lmFunctionBindingGame`, `lmMultiBindingGame` |
| Lemma 3 (`lem:binding`, `main.tex:805-808`) | `succProbability_lmFunctionBindingGame_le`, `laiMalavolta_functionBinding_gbgm`, `succProbability_lmMultiBindingGame_le`, `laiMalavolta_multiBinding_gbgm`, `exists_prime_family_inv_negligible` |

## Upstream Libraries Reused

- `Mathlib`: finite fields (`ZMod`), polynomial rings and Hasse derivatives, `Matrix.vandermonde` and `Matrix.det_vandermonde_ne_zero_iff`, `Finset.powersetCard`, prime infinitude.
- `TauCeti`: `TauCeti.LinearAlgebra.Matrix.ConfluentVandermonde` (`Matrix.confluentVandermonde`, `Matrix.confluentVandermonde_mul`, `Matrix.det_confluentVandermonde_ne_zero`) for characteristic-free Hermite interpolation in Woodruff–Yekhanin PIR.
- `Cslib` & `CslibFrontier`: `Cslib.Crypto.Negligible`, `Cslib.Foundations.Data.Nat.PolynomialBound`, `Cslib.Crypto.Protocols.SecretSharing.Shamir` (coordinatewise $t$-privacy of Woodruff–Yekhanin PIR), `CslibFrontier.Crypto.Game`, `CslibFrontier.Languages.Probabilistic.RandomPermutation`, `CslibFrontier.Languages.Probabilistic.UntilBad.Flag`, `CslibFrontier.Languages.Probabilistic.Oracle.CoinFixing`, and `CslibFrontier.Languages.Probabilistic.RandomOracle.Programming` (adaptive random-oracle birthday bound).

## Formalization Notes

1. **Algorithm 1 `WitnessGen` exponent (`main.tex:573`, `arXiv:2302.01733`)**:
   In Algorithm 1 (`main.tex:573`), the witness is printed as
   $$w = \prod_{j \in [n]} \prod_{j' \in [n] \setminus \{j\}} \left(G_2^{\alpha^{n+1+j-j'}}\right)^{c_j x_{j'}}.$$
   In the verification pairing equation (`main.tex:582-583`), pairing $C = G_1^{\sum_{j'=1}^n x_{j'} \alpha^{j'}}$ with $\prod_{j=1}^n (G_2^{\alpha^{n+1-j}})^{c_j}$ produces the exponent
   $$\sum_{j, j' \in [n]} c_j x_{j'} \alpha^{n+1+j'-j} = (\mathbf{c} \cdot \mathbf{x}) \alpha^{n+1} + \sum_{j \in [n]} \sum_{j' \in [n] \setminus \{j\}} c_j x_{j'} \alpha^{n+1+j'-j},$$
   so the cross-term exponent matching `Verify` is $n + 1 + j' - j$ (equivalently $n + 1 + j - j'$ with $c_{j'} x_j$).
   - **Compiling counterexample**: `Papers.arxiv_2302_01733.laiMalavolta_literal_witnessGen_not_correct` proves under standard Lean axioms that the literal transposed formula (`lmWitnessGenLiteral`) fails `lmVerify` on the canonical bilinear group `BilinearGroup.std 7` with $n = 2$, $\alpha = 2$, $\mathbf{x} = (1, 0)$, and $\mathbf{c} = (0, 1)$.
   - **Repair**: `Papers.arxiv_2302_01733.lmWitnessGen` uses the exponent $n + 1 + j' - j$, and `Papers.arxiv_2302_01733.laiMalavoltaLMC_isCorrect` establishes unconditional correctness of Algorithm 1 over every prime-order bilinear group. All downstream Com-PIR and case-study correctness results (`genericComPIR_isCorrect`, `example1_lm_ckgs_execution`, `lmBeBlockComPIR_isCorrect`) build on this repaired witness generator.
