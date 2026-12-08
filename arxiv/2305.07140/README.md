# Linear Codes with Prescribed Hull Dimension and Minimum Distance (`arXiv:2305.07140v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of the paper *"Linear Codes with Prescribed Hull Dimension and Minimum Distance"* by Ghurumuruhan Ganesan (`arXiv:2305.07140v1`).

## Formalization Notes

### Note

#### 1. Case (ii) proof claim on prime characteristic (`main.tex:412`, `arXiv:2305.07140v1`)

- **Compiled source claim (`main.tex:412`)**: In Step 2 of the proof of Theorem 1(ii), assuming $q \equiv 1 \pmod 4$, the paper writes: *"Because $q = p^r$ and $p \equiv 1 \pmod 4$ there exists an integer $0 \le a \le p - 1$ such that $a^2 \equiv -1 \pmod p$ (Theorem 2.12, pp. 53, Niven et al. (1991))."*
- **Note**: The condition $q = p^r \equiv 1 \pmod 4$ does not imply $p \equiv 1 \pmod 4$ when $r$ is even and $p \equiv 3 \pmod 4$. For $q = 9 = 3^2$, we have $q \equiv 1 \pmod 4$, whereas $p = 3 \equiv 3 \pmod 4$ and $-1$ is not a square modulo $3$.
- **Machine-checked counterexample & repair**:
  - `Papers.arxiv_2305_07140.erratum_line412_galoisField_three_two` (`Papers/arxiv_2305_07140/HullConstruction.lean`) proves under standard Lean axioms that $\mathbb{F}_9 = \mathrm{GaloisField}\,3\,2$ satisfies $|\mathbb{F}_9| = 9 \equiv 1 \pmod 4$, $\mathrm{ringChar}\,\mathbb{F}_9 = 3 \not\equiv 1 \pmod 4$, $\neg \exists a \in \mathrm{ZMod}\,3,\, a^2 = -1$, yet $\exists a \in \mathbb{F}_9,\, 1 + a^2 = 0 \land a \neq 0$.
  - `Papers.arxiv_2305_07140.exists_sq_eq_neg_one_of_mod_four_eq_one` proves directly from the cyclicity of $\mathbb{F}_q^\times$ that $1 + a^2 = 0$ has a nonzero root $a \in \mathbb{F}_q$ whenever $q = |\mathbb{F}_q| \equiv 1 \pmod 4$ (even when $p \equiv 3 \pmod 4$). Thus Theorem 1(ii) (`Papers.arxiv_2305_07140.exists_code_hullDim_minDist_of_mod_four_eq_one`) and construction $G_2 = [\Delta \mid B \mid a B]$ remain completely valid, as instantiated over $\mathbb{F}_9$ in `Papers.arxiv_2305_07140.exists_code_galoisField_three_two_hullDim_minDist` ($[12, 2]_9$-codes of minimum distance $\ge 4$ for every $t \in \{0, 1, 2\}$).

### Minor Notational Slips

- **`main.tex:297`**: The Hamming distance sum writes upper limit $n$ instead of the ambient block length $m$ (`Fin m` is used throughout).
- **`main.tex:372–373`**: Line 372 refers to $\mathcal{C}_i$ as spanned by the "columns" of $B_i$ (the matrix $B_i$ defined in Eq. (2.5), has rows $g_1, \dots, g_i$, matching $x \cdot B_i = y$), and line 373 writes $y_i$ in place of $y_j$ in the $j$-th coordinate equation.
- **`main.tex:408`**: Writes that $\mathcal{C}_1 \cap \mathcal{C}_1^{\perp}$ has dimension $l$ instead of $t$.

## Source & Attribution

