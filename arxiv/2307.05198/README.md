# An Inversion Statistic on the Hyperoctahedral Group (`arXiv:2307.05198v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **"An Inversion Statistic on the Hyperoctahedral Group"** by Hasan Arslan,
Alnour Altoum, and Hilal Karakus Arslan (`arXiv:2307.05198v2`, 2023-07-11).

## Formalization Notes

The notes below record four localized statement discrepancies noted while formalizing Hasan Arslan,
Alnour Altoum, and Hilal Karakus Arslan, *"An Inversion Statistic on the Hyperoctahedral Group"*,
`arXiv:2307.05198v2` (2023-07-11). Each item below cites the exact compiled location in
`main.tex` (`arXiv:2307.05198v2`), explains the discrepancy, gives a
compiling counterexample on the paper's carriers, and points to the amended theorem proved under standard
Lean axioms. None of these items affect the validity of the paper's main theorems,
bijections, or generating-function identities.

### 1. Section 2, Eq. (4) (`main.tex` line 139)

- **Source statement (`arXiv:2307.05198v2`, Section 2, Eq. (4), line 139)**:
  $$\sum_{w \in B_n} q^{\mathrm{fmaj}(w)} = \prod_{i=1}^n [2i]_q = \prod_{i=1}^n q^{L(w)}.$$
- **Note**:
  The far right-hand side writes a product $\prod_{i=1}^n q^{L(w)}$ indexed by $i \in \{1, \dots, n\}$
  (leaving $w$ unbound) in place of the group sum $\sum_{w \in B_n} q^{L(w)}$ (cf. Theorem 3.6 on
  line 476, which states the Poincaré polynomial as $\sum_{w \in B_n} q^{\mathrm{inv}(w)} =
  \prod_{i=1}^n [2i]_q$). Even for $n = 1$ and $q = 2$, $\prod_{i=1}^1 2^{L(w)} = 2^{L(w)} \in
  \{1, 2\}$ for every $w \in B_1$, whereas $\prod_{i=1}^1 [2i]_2 = [2]_2 = 1 + 2 = 3$.
- **Counterexample in Lean**:
  `Papers.arxiv_2307_05198.flag2_rhs_prod_counterexample`
  (`Papers/arxiv_2307_05198/MahonianBijection.lean`).
- **Amended statement in Lean**:
  $$\sum_{w \in B_n} q^{\mathrm{fmaj}(w)} = \prod_{i=1}^n [2i]_q = \sum_{w \in B_n} q^{L(w)},$$
  formalized in `Papers.arxiv_2307_05198.sum_pow_flagMajorIndex_eq_prod_qNumber` and
  `Papers.arxiv_2307_05198.sum_pow_flagMajorIndex_eq_sum_pow_rootLength`
  (`Papers/arxiv_2307_05198/MahonianBijection.lean`).

### 2. Section 2, Definition 2.3 and Eq. (6) (`main.tex` lines 161–167)

- **Source statement (`arXiv:2307.05198v2`, Section 2, Definition 2.3 and Eq. (6), lines 161–167)**:
  In the $B_n$-type number system with bases $B_i = 2^i i!$, any positive integer $x$ can be
  uniquely written in the form $x = d_{n-1} B_{n-1} + \dots + d_1 B_1 + d_0 B_0$, where
  $n \in \mathbb{Z}^+$ and $d_i \in \{0, 1, \dots, 2i + 1\}$ for each $i = 0, \dots, n - 1$.
