# A Finite-Bound Partition Equinumerosity Result Generalizing a Solution of a Problem Posed by Andrews and Deutsch

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Michael J. Schlosser** and **Nicolas Allen Smoot**, *"A finite-bound partition equinumerosity result generalizing a solution of a problem posed by Andrews and Deutsch"*, `arXiv:2312.09973v1`.

## Formalization Notes

The notes below record statement-level boundary notes encountered while formalizing Michael J. Schlosser and Nicolas Allen Smoot, *"A finite-bound partition equinumerosity result generalizing a solution of a problem posed by Andrews and Deutsch"*, `arXiv:2312.09973v1` (`main.tex`), under standard Lean axioms.

### 1. Theorem 1.1: Positivity Condition $d \ge 1$

- **Source location**: `main.tex`, Section 1, Theorem 1.1 (lines 95–97; citing Smoot and Yang, *Amer. Math. Monthly* 125(3), 2018, Solution II, and W. P. Johnson, *An Introduction to $q$-Analysis*, AMS, 2020, Theorem 23).
- **Source statement**:
  > Let $n, k, d$ be nonnegative integers. The number of partitions of $n$ with $k$ parts divisible by $d$ is the same as the number of partitions of $n$ in which $k$ is the largest part to occur at least $d$ times.
- **Boundary discrepancy at $d = 0$**:
  The hypothesis "nonnegative integers" permits $d = 0$, whereas the constructive proof (`main.tex` lines 100–115) writes part multiplicities as $d q_i + r_i$ with $0 \le r_i \le d - 1$ and applies Glaisher's bijection, which requires $d \ge 1$ (note that the paper's main result, Theorem 2.3, explicitly restricts to $d \in \mathbb{Z}_{\ge 1}$).
  At $d = 0$, every part of an integer partition is positive and hence not divisible by $0$, whereas every part present in a partition occurs at least $0$ times:
  - Reading "part to occur at least $d$ times" over parts present in the partition (`largestRepeatedAtLeast`), for $(n, k, d) = (1, 0, 0)$ the unique partition $(1)$ of $1$ has $0$ parts divisible by $0$ (`#(divisibleCountSet 1 0 0) = 1`), while its largest part occurring at least $0$ times is $1 \ne 0$ (`#(largestRepeatedSet 1 0 0) = 0`). Conversely, at $(n, k, d) = (1, 1, 0)$ one has `#(divisibleCountSet 1 1 0) = 0` and `#(largestRepeatedSet 1 1 0) = 1`.
  - Reading "part to occur at least $d$ times" over all positive integers $i \ge 1$ (including absent parts with multiplicity $0 \ge 0$), the set $\{i \in \mathbb{N} \mid 1 \le i \land 0 \le \mathrm{count}_i(\lambda)\}$ is all of $\mathbb{Z}_{\ge 1}$ and has no greatest element $k$.
- **Lean counterexamples and amended theorem**:
  - Counterexamples at $d = 0$ (`Papers/arxiv_2312_09973/Defs.lean`):
    - `Papers.arxiv_2312_09973.card_divisibleCountSet_one_zero_zero` and `Papers.arxiv_2312_09973.card_divisibleCountSet_ne_card_largestRepeatedSet_zero`
    - `Papers.arxiv_2312_09973.card_divisibleCountSet_one_one_zero`
    - `Papers.arxiv_2312_09973.not_isGreatest_pos_count_nonneg`
  - Amended statement (`Papers/arxiv_2312_09973/SmootYang.lean`):
    - `Papers.arxiv_2312_09973.smootYangEquiv` and `Papers.arxiv_2312_09973.smoot_yang_equinumerosity`, establishing equinumerosity for all nonnegative integers $n, k \in \mathbb{N}$ and all positive integers $d \ge 1$.

## Source & Attribution

