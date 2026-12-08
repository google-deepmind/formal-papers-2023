# Formalization of `arXiv:2310.18067v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Ivan Eryganov, Jaroslav Hrdina, and Aleš Návrat, *"Quantization of Two- and Three-player Cooperative Games Based on QRA"* (`arXiv:2310.18067v1`).

## Source & Attribution

- **Title**: *Quantization of Two- and Three-player Cooperative Games Based on QRA*
- **Author(s)**: Ivan Eryganov, Jaroslav Hrdina, Aleš Návrat
- **Copyright**: Copyright © 2023 Ivan Eryganov, Jaroslav Hrdina, Aleš Návrat (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.18067 (`arXiv:2310.18067`, formalized from `arXiv:2310.18067v1`); arXiv math.QA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions and theorems in this formalization are verified entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero megatheorems, and zero external conjecture hypotheses. Every formalizable mathematical definition, lemma, theorem, closed-form formula, boundary table, qualitative regime, QRA circuit identity, and numerical benchmark in the compiled text of `article.tex` (lines 1–921) is formalized cleanly on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers.

- **GAALOP C++ code snippets (`article.tex` Listings 1, 3, and 5)**: Formalized algebraically inside $\mathrm{QRA}(2)$ and $\mathrm{QRA}(3)$. In Section 4.2 Listing 1 (`article.tex:532–561`, lines 547 and 558), where the printed code has a parameter typo (`gamma23` inside `J13`) and duplicates `S3 = J2*J3*J1`, the formalization proves full 6-permutation ordering invariance with the intended parameter $\gamma_{13}$ (`qraJ2_ordering_invariance`).
- **Section 6 Figure 7 / Regime 5 (`article.tex:844, 871–876`, `51.png`)**: Formalized both at the literal caption parameters $(\gamma_{123}=1, \gamma_{12}=\pi/3, \gamma_{13}=3\pi/4, \gamma_{23}=\pi/3, p_2=3\pi/4)$ (`ex2QShapley_regime5`, `ex2QShapley_regime5_interior_strict_gt_corners`) and at $\gamma_{123}=0$ matching the plotted surface in `51.png` (`ex2QShapley_regime5_false`, `ex2QShapley_regime5_false_interior_strict_gt_corners`), proving the strict interior maximum phenomenon in both cases.
- **Statement repairs and counterexamples**: Verified mathematical discrepancies in `article.tex` are repaired and equipped with compiling counterexamples on the genuine carriers; see `## Formalization Notes` below.

## Formalization Notes

1. **Bell-state relative phase (`article.tex:162`, `arXiv:2310.18067v1`)**:
   - Line 162 states that at maximal entanglement $\gamma = \pi / 2$, $\hat{J}(\pi / 2)$ creates the two-qubit Bell state $(\ket{00} + \ket{11}) / \sqrt{2}$. For the entanglement matrix $\hat{J}(\gamma)$ explicitly defined in lines 155–160, evaluating on $\ket{00}$ yields $\hat{J}(\pi/2)\ket{00} = (\ket{00} + i\ket{11})/\sqrt{2} \neq (\ket{00} + \ket{11})/\sqrt{2}$ (`Papers.arxiv_2310_18067.twoPlayerEntangleOp_pi_div_two_ket00`, `Papers.arxiv_2310_18067.twoPlayerEntangleOp_pi_div_two_ne_real_bell`) because the $(4, 1)$ matrix entry (mapping $\ket{00}$ to $i\sin(\gamma/2)\ket{11}$, symmetric to the $(1, 4)$ entry) is $i\sin(\gamma/2)$. All Born-rule coalition probabilities on line 163 remain unchanged ($p(\emptyset) = |1/\sqrt{2}|^2 = 1/2$, $p(N) = |i/\sqrt{2}|^2 = 1/2$; `Papers.arxiv_2310_18067.coalitionProb_twoPlayerEntangleOp_pi_div_two`).

2. **Table 4 off-diagonal corners (`article.tex:202, 204, 610–611`, Table 4, `arXiv:2310.18067v1`)**:
   - For $\gamma = \pi / 4$, Table 4 prints `0.146 \phi_1(N, v)` at $(p_1, p_2) = (0, \pi/2)$ (line 202) and `0.854 \phi_1(N, v)` at $(p_1, p_2) = (\pi/2, 0)$ (line 204), and lines 610–611 state that Eq. (7) accords with Tables 3–5. Both the quantum Shapley definition (`article.tex:179`) and Eq. (7) (`article.tex:604–609`) yield $\sin^2(\pi/8)\,v(\{1\}) = \frac{2 - \sqrt{2}}{4}\,v(\{1\}) \approx 0.146\,v(\{1\})$ at $(0, \pi/2)$ and $\cos^2(\pi/8)\,v(\{1\}) = \frac{2 + \sqrt{2}}{4}\,v(\{1\}) \approx 0.854\,v(\{1\})$ at $(\pi/2, 0)$. The repaired rows are proved in `Papers.arxiv_2310_18067.table4_row_zero` and `Papers.arxiv_2310_18067.table4_row_pi_div_two`, with the counterexample on `example1Game.toGame` in `Papers.arxiv_2310_18067.table4_off_diagonal_discrepancy`.

3. **Positivity condition for the superadditive deviation penalty (`article.tex:223`, `arXiv:2310.18067v1`)**:
   - Line 223 states that when $v(N) > v(\{1\}) + v(\{2\})$, every deviation from the classical scenario $(\gamma, p_1, p_2) = (0, \pi/2, \pi/2)$ penalizes the player. Under Section 2's general TU-game hypotheses (`article.tex:69`, $v : 2^N \to \mathbb{R}$, $v(\emptyset) = 0$), a strict penalty $\tilde{\phi}_i(N, v, \gamma, p_1, p_2) < \phi_i(N, v)$ at every $(\gamma, p_1, p_2) \in [0, \pi/2]^3 \setminus \{(0, \pi/2, \pi/2)\}$ requires $0 < \phi_i(N, v)$ (which holds automatically whenever $v(\{i\}) \ge 0$, as in monotone or simple games). Without $0 < \phi_i(N, v)$, e.g. for $v(\emptyset) = 0, v(\{0\}) = -2, v(\{1\}) = 0, v(\{0, 1\}) = 0$, we have $v(N) = 0 > -2 = v(\{0\}) + v(\{1\})$ while $\phi_0(N, v) = -1 < 0 = \tilde{\phi}_0(N, v, 0, 0, 0)$. Formalized in `Papers.arxiv_2310_18067.twoPlayerQuantumShapley_lt_of_superadditive`, `Papers.arxiv_2310_18067.twoPlayerQuantumShapley_lt_of_superadditive_of_nonneg`, `Papers.arxiv_2310_18067.twoPlayerQuantumShapley_lt_of_superadditive_counterexample`, and `Papers.arxiv_2310_18067.twoPlayerQuantumShapley_le_of_additive_nonneg`.

4. **Order of factors in the 3-qubit bra display (`article.tex:322`, `arXiv:2310.18067v1`)**:
   - Line 322 illustrates the 3-qubit bra conjugation rule as $\langle 111| = |111\rangle^\dagger \leftrightarrow (f_1^\dagger f_2^\dagger f_3^\dagger)^\dagger I = f_3 f_2 f_1 I$. By the anti-automorphism property $(ab)^\dagger = b^\dagger a^\dagger$ (`article.tex:284`) and $I^\dagger = I$, conjugating $|111\rangle = f_1^\dagger f_2^\dagger f_3^\dagger I$ yields $|111\rangle^\dagger = I^\dagger (f_1^\dagger f_2^\dagger f_3^\dagger)^\dagger = I f_3 f_2 f_1$, agreeing with the general bra formula $\langle a_1 \dots a_n| \leftrightarrow I (f_n)^{a_n} \cdots (f_1)^{a_1}$ (`article.tex:299–300`) and the Section 6 GAALOP script (`ket000*f3*f2*f1`, line 830). Because $f_1 I = 0$, $f_3 f_2 f_1 I = 0$ in $\mathrm{QRA}(3)$ whereas $I f_3 f_2 f_1 \neq 0$ (`Papers.arxiv_2310_18067.qraBra_three_111_reversal_comparison`).

5. **General $\mathrm{SWAP}(s, t)$ formula (`article.tex:470–527`, Theorem 4.2, Eqs. (4) & (5), `arXiv:2310.18067v1`)**:
   - Eq. (4) (lines 474–482) and Eq. (5) (lines 499–508) print the odd-parity prefactor as $f_s f_s^\dagger f_t f_t^\dagger - f_s^\dagger f_t - f_s f_t^\dagger - f_s^\dagger f_s f_t^\dagger f_t$, and line 510 states the middle-wire projector exponent condition as $a_i + b_i \in \{0, 1\}$. Moving $f_t^\dagger$ past an odd number of intermediate creation operators $f_i^\dagger$ negates only the swap terms $f_s^\dagger f_t$ and $f_s f_t^\dagger$ relative to Lemma 4.1, so the repaired odd-parity prefactor is $f_s f_s^\dagger f_t f_t^\dagger - f_s^\dagger f_t + f_s f_t^\dagger + f_s^\dagger f_s f_t^\dagger f_t$, and each intermediate wire requires complementary exponents $a_i + b_i = 1$. Formalized for all $n$ and $s < t$ in `Papers.arxiv_2310_18067.qraSwap`, `Papers.arxiv_2310_18067.qraEndAlgEquiv_qraSwap`, `Papers.arxiv_2310_18067.qraSwap_mul_qraKet`, and `Papers.arxiv_2310_18067.qraSwap_eq_qraSwapAdj`, with $\mathrm{QRA}(3)$ counterexamples in `Papers.arxiv_2310_18067.qraSwapPaperStrict_three_mul_qraKet_110`, `Papers.arxiv_2310_18067.qraSwapPaperStrict_three_mul_qraKet_111`, `Papers.arxiv_2310_18067.qraSwapPaperLeOne3_02_mul_qraKet_000`, and `Papers.arxiv_2310_18067.qraSwapPaperLeOne3_02_mul_qraKet_111`.

6. **Section 4.2 Listing 1 parameter typo (`article.tex:547, 558`) and Figure 7 / `51.png` (`article.tex:873–875`, `arXiv:2310.18067v1`)**:
   - Section 4.2 Listing 1 (`article.tex:532–561`) writes `sin(gamma23/2)` inside `J13` (line 547) and duplicates `S3=J2*J3*J1` (line 558); `Papers.arxiv_2310_18067.qraJ2_ordering_invariance` proves full 6-permutation ordering invariance with $\gamma_{13}$.
   - In Figure 7 (`51.png`), the caption (`article.tex:874`) specifies $\gamma_{123}=1$, while the plotted surface (`51.png`, $\tilde{\phi}_1(0,0) \approx 0.1631$, peak $> 0.20$) corresponds to $\gamma_{123}=0$ with the same $(\gamma_{12}, \gamma_{13}, \gamma_{23}, p_2) = (\pi/3, 3\pi/4, \pi/3, 3\pi/4)$. Both $\gamma_{123}=1$ (`Papers.arxiv_2310_18067.ex2QShapley_regime5*`) and $\gamma_{123}=0$ (`Papers.arxiv_2310_18067.ex2QShapley_regime5_false*`) are formalized and proved to achieve a strict interior maximum on $(0, \pi/2)^2$.

## Canonical Shared Carriers Reused

- **Cooperative games, Shapley value & simple/weighted majority games**:
  - `GameTheory.Coalition.shapleyValue`, `shapleyWeight`, `sum_shapleyValue`, `shapleyValue_comp_equiv`, `shapleyValue_eq_of_swap_invariant`, `shapleyValue_eq_zero_of_forall_insert_eq` (`PaperLib.Optimization.GameTheory.CoalitionInteraction`)
  - `GameTheory.Coalition.feasibleAllocations`, `restrictGame`, `arrivalPredecessors`, `SimpleGame`, `SimpleGame.ofWeightedMajority`, `SimpleGame.IsPivotal`, `SimpleGame.shapleyShubikIndex`, `shapleyValue_eq_sum_perm` (`PaperLib.Optimization.GameTheory.SimpleGame`)
- **Multi-qubit Hilbert spaces & Clifford algebras**:
  - `QuantumInformation.QubitSpace`, `ket`, `IsNormalizedState`, `bitFlip`, `bitFlipEquiv`, `bitSpin` (`PaperLib.LinearAlgebra.QuantumInformation.Defs`)
  - `CliffordAlgebra`, `CliffordAlgebra.ι`, `CliffordAlgebra.reverse`, `CliffordAlgebra.basis` (`Mathlib.LinearAlgebra.CliffordAlgebra.*`)
  - `CliffordAlgebra.complexConj`, `CliffordAlgebra.scalarTrace`, `CliffordAlgebra.finrank_eq_two_pow` (`TauCeti.LinearAlgebra.CliffordAlgebra.{Complexification,OrthogonalBasis,Dimension}`)

## Module Overview

| Module | Source sections (`article.tex`) | Key contents |
| :--- | :--- | :--- |
| [Defs.lean](Papers/arxiv_2310_18067/Defs.lean) | Sections 2–3 (lines 67–268) | Weighted majority Examples 1–2 (Tables 1–2, Shapley–Shubik indices), coalition–qubit equivalence, `quantumShapleyValue`, and multi-qubit protocol gate operators on `QubitSpace n` |
| [TwoPlayerGame.lean](Papers/arxiv_2310_18067/TwoPlayerGame.lean) | Sections 3.1, 5.1, 6 (lines 141–224, 575–612, 758–765) | Two-player EWL protocol Eq. (1), closed form Eq. (7), Tables 3–5, classical recovery, superadditive/subadditive comparisons, Example 1 `64%` evaluation, and Section 6 probability benchmark |
| [ThreePlayerGame.lean](Papers/arxiv_2310_18067/ThreePlayerGame.lean) | Sections 3.2, 4, 5.2, 6 (lines 225–273, 530–568, 660–682, 834–882) | Pairwise entanglement `threePlayerJ2Op`, 6-permutation ordering invariance, GHZ gate `threePlayerJ3Op`, 4-term state, classical recovery, and Example 2 Regimes 1–5 (Figures 3–7) |
| [QuantumRegisterAlgebra.lean](Papers/arxiv_2310_18067/QuantumRegisterAlgebra.lean) | Sections 4.1, 6 (lines 274–323, 749–757, 816–831) | Geometric algebras `\mathbb{G}_{2n} \subset \mathbb{G}_{2n+2}`, `QRA n`, conjugation `qraConj`, Witt basis CARs, Dirac dictionary, Jordan–Wigner spinor `*`-isomorphism `qraEndAlgEquiv`, Euclidean blade norm, and GAALOP Born rule |
| [CircuitIdentities.lean](Papers/arxiv_2310_18067/CircuitIdentities.lean) | Sections 4.1, 4.2, 5.2 (lines 324–527, 683–728) | Adjacent `SWAP(s, s+1)` (Lemma 4.1), repaired general `SWAP(s, t)` (Theorem 4.2) + 4 `QRA 3` discrepancy counterexamples, 2-gate and 5-parameter 3-gate parallel sign-changing rules, and `\hat{J}_3(1)` factorization |
| [QraGameRepresentations.lean](Papers/arxiv_2310_18067/QraGameRepresentations.lean) | Sections 4.2, 5.1, 5.2, 6 (lines 530–832) | Explicit `QRA 2` and `QRA 3` protocol realizations, Eq. (6), `qraJ2_ordering_invariance`, 4-term state, 64-monomial `qraStrategyTensor3`, and GAALOP coalition probability identities |
| [Papers/arxiv_2310_18067/](Papers/arxiv_2310_18067/) | Full paper | Root export module re-exporting all six formalization modules |