- **Note**:
  When the positive width $n \in \mathbb{Z}^+$ varies across arbitrary positive integers $x$,
  uniqueness requires the leading digit to be nonzero ($d_{n-1} \ne 0$), matching the iterative
  Euclidean stopping criterion $q_{n-1} = 0$ stated on lines 186–190. Without $d_{n-1} \ne 0$,
  appending higher-order zero digits preserves $\sum_{i=0}^{n-1} d_i B_i$: for $x = 1 > 0$, the
  width-$1$ representation $(1)$ ($1 \cdot B_0 = 1$) and the width-$2$ representation $(0 : 1)$
  ($0 \cdot B_1 + 1 \cdot B_0 = 1$) both satisfy $n \in \mathbb{Z}^+$ and
  $d_i \in \{0, \dots, 2i + 1\}$. Conversely, when $n$ is fixed (`SignedPerm n` inversion tables),
  leading zeros are permitted and $n$-digit tuples biject onto $\{0, 1, \dots, 2^n n! - 1\}$.
- **Counterexample in Lean**:
  `Papers.arxiv_2307_05198.radixEval_pos_not_unique_without_leading_ne_zero`
  (`Papers/arxiv_2307_05198/RadixSystem.lean`).
- **Amended statements in Lean**:
  Variable-width uniqueness for every positive integer $x > 0$ with $n \ge 1$ and $d_{n-1} \ne 0$
  is proved in `Papers.arxiv_2307_05198.existsUnique_pos_radixEval`, and fixed-width bijection
  onto `Fin (2 ^ n * n.factorial)` is proved in `Papers.arxiv_2307_05198.radixEquiv`
  (`Papers/arxiv_2307_05198/RadixSystem.lean`).

### 3. Section 2, Algorithm 1 (`main.tex` lines 199–210)

- **Source listing (`arXiv:2307.05198v2`, Section 2, Algorithm 1, lines 199–210)**:
  Line 203 bounds the digit-extraction loop by `for i in range(1, x):` (at most $x - 1$ iterations
  before checking `if x == 0: break`), and line 206 writes `x=x//h` with an undefined identifier `h`
  in place of the divisor variable `m = 2 * i`.
- **Note**:
  Even after replacing `h` by `m`, the loop header `range(1, x)` performs at most $x - 1$
  iterations, which is strictly smaller than the canonical $B_n$-type radix width `radixLength x` at
  the positive integers $x = 1$ (`radixLength 1 = 1 > 0`, performing $0$ iterations) and $x = 2$
  (`radixLength 2 = 2 > 1`, performing $1$ iteration that extracts only $d_0 = 0$ while leaving
  nonzero quotient $q_0 = 1$).
- **Counterexample in Lean**:
  `Papers.arxiv_2307_05198.algorithm1_loop_bound_counterexample`
  (`Papers/arxiv_2307_05198/RadixSystem.lean`).
- **Amended formulation in Lean**:
  Iterative Euclidean quotients and remainders `Papers.arxiv_2307_05198.radixQuotient` and
  `Papers.arxiv_2307_05198.radixDigits` up to `Papers.arxiv_2307_05198.radixLength x` recover
  every $x \in \mathbb{N}$ via `Papers.arxiv_2307_05198.radixEval_radixDigits_radixLength`
  (`Papers/arxiv_2307_05198/RadixSystem.lean`).

### 4. Section 3, Theorem 3.1 Prose Specialization (`main.tex` lines 255–256)

- **Source statement (`arXiv:2307.05198v2`, Section 3, Theorem 3.1, lines 250–256)**:
  Eq. (8) (line 253) states
  $$\mathrm{inv}_i(w) = r_{n+1-i} + 2\,\bigl\lvert\{(j, n + 1 - i) : j < n + 1 - i,\;
    \beta_j < \beta_{n+1-i},\; r_{n+1-i} \ne 0\}\bigr\rvert + \mathrm{inv}_i(\beta),$$
  and the following sentence (lines 255–256) specializes the case $r_{n+1-i} = 1$ as
  $$\mathrm{inv}_i(w) = 1 + 2\,\bigl\lvert\{(i, j) : i < j,\; \beta_j < \beta_{n+1-i}\}\bigr\rvert
    + \mathrm{inv}_i(\beta).$$
