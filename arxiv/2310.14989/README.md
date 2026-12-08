# Formalization of `arXiv:2310.14989v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **A Formula for the Number of $k$-almost Primes** by Steven Creech.

## Formalization Notes

The notes below record two statement discrepancies identified in the compiled source
`main.tex` (`arXiv:2310.14989v1`), together with compiling
counterexamples on the paper's arithmetic objects and the corresponding amended statements
proved in `Papers/arxiv-2310.14989/`.

---

### 1. Unindexed Denominator $p_1 p_2 \cdots p_{k-1}$ in Theorem 1.1 and Lemma 3.1

- **Source location**: `main.tex` (`arXiv:2310.14989v1`),
  Section 1, Theorem 1.1 (Equations `(3)` and `(4)`, lines 81 and 85) and Section 3, Lemma 3.1
  (Equations `(5)` and `(6)`, lines 138 and 144; also lines 153 and 157 in the proof).
- **Note**: In the innermost summand of each $k$-almost prime formula, the denominator is
  written as $p_1 p_2 \cdots p_{k-1}$ (fixing the first $k - 1$ primes $2, 3, \dots, p_{k-1}$)
  rather than the summation-indexed product $p_{i_1} p_{i_2} \cdots p_{i_{k-1}}$ (and similarly
  $p_1 p_2 \cdots p_{k-2}$ instead of $p_{i_1} p_{i_2} \cdots p_{i_{k-2}}$ on line 153). As soon as
  any outer index exceeds $1$ (or $i_1 > 1$ for $k = 3$), dividing $x$ by $p_1 p_2 \cdots p_{k-1}$
  overcounts the remaining prime choices.
- **Formal counterexamples**:
  - `Papers.arxiv_2310_14989.literalPrintedAlmostPrimeSum3_27_eq_four` and
    `Papers.arxiv_2310_14989.literalPrintedAlmostPrimeSum3_27_ne` (`Papers/arxiv_2310_14989/AlmostPrime.lean`): at
    $k = 3$ and $x = 27$, the literal unindexed formula gives $4$, whereas
    $\pi_3(27) = \#\{8, 12, 18, 20, 27\} = 5$ (`Papers.arxiv_2310_14989.almostPrimeCount_three_27_eq_five`).
  - `Papers.arxiv_2310_14989.literalPrintedSqfreeAlmostPrimeSum3_66_eq_five` and
    `Papers.arxiv_2310_14989.literalPrintedSqfreeAlmostPrimeSum3_66_ne` (`Papers/arxiv_2310_14989/AlmostPrime.lean`):
    at $k = 3$ and $x = 66$ in the square-free case, the literal unindexed formula gives $5$,
    whereas $\pi_3^*(66) = \#\{30, 42, 66\} = 3$ (`Papers.arxiv_2310_14989.sqfreeAlmostPrimeCount_three_66_eq_three`).
- **Amended statements**:
  - `Papers.arxiv_2310_14989.almostPrimeCountMinFacGe_eq`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCountMinFacGe_eq`,
    `Papers.arxiv_2310_14989.almostPrimeCount_eq`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCount_eq`, and the explicit
    $(k - 1)$-tuple sum forms `Papers.arxiv_2310_14989.almostPrimeCount_eq_sum_tuple` and
    `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCount_eq_sum_tuple` (`Papers/arxiv_2310_14989/AlmostPrime.lean`),
    using the indexed product $\prod_{j=1}^{k-1} p_{i_j}$ in the denominator.

---

### 2. Omitted Upper Bound $p_i \le \sqrt{x}$ in Lemma 2.1

- **Source location**: `main.tex` (`arXiv:2310.14989v1`),
  Section 2, Lemma 2.1 (lines 98–107).
- **Note**: Lemma 2.1 asserts that the number of semiprimes
  (respectively square-free semiprimes) $\le x$ with smallest prime factor $p_i$ is
  $\pi(x / p_i) - i + 1$ (respectively $\pi(x / p_i) - i$), without stating the upper bound
  $p_i \le \sqrt{x}$ (which is only observed later on line 115). When $p_i > \sqrt{x}$, there are
  $0$ semiprimes $\le x$ with smallest prime factor $p_i$, whereas $\pi(x / p_i) - i$ is negative
  for $i \ge 1$ and $\pi(x / p_i) - i + 1$ can also be negative in $\mathbb{Z}$ (and
  non-zero in truncated natural-number subtraction when parsed left-associatively as
  $(\pi(x / p_i) - i) + 1$).
- **Formal counterexample**:
  - `Papers.arxiv_2310_14989.lem_semiprimelemma_unguarded_counterexample` (`Papers/arxiv_2310_14989/Semiprime.lean`):
    at $x = 10$ and $i = 3$ ($p_3 = 5 > \sqrt{10}$), both the semiprime count and the square-free
    semiprime count with smallest prime factor $5$ equal $0$, while in $\mathbb{Z}$ we have
    $\pi(10/5) - 3 + 1 = -1 \ne 0$ and $\pi(10/5) - 3 = -2 \ne 0$ (and in truncated $\mathbb{N}$
    arithmetic, $\pi(10/5) - 3 + 1 = 1 \ne 0$).
- **Amended statements**:
  - `Papers.arxiv_2310_14989.semiprimeCountWithMinFac_eq`, `Papers.arxiv_2310_14989.int_semiprimeCountWithMinFac_eq`,
    `Papers.arxiv_2310_14989.sqfreeSemiprimeCountWithMinFac_eq`, and `Papers.arxiv_2310_14989.int_sqfreeSemiprimeCountWithMinFac_eq`
    (`Papers/arxiv_2310_14989/Semiprime.lean`), which add the explicit hypotheses $1 \le i$ and
    $(p_i : \mathbb{R}) \le \sqrt{x}$ (under which $\pi(\lfloor x / p_i \rfloor_+) \ge i$, so both
    $\mathbb{N}$-valued and $\mathbb{Z}$-valued formulas hold without truncation).

