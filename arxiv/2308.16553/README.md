# *The seating couple problem in even case* (`arXiv:2308.16553v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mariusz Meszka, Anita Pasotti, and Marco Antonio Pellegrini, *The seating couple problem in even case* (`arXiv:2308.16553v1`, `main.tex`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s, zero megatheorem axioms, and zero conjecture axioms.

## Source & Attribution

- **Title**: *The seating couple problem in even case*
- **Author(s)**: Mariusz Meszka, Anita Pasotti, Marco Antonio Pellegrini
- **Copyright**: Copyright © 2023 Mariusz Meszka, Anita Pasotti, Marco Antonio Pellegrini (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.16553v1 (`arXiv:2308.16553v1`); arXiv math.CO (2023-08-31)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Verification Scope

- **Namespace & Carriers**: Every declaration lives in `Papers.arxiv_2308_16553`, built on `Mathlib` canonical types: subgraphs of `SimpleGraph.completeGraph (Fin v)`, `SimpleGraph.Subgraph.IsMatching`, `SimpleGraph.Subgraph.IsPerfectMatching`, `Multiset ℕ`, `Finset.Icc`, `ZMod v`, and `Equiv.Perm (Fin v)`.
- **Axioms**: Every theorem verifies unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Zero megatheorem axioms and zero open-conjecture axioms are introduced; open conjectures (`BacherConjecture`, `PasottiPellegriniConjecture`, `EvenPrimeSeatingConjecture`) are formalized strictly as Lean `Prop` definitions, and cited external theorems (Preissmann–Mischler / Karasev–Petrov via Dyson's constant-term identity and `PaperLib.RingTheory.MvPolynomial.CombinatorialNullstellensatz`, Kohen–Sadofschi Costa via Marshall Hall's theorem, Pasotti–Pellegrini, Skolem, and O'Keefe) are proved directly in Lean under standard Lean axioms.
- **Formalization Notes**: Five proof/example discrepancies in Section 3 (`main.tex` lines 696–700, 792, 827/838, 864, and 894) do not affect the truth of any main theorem and are documented with Lean counterexample witnesses and sharp repairs under `## Formalization Notes` below.
- **Contextual Literature Notes**: Section 1 mentions computer checks for $v \le 23$ and partial results for $S = \{1, 2, t\}$ with $\gcd(v, t) = 1$ and $t \le 11$ (`[PP]`), partial constructive prime results (`[R]`), and the Buratti–Horak–Rosa conjecture (`[BM]`, `[OPPS]`), and Section 5 poses two general open research questions alongside Conjecture 3; all formal definitions, conjectures, theorems, propositions, lemmas, corollaries, and examples in the compiled paper are formalized below.

## Formalization Notes

Every discrepancy below was identified while formalizing Mariusz Meszka, Anita Pasotti, and Marco Antonio Pellegrini, *The seating couple problem in even case* (`arXiv:2308.16553v1`, `main.tex`). All main theorem, proposition, lemma, and corollary statements in the paper hold as stated; each note below concerns a proof construction or worked numerical example in Section 3 and is accompanied by a verified counterexample witness and sharp repair under standard Lean axioms.

1. **Proof of Theorem 3.9, matching $B$ overlap (`main.tex:696-700`, `arXiv:2308.16553v1`)**
   - **Discrepancy**: When $d = \gcd(x, 2n) > 1$ and $a$ is odd, lines 698–700 define the matching $B = \{\{2iy, (2i+1)y\} \bmod 2n : i \in [0, d-1]\}$ for the edge $\{0, \bar{y}\}$ of length $\bar{y}$ in $\bar{F}$, claiming $V(B) = \{du + iy : i \in [0, 2d-1]\}$ (with $u = 0$). However, $\bar{y} = \min(\xi, 2m - \xi)$ where $\xi \equiv y \pmod{2m}$, so $\bar{y}$ can equal $-y \pmod{2m}$ rather than $y \pmod{2m}$. In that case, $(2d - 1)y \not\equiv d\bar{y} + (d - 1)y \pmod{2n}$ and $V(B)$ can collide with an $A_0$ block.
   - **Witness & Repair**: For $n = 9, x = 3, y = 5, a = 3$ ($d = 3, m = 3, \bar{y} = 1 \equiv -5 \pmod{6}$), `Papers.arxiv_2308_16553.oddCoprimeK18_naiveB_overlap` proves that vertex `2` belongs to both the unshifted matching $B$ and the $A_0$ block for the edge $\{4, 5\}$ of $\bar{F}$. Replacing $B$ by the shifted matching $B' = \{\{d\bar{y} + 2iy, d\bar{y} + (2i+1)y\} \bmod 2n : i \in [0, d-1]\}$ ensures $V(B') = \{0 + iy, d\bar{y} + iy : i \in [0, d-1]\}$; this is verified explicitly on $K_{18}$ in `Papers.arxiv_2308_16553.oddCoprimeK18Witness_spec` and in general inside `Papers.arxiv_2308_16553.exists_perfectMatching_two_odd_coprime`.
   - **Boundary note (`main.tex:673`)**: Line 673 also writes $1 \le z < m$ for $n = dm, x = dz$; when $x = n$ ($n$ odd, $a$ even), one has $m = 1$ and $z = 1 = m$. Because $a$ must be even in that boundary case (by condition (1), since $a < n = d_x$), Case I still holds directly on $K_2$ with $\bar{F} = F'$, and `Papers.arxiv_2308_16553.exists_perfectMatching_two_odd_coprime` holds without restricting $x < n$.

2. **Decomposition sum condition in equation (3.1) (`main.tex:792`, `arXiv:2308.16553v1`)**
   - **Discrepancy**: Line 792 writes the constraint on the component multiplicities $a_0, \dots, a_{d-1}$ as $\sum_{i=0}^{d-1} a_i = n$, whereas $a_i$ counts the edges of length $\bar{y}$ in $F_i$ and therefore must sum to $a$ (as used in Examples 3.11–3.15, e.g. $a_0 + \dots + a_4 = 6 = a \ne 30 = n$ at line 853).
   - **Witness & Repair**: Formalized with the exact condition $\sum_{i=0}^{d-1} a_i = a$ in `Papers.arxiv_2308_16553.exists_pm_twoLengths_iff_exists_family` and illustrated by `Papers.arxiv_2308_16553.twoLengthsExample311_family` (where $\sum a_i = 6 \ne 30$).

3. **Proof of Theorem 1.4, Case (3) bound $e_x \le \bar{n}/2$ and Case II (`main.tex:827, 838`, `arXiv:2308.16553v1`)**
   - **Discrepancy**: Line 827 asserts $s < e_x \le \bar{n}/2$ and $t < e_y \le \bar{n}/2$, and Case II (line 838) takes $L_{q-1} = \{\bar{x}^s, \bar{y}^{\bar{n}-s}\}$. Since $\bar{x}, \bar{y}$ are odd and $e_x \mid \bar{n}$, it is possible that $e_x = \bar{n}$ (equivalently $\bar{x} = \bar{n}$, $\bar{n}$ odd), violating $e_x \le \bar{n}/2$ and making $\bar{n} - s$ odd and strictly between $1$ and $e_x = \bar{n}$ when $s > 0$.
   - **Witness & Repair**: For $n = 15, x = 15, y = 3, a = 8$ ($d = 3, \bar{n} = 5, \bar{x} = 5, \bar{y} = 1, e_x = 5 = \bar{n}, q = 1, r = 3, s = 2$), `Papers.arxiv_2308_16553.not_exists_pm_K10_five2_one3` proves that line 838's component $L_0 = \{5^2, 1^3\}$ admits **no** perfect matching of $K_{10}$. Theorem 1.4 holds as stated (`Papers.arxiv_2308_16553.exists_isPerfectMatching_twoLengths_iff`): when $e_x = \bar{n}$, $a$ must be even (by condition (3)(a), since $a < d\bar{n} = d_x$ and $d_x > da$) and every component $L_i$ requires an even count $a_i \in [0, \bar{n}-1]$, which is always achievable by distributing the even integer $a \le d(\bar{n}-1)$ evenly into $2\lfloor \dots \rfloor$ pieces across the $d$ matchings; for $(15, 15, 3, 8)$ this repair is verified in `Papers.arxiv_2308_16553.exists_pm_K30_fifteen7_three8_family` (realizing $\{5^1, 1^4\}, \{5^1, 1^4\}, \{5^5\}$ on $K_{10}$) and `Papers.arxiv_2308_16553.exists_pm_K30_fifteen7_three8`. (Symmetrically, the formalization also handles $e_y = \bar{n}$.)

4. **Example 3.12 (`main.tex:864`, `arXiv:2308.16553v1`)**
   - **Discrepancy**: For $n = 25, x = 10, y = 15, a = 5$, line 864 writes "$d_x$ does divides $n$" (omitting "not"), whereas $d_x = \gcd(10, 50) = 10$ does not divide $25$.
   - **Witness & Repair**: `Papers.arxiv_2308_16553.twoLengthsExample312_dx_not_dvd` proves $\gcd(10, 50) = 10 \nmid 25$ and $10 \le 2 \cdot 5$, placing the example in Case (1)(b); `Papers.arxiv_2308_16553.twoLengthsExample312_family` and `Papers.arxiv_2308_16553.twoLengthsExample312` verify the $K_{10}$ components and assembled $K_{50}$ matching.

5. **Example 3.15 (`main.tex:894`, `arXiv:2308.16553v1`)**
   - **Discrepancy**: For $n = 75, x = 45, y = 25, a = 59$ ($d = 5, \bar{n} = 15$), line 894 describes $F_0, \dots, F_4$ as perfect matchings of $K_{90}$, whereas $2\bar{n} = 30$.
   - **Witness & Repair**: `Papers.arxiv_2308_16553.not_exists_pm_K90_five15` proves that no perfect matching of $K_{90}$ realizes $\{5^{15}\}$ (a perfect matching of $K_{90}$ has $45$ edges), while `Papers.arxiv_2308_16553.twoLengthsExample315_family` constructs the five matchings on $K_{30}$ and `Papers.arxiv_2308_16553.twoLengthsExample315` constructs the assembled matching on $K_{150}$.

## Module Map

| Module | Contents |
| :--- | :--- |
| [Papers/arxiv_2308_16553/](Papers/arxiv_2308_16553/) | Standalone `public import` entry point re-exporting all 13 modules |
| [Defs.lean](Papers/arxiv_2308_16553/Defs.lean) | Circular/linear distances (`circDist`, `linearDist`), `edgeLengths`, `edgeLinearLengths`, `multiplicityList`, `IsNearOneFactor`, `subgraphOfDisjointPairs`, `relabelUnit`, `shiftSubgraphNat`, `concatSubgraph`, `concatEvenBlocks`, Remark 2.1, $K_4$ & $K_{10}$ examples |
| [Preliminaries.lean](Papers/arxiv_2308_16553/Preliminaries.lean) | Section 2 Propositions 2.3–2.6, 2.8, 2.10, 2.11 and Examples 2.7, 2.9, 2.12 |
| [KingPrime.lean](Papers/arxiv_2308_16553/KingPrime.lean) | Section 1 odd-order involution equivalence, `BacherConjecture`, `PasottiPellegriniConjecture`, divisor necessity, $|S| \le 1$, Theorem 1.2 (odd-prime king's problem via Combinatorial Nullstellensatz & Good's proof of Dyson's identity) |
| [KohenSadofschiCosta.lean](Papers/arxiv_2308_16553/KohenSadofschiCosta.lean) | Marshall Hall's zero-sum theorem, unit subset-sum surjectivity in $\mathbb{Z}/n\mathbb{Z}$, Theorem 1.3 |
| [PasottiPellegriniTwo.lean](Papers/arxiv_2308_16553/PasottiPellegriniTwo.lean) | Section 1 Theorem 1.1, $|S| = 2$ (and $|S| \le 2$) case |
| [PasottiPellegriniThree.lean](Papers/arxiv_2308_16553/PasottiPellegriniThree.lean) | Section 1 Theorem 1.1, $S = \{1, 2, t\}$ non-coprime case and the $a + b \ge \lfloor (t-1)/2 \rfloor$ theorem |
| [TwoLengthsEven.lean](Papers/arxiv_2308_16553/TwoLengthsEven.lean) | Section 3 Theorem 3.1 and Examples 3.2–3.3 |
| [TwoLengthsOddLarge.lean](Papers/arxiv_2308_16553/TwoLengthsOddLarge.lean) | Section 3 Lemma 3.4, Example 3.5, Proposition 3.6, Lemma 3.7, Lemma 3.8 |
| [TwoLengthsOddCoprime.lean](Papers/arxiv_2308_16553/TwoLengthsOddCoprime.lean) | Section 3 Theorem 3.9, $B'$ boundary witnesses on $K_{18}$, Example 3.10 on $K_{28}$ and $K_{84}$ |
| [TwoLengthsMain.lean](Papers/arxiv_2308_16553/TwoLengthsMain.lean) | Theorem 1.4, equation (3.1) equivalence, Examples 3.11–3.15, counterexample witnesses/repairs, Section 5 Conjecture 3 & unconditional cases |
| [UniformMultiplicity.lean](Papers/arxiv_2308_16553/UniformMultiplicity.lean) | Section 4 Skolem sequences, Proposition 4.1, Corollary 4.2, Example 4.3, Proposition 4.4, Example 4.5 |
| [UniformMultiplicityEven.lean](Papers/arxiv_2308_16553/UniformMultiplicityEven.lean) | Section 4 Proposition 4.6, Examples 4.7–4.8, Corollary 4.9, Example 4.10, Proposition 4.11 |
| [HookedSkolem.lean](Papers/arxiv_2308_16553/HookedSkolem.lean) | Hooked Skolem sequences, O'Keefe's theorem, near $1$-factors realizing $[1, n]$, Theorem 1.1 $|S| = n$ case, and combined `pasottiPellegrini_thm` |

## Theorem & Claim Correspondence

| Source Reference (`main.tex`) | Mathematical Claim | Lean Declaration(s) |
| :--- | :--- | :--- |
| §1 (L88–95) | Involution vs. near $1$-factor equivalence | `IsKingInvolution`, `exists_isNearOneFactor_iff_exists_isKingInvolution` |
| §1 (L100–111) | Circular length $\ell$, $\ell(F)$, $L$, near $1$-factor | `circDist`, `edgeLengths`, `multiplicityList`, `IsNearOneFactor` |
| Conj. 1 (L113) | Coprime odd-order seating conjecture | `BacherConjectureFor`, `BacherConjecture` |
| Conj. 2 / Condition (1.1) (L118–131) | Pasotti–Pellegrini conjecture & divisor necessity | `PasottiPellegriniDivisorCond`, `PasottiPellegriniConjecture`, `pasottiPellegriniDivisorCond_of_isNearOneFactor`, `PasottiPellegriniConjecture.bacherConjecture` |
| Thm. 1.1 (L133–140) | Combined Theorem 1.1 ($|S|=1, 2, n$ or $S=\{1,2,t\}$ non-coprime) | `pasottiPellegrini_thm` |
| Thm. 1.1 (1), $|S|=1$ (L133–138) | Odd-order conjecture for $|S| \le 1$ | `exists_isNearOneFactor_replicate_iff`, `pasottiPellegriniConjectureFor_of_card_toFinset_le_one` |
| Thm. 1.1 (1), $|S|=2$ (L133–138) | Odd-order conjecture for $|S| = 2$ | `exists_isNearOneFactor_twoLengths_odd_order`, `pasottiPellegriniConjectureFor_of_card_toFinset_eq_two` |
| Thm. 1.1 (1), $|S|=n$ (L133–138) | Odd-order conjecture for $|S| = n$ via hooked Skolem sequences | `IsHookedSkolemSequence`, `exists_isHookedSkolemSequence_iff`, `exists_isNearOneFactor_icc`, `pasottiPellegriniConjectureFor_of_card_toFinset_eq_n` |
| Thm. 1.1 (2) (L139) | Odd-order conjecture for $S = \{1, 2, t\}$, $\gcd(t, 2n+1) > 1$ | `exists_isNearOneFactor_one_two_not_coprime`, `pasottiPellegriniConjectureFor_of_one_two_not_coprime` |
| §1 (L142) | Sufficiency for $\{1^a, 2^b, t^c\}$ when $a + b \ge \lfloor (t-1)/2 \rfloor$ | `exists_isNearOneFactor_one_two_of_le` |
| Thm. 1.2 (L150–152) | Odd-prime king's problem | `exists_disjointPairs_prime`, `exists_isNearOneFactor_prime`, `exists_king_solution_of_odd_prime` |
| Thm. 1.3 (L160–163) | Even-order coprime lengths ($K_{2n}$) | `marshallHall_zeroSum`, `exists_disjointPairs_of_coprime`, `exists_isPerfectMatching_of_coprime` |
| §1 Ex. (L169) | $K_4$ realization of $\{2^2\}$ | `antipodalMatchingK4`, `antipodalMatchingK4_spec` |
| Thm. 1.4 (L180–202, L772–845) | Complete two-length classification on $K_{2n}$ | `exists_pm_twoLengths_iff_exists_family`, `exists_isPerfectMatching_twoLengths_iff` |
| §2 (L214–222) | Linear length $\ell'$ and shifted graphs $\Gamma + k$ | `linearDist`, `edgeLinearLengths`, `shiftSubgraphNat` |
| Rem. 2.1 & Ex. 2.2 (L224–235) | Disjoint concatenation $F_1 \cup (F_2 + v_1)$ and $K_{10}$ counterexample | `concatSubgraph`, `edgeLinearLengths_concatSubgraph`, `edgeLengths_concat_ne_add_counterexample` |
| Prop. 2.3 (L241–252) | Divisor multiplicity upper bound $(2n-d)/2$ for $d \mid 2n, d \nmid n$ | `card_filter_dvd_le_of_isPerfectMatching` |
| Prop. 2.4 (L254–268) | Even number of even edge lengths | `even_card_filter_even_of_isPerfectMatching`, `even_sum_even_multiplicity_of_isPerfectMatching` |
| Prop. 2.5 (L273–286) | Congruence-class blowup $K_{2n} \to K_{2nc}$ | `exists_isPerfectMatching_map_mul`, `exists_isPerfectMatching_multiplicity_mul` |
| Prop. 2.6 (L288–302) | Congruence-class decomposition $K_{2nc} \to K_{2n}$ | `exists_isPerfectMatching_of_forall_dvd`, `exists_isPerfectMatching_of_multiplicity_mul` |
| Ex. 2.7 (L306–312) | Non-existence of $\{4^3, 6^7\}$ on $K_{20}$ | `not_exists_isPerfectMatching_K20_four3_six7` |
| Prop. 2.8 & Ex. 2.9 (L316–340) | Single-length characterization $\{x^n\}$ and $K_{24}$ $\{9^{12}\}$ example | `exists_isPerfectMatching_replicate_iff`, `uniformMatchingK24Nine_spec` |
| Prop. 2.10 (L343–355) | Non-existence of $\{x, y, n^{n-2}\}$ | `not_exists_isPerfectMatching_pair_add_antipodal` |
| Prop. 2.11 & Ex. 2.12 (L359–383) | Asymptotic sufficiency ($R$ even, $a_1 \ge S$) and $K_{70}$ example | `exists_isPerfectMatching_of_even_and_sum_le_one`, `asymptoticExampleK70_spec` |
| Thm. 3.1 (L396–454) | Even-length coprime two-length classification | `exists_isPerfectMatching_twoLengths_even` |
| Exs. 3.2–3.3 (L457–493) | $K_{40}$ $\{5^6, 12^{14}\}$ and $K_{42}$ $\{7^{13}, 12^8\}$ | `twoLengthsEvenExampleK40_spec`, `twoLengthsEvenExampleK42_spec` |
| Lem. 3.4 & Ex. 3.5 (L500–582) | Realization of $\{1^a, x^{n-a}\}$ ($a \ge n/2$, odd $x$) & $K_{18}$ example | `exists_perfectMatching_one_odd_of_half_le`, `oddLargeExampleK18_spec` |
| Prop. 3.6 (L586–598) | Realization of $\{1^a, x^{n-a}\}$ ($\gcd(x, 2n) = 1$) | `exists_perfectMatching_one_coprime` |
| Lem. 3.7 (L601–614) | Realization of $\{1^a, n^{n-a}\}$ ($n$ odd, $a$ even) | `exists_perfectMatching_one_halfOrder`, `exists_perfectMatching_one_halfOrder_of_even` |
| Lem. 3.8 (L620–631) | Signed modular sum obstruction for odd lengths | `exists_signed_sum_modEq_of_odd_edgeLengths`, `exists_signed_sum_modEq_of_odd_two_lengths`, `not_exists_perfectMatching_K12_one_three_five` |
| Thm. 3.9 & Ex. 3.10 (L634–765) | Odd two-length classification with $\gcd(d_x, d_y)=1$ & $K_{28}, K_{84}$ examples | `exists_perfectMatching_two_odd_coprime`, `oddCoprimeExampleBarF_spec`, `oddCoprimeExampleK84_spec` |
| Exs. 3.11–3.15 (L848–897) | Worked decomposition examples for Theorem 1.4 | `twoLengthsExample311`–`twoLengthsExample315`, `*_family` |
| §4 Skolem defs & Ex. (L905–917) | Skolem sequences, order-5 $K_{10}$ matching, Skolem's theorem | `IsSkolemSequence`, `skolemMatchingK10_spec`, `exists_isSkolemSequence_iff` |
| Prop. 4.1 (L920–930) | $\{1, \dots, n\}$ on $K_{2n}$ iff $n \equiv 0, 1 \pmod 4$ | `exists_isPerfectMatching_icc_iff`, `exists_isPerfectMatching_icc_and_eq_linear_iff` |
| Cor. 4.2 & Ex. 4.3 (L932–946) | Antitone block-Skolem lists and $K_{56}$ example | `exists_isPerfectMatching_multiplicityList_of_antitone`, `skolemBlockExampleK56_spec` |
| Prop. 4.4 & Ex. 4.5 (L951–969) | Uniform odd lists $\{1^t, 3^t, \dots\}$ and $K_{32}$ example | `exists_isPerfectMatching_oddUniformList_iff`, `oddUniformExampleK32_spec` |
| Prop. 4.6 & Exs. 4.7–4.8 (L971–1049) | Uniform even lists $\{2^t, 4^t, \dots\}$ and $K_{24}, K_{112}$ examples | `exists_isPerfectMatching_evenUniformList_iff`, `evenUniformExampleK24_spec`, `evenUniformExampleK112_spec` |
| Cor. 4.9 & Ex. 4.10 (L1051–1074) | Uniform consecutive lists $\{1^t, \dots, (n/t)^t\}$ and $K_{56}$ example | `exists_isPerfectMatching_consecutive_replicate_iff`, `consecutiveUniformExampleK56_spec` |
| Prop. 4.11 (L1078–1091) | Lists $\{1^2, \dots, (n-2)^2, n\}$ and $\{2^2, \dots, (n-1)^2, n\}$ | `exists_isPerfectMatching_odd_replicate_two_add_antipodal`, `exists_isPerfectMatching_even_replicate_two_add_antipodal` |
| Conj. 3 (L1107–1117) | Prime even-count conjecture & unconditional $|S| \le 2, p=3$ cases | `EvenPrimeSeatingConjecture`, `even_filter_even_of_isPerfectMatching_prime`, `evenPrimeSeatingConjectureFor_of_card_toFinset_le_two`, `evenPrimeSeatingConjectureFor_three` |