- **Note**:
  Eq. (8) holds as written, whereas the prose specialization for $r_{n+1-i} = 1$
  reuses the outer index $i$ in the comprehension bound $i < j$ instead of $j < n + 1 - i$. On the
  longest element $w_0 = [-1, -2, -3] \in B_3$ ($\beta = 1$, $r_1 = r_2 = r_3 = 1$) at $1$-indexed
  $i = 2$ ($n + 1 - i = 2$), $\mathrm{inv}_2(w_0) = 3$, while replacing $j < n + 1 - i$ (`j < 2`,
  satisfied by $j = 1$ with $\beta_1 = 1 < 2 = \beta_2$) by $i < j$ (`2 < j`, satisfied only by
  $j = 3$ where $\beta_3 = 3 \not< 2 = \beta_2$) gives $1 + 2 \cdot 0 + 0 = 1 \ne 3$.
- **Counterexample in Lean**:
  `Papers.arxiv_2307_05198.invAt_bound_var_counterexample`
  (`Papers/arxiv_2307_05198/InversionTable.lean`).
- **Amended statements in Lean**:
  Eq. (8) is proved unconditionally in
  `Papers.arxiv_2307_05198.invAt_eq_combinatorial` and
  `Papers.arxiv_2307_05198.invAt_permEmbedHom_mul_signProd`, and the $r_{n+1-i} = 1$ and
  $r_{n+1-i} = 0$ specializations with the bound $j < n + 1 - i$ (`j < i.rev` in $0$-indexed
  `Fin n`) are proved in `Papers.arxiv_2307_05198.invAt_of_sign_true` and
  `Papers.arxiv_2307_05198.invAt_of_sign_false` (`Papers/arxiv_2307_05198/InversionTable.lean`).

## Source & Attribution

- **Title**: *An Inversion Statistic on the Hyperoctahedral Group*
- **Authors**: Hasan Arslan, Alnour Altoum, and Hilal Karakus Arslan
- **Copyright**: Copyright © 2023 Hasan Arslan, Alnour Altoum, and Hilal Karakus Arslan (retained
  under the source license below).
