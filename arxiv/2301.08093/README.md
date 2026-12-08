# Some Generalized Jordan Maps on Triangular Rings Force Additivity

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sk Aziz, Arindam Ghosh, and Om Prakash, *"Some generalized Jordan maps on triangular rings force additivity"*, `arXiv:2301.08093v1` (`main.tex`). All definitions, intermediate lemmas, examples, and main theorems are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on the canonical shared triangular-ring carrier `FormalTriangular A B M` (`PaperLib.RingTheory.Noetherian.FormalTriangular`, `PaperLib.RingTheory.TriangularRing.Defs`).

## Formalization Notes

This section records a minor hypothesis discrepancy identified during the Lean 4 formalization of Sk Aziz, Arindam Ghosh, and Om Prakash, *"Some generalized Jordan maps on triangular rings force additivity"*, `arXiv:2301.08093v1` (`main.tex`). All results in the paper are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Theorem 2.1 (`main.tex` lines 155–182): `2`-torsion-freeness or additivity of $\tau$ in the first conclusion

- **Location in compiled source**: Section 2, Theorem 2.1 (`main.tex` lines 155–179) and the opening sentence of its proof discussion (`main.tex` lines 181–182).
- **Source statement**: Theorem 2.1 states that if $\mathcal{T} = \mathrm{Tri}(A, M, B)$ is a triangular ring satisfying Conditions (i)–(iii) (where $A$ and $B$ are rings with identity) and $\delta, \tau : \mathcal{T} \to \mathcal{T}$ satisfy
  $$\delta(ab + ba) = \delta(a)b + a\tau(b) + \delta(b)a + b\tau(a), \qquad \tau(ab + ba) = \tau(a)b + a\tau(b) + \tau(b)a + b\tau(a)$$
  for all $a, b \in \mathcal{T}$, then $\delta$ is additive, and *"Moreover, if $\mathcal{T}$ is $2$-torsion free, then $\delta$ is a generalized Jordan derivation."* Line 181 justifies the additivity of $\tau$ before Lemmas 2.2–2.6 by citing Theorem 3.1 of B. L. M. Ferreira, *"Jordan derivations on triangular matrix rings"*, Extracta Math. **30** (2015), no. 2, 181–190: *"Since $\tau : \mathcal{T} \to \mathcal{T}$ satisfies all the conditions in Theorem 3.1 of [Ferreira 2015], $\tau$ is additive."*
- **Mathematical analysis**: Testing the anticommutator functional equation $\tau(ab + ba) = \tau(a)b + a\tau(b) + \tau(b)a + b\tau(a)$ against a diagonal idempotent $e_{ii}$ produces factors of $2$ in the $(i, i)$-corner (since $e_{ii} x + x e_{ii} = 2 x_{ii} + x_{12}$), so recovering additivity of $\tau$ on diagonal entries requires `2`-torsion-freeness. In characteristic `2`, diagonal entries of $e_{ii} x + x e_{ii}$ vanish identically. Consequently, over $A = B = M = \mathbb{Z}/2\mathbb{Z}$, the triangular ring $\mathcal{T} = \mathrm{Tri}(\mathbb{Z}/2\mathbb{Z}, \mathbb{Z}/2\mathbb{Z}, \mathbb{Z}/2\mathbb{Z})$ satisfies Definition 1.1 and Conditions (i)–(iii) of Theorem 2.1, and the map
  $$\delta\begin{pmatrix} a & m \\ 0 & b \end{pmatrix} = \tau\begin{pmatrix} a & m \\ 0 & b \end{pmatrix} = \begin{pmatrix} ab & 0 \\ 0 & ab \end{pmatrix}$$
  satisfies both $\tau(xy + yx) = \tau(x)y + x\tau(y) + \tau(y)x + y\tau(x)$ and $\delta(xy + yx) = \delta(x)y + x\tau(y) + \delta(y)x + y\tau(x)$ for all $x, y \in \mathcal{T}$, yet $\delta$ (and $\tau$) is not additive because $\delta(e_{11} + e_{22}) = e_{11} + e_{22} \ne 0 = \delta(e_{11}) + \delta(e_{22})$.
