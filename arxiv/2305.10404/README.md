# Formalization of `arXiv:2305.10404v1`: $\mathbb{F}_q\mathcal{R}$-Skew Cyclic Codes and Their Application to Quantum Codes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of the structural theory, Gray maps, CSS quantum code constructions, examples, and Table 1 computations from Om Prakash, Shikha Patel, and Habibul Islam, *"$\mathbb{F}_q\mathcal{R}$-skew cyclic codes and their application to quantum codes"* (`arXiv:2305.10404v1`, compiled source `Quantum_codes_from_FqR-skew_cyclic_codes.tex`), verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`).

All structural definitions, propositions, lemmas, theorems, corollaries, and the length-parity remark from Sections 2–5 are formalized on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers inside `namespace Papers.arxiv_2305_10404`, with sharp repairs where the source omits hypotheses (Theorems 4.2 and 4.3 require separability; Theorem 5.2 and Corollary 2 distinguish classical Hamming distance $d_H$ from the CSS distance $d_{\mathrm{CSS}}$ and apply to arbitrary orthogonal-type Gray matrices $M M^\top = \gamma I_2$ with $\gamma \ne 0$). All concrete examples (Section 4 Example 1, Section 5 Example 2) and all seven rows of Table 1 are also formalized: valid algebraic factorizations and exact parameters are proved alongside explicit standard-Lean-axioms refutations of discrepant distance, length, divisibility, dual-containment, and comparison claims (see [Formalization Notes](#formalization-notes)).

## Source & Attribution

- **Title**: *$\mathbb{F}_q\mathcal{R}$-skew cyclic codes and their application to quantum codes*
- **Author(s)**: Om Prakash, Shikha Patel, Habibul Islam
- **Copyright**: Copyright © 2023 Om Prakash, Shikha Patel, Habibul Islam (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.10404 (`arXiv:2305.10404v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the [Formalization Notes](#formalization-notes) below are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Scope & Primary Contents |
| :--- | :--- |
| [Papers/arxiv_2305_10404/](Papers/arxiv_2305_10404/) | Public root export module importing all 12 paper modules |
| [Preliminaries.lean](Papers/arxiv_2305_10404/Preliminaries.lean) | Classical codes, Singleton bound, $\mathcal{R} = \mathbb{F}_q[u]/\langle u^2 - u\rangle$ (`IdempRing`), idempotent components, $\mathbb{F}_q\mathcal{R}$-linear codes, `mixedInner`, `mixedDual`, separability, and skew shifts (Sec. 2, Defs. 2–5) |
| [SkewPoly.lean](Papers/arxiv_2305_10404/SkewPoly.lean) | `SkewPoly` via `TauCeti.OreExtension`, componentwise skew cyclicity (Def. 1, Thm. 2.1), and `wordToSkewQuotEquiv` |
| [SkewCyclic.lean](Papers/arxiv_2305_10404/SkewCyclic.lean) | Generator polynomials over $\mathcal{R}$ (Thm. 2.2), right Euclidean division `rightDiv`/`rightMod`, and principality |
| [MixedSkewCyclic.lean](Papers/arxiv_2305_10404/MixedSkewCyclic.lean) | `MixedPolyModule` and `mixedWordToPolyModuleEquiv`, dual skew cyclicity (Thm. 3.1), submodule criterion (Thm. 3.2), slices and generators (Lemmas 1–2, Thm. 3.3), separability and cyclic reduction (Thm. 3.4, Cor. 1), and dual-containment (Thm. 3.5) |
| [GrayMap.lean](Papers/arxiv_2305_10404/GrayMap.lean) | Gray maps `ringGrayMap` / `mixedGrayMap`, Lee isometry (Prop. 1), Gray-image parameters (Thm. 4.1), repaired duality/cardinality equivalences (Thms. 4.2–4.3), and non-separable counterexamples |
| [Section4Example.lean](Papers/arxiv_2305_10404/Section4Example.lean) | Field $\mathbb{F}_9$ (`F9`), skew cyclic dimension and weight-2 lower bounds, and Sec. 4 Ex. 1 (`[90, 84, 2]_9` and refutation of `d = 4`) |
| [QuantumCSS.lean](Papers/arxiv_2305_10404/QuantumCSS.lean) | Qudit Pauli error detection, quantum Singleton bound, `IsBetterQuantumCode`, and CSS construction (Lemma 3) with exact `cssMinDist` |
| [SkewDualContaining.lean](Papers/arxiv_2305_10404/SkewDualContaining.lean) | Skew adjoint `skewDagger`, dual generator $\langle h^\dagger \rangle$, dual-containing criteria (Lemmas 4–5, Thm. 5.1), quantum CSS theorems (Thm. 5.2, Cor. 2), self-dual boundary witness, and length-parity remark |
| [FiniteFieldCheckers.lean](Papers/arxiv_2305_10404/FiniteFieldCheckers.lean) | Polynomial coefficient-table checkers, unified weight-2 Gray/CSS parameter lemmas, and fields $\mathbb{F}_{25}$ (`F25`) and $\mathbb{F}_{49}$ (`F49`) |
| [Section5Example2.lean](Papers/arxiv_2305_10404/Section5Example2.lean) | Sec. 5 Ex. 2 / Table 1 Row 2 over $\mathbb{F}_9$ (`[121, 114, 2]_9`, `[[121, 107, 2]]_9`, and refutations of `d = 4` and Edel comparison) |
| [Table1Ternary.lean](Papers/arxiv_2305_10404/Table1Ternary.lean) | Table 1 ternary rows ($q = 9$, Rows 1, 3, and 4): valid factorizations, exact parameters, and refutations of Row 1 distance `3`, Row 3 length/right-divisibility, and Row 4 dual-containment |
| [Table1HigherFields.lean](Papers/arxiv_2305_10404/Table1HigherFields.lean) | Table 1 Rows 5–7 ($q = 25, 49$): Conway polynomial instantiations, exact `[n, k, 2]` / `[[n, k', 2]]` parameters, and refutations of `d = 3` and code comparisons |

## Paper-to-Lean Correspondence

- **Section 2 (Preliminaries, lines 100–157)**:
  - Classical linear codes, Singleton bound, almost MDS, optimal codes: `HasCodeParameters`, `singleton_bound`, `IsAlmostMDS`, `IsOptimalLinearCode`.
  - Ring $\mathcal{R} = \mathbb{F}_q[u]/\langle u^2 - u\rangle$ and CRT decomposition: `IdempRing`, `IdempRing.u`, `IdempRing.xi1`, `IdempRing.xi2`, `IdempRing.equivProd`, `IdempRing.equivAdjoinRoot`, `IdempRing.isUnit_iff`, `IdempRing.eta`, `ringCode_eq_ringCodeFromComps`, `euclideanDual_ringCodeFromComps`.
  - **Definition 1** (lines 125–129): `SkewPoly`, `C_mul_X_pow_mul_C_mul_X_pow`, `exists_mul_ne_mul_of_ne_id`.
  - **Definition 2** (lines 130–132): `skewShift`, `IsSkewCyclicCode`.
  - **Theorem 2.1** (lines 137–139, citing Gürsoy et al.): `isSkewCyclicCode_idempRing_iff`, `isSkewCyclicCode_ringCodeFromComps_iff`.
  - **Theorem 2.2** (lines 140–143, citing Gürsoy et al.): `skewCyclicCodeOfGenPoly`, `ringCodeFromComps_skewCyclicCodeOfGenPoly`, plus right division `rightDiv`, `rightMod`, `exists_rightDvd_generator_skewCyclicCode`, `exists_generator_skewCyclicCode_idempRing`.
  - **Definition 3**, mixed inner product, and $R_{\alpha,\beta}$ (lines 144–157): `MixedLinearCode`, `mixedInner`, `mixedDual`, `MixedPolyModule`, `mixedWordToPolyModuleEquiv`.
- **Section 3 (Structural Properties, lines 158–254)**:
  - **Definition 4** (lines 160–162): `mixedSkewShift`, `IsMixedSkewCyclicCode`.
  - **Theorem 3.1** (lines 163–180): `IsMixedSkewCyclicCode.mixedDual_of_dvd_beta`, `IsMixedSkewCyclicCode.mixedDual`.
  - **Theorem 3.2** (lines 181–192): `isMixedSkewCyclicCode_iff_exists_submodule`.
  - **Lemma 1** (lines 195–201): `mixedKernelAlpha`, `exists_rightDvd_generator_mixedKernelAlpha`.
  - **Lemma 2** (lines 202–210): `exists_generator_mixedProjBeta`.
  - **Theorem 3.3** (lines 211–225): `exists_two_generators_mixedSkewCyclicCode`.
  - **Theorem 3.4** (lines 226–232): `mixedSkewCyclicCode_eq_mixedCodeProd_of_gen_zero`.
  - **Corollary 1** (lines 233–238): `IsSkewCyclicCode.isCyclicCode_of_coprime`, `mixedSkewCyclicCode_eq_mixedCodeProd_isCyclic_of_coprime`.
  - **Definition 5** (lines 239–244): `IsSeparableMixedCode`, `mixedProjAlpha`, `mixedProjBeta`, `mixedCodeProd`.
  - **Theorem 3.5** (lines 246–254): `mixedDual_le_mixedCodeProd_iff`, `mixedDual_le_iff_of_eq_mixedCodeProd`.
- **Section 4 (Gray Map, lines 255–360)**:
  - Gray maps and Lee weight (lines 256–267): `ringGrayMap`, `ringGrayMap1`, `mixedGrayMap`, `mixedGrayCode`, `mixedLeeWeight`, `mixedLeeDist`, `mixedMinLeeDist`.
  - **Proposition 1** (lines 268–290): `ringGrayLinearMap`, `mixedGrayLinearEquiv`, `mixedLeeDist_eq_hammingDist_mixedGrayMap`.
  - **Theorem 4.1** (lines 291–296): `hasCodeParameters_mixedGrayCode`, `hasCodeParameters_mixedGrayCode_of_mul_transpose`.
  - **Theorem 4.2** (lines 298–322, repaired with separability): `euclideanDual_mixedGrayCode_eq_iff`, `euclideanDual_mixedGrayCode_of_isSeparable`, `isSelfDual_mixedGrayCode_of_isMixedSelfDual`, `isMixedSelfDual_iff_isSelfDual_mixedGrayCode` (plus non-separable counterexamples `nonSeparableZMod5Code`, `nonSelfDualSelfDualGrayZMod2Code`).
  - **Theorem 4.3** (lines 323–332, repaired with separability): `mixedGrayCode_one_eq_reindex_directSum`, `isPermutationEquivalent_mixedGrayCode_one_directSum`, `mixedGrayCodeEquivComps`, `finrank_mixedGrayCode_eq_add_iff`, `natCard_mixedGrayCode_eq_mul_iff`, `natCard_nonSeparableZMod5Code_ne_prod`.
  - **Example 1** (lines 334–360): `F9`, `frobF9`, `codeEx1`, `finrank_mixedGrayCode_codeEx1` (`84`), `hasCodeParameters_mixedGrayCode_codeEx1` (`[90, 84, 2]_9`), and `not_hasCodeParameters_mixedGrayCode_codeEx1_four`.
- **Section 5 (Quantum Codes, lines 361–528)**:
  - Quantum parameters, Singleton bound, code comparison (lines 362–366): `HasQuantumParameters`, `SatisfiesQuantumSingletonBound`, `IsQuantumMDS`, `IsBetterQuantumCode`.
  - **Lemma 3** (lines 369–371): `cssCode`, `finrank_cssCode`, `quantumMinDist_cssCode`, `hasQuantumParameters_cssCode`, `css_code_existence`, `css_code_existence_self`.
  - Skew adjoint $h^\dagger$ and **Lemma 4** (lines 372–377): `skewDagger`, `euclideanDual_skewCyclicCodeOfGenPoly`, `cyclicCodeOfGenPoly_dual_le_iff`, `skewCyclicCodeOfGenPoly_toSkewPoly_dual_le_iff`.
  - **Lemma 5** (lines 379–381): `skewCyclicCodeOfGenPoly_dual_le_iff`.
  - **Theorem 5.1** (lines 383–390): `mixedDual_le_skewCyclicProd_iff`.
  - **Theorem 5.2** (lines 392–398, repaired): `HasMixedGrayCSSCode`, `quantum_code_of_skew_rightDvd`.
  - **Corollary 2** (lines 400–402, repaired): `quantum_code_of_cyclic_and_skew_rightDvd`, `quantum_code_of_toSkewPoly_and_skew_rightDvd`, `selfDualZeroQuantumDimCounterexample`.
  - **Remark 1** (lines 403–410): `exists_mixed_length_eq`, `not_exists_two_mul_eq_of_odd`, `two_mul_eq_sixty_iff`, `natCard_mixed_length_sixty`.
  - **Example 2** (lines 413–471) & **Table 1** (lines 476–528):
    - Row 1 (`(9, 49, 40)`): `hasCodeParameters_mixedGrayCode_codeRow1` (`[129, 124, 2]_9`), `hasQuantumParameters_cssCode_codeRow1` (`[[129, 119, 2]]_9`), `not_hasCodeParameters_mixedGrayCode_codeRow1_three`, `not_hasQuantumParameters_cssCode_codeRow1_three`, `not_isBetterQuantumCode_codeRow1_vs_edel`.
    - Example 2 / Row 2 (`(9, 49, 36)`): `hasCodeParameters_mixedGrayCode_codeEx2` (`[121, 114, 2]_9`), `hasQuantumParameters_cssCode_codeEx2` (`[[121, 107, 2]]_9`), `not_hasCodeParameters_mixedGrayCode_codeEx2_four`, `not_hasQuantumParameters_cssCode_codeEx2_four`, `not_isBetterQuantumCode_codeEx2_edel`.
    - Row 3 (`(9, 75, 30)`): `table1_row3_length_erratum`, `not_exists_mul_g1Row3_eq_X_pow_30_sub_one`, `fRow3_mul_fRow3_reverse_dvd`, `h2Row3_mul_g2Row3`, `skewDagger_h2Row3_mul_h2Row3`, `weightTwo_grayCodeword_codeRow3_props`.
    - Row 4 (`(9, 729, 20)`): `hasCodeParameters_mixedGrayCode_codeRow4` (`[769, 762, 2]_9`), `not_hasCodeParameters_mixedGrayCode_codeRow4_three`, `not_exists_mul_X_pow_20_sub_one_dagger_h1Row4`, `not_exists_mul_X_pow_20_sub_one_dagger_h2Row4`, `not_isMixedDualContaining_codeRow4`, `not_euclideanDual_le_mixedGrayCode_codeRow4`.
    - Row 5 (`(25, 21, 30)`): `hasCodeParameters_mixedGrayCode_codeRow5` (`[81, 75, 2]_{25}`), `hasQuantumParameters_cssCode_codeRow5` (`[[81, 69, 2]]_{25}`), `not_hasCodeParameters_mixedGrayCode_codeRow5_three`, `not_hasQuantumParameters_cssCode_codeRow5_three`, `not_isBetterQuantumCode_row5`.
    - Row 6 (`(25, 55, 32)`): `hasCodeParameters_mixedGrayCode_codeRow6` (`[119, 114, 2]_{25}`), `hasQuantumParameters_cssCode_codeRow6` (`[[119, 109, 2]]_{25}`), `not_hasCodeParameters_mixedGrayCode_codeRow6_three`, `not_hasQuantumParameters_cssCode_codeRow6_three`, `not_isBetterQuantumCode_row6`.
    - Row 7 (`(49, 75, 36)`): `hasCodeParameters_mixedGrayCode_codeRow7` (`[147, 140, 2]_{49}`), `hasQuantumParameters_cssCode_codeRow7` (`[[147, 133, 2]]_{49}`), `not_hasCodeParameters_mixedGrayCode_codeRow7_three`, `not_hasQuantumParameters_cssCode_codeRow7_three`, `not_isBetterQuantumCode_row7`.

## Formalization Notes

Several theorems and concrete computational entries in `arXiv:2305.10404v1` require added hypotheses or have concretely refuted numerical parameters. Below are the statement discrepancies, omitted hypotheses, and concrete numerical or algebraic refutations observed while formalizing Om Prakash, Shikha Patel, and Habibul Islam, *"$\mathbb{F}_q\mathcal{R}$-skew cyclic codes and their application to quantum codes"* (`arXiv:2305.10404v1`; compiled source `Quantum_codes_from_FqR-skew_cyclic_codes.tex`). All counterexamples, repaired theorems, exact parameter derivations, and refutations are proved in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2305_10404`.

### 1. Theorem 4.2 and Theorem 4.3: Omitted Separability Hypothesis (`Section 4`)

- **Source location**: `Quantum_codes_from_FqR-skew_cyclic_codes.tex`, Section 4, Theorem 4.2 (lines 298–322) and Theorem 4.3 (lines 323–332) (`arXiv:2305.10404v1`).
- **Discrepancy**:
  - Theorem 4.2 asserts for any $\mathbb{F}_q\mathcal{R}$-skew cyclic code $\mathcal{C}$ of length $(\alpha, \beta)$ that $\varphi(\mathcal{C})^\perp = \varphi(\mathcal{C}^\perp)$ and that $\mathcal{C}$ is self-dual if and only if $\varphi(\mathcal{C})$ is self-dual.
  - Theorem 4.3 asserts for any $\mathbb{F}_q\mathcal{R}$-skew cyclic code $\mathcal{C}$ of length $(\alpha, \beta)$ that $\varphi(\mathcal{C}) = \mathcal{C}' \otimes \mathcal{C}_1 \otimes \mathcal{C}_2$ and $|\varphi(\mathcal{C})| = |\mathcal{C}'|\,|\mathcal{C}_1|\,|\mathcal{C}_2|$.
  - In fact, the proofs treat $\mathcal{C}$ as the direct product $\mathcal{C}_\alpha \otimes \mathcal{C}_\beta$ (separability, Definition 5, lines 239–244). Without `IsSeparableMixedCode C`:
    - Only the forward inclusion $\varphi(\mathcal{C}^\perp) \subseteq \varphi(\mathcal{C})^\perp$ (`mixedGrayCode_mixedDual_le_euclideanDual`) and the forward implication "$\mathcal{C}$ self-dual $\implies \varphi(\mathcal{C})$ self-dual" (`isSelfDual_mixedGrayCode_of_isMixedSelfDual`, because self-duality implies separability via `isSeparableMixedCode_of_isMixedSelfDual`) hold universally. Both $\varphi(\mathcal{C})^\perp = \varphi(\mathcal{C}^\perp)$ and the converse "$\varphi(\mathcal{C})$ self-dual $\implies \mathcal{C}$ self-dual" fail for non-separable $\mathbb{F}_q\mathcal{R}$-skew cyclic codes.
    - Likewise, $|\varphi(\mathcal{C})| = |\mathcal{C}'|\,|\mathcal{C}_1|\,|\mathcal{C}_2|$ holds if and only if $\mathcal{C}$ is separable, and $\varphi_M(\mathcal{C})$ equals a coordinate permutation of $\mathcal{C}' \otimes \mathcal{C}_1 \otimes \mathcal{C}_2$ when $M = I_2$ (`mixedGrayCode_one_eq_reindex_directSum`), whereas for general $M \in GL_2(\mathbb{F}_q)$ it is $\mathbb{F}_q$-linearly isomorphic to $\mathcal{C}' \times \mathcal{C}_1 \times \mathcal{C}_2$ (`mixedGrayCodeEquivComps`) when $\mathcal{C}$ is separable.
- **Formalized counterexamples and sharp repairs (`GrayMap.lean`)**:
  - `Papers.arxiv_2305_10404.nonSeparableZMod5Code` (an $\mathbb{F}_5\mathcal{R}$-skew cyclic code of length $(1, 1)$):
    - `Papers.arxiv_2305_10404.mixedGrayCode_mixedDual_ne_euclideanDual_nonSeparableZMod5Code`: $\dim \varphi_1(\mathcal{C}^\perp) = 1 \ne 2 = \dim \varphi_1(\mathcal{C})^\perp$, so $\varphi_1(\mathcal{C}^\perp) \ne \varphi_1(\mathcal{C})^\perp$.
    - `Papers.arxiv_2305_10404.natCard_nonSeparableZMod5Code_ne_prod`: $|\varphi_1(\mathcal{C})| = 5 \ne 25 = |\mathcal{C}'|\,|\mathcal{C}_1|\,|\mathcal{C}_2|$.
  - `Papers.arxiv_2305_10404.nonSelfDualSelfDualGrayZMod2Code` (an $\mathbb{F}_2\mathcal{R}$-skew cyclic code of length $(2, 2)$): `isSelfDual_mixedGrayCode_nonSelfDualSelfDualGrayZMod2Code` proves $\varphi_1(\mathcal{C})$ is self-dual, while `not_isMixedSelfDual_nonSelfDualSelfDualGrayZMod2Code` proves $\mathcal{C}$ is not self-dual. (`nonSelfDualSelfDualGrayZMod5Code` provides an additional $\mathbb{F}_5$-linear non-skew-cyclic witness.)
  - Sharp iff repairs: `euclideanDual_mixedGrayCode_eq_iff`, `isMixedSelfDual_iff_isSelfDual_mixedGrayCode` (for $M M^\top = \gamma I_2$, $\gamma \ne 0$), `finrank_mixedGrayCode_eq_add_iff`, and `natCard_mixedGrayCode_eq_mul_iff` (for $\det M \in \mathbb{F}_q^\times$).

### 2. Theorem 5.2, Corollary 2, and Lemma 3: CSS Quantum Distance, Boundary Case, and Matrix Scope (`Section 5`)

- **Source location**: `Quantum_codes_from_FqR-skew_cyclic_codes.tex`, Section 5, Lemma 3 (lines 369–371), Theorem 5.2 (lines 392–398), and Corollary 2 (lines 400–402) (`arXiv:2305.10404v1`).
- **Discrepancies and repairs**:
  1. **Quantum minimum distance $d_{\mathrm{CSS}}$ vs. $d_H$**: Theorem 5.2 and Corollary 2 state the constructed CSS quantum code as $[[\alpha + 2\beta, 2k - (\alpha + 2\beta), d_H]]_q$, identifying the quantum minimum distance with the classical Hamming distance $d_H$ of $\varphi(\mathcal{C})$. By Lemma 3, the CSS quantum minimum distance is $d_{\mathrm{CSS}} = \min\{w_H(v) : v \in \varphi(\mathcal{C}) \setminus \varphi(\mathcal{C})^\perp\}$, which satisfies $d_H \le d_{\mathrm{CSS}}$ when $\alpha + 2\beta < 2k$ (and can strictly exceed $d_H$ for degenerate codes), whereas in the self-dual boundary case $2k = \alpha + 2\beta$ ($\varphi(\mathcal{C}) = \varphi(\mathcal{C})^\perp$) the difference set is empty and `cssMinDist = 0 < d_H`. Similarly, Lemma 3's symmetric clause requires $\mathcal{C}_1^\perp \subsetneq \mathcal{C}_1$ for $d_1 \ge d_H(\mathcal{C}_1)$.
  2. **Gray matrix $M$**: The proof of Theorem 5.2 writes $\varphi(\mathcal{C})^\perp = \mathcal{C}'^\perp \otimes \mathcal{C}_1^\perp \otimes \mathcal{C}_2^\perp$, which holds literally for $M = I_2$. Both Theorem 5.2 and Corollary 2 hold for any $M$ satisfying $M M^\top = \gamma I_2$ with $\gamma \ne 0$.
- **Formalized repairs and witnesses (`QuantumCSS.lean`, `SkewDualContaining.lean`)**:
  - Repaired statements: `HasMixedGrayCSSCode`, `quantum_code_of_skew_rightDvd`, `quantum_code_of_cyclic_and_skew_rightDvd`, and `quantum_code_of_toSkewPoly_and_skew_rightDvd` establish quantum parameters $[[\alpha + 2\beta, 2k - (\alpha + 2\beta), d_{\mathrm{CSS}}]]_q$ together with $d_H \le d_{\mathrm{CSS}}$ whenever $\alpha + 2\beta < 2k$ for any $M$ with $M M^\top = \gamma I_2$ ($\gamma \ne 0$).
  - Boundary witnesses: `selfDualZeroQuantumDimCounterexample` ($\alpha = 2, \beta = 0$ over $\mathbb{F}_2$ with $f(x) = x + 1$ satisfies every hypothesis of Corollary 2 and yields $[[2, 0, 0]]_2$ with `cssMinDist = 0 < 2 = hammingMinDist`), and `binarySelfDualBoundary_hasQuantumParameters` for Lemma 3.

### 3. Section 4 Example 1 (`q = 9`, `(\alpha, \beta) = (18, 36)`): Distance Claim

- **Source location**: `Quantum_codes_from_FqR-skew_cyclic_codes.tex`, Section 4, Example 1 (lines 334–360, line 359) (`arXiv:2305.10404v1`).
- **Discrepancy**: The example asserts that $\varphi(\mathcal{C})$ is a $[90, 84, 4]_9$ linear code over $\mathbb{F}_9$. However, with $f(x) = x^3 + w^3 x^2 + x + 1 \in \mathbb{F}_9[x; \Theta]$ and $\alpha = 18$,
  $$x^6 - 1 = (x^3 + w^5 x^2 + x + 2)\,f(x)$$
  in $\mathbb{F}_9[x; \Theta]$ (`qWeightTwoEx1_mul_fEx1`), so $(x^6 - 1, 0) \in \mathcal{C}$ maps under $\varphi_M$ to `yEx1` of Hamming weight $2$, while every nonzero codeword in $\varphi_M(\mathcal{C})$ has weight at least $2$.
- **Formalized parameters and refutation (`Section4Example.lean`)**:
  - `Papers.arxiv_2305_10404.finrank_mixedGrayCode_codeEx1` proves $\dim_{\mathbb{F}_9} \varphi_M(\mathcal{C}) = 84$.
  - `Papers.arxiv_2305_10404.hasCodeParameters_mixedGrayCode_codeEx1` proves exact parameters $[90, 84, 2]_9$.
  - `Papers.arxiv_2305_10404.not_hasCodeParameters_mixedGrayCode_codeEx1_four` refutes $[90, 84, 4]_9$.

### 4. Section 5 Example 2 and Table 1 Row 2 (`q = 9`, `(\alpha, \beta) = (49, 36)`): Distance and Comparison Claims

- **Source location**: `Quantum_codes_from_FqR-skew_cyclic_codes.tex`, Section 5, Example 2 (lines 413–471) and Table 1 (Row 2, line 496) (`arXiv:2305.10404v1`).
- **Discrepancy**: Claims classical code $[121, 114, 4]_9$ and CSS quantum code $[[121, 107, 4]]_9$ improving on Edel's $[[121, 106, 4]]_9$ code. In fact, in $\mathbb{F}_9[x]$,
  $$x^7 - 1 = (x^4 + w^7 x^3 + 2 x^2 + w^5 x + 1)\,(x^3 + w^3 x^2 + w^5 x + 2) = q_{\mathrm{wt2}}(x) f(x),$$
  and $x^7 - 1 \notin \langle f(x) \rangle^\perp$, producing a weight-$2$ vector in $\varphi_M(\mathcal{C}) \setminus \varphi_M(\mathcal{C})^\perp$.
- **Formalized parameters and refutations (`Section5Example2.lean`)**:
  - `Papers.arxiv_2305_10404.hasCodeParameters_mixedGrayCode_codeEx2` proves exact classical parameters $[121, 114, 2]_9$.
  - `Papers.arxiv_2305_10404.hasQuantumParameters_cssCode_codeEx2` proves exact CSS quantum parameters $[[121, 107, 2]]_9$.
  - `Papers.arxiv_2305_10404.not_hasCodeParameters_mixedGrayCode_codeEx2_four`, `Papers.arxiv_2305_10404.not_hasQuantumParameters_cssCode_codeEx2_four`, and `Papers.arxiv_2305_10404.not_isBetterQuantumCode_codeEx2_edel` refute $[121, 114, 4]_9$, $[[121, 107, 4]]_9$, and `IsBetterQuantumCode 121 107 2 121 106 4`.

### 5. Table 1 Rows 1, 3, 4, 5, 6, 7 and Field Polynomials (`Section 5`)

- **Source location**: `Quantum_codes_from_FqR-skew_cyclic_codes.tex`, Section 5, Table 1 (lines 476–528) (`arXiv:2305.10404v1`).
- **Omitted defining field polynomials for $\mathbb{F}_{25}$ and $\mathbb{F}_{49}$**: `arXiv:2305.10404v1` does not list defining minimal polynomials for the primitive element $w$ of $\mathbb{F}_{25}$ (Rows 5–6) or $\mathbb{F}_{49}$ (Row 7). In `FiniteFieldCheckers.lean`, we instantiate `F25` via $w^2 + 4w + 2 = 0$ and `F49` via $w^2 + 6w + 3 = 0$ (the standard Conway primitive polynomials; for Row 7, $w^2 + 6w + 3 = 0$ is uniquely forced by $f_{\mathrm{Row7}}(x) \mid x^{75} - 1$).
- **Row 1 (`q = 9`, `(\alpha, \beta) = (49, 40)`, line 494)**:
  - Claims $[129, 124, 3]_9$, $[[129, 119, 3]]_9$, and superiority over $[[129, 118, 3]]_9$.
  - Because $f(x) = x^3 + w x^2 + w^7 x + 2 \mid x^7 - 1$ (`fRow1_dvd_X_pow_7_sub_one`) with $x^7 - 1 \notin \langle f(x) \rangle^\perp$, `Table1Ternary.lean` proves exact parameters $[129, 124, 2]_9$ (`hasCodeParameters_mixedGrayCode_codeRow1`) and $[[129, 119, 2]]_9$ (`hasQuantumParameters_cssCode_codeRow1`), and refutes distance $3$ and the Edel comparison (`not_hasCodeParameters_mixedGrayCode_codeRow1_three`, `not_hasQuantumParameters_cssCode_codeRow1_three`, `not_isBetterQuantumCode_codeRow1_vs_edel`).
- **Row 3 (`q = 9`, `(\alpha, \beta) = (75, 30)`, line 498)**:
  - Claims Gray-image length $285$, classical dimension $280$, quantum code $[[285, 275, 3]]_9$, and $g_1(x) = w^7 x^2 + w^3 x$.
  - For $(\alpha, \beta) = (75, 30)$, the Gray-image length is $\alpha + 2\beta = 75 + 2 \cdot 30 = 135 \ne 285$ and the nominal quantum dimension is $2 \cdot 130 - 135 = 125 \ne 275$ (`table1_row3_length_erratum`), while $g_1(0) = 0$ (`coeff_zero_g1Row3`) makes $g_1(x) \nmid_R x^{30} - 1$ (`not_exists_mul_g1Row3_eq_X_pow_30_sub_one`).
  - Meanwhile, the valid components of Row 3 ($f \mid x^5 - 1 \mid x^{75} - 1$, $f f^* \mid x^{75} - 1$, $h_2 g_2 = x^{30} - 1$, $x^{30} - 1 \mid_R h_2^\dagger h_2$, and a weight-$2$ codeword from $x^5 - 1$ showing distance $\le 2$) are proved in `Table1Ternary.lean` (`fRow3_mul_fRow3_reverse_dvd`, `h2Row3_mul_g2Row3`, `skewDagger_h2Row3_mul_h2Row3`, `weightTwo_grayCodeword_codeRow3_props`).
- **Row 4 (`q = 9`, `(\alpha, \beta) = (729, 20)`, line 500)**:
  - Claims $[769, 762, 3]_9$ and a dual-containing CSS quantum code $[[769, 755, 3]]_9$ from $g_1(x) = w x + 1$ and $g_2(x) = w^5 x^2 + w^3 x + 1$.
  - Neither $h_1^\dagger(x) h_1(x)$ nor $h_2^\dagger(x) h_2(x)$ is right-divisible by $x^{20} - 1$ (explicit nonzero remainders `rd1Row4`, `rd2Row4` of degree $19$ in `not_exists_mul_X_pow_20_sub_one_dagger_h1Row4` and `not_exists_mul_X_pow_20_sub_one_dagger_h2Row4`), so neither component code, nor $\mathcal{C}$, nor $\varphi_M(\mathcal{C})$ is dual-containing (`not_euclideanDual_le_codeRow4Beta1`, `not_euclideanDual_le_codeRow4Beta2`, `not_isMixedDualContaining_codeRow4`, `not_euclideanDual_le_mixedGrayCode_codeRow4`).
  - Furthermore, $f(x) = (x - 1)^4 \mid x^9 - 1$ gives exact classical parameters $[769, 762, 2]_9$ (`hasCodeParameters_mixedGrayCode_codeRow4`), refuting $d = 3$ (`not_hasCodeParameters_mixedGrayCode_codeRow4_three`), and `cssMinDist_mixedGrayCode_codeRow4_le` shows weight $2$.
- **Row 5 (`q = 25`, `(\alpha, \beta) = (21, 30)`, line 502)**:
  - Claims $[81, 75, 3]_{25}$, $[[81, 69, 3]]_{25}$, and superiority over $[[80, 56, 3]]_{25}$.
  - Because $f(x) \mid x^7 - 1$ (`fRow5_dvd_X_pow_7_sub_one`), `Table1HigherFields.lean` proves exact parameters $[81, 75, 2]_{25}$ (`hasCodeParameters_mixedGrayCode_codeRow5`) and $[[81, 69, 2]]_{25}$ (`hasQuantumParameters_cssCode_codeRow5`), refuting distance $3$ and the comparison (`not_hasCodeParameters_mixedGrayCode_codeRow5_three`, `not_hasQuantumParameters_cssCode_codeRow5_three`, `not_isBetterQuantumCode_row5`).
- **Row 6 (`q = 25`, `(\alpha, \beta) = (55, 32)`, line 504)**:
  - Claims $[119, 114, 3]_{25}$, $[[119, 109, 3]]_{25}$, and superiority over $[[120, 106, 3]]_{25}$.
  - Because $f(x) = x^2 + 3x + 1 = (x - 1)^2 \mid x^5 - 1$ (`fRow6_dvd_X_pow_5_sub_one`), `Table1HigherFields.lean` proves exact parameters $[119, 114, 2]_{25}$ (`hasCodeParameters_mixedGrayCode_codeRow6`) and $[[119, 109, 2]]_{25}$ (`hasQuantumParameters_cssCode_codeRow6`), refuting distance $3$ and the comparison (`not_hasCodeParameters_mixedGrayCode_codeRow6_three`, `not_hasQuantumParameters_cssCode_codeRow6_three`, `not_isBetterQuantumCode_row6`).
- **Row 7 (`q = 49`, `(\alpha, \beta) = (75, 36)`, line 512)**:
  - Claims $[147, 140, 3]_{49}$, $[[147, 133, 3]]_{49}$, and superiority over $[[144, 126, 3]]_{49}$.
  - Because $f(x) \mid x^{25} - 4$ (`fRow7_dvd_X_pow_25_sub_four`), $(x^{25} - 4, 0)$ yields a weight-$2$ codeword in $\varphi_M(\mathcal{C}) \setminus \varphi_M(\mathcal{C})^\perp$. `Table1HigherFields.lean` proves exact parameters $[147, 140, 2]_{49}$ (`hasCodeParameters_mixedGrayCode_codeRow7`) and $[[147, 133, 2]]_{49}$ (`hasQuantumParameters_cssCode_codeRow7`), refuting distance $3$ and the comparison (`not_hasCodeParameters_mixedGrayCode_codeRow7_three`, `not_hasQuantumParameters_cssCode_codeRow7_three`, `not_isBetterQuantumCode_row7`).

### 6. Minor Typographical Notes in the Source TeX

- Lines 256 and 259: $\phi(r_1 + u r_2) = (r_1, r_2) M$ and $\phi_1(r_1 + u r_2) = (r_1, r_2)$ write $r_1 + u r_2$ where lines 256 (opening sentence), 265–267, 273–278, and 302–318 use the orthogonal idempotent decomposition $r = \xi_1 r_1 + \xi_2 r_2$ (which is required for orthogonality preservation in Theorem 4.2).
- Line 297: stray `\qed` before Theorem 4.2.
- Line 337: missing opening parenthesis `(` before $x^{15}$ in the factorization of $x^{18} - 1$.
- Line 469: Corollary 2 is cited as `` `Theorem \ref{coro-quantum}` ``.
- Line 528: the decreasing-order coefficient list $1 w w^7 2$ is rendered in prose as $x^3 + wx + w^7x + 2$ instead of $x^3 + wx^2 + w^7x + 2$.

## Dependencies and Verification

The formalization reuses canonical shared carriers from `Mathlib`, `TauCeti` (`TauCeti.LinearCode`, `TauCeti.OreExtension`, `TauCeti.InformationTheory.Coding.{Basic,DirectSum,Duality,Elementary.MinimumDistance,EuclideanDual}`), and `PaperLib` (`PaperLib.InformationTheory.Coding.{CyclicCode,SingletonBound}`, `PaperLib.InformationTheory.UnitaryDesign.QuditPauli`).

To verify the build and axioms locally:

```bash
lake build
lake exe axioms --module Papers.arxiv_2305_10404
```
