# Representations of integers as quotients of sums of distinct powers of three

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2308.07252v1` in Lean 4 under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`).

## Formalization Notes

All notes below refer strictly to the compiled text of `arXiv:2308.07252v1` (*Representations of
integers as quotients of sums of distinct powers of three* by Katie Anders, Madeline Locus
Dawsey, Bruce Reznick, and Simone Sisneros-Thiry).

### 1. Quotient Formula Typo for $3^n - 2$ (Section 2.3)

- **Source location (`arXiv:2308.07252v1`, Section 2.3)**: In the
  concluding sentence after Figure 3, the preprint prints
  $$x^n - 2 = \frac{p_k(x)}{q_k(x)}$$
  instead of $x^n - x + 1 = p_k(x) / q_k(x)$ (even though the section's earlier coefficient
  analysis correctly establishes $g(x) = x^n - x + 1$).
- **Note**: Because Newman polynomials $p_k, q_k \in \mathcal{P}$ satisfy
  $p_k(0) = q_k(0) = 1$, evaluating $(X^n - 2) q_k(X)$ at $X = 0$ gives $-2 \ne 1 = p_k(0)$, so
  $p_k(X) \ne (X^n - 2) q_k(X)$ for every $n \ge 2$ and $k \in \mathbb{N}$.
- **Lean witness and corrected identity** ([ThreePowSubTwo.lean](Papers/arxiv_2308_07252/ThreePowSubTwo.lean)):
  - Counterexample: `Papers.arxiv_2308_07252.errata_threePowSubTwo_quotient_ne` proves both the general
    statement `threePowSubTwoNum n k ≠ (X ^ n - 2) * threePowSubTwoDen n k` for all `n ≥ 2`,
    `k : ℕ`, and the explicit case at `n = 3, k = 0`.
  - Exact identity: `Papers.arxiv_2308_07252.threePowSubTwoNum_eq_mul_den` proves
    `threePowSubTwoNum n k = (X ^ n - X + 1) * threePowSubTwoDen n k` for all `n ≥ 2`, `k : ℕ`.

### 2. Parity Hypothesis for Base-2 Newman Polynomials (Section 5.2)

- **Source location (`arXiv:2308.07252v1`, Section 5.2, first paragraph)**: The preprint writes:
  *"If $b = 2$, then the standard binary representation for $n$, $n = \sum_i a_i 2^i$ with
  $a_i \in \{0, 1\}$, gives $n = p(2)$, where $p(x) = \sum_i a_i x^i \in \mathcal{P}$."*
- **Note**: In Section 1.1, $\mathcal{P}$ is defined to consist of $\{0, 1\}$-polynomials
  with constant term $1$ ($a_0 = 1$). Consequently, $p(2) \equiv 1 \pmod 2$ is always odd for
  $p \in \mathcal{P}$; an even positive integer (such as $n = 4$, which even satisfies
  $4 \equiv 1 \pmod 3$) cannot be written as $p(2)$ (nor as $p(2)/q(2)$) for $p, q \in \mathcal{P}$
  without first factoring out a power $2^k$ (yielding $n = 2^k p(2)$) or dropping the constant-term
  normalization $a_0 = 1$.
- **Lean witness and exact condition** ([DifferentBases.lean](Papers/arxiv_2308_07252/DifferentBases.lean)):
  - Counterexample: `Papers.arxiv_2308_07252.errata_four_not_baseTwo_newman_eval` and
    `Papers.arxiv_2308_07252.errata_four_not_baseTwo_quotient` verify that `4 > 0` and `4 ≡ 1 [ZMOD 3]`, yet
    no Newman polynomials satisfy `p.eval 2 = 4` or `IsBaseQuotientRep 2 4 p q`.
  - Exact characterization: `Papers.arxiv_2308_07252.baseTwo_odd_iff` proves `(∃ p, p.IsNewmanPoly ∧ p.eval 2 = n) ↔ Odd n`, `Papers.arxiv_2308_07252.baseTwo_pos_eq_two_pow_mul` proves `n = 2 ^ k * p.eval 2` for every `0 < n`, and `Papers.arxiv_2308_07252.exists_isBaseQuotientRep_two_iff` proves `(∃ p q, IsBaseQuotientRep 2 n p q) ↔ Odd n`.

### 3. Terminology Slip: "Universal" vs. "Local" in Section 5.2

- **Source location (`arXiv:2308.07252v1`, Section 5.2, second paragraph)**: Introducing base-$b$
  representations, the text writes *"For any $b \ge 2$, local representations still exist: if
  $p(x), q(x) \in \mathcal{P}$ and $p(x) = q(x) t(x)$ for $t(x) \in \mathbb{Z}[x]$, then
  $t(b) = p(b)/q(b)$ will be a quotient of sums of distinct powers of $b$. For example,
  $b^2 - b + 1 = \frac{b^3 + 1}{b + 1}$."*