- **Lean 4 counterexample, repairs, and non-vacuity witness**:
  - **Counterexample under Conditions (i)–(iii) in characteristic `2`**: `Papers.arxiv_2301_08093.der1_char_two_counterexample` (`Papers/arxiv_2301_08093/GeneralizedJordanDerivations.lean`) proves under standard Lean axioms that `FormalTriangular (ZMod 2) (ZMod 2) (ZMod 2)` satisfies `IsTriangularBimodule` and `IsRightFaithfulRing` on both unital corners, and that `charTwoCounterexampleMap` satisfies `IsJordanMulMap` and `IsGenJordanMulMap` while failing `IsAdditiveMap`.
  - **First sharp form (assuming $\tau$ is additive, without `2`-torsion-freeness)**: Lemmas 2.2–2.6 (`Papers.arxiv_2301_08093.lem1`–`Papers.arxiv_2301_08093.lem5`) and the first part of Theorem 2.1 (`Papers.arxiv_2301_08093.der1_of_tau_additive`) are proved in any characteristic assuming `IsAdditiveMap τ` (`main.tex` line 182).
  - **Second sharp form (assuming `2`-torsion-freeness of $\mathcal{T}$)**: `Papers.arxiv_2301_08093.ferreira_2015_thm3_1` proves from `IsTwoTorsionFree (FormalTriangular A B M)` and `IsJordanMulMap τ` that $\tau$ is additive and a Jordan derivation, and `Papers.arxiv_2301_08093.der1` deduces that $\delta$ is additive and a generalized Jordan derivation associated with $\tau$.
  - **Standing-hypothesis non-vacuity witness**: `Papers.arxiv_2301_08093.der1_nonvacuous_int` verifies that `FormalTriangular ℤ ℤ ℤ` and its off-diagonal projection `x ↦ offDiagMk ℤ ℤ ℤ x.offDiag` jointly inhabit all hypotheses of `der1`.
- **Impact on Conjecture 2.8 (`main.tex` lines 493–514)**: Because Conjecture 2.8 is obtained by dropping Condition (iii) from Theorem 2.1 while keeping the same additivity conclusion without `2`-torsion-freeness, the same characteristic-`2` counterexample `Papers.arxiv_2301_08093.der1_char_two_counterexample` also refutes Conjecture 2.8 as stated (`Papers.arxiv_2301_08093.NonUnitalGenJordanAdditivityConjecture`). Thus `2`-torsion-freeness (or additivity of $\tau$) is likewise required for the additivity conclusion of Conjecture 2.8.

## Source & Attribution