- **Title**: *Linear Codes with Prescribed Hull Dimension and Minimum Distance*
- **Author(s)**: Ghurumuruhan Ganesan
- **Copyright**: Copyright © 2023 Ghurumuruhan Ganesan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.07140 (`arXiv:2305.07140v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All compiled definitions, intermediate counting and block-matrix lemmas, asymptotic bounds, and main existence theorems of `arXiv:2305.07140v1` are formalized and proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). No external axioms, megatheorems, or unproven conjecture hypotheses are used.

For a finite field $\mathbb{F}_q$ (`[Field F] [Fintype F] [DecidableEq F]` with $q = |F|$), a linear code $\mathcal{C} \subseteq \mathbb{F}_q^m$ is represented as a canonical `TauCeti.LinearCode F (Fin m)` (`Submodule F (Fin m → F)`) of dimension $k = \mathrm{Module.finrank}_F(\mathcal{C})$. Its Euclidean dual is `C.euclideanDual` (`Submodule.euclideanDual`), its Euclidean hull is `C.euclideanHull = C ⊓ C.euclideanDual` of dimension $t = \mathrm{C.hullDim}$ (`Submodule.hullDim`), and its minimum Hamming distance is `(C : Set (Fin m → F)).hammingMinDist` (`Set.hammingMinDist`).

Theorem 1 establishes that whenever integers $m \ge k \ge 1$, $1 \le d \le m$, and $0 \le t \le k$ and prime power $q \ge 2$ satisfy the Gilbert–Varshamov-type inequality
$$1 + \sum_{j=0}^{d-1} (q - 1)^{j+1} \binom{m}{j} < q^{m - 2k + 2},$$
there exist linear codes over $\mathbb{F}_q$ of dimension $k$ and hull dimension $t$ in every characteristic and residue class modulo $4$:
1. **Even $q$**: an $[m + k, k]_q$-code $\mathcal{C}_1 \subseteq \mathbb{F}_q^{m+k}$ with hull dimension $t$ and minimum distance at least $d$.
2. **$q \equiv 1 \pmod{4}$**: a $[2m + k, k]_q$-code $\mathcal{C}_2 \subseteq \mathbb{F}_q^{2m+k}$ with hull dimension $t$ and minimum distance at least $2d$.
3. **$q \equiv 3 \pmod{4}$**: a $[3m + k, k]_q$-code $\mathcal{C}_3 \subseteq \mathbb{F}_q^{3m+k}$ with hull dimension $t$ and minimum distance at least $3d$.

The formalization also captures the paper's full two-step proof architecture (Step 1 inductive fiber-counting proof of the unnumbered $\mathbb{P}(J_k)$ display bound at `main.tex:388–390` producing $k$ linearly independent, mutually orthogonal vectors spanning a code of minimum distance at least $d$; Step 2 block-matrix generator constructions $G_1 = [\mathrm{diag}(\alpha) \mid B]$, $G_2 = [\Delta \mid B \mid a B]$, and $G_3 = [\Delta \mid B \mid a B \mid b B]$ via `Matrix.fromCols` and `TauCeti.reindex` with diagonal Gram matrices $G G^T$), the binomial-unimodality sufficient condition $(d + 1) \binom{m}{d - 1} < q^{m - 2k - d + 2}$, the binary-entropy asymptotic threshold $\epsilon < \epsilon_0(\delta, q) = \frac{1}{2}\bigl(1 - \delta - \frac{H_2(\delta)}{\log_2 q}\bigr)$ proved via `Real.qaryEntropyBase 2`, complementary dual ($t = 0$, `Submodule.IsLCD`) and self-orthogonal ($t = k$, `Submodule.IsSelfOrthogonal`) specializations, and concrete non-degenerate witnesses over `ZMod 2`, `ZMod 5`, `GaloisField 3 2` ($q = 9$), and `ZMod 3`.

One minor Case-1 proof discrepancy at `main.tex:412` (claiming $q = p^r \equiv 1 \pmod 4$ gives $p \equiv 1 \pmod 4$ and a root of $a^2 \equiv -1 \pmod p$, which fails at $q = 9 = 3^2$) is logged with a machine-checked counterexample over `GaloisField 3 2` and repaired directly in $\mathbb{F}_q$ in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper Section / Result (`arXiv:2305.07140v1`) | Lean 4 Module | Key Declarations (`namespace Papers.arxiv_2305_07140`) |
|:--- |:--- |:--- |
| Section 2, lines 292–299, 334, 375, 407–409: $[m, k]_q$-space characterization, LCD ($t = 0$) and self-orthogonal ($t = k$) bridges, weight vs. minimum distance equivalence, mutual orthogonality, diagonal-Gram hull theorem, $\theta(q, m, d)$, and `TauCeti.repetitionCode` witnesses | `Papers/arxiv_2305_07140/Defs.lean` | `finrank_eq_iff_exists_basis`, `hullDim_eq_zero_iff_isLCD`, `hullDim_eq_finrank_iff_isSelfOrthogonal`, `le_hammingMinDist_iff_hammingNorm`, `IsMutuallyOrthogonal`, `hullDim_generatedBy_of_diagonal_gram`, `hullTheta`, `hullTheta_eq_mul_hammingBallVolume`, `hullDim_repetitionCode_zmod_two_fin_three` |
| Section 2, lines 323–330 & 336–392: Step 1 inductive `Fin.snoc` characterizations, Equations (2.3)–(2.9) and the unnumbered $\mathbb{P}(J_k)$ bound (`lines 388–390`), existence of a mutually orthogonal minimum-distance basis/matrix, binomial unimodality condition (2.2), and asymptotic binary-entropy rate threshold $\epsilon_0(\delta, q)$ | `Papers/arxiv_2305_07140/OrthogonalBasis.lean` | `mem_euclideanDual_span_rows_iff_mulVec_eq_zero`, `card_compl_spanFinset_eq_sub`, `card_euclideanDualSpanFinset`, `card_badDistFinset_le_hullTheta`, `le_card_validExtensionFinset`, `le_prob_goodBasisFinset`, `exists_mutuallyOrthogonal_basis_minDist`, `exists_mutuallyOrthogonal_matrix_minDist`, `one_add_hullTheta_lt_of_choose_lt`, `hullRateThreshold`, `rpow_qaryEntropyBase_lt_iff_lt_hullRateThreshold`, `eventually_choose_lt_of_lt_hullRateThreshold` |
| Section 2, lines 395–423: Step 2 block-matrix hull constructions $G_1$ (even $q$, primitive element $\beta^2$), $G_2$ ($q \equiv 1 \pmod 4$), and $G_3$ ($q \equiv 3 \pmod 4$) via `Matrix.fromCols` and `TauCeti.reindex`, Gram matrix identities $G G^T$, distance amplification, and Line 412 counterexample | `Papers/arxiv_2305_07140/HullConstruction.lean` | `exists_primitiveRoot_sq_of_even_card`, `evenHullGeneratorMatrix`, `evenHullGeneratorMatrix_mul_transpose`, `exists_code_hullDim_minDist_of_basis_even`, `exists_sq_eq_neg_one_of_mod_four_eq_one`, `modFourOneHullGeneratorMatrix`, `modFourOneHullGeneratorMatrix_mul_transpose`, `exists_code_hullDim_minDist_of_basis_mod_four_eq_one`, `erratum_line412_galoisField_three_two`, `exists_add_sq_eq_neg_one_of_mod_four_eq_three`, `modFourThreeHullGeneratorMatrix`, `modFourThreeHullGeneratorMatrix_mul_transpose`, `exists_code_hullDim_minDist_of_basis_mod_four_eq_three` |
| Section 2, lines 295–296, 302–311 & 325–330: Main Theorem 1 `(i)`, `(ii)`, `(iii)`, combined and prime-power formulations, binomial-unimodality and asymptotic rate-threshold corollaries, LCD/self-orthogonal specializations, and `ZMod 2`, `ZMod 5`, `GaloisField 3 2`, `ZMod 3` witnesses | `Papers/arxiv_2305_07140/MainTheorem.lean` | `le_and_dist_le_of_one_add_hullTheta_lt`, `exists_code_hullDim_minDist_of_even`, `exists_code_hullDim_minDist_of_mod_four_eq_one`, `exists_code_hullDim_minDist_of_mod_four_eq_three`, `exists_code_hullDim_minDist_main`, `exists_code_hullDim_minDist_of_isPrimePow`, `exists_code_hullDim_minDist_asymptotic_even`, `exists_isLCD_code_minDist_of_even`, `exists_isSelfOrthogonal_code_minDist_of_even`, `exists_code_zmod_two_hullDim_minDist`, `exists_code_zmod_five_hullDim_minDist`, `exists_code_galoisField_three_two_hullDim_minDist`, `exists_code_zmod_three_hullDim_minDist` |
| Top-level umbrella export | `Papers/arxiv_2305_07140/` | Re-exports `Defs`, `OrthogonalBasis`, `HullConstruction`, and `MainTheorem` |