- **Note**: By the paper's Section 1.1 definition, $q(x) \mid p(x)$ in $\mathbb{Z}[x]$ defines
  a *universal* representation rather than a *local* one (`(X + 1) ∣ (X^3 + 1)` with quotient
  `X^2 - X + 1`). The genuinely *local* base-$b$ family is constructed immediately afterward in
  Eq. (5.1) via $(b^{2b} + \cdots + b^2 + 1)/(b + 1)$, where $X + 1$ does not divide
  $\sum_{j=0}^b X^{2j}$ because evaluation at $X = -1$ equals $b + 1 \ne 0$.
- **Lean verification** ([DifferentBases.lean](Papers/arxiv_2308_07252/DifferentBases.lean)):
  - Universal identity: `Papers.arxiv_2308_07252.baseUniversalRep_X_pow_three_add_one` proves
    `IsBaseUniversalRep b (b ^ 2 - b + 1) (X ^ 3 + 1) (X + 1)`, so in particular this family is
    not local (`¬ IsBaseLocalRep b (b ^ 2 - b + 1) (X ^ 3 + 1) (X + 1)` by
    `Papers.arxiv_2308_07252.IsBaseLocalRep.not_isBaseUniversalRep`).
  - Genuine local family: `Papers.arxiv_2308_07252.isBaseLocalRep_evenPowGeomPoly` and
    `Papers.arxiv_2308_07252.exists_isBaseLocalRep` prove local representability for all `b : ℕ` using
    Eq. (5.1).

## Source & Attribution

- **Title**: *Representations of integers as quotients of sums of distinct powers of three*
- **Authors / Creators**: Katie Anders, Madeline Locus Dawsey, Bruce Reznick, and Simone
  Sisneros-Thiry