- **Title**: *Some generalized Jordan maps on triangular rings force additivity*
- **Author(s)**: Sk Aziz, Arindam Ghosh, Om Prakash
- **Copyright**: Copyright © 2023 Sk Aziz, Arindam Ghosh, Om Prakash (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.08093 (`arXiv:2301.08093v1`); arXiv math.RA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- **`Papers/arxiv_2301_08093/Defs.lean`** — Section 1 (*Introduction* and Definition 1.1, `main.tex` lines 68–152):
  - Functional equations and ring map predicates: `IsAdditiveMap`, `IsJordanDerivationMap`, `IsGeneralizedJordanDerivationWith`, `IsGeneralizedJordanDerivation`, `IsLeftCentralizerMap`, `IsRightCentralizerMap`, `IsTwoSidedCentralizerMap`, `IsMNDerivation`, and `isMNDerivation_one_one_iff_isDerivation` (proving that an `(1, 1)`-derivation on a `2`-torsion-free ring is a derivation `Ring.IsDerivation`).
  - `n`-torsion-freeness (`IsNTorsionFree`), equivalence with `IsTwoTorsionFree` at `n = 2` (`isNTorsionFree_two_iff_isTwoTorsionFree`), even parity of `m * n * (m + n)` (`two_dvd_mul_mul_add`), and automatic `2`-, `m`-, `n`-, `(m + n)`-, `(2 * m)`-, and `(2 * n)`-torsion-freeness of any `m * n * (m + n)`-torsion-free additive group.
  - Elementwise prime and semi-prime rings (`IsElementwisePrimeRing`, `IsElementwiseSemiprimeRing`), equivalence with `IsSemiprimeRing` (`isElementwiseSemiprimeRing_iff_isSemiprimeRing`), `IsElementwisePrimeRing.isElementwiseSemiprimeRing`, and `isElementwiseSemiprimeRing_prod_int` / `not_isElementwisePrimeRing_prod_int` showing that $\mathbb{Z} \times \mathbb{Z}$ is semi-prime but not prime.
  - Definition 1.1 (`IsTriangularBimodule`), equivalence with `FaithfulSMul` and `IsNondegenerateSMul` (`isTriangularBimodule_iff`), one-sided ring faithfulness (`IsRightFaithfulRing`, `IsLeftFaithfulRing`), Peirce corner subsets `T11`, `T12`, `T22`, and corner-annihilation lemmas (`eq_zero_of_mul_diagRight_and_mul_offDiagMk`, `eq_zero_of_diagLeft_mul_and_offDiagMk_mul`, `eq_zero_of_mul_diagRight_and_mul_diagLeft`).
  - Non-unital rings of integer multiples `MultiplesInt k`, `EvenInt = 2ℤ`, `ThreeInt = 3ℤ`, their lack of multiplicative identity (`evenInt_not_exists_identity`, `threeInt_not_exists_identity`), and the non-unital triangular ring $\mathrm{Tri}(2\mathbb{Z}, \mathbb{Z}, 3\mathbb{Z}) = \mathrm{FormalTriangular}\ \mathrm{EvenInt}\ \mathrm{ThreeInt}\ \mathbb{Z}$ (`instIsTriangularBimoduleEvenThreeInt`).
- **`Papers/arxiv_2301_08093/GeneralizedJordanDerivations.lean`** — Section 2 (*Generalized Jordan Derivations on Triangular Rings*, `main.tex` lines 153–515):
  - Functional equations `IsJordanMulMap` and `IsGenJordanMulMap`, together with `IsJordanMulMap.map_zero` and `IsGenJordanMulMap.map_zero` ($\delta(0) = 0$).
  - Lemmas 2.2–2.6 (`lem1_left`, `lem1_right`, `lem1`, `lem2`, `lem3`, `lem4_left`, `lem4_right`, `lem4`, `lem5`).
  - Ferreira (2015), Theorem 3.1 (`ferreira_2015_thm3_1`) on `2`-torsion-free triangular rings with unital corners.
  - Theorem 2.1 (`der1_of_tau_additive` under additive $\tau$, and `der1` on `2`-torsion-free triangular rings with unital corners), together with the non-vacuity witness `der1_nonvacuous_int` on `FormalTriangular ℤ ℤ ℤ` and the characteristic-`2` counterexample `der1_char_two_counterexample` on `FormalTriangular (ZMod 2) (ZMod 2) (ZMod 2)` (documented in `## Formalization Notes`).
  - Example 2.7 (`ex1Tau`, `ex1Delta`, `ex1Tau_properties`, `ex1Delta_isAdditiveMap`, `ex1Delta_isGenJordanMulMap`, `ex1Delta_isGeneralizedJordanDerivationWith`) on $\mathrm{Tri}(2\mathbb{Z}, \mathbb{Z}, 3\mathbb{Z})$.
  - Conjecture 2.8 (`NonUnitalGenJordanAdditivityConjectureFor`, `NonUnitalGenJordanAdditivityConjecture`).
- **`Papers/arxiv_2301_08093/TwoSidedCentralizers.lean`** — Section 3 (*Two-Sided Centralizers on Triangular Rings*, `main.tex` lines 516–983):
  - Multiplicative two-sided centralizer condition `IsMulTwoSidedCentralizer` and `IsMulTwoSidedCentralizer.map_zero` ($T(0) = 0$).
  - Lemmas 3.2–3.7 (`lem3_2_left`, `lem3_2_right`, `lem3_2`, `lem3_3`, `lem3_3_offDiagMk`, `lem3_4`, `lem3_5`, `lem3_6_left`, `lem3_6_right`, `lem3_6`, `lem3_7`).
  - Theorem 3.1 (`thm3_1`, `thm3_1_isCentralizer`) and non-unital non-vacuity witness `thm3_1_evenThreeInt_scale` on $\mathrm{Tri}(2\mathbb{Z}, \mathbb{Z}, 3\mathbb{Z})$.
  - Example 3.8 (`ex3_8_elem`, `ex3_8_mul_mul_eq_zero`, `ex3_8_ne_zero`, `ex3_8_not_isElementwiseSemiprimeRing`, `ex3_8_not_isSemiprimeRing`, `ex3_8_not_isElementwisePrimeRing`).
- **`Papers/arxiv_2301_08093/MNDerivations.lean`** — Section 4 (*$(m, n)$-Derivations on Triangular Rings*, `main.tex` lines 985–1437):
  - Multiplicative `(m, n)`-derivation condition `IsMulMNDerivation` and `IsMulMNDerivation.map_zero` ($D(0) = 0$).
  - Lemmas 4.2–4.7 (`lem4_2_left`, `lem4_2_right`, `lem4_2`, `lem4_3`, `lem4_4`, `lem4_5`, `lem4_6_left`, `lem4_6_right`, `lem4_6`, `lem4_7`).
  - Theorem 4.1 (`der3`, `der3_of_pos`) and non-unital non-vacuity witness `der3_nonvacuous_evenThreeInt` on $\mathrm{Tri}(2\mathbb{Z}, \mathbb{Z}, 3\mathbb{Z})$.
- **`Papers/arxiv_2301_08093/`** — Top-level umbrella module re-exporting all four sections.

## Scope

Every theorem in `Papers.arxiv_2301_08093` is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero external megatheorem axioms.

Conjecture 2.8 (`main.tex` lines 493–514), which the authors pose as an open question for non-unital triangular rings, is formalized as the `Prop` definitions `NonUnitalGenJordanAdditivityConjectureFor` and `NonUnitalGenJordanAdditivityConjecture`. As stated (without `2`-torsion-freeness in the additivity conclusion), Conjecture 2.8 is also refuted in characteristic `2` by `Papers.arxiv_2301_08093.der1_char_two_counterexample`.

See `## Formalization Notes` for details on the `2`-torsion-freeness hypothesis in Theorem 2.1 and its impact on Conjecture 2.8.