- **Title**: *A Finite-Bound Partition Equinumerosity Result Generalizing a Solution of a Problem Posed by Andrews and Deutsch*
- **Author(s)**: Michael J. Schlosser, Nicolas Allen Smoot
- **Copyright**: Copyright © 2023 Michael J. Schlosser, Nicolas Allen Smoot (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09973 (`arXiv:2312.09973v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

Every mathematical definition, formal $q$-series identity, theorem, constructive bijection, generating-function argument, large-bound reduction, and concrete worked example in `arXiv:2312.09973v1` is formalized inside `namespace Papers.arxiv_2312_09973` on `Nat.Partition`, `PowerSeries`, `LaurentSeries`, and `TauCeti.qPochhammer`, proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external `megatheorem` axioms or unproved hypotheses.

One minor boundary note is recorded in `## Formalization Notes`: Theorem 1.1 quantifies over nonnegative integers $n, k, d \ge 0$, whereas its proof divides multiplicities modulo $d$ and applies Glaisher's map, requiring $d \ge 1$ (matching the paper's main Theorem 2.3, which explicitly assumes $d \ge 1$). Both the $d = 0$ counterexamples and the $d \ge 1$ theorem (`smoot_yang_equinumerosity` / `smootYangEquiv`) are formalized.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2312_09973/Defs.lean` | Partition statistics (`divisiblePartCount`, `largestRepeatedAtLeast`), unbounded sets (`divisibleCountSet`, `largestRepeatedSet`), finite-bound sets $A(n,k,d,m)$ (`partSetA`) and $B(n,k,d,m)$ (`partSetB`), large-bound stabilization for $n < m$ (`partSetA_eq_divisibleCountSet_of_lt`, `partSetB_eq_largestRepeatedSet_of_lt`), the $n = 7, k = 2$ enumeration, and boundary/sharpness witnesses at $d = 0$ and $k = 0$. |
| `Papers/arxiv_2312_09973/GeneratingFunctions.lean` | Formal finite and infinite $q$-shifted factorials in `R⟦X⟧` and `LaurentSeries K`, Madhyastha's identity (`madhyastha_qseries_identity`, `madhyastha_laurentSeries_identity`), the finite-bound $q$-series identity (`finSeriesLHS_eq_finSeriesRHS`, `finLaurentSeries_identity`), generating-function enumerations (`powerSeries_partSetA_eq`, `powerSeries_partSetB_eq`, `powerSeries_divisibleCountSet_two_eq`, `powerSeries_largestRepeatedSet_two_eq`), and generating-function equinumerosity proofs (`card_partSetA_eq_card_partSetB_via_qseries`, `card_divisibleCountSet_two_eq_via_qseries`). |
| `Papers/arxiv_2312_09973/FiniteGlaisher.lean` | Unique $d$-adic scaling exponent $L_j$ (`nyirendaExp`, `existsUnique_nyirendaExp`), $d$-free decomposition (`dFreeCore`, `dValuation`, `existsUnique_dFree_mul_pow`), Nyirenda's finite Glaisher bijection (`nyirendaEquiv`) and classical Glaisher specialization (`glaisherEquiv`), conjugation on $d$-divisible $k$-part partitions (`divisibleConjugateEquiv`), and the $\mu^\ast = \mu^\ast_0 + \epsilon$ split (`muStarZeroParts`, `epsilonParts`). |
| `Papers/arxiv_2312_09973/Bijection.lean` | Canonical subpartition extraction $\lambda = \mu + o$ (`divisibleSubpartition`, `indivisibleSubpartition`), conjugate multiplicity differences (`count_conjugate_parts`), and the direct constructive bijection `schlosserSmootEquiv` establishing `card_partSetA_eq_card_partSetB`. |
| `Papers/arxiv_2312_09973/SmootYang.lean` | Constructive bijections `smootYangEquiv` and `andrewsDeutschEquiv` establishing `smoot_yang_equinumerosity` ($d \ge 1$) and `andrews_deutsch_equinumerosity`, plus pointwise stabilization `schlosserSmootEquiv_eq_smootYangEquiv_of_lt` when $n < m$. |
| `Papers/arxiv_2312_09973/WorkedExamples.lean` | Complete formal verification of both worked examples (`schlosserSmootEquiv_example1` at $n = 123, k = 7, d = 3, m = 4$ and `schlosserSmootEquiv_example2` at $n = 189, k = 4, d = 3, m = 7$) together with all intermediate subpartitions (`example1_subpartitions`, `example2_subpartitions`). |
| `Papers/arxiv_2312_09973/` | Top-level umbrella module exporting all declarations of `Papers.arxiv_2312_09973`. |

## Source Correspondence (`main.tex`)

- **Monthly Problem 11908 & $n = 7, k = 2$ example** (`main.tex` lines 75–85): `andrewsDeutschEquiv`, `andrews_deutsch_equinumerosity`, `card_divisibleCountSet_two_eq_via_qseries`, `divisibleCountSet_seven_two_two`, `largestRepeatedSet_seven_two_two`.
- **Equation (1.1)** (`main.tex` lines 86–93): `madhyastha_qseries_identity`, `madhyastha_laurentSeries_identity`, `powerSeries_divisibleCountSet_two_eq`, `powerSeries_largestRepeatedSet_two_eq`.
- **Theorem 1.1** (`main.tex` lines 95–115): `smootYangEquiv`, `smoot_yang_equinumerosity` (for $d \ge 1$; see `## Formalization Notes` for $d = 0$).
- **Definitions 2.1 & 2.2** (`main.tex` lines 121–130): `partSetA`, `partSetB`, `mem_partSetB_of_lt`, `mem_partSetB_of_le`.
- **Theorem 2.3** (`main.tex` lines 131–135):
  - Proof 1 via $q$-series (`main.tex` lines 136–185): `finSeriesLHS_eq_finSeriesRHS`, `finLaurentSeries_identity`, `powerSeries_partSetA_eq`, `powerSeries_partSetB_eq`, `card_partSetA_eq_card_partSetB_via_qseries`.
  - Proof 2 via direct bijection (`main.tex` lines 188–250): `existsUnique_nyirendaExp`, `nyirendaEquiv`, `divisibleConjugateEquiv`, `schlosserSmootEquiv`, `card_partSetA_eq_card_partSetB`.
  - Large-bound reduction ($m > n$, `main.tex` line 134): `partSetA_eq_divisibleCountSet_of_lt`, `partSetB_eq_largestRepeatedSet_of_lt`, `schlosserSmootEquiv_eq_smootYangEquiv_of_lt`.
- **Worked Examples 1 & 2 (`main.tex` lines 251–321)**: `nyirendaExp_examples`, `example1Lambda_mem`, `example1Kappa_mem`, `example1_subpartitions`, `schlosserSmootEquiv_example1`, `example2Lambda_mem`, `example2Kappa_mem`, `example2_subpartitions`, `schlosserSmootEquiv_example2`.
