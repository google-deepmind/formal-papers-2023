# Formalization of `arXiv:2304.14141v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Konstantinos Gaitanas, *"On subset sums of $\mathbb{Z}_n^{\times}$ which
are equally distributed modulo $n$"* (`arXiv:2304.14141v1`).

All theorems, lemmas, and disproofs in this formalization are proved in
`namespace Papers.arxiv_2304_14141` exclusively under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

**Scope note on repaired and refuted claims**:
- **Repaired erratum**: Theorem 2.2, Part 2 (Section 2, `main.tex:102-110`) contains two
  transcription discrepancies in its literal statement — condition **(Ia)** at $q = 21$ and
  condition **(II)** at $q = 1449$. Both literal discrepancies are disproved and the full sharp
  repaired biconditional (`theorem_2_2_part2_repaired`) is proved in full under standard Lean
  axioms, together with its direct downstream application to Theorem 2.3, Part 2 for odd $r$
  (`theorem_2_3_part2_repaired_of_odd_orderOfTwoMod`; details in [Formalization Notes](#formalization-notes)).
- **Refuted literal claims**: Two literal statements in `arXiv:2304.14141v1` are irreparably false
  as printed in the even-order regime and are formally disproved here under standard Lean axioms
  (see [Formalization Notes](#formalization-notes)):
  1. Literal Theorem 2.3 (Section 2, `main.tex:116-122`) when the multiplicative order $r$ of
     $2 \pmod q$ is even, refuted at $q = 17$ ($r = 8$).
  2. The even-$r$ case of Theorem 3.2 (Section 3.2, `main.tex:189`), refuted at $q = 5$
     ($r = 4$).

All sound and repaired results of the paper — including Theorem 1.1, Theorem 2.1, Theorem 2.2
Parts 1 and 2 (repaired), Theorem 2.3 for odd $r$ (Parts 1 and 2, including the repaired composite
arithmetic formulation), Remark 1 (Morrie's law and the sine-product/logarithmic transposition),
Theorem 2.4, Remark 2, Section 3.1 (Cases 1*, 2*, and Remark 3), Lemma 3.1, and Theorem 3.2 Case 1
(odd $r$) — are proved in full under standard Lean axioms.

## Source & Attribution

- **Title**: *On subset sums of $\mathbb{Z}_n^{\times}$ which are equally distributed modulo $n$*
- **Author(s)**: Konstantinos Gaitanas
- **Copyright**: Copyright © 2023 Konstantinos Gaitanas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.14141 (`arXiv:2304.14141v1`); DOI: https://doi.org/10.1007/s00013-023-01853-2; arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and the companion [Formalization Notes](#formalization-notes) section are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| File | Contents & Paper Correspondence |
| --- | --- |
| [`Papers/arxiv_2304_14141/`](Papers/arxiv_2304_14141/) | Umbrella re-exporting all nine submodules |
| [`Defs.lean`](Papers/arxiv_2304_14141/Defs.lean) | Subset sums $\sum(A)$, $\sum(A)^{(s)}$, equidistribution modulo $n$, $\mathbb{Z}_n^{\times}$, `orderOfTwoMod`, primitive roots, Definition 2.1 (`IsGeomProgMod`, `signedPowTwoBlock`), and folded residues $\langle x \rangle$ (`main.tex:67-127`) |
| [`Preliminary.lean`](Papers/arxiv_2304_14141/Preliminary.lean) | Theorem 1.1 (`nonemptySubsetSums_units_equidistributed`, `zmodSubsetSumCount_units_eq`) and Theorem 2.1 (Parts 1–3, `theorem_2_1`) (`main.tex:72-96`) |
| [`ChatterjeeDhillon.lean`](Papers/arxiv_2304_14141/ChatterjeeDhillon.lean) | Baker reduction to $\mathbb{Q}$-linear independence and Theorem 2.2, Part 1 (`theorem_2_2_part1`) (`main.tex:98-101`) |
| [`ChatterjeeDhillonPart2Analytic.lean`](Papers/arxiv_2304_14141/ChatterjeeDhillonPart2Analytic.lean) | Literal and repaired predicates for Theorem 2.2, Part 2, Dirichlet $L(1, \chi)$ orthogonality reduction, and `AllPrimeComplementsGenerated` equivalence (`main.tex:102-110`) |
| [`ChatterjeeDhillonPart2Groups.lean`](Papers/arxiv_2304_14141/ChatterjeeDhillonPart2Groups.lean) | Cyclic unit-group, Legendre-symbol, and CRT subgroup-generation classification for `AllPrimeComplementsGenerated` (`main.tex:102-110`) |
| [`ChatterjeeDhillonPart2.lean`](Papers/arxiv_2304_14141/ChatterjeeDhillonPart2.lean) | Complete repaired biconditional for Theorem 2.2, Part 2 (`theorem_2_2_part2_repaired`), $q = 21$ disproof of literal condition (Ia) (`not_theorem_2_2_part2_literal`), and $q = 1449$ disproof of literal condition (II) (`not_linearIndependent_cyclotomicLogFamily2_1449`) (`main.tex:102-110`) |
| [`MainTheorem.lean`](Papers/arxiv_2304_14141/MainTheorem.lean) | Theorem 2.4 (`theorem_2_4`), Remark 2 (`remark_2_near_equidistribution`), Remark 1 (Eq. (4), `morrie_law_mul`, `morrie_law_div`), Theorem 2.3 analytic steps (Eqs. (1)–(3)), odd-order decomposition, and $q = 17$ disproof of literal Theorem 2.3 (`not_theorem_2_3_literal`) (`main.tex:116-166`) |
| [`CountingSets.lean`](Papers/arxiv_2304_14141/CountingSets.lean) | Section 3.1 leader counts (Cases 1*, 2*, Remark 3), Lemma 3.1 (`lemma_3_1_eq`), Theorem 3.2 binomial evaluations and configuration counts, and $q = 5$ disproof of the literal even-$r$ formula (`not_theorem_3_2_even_literal`) (`main.tex:167-203`) |
| [`OddOrderTheorems.lean`](Papers/arxiv_2304_14141/OddOrderTheorems.lean) | End-to-end proofs of Theorem 2.3 (Parts 1 and 2, including `theorem_2_3_part2_repaired_of_odd_orderOfTwoMod` and its $q = 161$ non-vacuity witness) and Theorem 3.2, Case 1 for odd multiplicative order $r$ (`theorem_3_2_odd_order`) (`main.tex:116-129, 186-197`) |
| [Formalization Notes](#formalization-notes) | Detailed mathematical notes and formal theorem pointers for the repaired and refuted literal statements |

## Formalization Notes

Reference version: Konstantinos Gaitanas, *"On subset sums of $\mathbb{Z}_n^{\times}$ which are
equally distributed modulo $n$"*, `arXiv:2304.14141v1` (`main.tex`).

All disproofs, sharp repairs, and non-vacuity witnesses below are proved in
`namespace Papers.arxiv_2304_14141` under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

---

### 1. Theorem 2.2, Part 2 (Section 2, `main.tex:102-110`): Repaired Conditions (Ia) and (II)

- **Compiled claims**: In `main.tex:104-110`, Gaitanas transcribes the Chatterjee–Dhillon (2020)
  characterization of when $L_2(q) \cup \{\pi\}$ is linearly independent over
  $\overline{\mathbb{Q}}$ for an odd composite integer $q \ge 3$ with at least two distinct prime
  factors. Two clauses in the printed statement contain transcription discrepancies:
  1. **Condition (Ia) (`main.tex:105`)**: for $q = p_1^{a_1} p_2^{a_2}$ with
     $p_1 \equiv p_2 \equiv 3 \pmod 4$, the text prints:
     > *(Ia) when $p_1 \equiv p_2 \equiv 3 \pmod 4$: $p_1$ is a semi-primitive root $\pmod{p_2^{a_2}}$
     > and $p_2$ is a semi-primitive root $\pmod{p_1^{a_1}}$ or vice versa.*
  2. **Condition (II) (`main.tex:107`)**: for $q = p_1^{a_1} p_2^{a_2} p_3^{a_3}$ with
     $p_1 \equiv p_2 \equiv p_3 \equiv 3 \pmod 4$, the text prints pairwise coprimality of
     $\frac{p^i - 1}{2}$ (meaning $\frac{p_i - 1}{2}$ rather than $\frac{\varphi(p_i^{a_i})}{2}$).
- **Mathematical discrepancies and sharp repair**:
  1. **Condition (Ia) ($q = 21 = 3 \cdot 7$)**: By quadratic reciprocity, if
     $p_1 \equiv p_2 \equiv 3 \pmod 4$ are distinct primes, then
     $\left(\frac{p_1}{p_2}\right) = -\left(\frac{p_2}{p_1}\right)$. Because a semi-primitive root
     modulo $p^a$ must be a quadratic residue modulo $p$, $p_1$ and $p_2$ cannot both be
     semi-primitive roots modulo $p_2^{a_2}$ and $p_1^{a_1}$ simultaneously. Hence literal
     condition **(Ia)** is never satisfied, whereas at $q = 21 = 3 \cdot 7$ the family
     $L_2(21) \cup \{\pi\}$ is $\overline{\mathbb{Q}}$-linearly independent: $3$ is a *primitive*
     root modulo $7$ and $7$ is a *semi-primitive* root modulo $3$. The sharp repair requires one
     of $p_1 \pmod{p_2^{a_2}}$, $p_2 \pmod{p_1^{a_1}}$ to be a *primitive* root and the other to be
     a *semi-primitive* root (matching Chatterjee–Dhillon 2020).
  2. **Condition (II) ($q = 1449 = 3^2 \cdot 7 \cdot 23$)**: In the group-theoretic criterion
     $\langle -1, p_k \rangle = (\mathbb{Z}/(q / p_k^{a_k})\mathbb{Z})^{\times}$ for each $k$, the
     Chinese Remainder Theorem requires the half-orders $\frac{\varphi(p_i^{a_i})}{2} =
     p_i^{a_i - 1} \cdot \frac{p_i - 1}{2}$ to be pairwise coprime, not merely $\frac{p_i - 1}{2}$.
     At $q = 3^2 \cdot 7 \cdot 23 = 1449$, the values $\frac{p_i - 1}{2} \in \{1, 3, 11\}$ are
     pairwise coprime and all six primitive/semi-primitive root conditions in **(IIa)** hold, yet
     $\gcd(\varphi(3^2)/2, \varphi(7)/2) = \gcd(3, 3) = 3 \ne 1$, so $L_2(1449) \cup \{\pi\}$ is
     $\overline{\mathbb{Q}}$-linearly dependent.
  3. **Full repaired biconditional and downstream Theorem 2.3, Part 2**: Under the repaired
     disjunction `ChatterjeeDhillonPart2RepairedCond q` (fixing both **(Ia)** and **(II)**), the
     full biconditional holds for all odd composite $q \ge 3$, and chains directly into Theorem 2.3,
     Part 2 for odd multiplicative order $r$.
- **Formalization**:
  - Quadratic reciprocity obstruction to literal **(Ia)**:
    `Papers.arxiv_2304_14141.not_both_isSemiPrimitiveRootMod_of_mod_four_eq_three`
    (`ChatterjeeDhillonPart2.lean`).
  - Counterexample to literal **(Ia)** at $q = 21$ and disproof of the literal biconditional:
    `Papers.arxiv_2304_14141.chatterjeeDhillonCondI_Repaired_21`,
    `Papers.arxiv_2304_14141.linearIndependent_cyclotomicLogFamily2_21`,
    `Papers.arxiv_2304_14141.not_theorem_2_2_part2_literal`.
  - Counterexample to literal **(II)** at $q = 1449$:
    `Papers.arxiv_2304_14141.chatterjeeDhillonCondII_Literal_1449`,
    `Papers.arxiv_2304_14141.not_linearIndependent_cyclotomicLogFamily2_1449`.
  - Full sharp repaired biconditional and non-vacuity witness:
    `Papers.arxiv_2304_14141.ChatterjeeDhillonCondI_Repaired`,
    `Papers.arxiv_2304_14141.ChatterjeeDhillonCondII_Repaired`,
    `Papers.arxiv_2304_14141.ChatterjeeDhillonPart2RepairedCond`
    (`ChatterjeeDhillonPart2Analytic.lean`),
    `Papers.arxiv_2304_14141.theorem_2_2_part2_repaired`,
    `Papers.arxiv_2304_14141.theorem_2_2_part2_hypotheses_nonempty`
    (`ChatterjeeDhillonPart2.lean`).
  - Downstream repaired Theorem 2.3, Part 2 (odd $r$) and joint non-vacuity witness at
    $q = 161 = 7 \cdot 23$:
    `Papers.arxiv_2304_14141.theorem_2_3_part2_repaired_of_odd_orderOfTwoMod`,
    `Papers.arxiv_2304_14141.theorem_2_3_part2_repaired_hypotheses_nonempty`
    (`OddOrderTheorems.lean`).

---

### 2. Theorem 2.3 (Section 2, `main.tex:116-129`): Even Multiplicative Order $r$

- **Compiled claim**: In `main.tex:116-122`, Theorem 2.3 states that if $q$ is an odd prime power
  (or satisfies Theorem 2.2, Part 2 with $1, \frac{q-1}{2}, \frac{q+1}{2}, q-1 \notin A$) and $A$
  is a multiset of elements from $\mathbb{Z}_q^{\times}$ whose non-empty subset sums are equally
  distributed modulo $q$, then $A$ decomposes into disjoint sets $B_1, \dots, B_t$ of size
  $r = \mathrm{ord}_q(2)$, each of the form $\{b_i \cdot (\pm 2^{j-1}) : 1 \le j \le r\}$.
- **Mathematical discrepancy**: The proof on `main.tex:126` constructs a cycle
  $a_j \equiv \pm 2 a_{j-1} \pmod q$ assuming it returns to $a_1$ only after $r$ steps. However,
  when $r = \mathrm{ord}_q(2)$ is **even**, $2^{r/2} \equiv -1 \pmod q$, so the folded-residue
  cycle closes after only $r/2$ steps ($\langle 2^{r/2} a_1 \rangle = \langle -a_1 \rangle =
  \langle a_1 \rangle$). Consequently, an equidistributed subset of size $r$ can be assembled from
  two $r/2$-element signed half-blocks lying in *different* cosets of $\langle 2 \rangle$, which
  cannot be written as an $r$-element signed geometric progression with ratio $\pm 2$.
- **Counterexample ($q = 17$, $r = 8$)**: Take the odd prime $q = 17$ ($r = \mathrm{ord}_{17}(2) =
  8$) and the $8$-element subset
  $$A = \{16, 2, 13, 9, 3, 6, 12, 7\} \subseteq \mathbb{Z}_{17}^{\times},$$
  combining the half-block $\{16, 2, 13, 9\} \subseteq \langle 2 \rangle$ with the half-block
  $\{3, 6, 12, 7\} \subseteq 3\langle 2 \rangle$. Every residue class in $\mathbb{Z}_{17}$ appears
  exactly $15 = (2^8 - 1)/17$ times among the non-empty subset sums of $A$, yet $2^8 \equiv 1
  \pmod{17}$ while $3^8 \equiv -1 \pmod{17}$, so $A$ does not lie in a single coset of
  $\langle 2 \rangle$ and admits no decomposition into $8$-element signed blocks of ratio $\pm 2$.
- **Formalization**:
  - Concrete counterexample and verification:
    `Papers.arxiv_2304_14141.counterexampleSetQ17`,
    `Papers.arxiv_2304_14141.isFinsetEquidistributedMod_counterexampleSetQ17`,
    `Papers.arxiv_2304_14141.not_exists_signedPowTwoMultiset_decomposition_counterexampleSetQ17`,
    `Papers.arxiv_2304_14141.counterexample_theorem_2_3_q17` (`MainTheorem.lean`).
  - Public disproof of the literal statement:
    `Papers.arxiv_2304_14141.not_theorem_2_3_literal`.
  - Standing-hypothesis non-vacuity witness:
    `Papers.arxiv_2304_14141.theorem_2_3_hypotheses_nonempty`.
  - Sound odd-$r$ regime (proved end-to-end):
    `Papers.arxiv_2304_14141.theorem_2_3_part1_of_odd_orderOfTwoMod`,
    `Papers.arxiv_2304_14141.theorem_2_3_part1_finset_of_odd_orderOfTwoMod`,
    `Papers.arxiv_2304_14141.theorem_2_3_part2_of_odd_orderOfTwoMod`,
    `Papers.arxiv_2304_14141.theorem_2_3_part2_repaired_of_odd_orderOfTwoMod`
    (`OddOrderTheorems.lean`).
  - Downstream results not formalized (depend on Theorem 2.3 in the even-$r$ regime): the
    even-$r$ case of Theorem 2.3 (`main.tex:116-129`, Parts 1 and 2) and the informal uniqueness
    corollary of Remark 1 (`main.tex:131`) for even $r$.

---

### 3. Theorem 3.2 (Section 3.2, `main.tex:186-203`): Even-$r$ Formula for $\mathcal{E}(q)$

- **Compiled claim**: In `main.tex:186-190`, Theorem 3.2 asserts that for an odd prime power $q$
  with $r = \mathrm{ord}_q(2)$ even, the number $\mathcal{E}(q)$ of subsets
  $A \subseteq \mathbb{Z}_q^{\times}$ with equally distributed non-empty subset sums is
  $$\mathcal{E}(q) = (2^{r/2} + 1)^{\varphi(q)/r} - 1.$$
- **Mathematical discrepancy**: Two independent issues invalidate the even-$r$ formula:
  1. In `main.tex:199`, the proof counts $2^{r/2}$ periodic choices of signs inside each even-order
     block $B_i$ as distinct subsets of $\mathbb{Z}_q^{\times}$. Because $2^{r/2} \equiv -1
     \pmod q$, flipping the common sign of the pair $(b_i 2^{j-1}, b_i 2^{j-1+r/2})$ merely swaps
     those two elements within $B_i$, so all $2^{r/2}$ valid sign assignments generate the exact
     same underlying set $\langle 2 \rangle b_i$
     (`toFinset_signedPowTwoBlock_eq_cosetPowTwoFinset_of_even`), yielding only $2^t - 1$ non-empty
     coset-block unions (`card_nonemptyCosetBlockUnions_of_even`), not $(2^{r/2} + 1)^t - 1$.
  2. When $t = \varphi(q)/r \ge 2$ (such as $q = 17$, $r = 8$), the failure of Theorem 2.3 for
     even $r$ produces additional equidistributed subsets (like `counterexampleSetQ17`) that are
     not unions of full $r$-element coset blocks at all.
- **Counterexample ($q = 5$, $r = 4$)**: For the odd prime $q = 5$, $r = \mathrm{ord}_5(2) = 4$ is
  even and $\varphi(5) = 4$. By Theorem 2.1(2), any non-empty equidistributed subset of
  $\mathbb{Z}_5^{\times}$ has cardinality divisible by $4$, so $\mathbb{Z}_5^{\times}$ itself is
  the unique such subset ($\mathcal{E}(5) = 1$), whereas $(2^{4/2} + 1)^{4/4} - 1 = 5 - 1 = 4 \ne
  1$.
- **Formalization**:
  - Concrete counterexample at $q = 5$:
    `Papers.arxiv_2304_14141.equidistributedUnitsSubsetCount_five`,
    `Papers.arxiv_2304_14141.counterexample_theorem_3_2_q5` (`CountingSets.lean`).
  - Public disproof of the literal even-$r$ formula:
    `Papers.arxiv_2304_14141.not_theorem_3_2_even_literal`.
  - Standing-hypothesis non-vacuity witness:
    `Papers.arxiv_2304_14141.theorem_3_2_hypotheses_nonempty`.
  - Sound odd-$r$ case (Case 1 of Theorem 3.2, proved end-to-end):
    `Papers.arxiv_2304_14141.theorem_3_2_odd_order` (`OddOrderTheorems.lean`).
  - Downstream results not formalized: the even-$r$ branch of Theorem 3.2 (`main.tex:189, 198-201`).
- **Minor typo in proof**: `main.tex:192` prints $kq = \frac{2^r - 1}{q}$ where $k =
  \frac{2^r - 1}{q}$ (so $kq = 2^r - 1$, as correctly used on `main.tex:195`).