- **Source**: [arXiv:2308.07252v1](https://arxiv.org/abs/2308.07252) (submitted 2023-08-14)
- **Copyright**: Copyright © 2023 Katie Anders, Madeline Locus Dawsey, Bruce Reznick, Simone
  Sisneros-Thiry (retained under the source license; no separate copyright line appears in the
  preprint source).
- **Source License**: [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/)
  ([legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)). Under Section 5 of CC BY
  4.0, the licensed material is offered as-is and as-available without warranties of any kind.
- **Adaptation Notice**: This Lean 4 formalization (`Papers.arxiv_2308_07252`, `README.md`, and
  `## Formalization Notes`) is an AI-generated adapted work derived from the source preprint.
- **Non-Endorsement**: Neither the authors nor any licensor endorse this formalization (no
  endorsement is implied).

## Scope & Overview

This formalization covers every formalizable theorem, proposition, lemma, corollary, example,
and computational table from Sections 1–5 of `arXiv:2308.07252v1` directly on canonical polynomial
and directed-graph types (`ℤ[X]`, `Polynomial.IsNewmanPoly`, and `Digraph (Fin (m / 2 + 1))`),
with zero `sorry`s and standard Lean axioms only (`propext`, `Classical.choice`, `Quot.sound`):

- **Base-3 quotient sets & feasible intervals** (`Basic.lean`): distinct-power sets
  $\mathcal{A}_r$, $\mathcal{A}$, and $\mathcal{A}/\mathcal{A}$, reduction of general
  $3$-power quotients to $m_1 \equiv 1 \pmod 3$, universal/local predicates, feasible intervals
  $\mathcal{I}_r = (\tfrac{2}{3}\cdot 3^r, \tfrac{3}{2}\cdot 3^r)$ (Theorem 1.2),
  and introductory examples (`7`, `22`, `31`, `37`, `841`).
- **Multiplication transducer digraphs & decomposition** (`TransducerDigraph.lean`,
  `TransducerDecomposition.lean`): labeled carry transition `transducerStep` and digraph
  `transducerDigraph m`, exact walk–representation correspondence, indecomposable/decomposable trace
  splitting and block-shift concatenation, examples for `22`, and closed-trap non-representability
  certificates for the four smallest feasible exceptions `529`, `592`, `601`, and `616`.
- **Exponent gaps & infinite only-universal families** (`UniversalFamilies.lean`): Newman product
  criterion via disjoint exponent gaps (Lemma 2.1), shifted-sum divisibility
  (Lemma 2.2), infinitely many representations and $f(3) m$ lifts, the four
  infinite only-universal families (Theorem 2.4), and classifications for
  $m \le 121$.
- **Complete classifications of $3^n - 2$ and $100$** (`ThreePowSubTwo.lean`): full classification
  and polynomial-quotient uniqueness (`X^n - X + 1`) for all indecomposable and decomposable
  representations of $3^n - 2$ ($n \ge 2$), and complete analysis of $m = 100$ via the
  $10$-vertex trap from carry `44` and the loop at `12` (Theorem 2.5,
  Theorem 2.6).
- **Local representations (`22`, `34`, 31-integer family, `64`)** (`LocalRepresentations.lean`):
  full only-local proofs for `22` (Theorem 3.1) and `34`
  (Corollary 3.2), a verified sliding-window non-universality checker proving
  `HasOnlyLocalReps` for all `31` listed integers (`34` through `340`), and the complete `m = 64`
  analysis including the trap `{7, 2, 22}` and the step-up theorem at carry `9`.
- **Section 4 catalog up to `364` & minimality of `529, 592, 601, 616`** (`Catalog.lean`): exact
  characterization of all `104` feasible integers $m \equiv 1 \pmod 3$ up to $364$, complete
  digraph classification of `m = 181` (only universal, quotient `X^5 - X^4 + X^3 - X^2 + 1`),
  indecomposable universal witnesses for all `62` $\bigstar$-universal entries, verified
  non-universality + local witnesses (`HasOnlyLocalReps`) for all `42` empty-universal entries,
  indecomposable local witnesses for all `79` $\bigstar$-local entries, `HasOnlyUniversalReps`
  for all `24` empty-local entries, universal witness for `289` (leaving the open `?` local entry
  uncommitted), and proof that `{529, 592, 601, 616}` are the exact feasible non-representable
  integers $m \equiv 1 \pmod 3$ up to `616`.
- **Different digital bases** (`DifferentBases.lean`): base-$b$ quotient, universal, and local
  predicates, base-$2$ parity characterization (`Odd n`), the universal family
  $b^2 - b + 1 = (b^3 + 1)/(b + 1)$, and the infinite local family
  $(b^{2b} + \cdots + b^2 + 1)/(b + 1)$ with specialization `205 = 820 / 4`.

Three minor typographical/terminology discrepancies in `arXiv:2308.07252v1` are documented with
Lean counterexamples in `## Formalization Notes`. Note that for `289`, the preprint marks local
representability as open (`?`); in keeping with the source, we establish `HasUniversalRep 289`
without asserting or refuting `HasLocalRep 289`.

## Module Map

| Module | Source Section(s) | Key Formalized Results |
|:--- |:--- |:--- |
| [Papers/arxiv_2308_07252/](Papers/arxiv_2308_07252/) | Sections 1–5 | Top-level re-export |
| [Basic.lean](Papers/arxiv_2308_07252/Basic.lean) | Sec. 1, Sec. 1.1 | `ternaryDistinctPowSet`, `ternaryQuotientSet`, `feasibleInterval`, Theorem 1.2, examples `7`, `22`, `31`, `37`, `841` |
| [TransducerDigraph.lean](Papers/arxiv_2308_07252/TransducerDigraph.lean) | Sec. 1.2, Sec. 5.1 | `transducerDigraph`, `bitsToPoly`, `IsValidTransducerTrace`, walk–representation equivalence |
| [TransducerDecomposition.lean](Papers/arxiv_2308_07252/TransducerDecomposition.lean) | Sec. 1.2, Sec. 5.1 | `IsIndecomposableRep`, `IsDecomposableRep`, trace splitting, `22` examples, non-rep certs `529, 592, 601, 616` |
| [UniversalFamilies.lean](Papers/arxiv_2308_07252/UniversalFamilies.lean) | Sec. 2.1, Sec. 2.2 | `isNewmanPoly_mul_iff_disjoint_exponentGaps`, `isUniversalRep_sum_shift`, Theorem 2.4, $m \le 121$ |
| [ThreePowSubTwo.lean](Papers/arxiv_2308_07252/ThreePowSubTwo.lean) | Sec. 2.3, Sec. 2.4 | `isIndecomposableRep_threePowSubTwo_iff`, `hasOnlyUniversalReps_threePowSubTwo`, `hundred_onlyUniversal` |
| [LocalRepresentations.lean](Papers/arxiv_2308_07252/LocalRepresentations.lean) | Sec. 3.1, Sec. 3.2 | `twentyTwo_only_local`, `thirtyFour_only_local`, `onlyLocal_list_line_1120`, `sixtyFour_local_of_stepUp_at_nine` |
| [Catalog.lean](Papers/arxiv_2308_07252/Catalog.lean) | Sec. 4, Sec. 1 | `oneEightyOne_onlyUniversal`, `catalog_of_knowledge`, `smallest_nonRepresentable_le_616` |
| [DifferentBases.lean](Papers/arxiv_2308_07252/DifferentBases.lean) | Sec. 5.2 | `baseTwo_odd_iff`, `baseUniversalRep_X_pow_three_add_one`, `isBaseLocalRep_evenPowGeomPoly` |

Supporting reusable definitions and theorems on Newman polynomials, base-$b$ evaluation bounds,
exponent-gap sets, and restricted-digit uniqueness live in
`PaperLib.NumberTheory.KroneckerPolynomial.Basic`,
`PaperLib.NumberTheory.KroneckerPolynomial.Newman`,
`PaperLib.NumberTheory.NewmanPolynomial.Basic`, and
`PaperLib.NumberTheory.NewmanPolynomial.DigitUniqueness`.