- **Source**: [https://arxiv.org/abs/2307.05198](https://arxiv.org/abs/2307.05198), exact formalized
  version `arXiv:2307.05198v2` (2023-07-11, `arXiv math.CO`).
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/)
  (legal code:
  [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Disclaimer of Warranties**: The original paper is licensed without warranties of any kind, as
  set forth in Section 5 (Disclaimer of Warranties and Limitation of Liability) of the CC BY 4.0
  legal code
  ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2307_05198/` and
  `Papers/arxiv_2307_05198/*.lean`) together with `README.md` constitute an
  AI-generated formal mathematical adaptation of `arXiv:2307.05198v2`, translating its definitions,
  theorems, proofs, algorithms, and worked examples into machine-checked Lean 4. No endorsement by
  or affiliation with Hasan Arslan, Alnour Altoum, or Hilal Karakus Arslan is implied.

## Mathematical Scope

Every compiled definition, lemma, proposition, theorem, corollary, numbered identity, algorithm, and
worked example in `arXiv:2307.05198v2` (Sections 1–3, including the symmetric-group
Haglund–Remmel–Wilson identity recalled in the concluding Question and all $48$ rows of the $B_3$
enumeration and bijection table) is formalized unconditionally in **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero unproved conjecture
hypotheses. All paper-specific declarations are scoped inside `namespace Papers.arxiv_2307_05198`.

Four localized typographical or boundary discrepancies in the source text are documented alongside
compiling counterexamples and amended statements in `## Formalization Notes`.

## Mathematical Overview

For the hyperoctahedral group $B_n = S_n \ltimes (\mathbb{Z}_2)^n$ (`SignedPerm n`) of order
$2^n n!$ acting orthogonally on $\mathbb{R}^n$ (`EuclideanSpace ℝ (Fin n)`) with positive root
system
$$\Psi^+ = \{e_i : 1 \le i \le n\} \cup \{e_j \pm e_r : 1 \le r < j \le n\},$$
Arslan, Altoum, and Arslan partition $\Psi^+$ into $n$ pairwise-disjoint slices
$$\Psi_i = \{e_{n+1-i},\; e_{n+1-i} - e_j,\; e_{n+1-i} + e_j : j < n + 1 - i\}$$
of cardinalities $2(n - i) + 1$ ($1 \le i \le n$, modeled $0$-indexed on `Fin n` via `i.rev`) and
define the $i$-inversion statistic $\mathrm{inv}_i(w) = \lvert w(\Psi_i) \cap \Psi^-\rvert$ and the
inversion table $I(w) = (\mathrm{inv}_1(w) : \cdots : \mathrm{inv}_n(w))$.

1. **$B_n$-type mixed-radix enumeration**: Viewing $I(w)$ as a digit tuple in the $B_n$-type number
   system with radix bases $B_i = 2^i i!$ and digits $d_i \in \{0, \dots, 2i + 1\}$ yields a
   two-sided bijection between $B_n$, the space $\mathcal{T}_{2,n}$ of bounded inversion tables, and
   the ranks $\{1, \dots, 2^n n!\}$, inverted explicitly by an iterative order-removal algorithm on
   the descending signed pool $\{n, \dots, 1, -1, \dots, -n\}$.
2. **Coxeter length and Poincaré polynomial**: Because $\Psi^+ = \bigsqcup_{i=1}^n \Psi_i$, summing
   the entries of $I(w)$ recovers both the root-inversion length $L(w) = \lvert w(\Psi^+) \cap
   \Psi^-\rvert$ and the canonical Coxeter word length $\ell(w)$ with respect to
   $S = \{t_1, s_1, \dots, s_{n-1}\}$. Both the product structure of $\mathcal{T}_{2,n}$ and signed
   maximum insertion $\pi \mapsto \pi_{\pm n, i}$ give combinatorial proofs of the Poincaré
   polynomial
   $$\sum_{w \in B_n} q^{\mathrm{inv}(w)} = \prod_{i=1}^n [2i]_q
     = \prod_{i=1}^n \frac{1 - q^{2i}}{1 - q}.$$
3. **Mahonian equidistribution and explicit bijection $\phi : B_n \to B_n$**: Combining the
   inversion-table bijection with Adin and Roichman's flag-generator factorization
   $B_n = \{\sigma_{n-1}^{k_{n-1}} \cdots \sigma_0^{k_0} : 0 \le k_j \le 2j + 1\}$ ($\sigma_j =
   s_j \cdots s_1 t_1$) defines an explicit bijection
   $$\phi(w) = \sigma_{n-1}^{\mathrm{inv}_1(w)} \sigma_{n-2}^{\mathrm{inv}_2(w)} \cdots
     \sigma_0^{\mathrm{inv}_n(w)}$$
   satisfying $\mathrm{inv}(w) = \mathrm{fmaj}(\phi(w))$ for every $w \in B_n$.

## Module Architecture & Section Mapping

### Foundational Hyperoctahedral Infrastructure (`PaperLib/Combinatorics/SignedPermutation/`)

- `PaperLib/Combinatorics/SignedPermutation/Basic.lean` & `TypeD.lean`: `SignedPerm n`, group
  structure, one-line signed values `SignedPerm.signedVal`, cardinality $2^n n!$, negative-sign
  count `SignedPerm.negCount`, and unsigned section `SignedPerm.permEmbedHom`.
- `PaperLib/Combinatorics/SignedPermutation/RootSystem.lean`: canonical simple generators
  `SignedPerm.simpleGen`, semidirect factorization `SignedPerm.eq_permEmbedHom_mul_signProd_iff`
  (Section 2, lines 84–89), faithful orthogonal representation `SignedPerm.toEuclideanLin`,
  type-$B_n$ roots `SignedPerm.posRoots` and `SignedPerm.negRoots`, root-inversion length
  `SignedPerm.rootLength` (Section 2, Eq. (1)) and combinatorial formula
  `SignedPerm.rootLength_eq_combinatorial`, and central longest element `SignedPerm.longestElem`
  ($L(w_0) = n^2$).
- `PaperLib/Combinatorics/SignedPermutation/CoxeterSystem.lean`: canonical type-$B_n$ Coxeter
  matrix `SignedPerm.coxeterMatrixB`, `CoxeterSystem` structure `SignedPerm.coxeterSystemB`, and
  reduced-word length theorem `SignedPerm.coxeterSystemB_length_eq_rootLength`.
- `PaperLib/Combinatorics/SignedPermutation/FlagMajorIndex.lean`: Adin–Roichman flag generators
  `SignedPerm.flagGen`, unique flag-exponent equivalence `SignedPerm.flagExponentsEquiv`
  (Eq. (2)), flag major index `SignedPerm.flagMajorIndex` (Eq. (3)), Adin–Roichman
  linear order `SignedPerm.adinRoichmanLt`, and Theorem 2.1
  (`SignedPerm.flagMajorIndex_eq_two_mul_add_negCount`).

### Paper Formalization (`Papers/arxiv_2307_05198/` & `Papers/arxiv_2307_05198/`)

All declarations in the modules below reside in `namespace Papers.arxiv_2307_05198`:

| Source Section (`arXiv:2307.05198v2`) | Mathematical Content | Module & Key Declarations |
|:--- |:--- |:--- |
| Section 2 (Eqs. (2)–(4), Theorem 2.1, Example 2.2) | Flag major index $\mathrm{fmaj}$, Adin–Roichman formula, Mahonian product $\prod_{i=1}^n [2i]_q$, and Example 2.2 in $B_5$ | `SignedInsertion.lean`, `MahonianBijection.lean`: `example22Perm`, `flagMajorIndex_example22Perm`, `sum_pow_flagMajorIndex_eq_prod_qNumber`, `sum_pow_flagMajorIndex_eq_sum_pow_rootLength` |
| Section 2 & Section 3 Question ($S_n$) | Symmetric group inversions, descents, major index, MacMahon equidistribution, and Haglund–Remmel–Wilson identity | `SymmetricStatistics.lean`: `leftInversionsAt`, `sum_pow_card_inversions_eq_sum_pow_majorIndex`, `haglund_remmel_wilson_laurent`, `haglund_remmel_wilson_identity` |
| Section 2 (Definition 2.3, Eqs. (6)–(7), Algorithms 1–2, Examples 2.4–2.5) | $q$-integers $[m]_q$, $B_n$-type bases $B_i = 2^i i!$, fixed-width and canonical variable-width representations, Euclidean digit extraction, benchmarks `163` and `1984199097` | `RadixSystem.lean`: `qNumber`, `radixBase`, `radixEval`, `radixDigits`, `radixEquiv`, `existsUnique_pos_radixEval`, `radixDigits_163`, `radixDigits_1984199097` |
| Section 3 (Theorem 3.1, Eq. (8), Example 3.2, Corollary 3.3) | Positive-root slices $\Psi_i$, $i$-inversion count $\mathrm{inv}_i(w)$, combinatorial formula, $L(w) = \mathrm{inv}(w) = \ell(w)$, $B_8$ benchmark (rank `507185`, reduced word of length `19`), longest element $w_0$ | `InversionTable.lean`, `MahonianBijection.lean`: `posRootsSlice`, `invAt`, `invAt_eq_combinatorial`, `invSum_eq_rootLength`, `invSum_eq_coxeterLength`, `examplePerm507185`, `isReduced_exampleWord507185`, `invTable_longestElem` |
| Section 3 (Eqs. (9)–(10), Example 3.4, Proposition 3.5) | Order-removal reconstruction from $I(w)$ and rank, closed-form top-entry formulas, $B_8$ benchmark at rank `1464993`, bijection $I : B_n \to \mathcal{T}_{2,n}$ | `InversionTable.lean`: `getElem_initialSignedPool`, `fromInvTable`, `signedVal_fromInvTable_last`, `invTable_fromInvTable`, `fromInvTable_invTable`, `fromRank`, `examplePerm1464993`, `invTableEquiv`, `invTableBigEndianOnto_bijective`, `rankEquiv` |
| Section 3 (Theorem 3.6, Lemma 3.7, Example 3.8, Corollary 3.9, Eqs. (11)–(12)) | Poincaré polynomial via $\mathcal{T}_{2,n}$ and via signed maximum insertion $\pi_{\pm n, i}$, $B_5 \to B_6$ insertion benchmark | `SignedInsertion.lean`, `MahonianBijection.lean`: `sum_pow_invSum_eq_prod_qNumber`, `sum_pow_invSum_eq_prod_div`, `insertPosMax`, `insertNegMax`, `insertMaxSignedEquiv`, `invSum_insertPosMax`, `invSum_insertNegMax`, `example38Perm`, `sum_pow_invSum_succ` |
| Section 1 & Section 3 ($\phi : B_n \to B_n$, Example 3.10 / Table 1) | Explicit Mahonian bijection $\phi(w)$ with $\mathrm{inv}(w) = \mathrm{fmaj}(\phi(w))$ and complete verification of all $48$ elements of $B_3$ | `MahonianBijection.lean`: `invToFlag`, `invToFlagEquiv`, `flagMajorIndex_invToFlag`, `invSum_eq_flagMajorIndex_invToFlag`, `b3_table1_complete` |

## Indexing Conventions

Lean's finite canonical carrier `Fin n` is $0$-indexed (`0, …, n - 1`), whereas `arXiv:2307.05198v2`
writes coordinates and slice indices $1$-indexed (`1, …, n`):
- A $1$-indexed slice index $i \in \{1, \dots, n\}$ corresponds to $0$-indexed `i : Fin n` with
  `i.rev : Fin n` representing coordinate $n + 1 - i$ (`(i.rev).val = n - 1 - i.val`), so
  `Papers.arxiv_2307_05198.posRootsSlice n i` has cardinality `2 * (n - 1 - i.val) + 1` and
  `Papers.arxiv_2307_05198.invTableBigEndian w i = Papers.arxiv_2307_05198.invAt w i`.
- Little-endian $B_n$-type radix digits `d : (k : Fin n) → Fin (2 * k.val + 2)` pair directly with
  $B_k = 2^k k!$ and flag generators `SignedPerm.flagGen k` (`0 ≤ k < n`), while
  `Papers.arxiv_2307_05198.radixToBigEndian` and `Papers.arxiv_2307_05198.invTableBigEndian`
  present big-endian tuples $(d_{n-1} : \cdots : d_0)$.
- In signed maximum insertion (`Papers.arxiv_2307_05198.insertPosMax`,
  `Papers.arxiv_2307_05198.insertNegMax`), space `0` places $\pm(m + 1)$ before the first entry
  and space `i : Fin (m + 1)` ($1 \le i \le m$) places $\pm(m + 1)$ immediately after the $i$-th
  $1$-indexed entry, matching the paper's space index $i$ without offset.

## Verification

Run the scoped build, linter, module-system check, and axiom check from the repository root:

```bash
lake build --no-ansi -q PaperLib.Combinatorics.SignedPermutation Papers.arxiv_2307_05198
lake exe runLinter --no-build PaperLib.Combinatorics.SignedPermutation Papers.arxiv_2307_05198
lake exe module-system PaperLib.Combinatorics.SignedPermutation Papers.arxiv_2307_05198
lake exe axioms --module PaperLib.Combinatorics.SignedPermutation
lake exe axioms --module Papers.arxiv_2307_05198
```