## Source & Attribution

- **Title**: A Formula for the Number of $k$-almost Primes
- **Authors**: Steven Creech
- **Source**: [arXiv:2310.14989v1](https://arxiv.org/abs/2310.14989v1) (`arXiv:2310.14989v1`, October 2023, `main.tex`, as recorded in `SOURCE_LICENSE.txt`)
- **Copyright**: Copyright © 2023 Steven Creech (retained under the source license)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [License Deed](https://creativecommons.org/licenses/by/4.0/) | [Legal Code](https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: In accordance with Section 5 of the CC BY 4.0 legal code, the source work and this adapted formalization are provided as-is without warranties of any kind.
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2310_14989/` and `Papers/arxiv-2310.14989/*.lean`) and companion documentation (`README.md`) are an AI-generated mathematical formalization adapted from the source preprint.
- **Non-Endorsement**: Neither the original author nor the licensors endorse this adapted work or its maintainers.

## Scope

This formalization covers all definitions, equations, lemmas, corollaries, and theorems in Sections 1–3 of `arXiv:2310.14989v1` (`main.tex`):

- The $k$-almost prime counting function $\pi_k(x) = \#\{1 \le n \le x : \Omega(n) = k\}$ and its square-free counterpart $\pi_k^*(x)$, built directly on Mathlib's `Nat.IsAlmostPrime`, `Squarefree`, `Nat.primeCounting`, `Nat.minFac`, and the $1$-indexed prime sequence `Nat.nthPrimeOne` from `PaperLib.NumberTheory.CongruentPrimes.Defs`.
- Note on terminology: in prose (Theorem 1.1, Corollary 2.1, Lemma 3.1), the source occasionally writes "less than $x$" while its formal definitions and proofs use $n \le x$; the formalization consistently uses $1 \le n \le \lfloor x \rfloor_+$ ($n \le x$) to match the paper's definitions and proofs.
- Every declaration in `Papers.arxiv_2310_14989` is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero external axioms, and zero open-conjecture hypotheses.
- Two statement discrepancies identified in `arXiv:2310.14989v1` (the unindexed denominator $p_1 p_2 \cdots p_{k-1}$ in Theorem 1.1 and Lemma 3.1, and the omitted bound $p_i \le \sqrt{x}$ in Lemma 2.1) are documented with formal counterexamples and amended statements in `## Formalization Notes`.

## Module and Source Map

| Source section / label | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 1 (`\pi_k(x)`, `\pi_k^*(x)`, nested sum definitions) | `Papers/arxiv_2310_14989/Defs.lean` | `Papers.arxiv_2310_14989.almostPrimeCount`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCount`, `Papers.arxiv_2310_14989.semiprimeCountWithMinFac`, `Papers.arxiv_2310_14989.sqfreeSemiprimeCountWithMinFac`, `Papers.arxiv_2310_14989.almostPrimeCountMinFacGe`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCountMinFacGe`, `Papers.arxiv_2310_14989.almostPrimeSum`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeSum`, `Papers.arxiv_2310_14989.almostPrimeTupleSet`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeTupleSet`, `Papers.arxiv_2310_14989.almostPrimeSum_eq_sum_tuple`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeSum_eq_sum_tuple` |
| Section 2 (Lemma 2.1, Corollary 2.1, Equations `(1)` and `(2)`) | `Papers/arxiv_2310_14989/Semiprime.lean` | `Papers.arxiv_2310_14989.semiprimeCountWithMinFac_eq`, `Papers.arxiv_2310_14989.int_semiprimeCountWithMinFac_eq`, `Papers.arxiv_2310_14989.sqfreeSemiprimeCountWithMinFac_eq`, `Papers.arxiv_2310_14989.int_sqfreeSemiprimeCountWithMinFac_eq`, `Papers.arxiv_2310_14989.lem_semiprimelemma_unguarded_counterexample`, `Papers.arxiv_2310_14989.almostPrimeCountMinFacGe_two_eq`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCountMinFacGe_two_eq`, `Papers.arxiv_2310_14989.almostPrimeCount_two_eq`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCount_two_eq` |
| Sections 1 & 3 (Lemma 3.1, Theorem 1.1, Equations `(3)`–`(6)`, sphenic remark) | `Papers/arxiv_2310_14989/AlmostPrime.lean` | `Papers.arxiv_2310_14989.almostPrimeCountMinFacGe_eq`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCountMinFacGe_eq`, `Papers.arxiv_2310_14989.almostPrimeCount_eq`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCount_eq`, `Papers.arxiv_2310_14989.almostPrimeCountMinFacGe_eq_sum_tuple`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCountMinFacGe_eq_sum_tuple`, `Papers.arxiv_2310_14989.almostPrimeCount_eq_sum_tuple`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCount_eq_sum_tuple`, `Papers.arxiv_2310_14989.sqfreeAlmostPrimeCount_three_eq`, `Papers.arxiv_2310_14989.literalPrintedAlmostPrimeSum3_27_ne`, `Papers.arxiv_2310_14989.literalPrintedSqfreeAlmostPrimeSum3_66_ne` |
| Package umbrella | `Papers/arxiv_2310_14989/` | Re-exports `Defs`, `Semiprime`, and `AlmostPrime` |

## Verification

- Build: `lake build`
- Lint: `lake exe runLinter --no-build`
- Module system: `lake exe module-system PaperLib`
- Axiom audit: `lake exe axioms --module 'Papers.arxiv_2310_14989'`
