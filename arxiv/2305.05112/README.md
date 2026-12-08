# Constructions for Nonadaptive Tropical Group Testing (`arXiv:2305.05112v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a complete Lean 4 formalization of **Nicholas Kwan and Lele Wang**,
*Constructions for Nonadaptive Tropical Group Testing* (`arXiv:2305.05112v1`), proved under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Three minor repairable discrepancies in
the preprint are documented with formal counterexamples and sharp repairs in
[Formalization Notes](#formalization-notes) and `Papers/arxiv_2305_05112/Errata.lean`.

## Source & Attribution

- **Title**: *Constructions for Nonadaptive Tropical Group Testing*
- **Author(s)**: Nicholas Kwan, Lele Wang
- **Copyright**: Copyright © 2023 Nicholas Kwan, Lele Wang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.05112 (`arXiv:2305.05112v1`); arXiv cs.IT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

Every definition, remark, lemma, theorem, and comparison method in the compiled preprint
`arXiv:2305.05112v1` is formalized and proved under standard Lean axioms (incorporating the sharp
repairs documented in [Formalization Notes](#formalization-notes)):

1. **Section I — Tropical Semiring Model for Group PCR Testing (`Defs.lean`)**:
   - The nonnegative integer min-tropical semiring $(\mathbb{N} \cup \{0, \infty\}, \oplus, \odot)$
     with $x \oplus y = \min(x, y)$ and $x \odot y = x + y$, modeled on `WithTop ℕ` and connected
     to Mathlib's `MinTropical (WithTop ℕ)`.
   - Tropical matrix-vector multiplication $S \odot x$ (`tropicalMulVec`) for a $t \times n$
     schedule matrix $S$ and Ct-value vector $x$, together with its equivalence to
     `Matrix.mulVec` over `MinTropical (WithTop ℕ)` (`trop_tropicalMulVec_eq_mulVec`).
   - The bounded-infection set $\mathcal{R}_{n, d}$ (`atMostFinite`), combinatorial
     $(t, n, d)$-tropical codes (`IsTropicalCode`), and maximum finite delay (`maxDelay`).

2. **Section II — Block Designs, Doubly Disjunct Matrices, and Combinatorial Tropical Codes (`Defs.lean`, `Theorem1.lean`)**:
   - Block designs, $t \times n$ binary incidence matrices (`incidenceMatrix`, `matrixBlocks`),
     and associated block designs of schedule matrices (`scheduleBlocks`,
     `scheduleIncidenceMatrix`).
   - **Definition 1 and Remark**: $d$-disjunct, $d$-doubly
     disjunct, and general $m$-fold $d$-disjunct block designs (`IsDisjunctDesign`,
     `IsDoublyDisjunctDesign`, `IsFoldDisjunctDesign`, and their exact-$d$ distinct-block,
     column-indexed, and binary-matrix counterparts), proof that every $d$-doubly disjunct
     block design is $d$-disjunct, and equivalence between the at-most-$d$ and exact-$d$
     formulations when $d < |\mathcal{F}|$.
   - **Fano plane and Graham–Sloane construction**: full verification of the $7$-vertex Fano plane
     (`fanoPlane`, $1$-doubly disjunct and $2$-disjunct) and the Graham–Sloane constant-weight
     modular index-sum partition (`grahamSloaneDesign`,
     `isExactDoublyDisjunctDesign_grahamSloaneDesign`, `exists_grahamSloaneDesign_card_ge`).
   - **Theorem 1 (`\label{thm:code from doubly disjunct}`, Wang–Gabrys–Vardy Theorem 31)**:
     complete proof via the alternating bipartite even-cycle power-of-two sum argument that for
     any $(d - 1)$-doubly disjunct $t \times n$ binary incidence matrix or block design, the
     exponential schedule matrix $S_{i, j} = 2^{i + j t}$ (for $M_{i, j} = 1$, $\infty$ otherwise)
     is a valid $(t, n, d)$-tropical code whose finite entries coincide with the nonzero entries of
     $M$ and whose maximum delay is bounded by $2^{n(t+1)}$ (`isTropicalCode_expScheduleMatrix`,
     `exists_tropicalCode_of_isDoublyDisjunctMatrix`,
     `exists_tropicalCode_of_isDoublyDisjunctDesign`,
     `exists_tropicalCode_of_isExactDoublyDisjunctDesign`).

3. **Section III — Result I: Deterministic Construction from Disjunct Block Designs (`Deterministic.lean`)**:
   - **Theorem 2**: the vertex-doubling map
     $B \mapsto \{2x : x \in B\} \cup \{2x - 1 : x \in B\}$ (`doubleBlock`, `doubleDesign`,
     `doubleBlocks`, `doubleIncidenceMatrix`, `doubleNatBlock`) maps any $d$-disjunct block design
     on $t$ vertices to a $d$-doubly disjunct block design on $2t$ vertices
     (`IsDisjunctDesign.isDoublyDisjunctDesign_doubleDesign`).
   - **Section III Remark**: extension to $k$-fold vertex replication (`replicateDesign`),
     proof that the $7$-vertex Fano plane is a maximal $2$-disjunct block design
     (`not_isDisjunctDesign_insert_fanoPlane`), and proof that adjoining either
     `oddIndexBlock14` (the literal $1$-indexed even-vertex block $\{2, 4, 6, 8, 10, 12, 14\}$) or
     `evenBlock14` (the $0$-indexed even-vertex block $\{1, 3, 5, 7, 9, 11, 13\}$) to the doubled
     Fano plane yields an $8$-block $2$-doubly disjunct block design on $14$ vertices
     (`isDoublyDisjunctDesign_insert_oddIndexBlock14_doubleDesign_fanoPlane`,
     `isDoublyDisjunctDesign_insert_evenBlock14_doubleDesign_fanoPlane`).

4. **Section IV — Result II: Probabilistic Construction and Performance (`LinearSystem.lean`, `Probabilistic.lean`, `Performance.lean`)**:
   - **Section IV-A, Definition 2**: error probability $P_e^{n, d}(\bm{S})$ (`errorProb`) and
     probabilistic $(t, n, d, \varepsilon)$-tropical codes (`IsProbTropicalCode`), including
     characterization of $(t, n, d, 0)$-tropical codes.
   - **Section IV-B**: row distribution conditions,
     weight-symmetric reduction to the $2 \times n$ linear system (`\label{eq: linsystem}`,
     `designSystemMatrix`, `weightSymmetricPMF`), **Lemma 2** (Farkas's lemma,
     `farkas_lemma_xor`), unimodality and maximization of
     $f(w) = \binom{n-d}{w-1} / \binom{n}{w}$ at $w = \lfloor n / d \rfloor$
     (`weightIsolationRatio_le_at_div`), and **Lemma 1** proved under
     the sharp repaired hypothesis $2 \le d \le n$ both via Farkas's lemma (`lemma_construction`)
     and via an explicit two-weight solution (`explicitWeightSolution`).
   - **Section IV-C**: **Lemma 3**
     (multiplicative lower-tail Chernoff bound for independent Bernoulli random variables,
     `lemma_chernoff`), exact binomial ratio bounds
     $\binom{n}{\lfloor n/d \rfloor} / \binom{n-d}{\lfloor n/d \rfloor - 1} < e d$ and
     $\binom{n}{d} \le (e n / d)^d$, union bound over the $d \binom{n}{d}$ isolation pairs,
     repaired non-asymptotic **Equation (5)** (`expTestThreshold`), and **Theorem 3** establishing that any nonnegative solution to Equation (4)
     (`isProbTropicalCode_of_nonneg_solution_designSystem`) and the concrete i.i.d. row construction
     produce a $(t, n, d, \varepsilon)$-tropical code whenever $2 \le d \le n$ and
     $t > 2e\left(d^2 \log\left(\frac{n e}{d}\right) + d \log\left(\frac{d}{\varepsilon}\right) + 2d\right)$
     (`isProbTropicalCode_constructedDoublyDisjunctPMF_of_test_bound`, `thm_performance`).

5. **Section V — Comparison of the Three Tropical Code Constructions (`Probabilistic.lean`, `Performance.lean`)**:
   - Formalization of Method 1 (deterministic $(d - 1)$-disjunct matrix doubled via Theorem 2),
     Method 2 (probabilistic $(d - 1)$-disjunct matrix with target marginal $(1 + \Delta) / t$
     doubled via Theorem 2), and Method 3 (direct probabilistic $(d - 1)$-doubly disjunct matrix
     via Lemma 1 and Theorem 3), together with the strict test-count comparison inequality
     (`directTestThreshold_lt_doubledDisjunctTestThreshold`, `comparison_method3_vs_method2`) and
     the Section V asymptotic scaling bounds $O(d \log \binom{n}{d} + d \log(d/\varepsilon))$,
     $O(d^2 \log n + d \log(d/\varepsilon))$, and $o(d^2 \log n + d \log(d/\varepsilon))$ when
     $d = \Theta(n)$ (`expTestThreshold_isBigO_log_choose`, `expTestThreshold_isBigO_sq_log`,
     `expTestThreshold_isLittleO_sq_log_of_linear`).

6. **Source Discrepancy Counterexamples (`Errata.lean`, [Formalization Notes](#formalization-notes))**:
   - Formal necessity bounds (`one_div_le_of_isValidRowDistribution_one`,
     `le_weightIsolationRatio_of_isValidRowDistribution`) and concrete counterexamples for the
     $d = 1$ boundary case of Lemma 1 and Theorem 3, the non-asymptotic failure of Equation (5),
     and the reversed intermediate inequality at `main.tex:462`.

## Module Structure

| Module | Sections Covered | Key Declarations |
| :--- | :--- | :--- |
| `Papers/arxiv_2305_05112/Defs.lean` | Sections I & II (Definitions, Fano plane, Graham–Sloane) | `tropicalAdd`, `tropicalMul`, `tropicalMulVec`, `atMostFinite`, `IsTropicalCode`, `maxDelay`, `incidenceMatrix`, `expScheduleMatrix`, `IsDisjunctDesign`, `IsDoublyDisjunctDesign`, `fanoPlane`, `grahamSloaneDesign` |
| `Papers/arxiv_2305_05112/LinearSystem.lean` | Section IV-B & binomial ratio bounds | `IsValidRowDistribution`, `IsDoublyDisjunctRowDistribution`, `designSystemMatrix`, `weightSymmetricPMF`, `farkas_lemma_xor`, `weightIsolationRatio`, `lemma_construction`, `explicitWeightSolution`, `choose_div_choose_sub_lt_exp_mul`, `choose_le_exp_mul_div_pow` |
| `Papers/arxiv_2305_05112/Theorem1.lean` | Section II (Theorem 1) | `isTropicalCode_expScheduleMatrix`, `exists_tropicalCode_of_isDoublyDisjunctMatrix`, `exists_tropicalCode_of_isDoublyDisjunctDesign`, `exists_tropicalCode_of_isExactDoublyDisjunctDesign` |
| `Papers/arxiv_2305_05112/Deterministic.lean` | Section III (Theorem 2, Remark) | `doubleBlock`, `doubleDesign`, `IsDisjunctDesign.isDoublyDisjunctDesign_doubleDesign`, `replicateDesign`, `not_isDisjunctDesign_insert_fanoPlane`, `oddIndexBlock14`, `isDoublyDisjunctDesign_insert_oddIndexBlock14_doubleDesign_fanoPlane` |
| `Papers/arxiv_2305_05112/Probabilistic.lean` | Sections IV-A, IV-C (Lemma 3, concentration), & V | `tropicalErrorEvent`, `errorProb`, `IsProbTropicalCode`, `rowMeasure`, `iidMatrixMeasure`, `rowIsolationIndicator`, `lemma_chernoff`, `measureReal_not_isDoublyDisjunctMatrix_le`, `directTestThreshold`, `doubledDisjunctTestThreshold`, `directTestThreshold_lt_doubledDisjunctTestThreshold` |
| `Papers/arxiv_2305_05112/Performance.lean` | Sections IV-C (Theorem 3) & V (Methods 1–3, asymptotics, witnesses) | `isProbTropicalCode_of_nonneg_solution_designSystem`, `constructedDoublyDisjunctPMF`, `expTestThreshold`, `thm_performance`, `method1_isTropicalCode_of_isDisjunctMatrix`, `method2_isProbTropicalCode_of_disjunctTestThreshold`, `comparison_method3_vs_method2`, `expTestThreshold_isLittleO_sq_log_of_linear`, `exists_intended_domain_probabilistic_witness` |
| `Papers/arxiv_2305_05112/Errata.lean` | Source discrepancies necessity bounds & counterexamples | `one_div_le_of_isValidRowDistribution_one`, `le_weightIsolationRatio_of_isValidRowDistribution`, `lemma_construction_counterexample_d_eq_one`, `thm_performance_counterexample_d_eq_one`, `eq_grossbound_counterexample`, `exp_doublyDisjunct_intermediate_step_counterexample` |
| `Papers/arxiv_2305_05112/` | Paper umbrella | Re-exports all modules of `Papers.arxiv_2305_05112` |

## Formalization Notes

This document records three minor repairable mathematical discrepancies identified in the compiled
preprint `main.tex` (*Constructions for Nonadaptive Tropical Group
Testing*, Nicholas Kwan and Lele Wang, `arXiv:2305.05112v1`). Each item is paired with a formal
counterexample proved under standard Lean axioms in `Papers/arxiv_2305_05112/Errata.lean` and a
sharp repaired theorem proved in the main formalization.

1. **Boundary case $d = 1$ in Lemma 1 (`\label{thm:construction}`, `main.tex:372-376`, proof at
   `main.tex:388-396`) and Theorem 3 (`\label{thm:performance}`, `main.tex:431-436`)**:
   - *Discrepancy*: Section IV-B imposes the standing constraint $P(s = 0) = 0$ (`main.tex:351`),
     dropping the weight-$0$ variable from Equation (4) (`main.tex:360`). In the Farkas proof of
     Lemma 1, the step concluding $y_1 \ge 0$ (`main.tex:389`) relies on the existence of a zero
     entry in the bottom row of Equation (4) (weights $w > n - d + 1$). When $d = 1$, however,
     $n - d + 1 = n$, so the bottom row has no zero entries ($f(w) = w / n \ge 1 / n$ for every
     $1 \le w \le n$). Indeed, `Papers.arxiv_2305_05112.one_div_le_of_isValidRowDistribution_one`
     proves that for $d = 1$ and any $n \ge 1$, every row distribution satisfying $P(s = 0) = 0$
     and the marginal condition must satisfy $q \ge 1 / n$. Consequently:
     - Lemma 1 fails at $n = 2, d = 1, t = 10, \Delta = 1$ (where $(2 + \Delta)/t = 3/10 < 1 =
       \binom{1}{1}/\binom{2}{2}$, yet no valid row distribution or nonnegative solution to
       Equation (4) exists): proved in
       `Papers.arxiv_2305_05112.lemma_construction_counterexample_d_eq_one`.
     - Theorem 3 fails at $n = 3, d = 1, \varepsilon = 1/2, t = 30$ (where
       $t > 2e(d^2 \log(ne/d) + d \log(d/\varepsilon) + 2d)$, yet $(4 + 2 \log 6)/30 < 1/3$, so no
       valid row distribution or nonnegative solution to Equation (4) exists): proved in
       `Papers.arxiv_2305_05112.thm_performance_counterexample_d_eq_one`.
   - *Sharp repair*: Add the hypothesis $d \ge 2$ (under which $n - d + 1 < n$, so the weight-$n$
     column of Equation (4) has bottom entry $0$ and the Farkas proof holds verbatim). Both
     `Papers.arxiv_2305_05112.lemma_construction` and `Papers.arxiv_2305_05112.thm_performance`
     are proved under $2 \le d \le n$. (Equivalently, allowing $P(s = 0) > 0$ also restores
     feasibility at $d = 1$.)

2. **Non-asymptotic failure of Equation (5) (`\label{eq:grossbound}`, `main.tex:476-479`)**:
   - *Discrepancy*: In the proof of Theorem 3 (`main.tex:471-479`), the asymptotic Stirling
     approximation $\binom{n}{\lfloor n/d \rfloor} / \binom{n - d}{\lfloor n/d \rfloor - 1} \approx
     \sqrt{(n - d)/n} \cdot e d$ is used to state Equation (5):
     $$t > \sqrt{\frac{n - d}{n}} e d \left(4 + 2 \log\left(\frac{d}{\varepsilon}\binom{n}{d}\right)\right).$$
     However, `Papers.arxiv_2305_05112.le_weightIsolationRatio_of_isValidRowDistribution` proves
     that every valid row distribution satisfies $q \le \binom{n - d}{\lfloor n/d \rfloor - 1} /
     \binom{n}{\lfloor n/d \rfloor}$. Because $\sqrt{(n - d)/n} < 1$, Equation (5) fails
     non-asymptotically even for strictly interior parameters $2 \le d < n$: at
     $n = 5, d = 4, \varepsilon = 1/2, t = 56$, Equation (5) is strictly satisfied, yet
     $(4 + 2 \log 40)/56 > 1/5 = \binom{1}{0}/\binom{5}{1}$, so no valid row distribution and no
     nonnegative solution to Equation (4) exists. Proved in
     `Papers.arxiv_2305_05112.eq_grossbound_counterexample`.
   - *Sharp repair*: Replace Equation (5) by the exact non-asymptotic binomial-ratio inequality
     $\binom{n}{\lfloor n/d \rfloor} / \binom{n - d}{\lfloor n/d \rfloor - 1} < e d$
     (`Papers.arxiv_2305_05112.choose_div_choose_sub_lt_exp_mul`), yielding the threshold
     `Papers.arxiv_2305_05112.expTestThreshold`:
     $$t > e d \left(4 + 2 \log\left(\frac{d}{\varepsilon}\binom{n}{d}\right)\right).$$
     This holds for all $2 \le d \le n$ and $\varepsilon \in (0, 1)$
     (`Papers.arxiv_2305_05112.isProbTropicalCode_constructedDoublyDisjunctPMF_of_exp_bound`),
     implies Theorem 3 verbatim, and preserves all Section V asymptotic scaling bounds.

3. **Reversed intermediate inequality in the proof of Theorem 3 (`main.tex:462`)**:
   - *Discrepancy*: Setting $L = \log\left(\frac{d}{\varepsilon}\binom{n}{d}\right) > 0$, the proof
     of Theorem 3 writes
     $$\exp\left(-\frac{(2 + 2L)^2}{2(4 + 2L)}\right) \le \exp(-1 - L) < \exp(-L)$$
     (`main.tex:462-463`). Because $\frac{(2 + 2L)^2}{2(4 + 2L)} = L + \frac{1}{2 + L} < L + 1$,
     the first inequality is strictly reversed for every $L > 0$.
   - *Sharp repair*: Drop the intermediate expression $\exp(-1 - L)$ and bound directly
     $\exp\left(-\frac{(2 + 2L)^2}{2(4 + 2L)}\right) \le \exp(-L)$ since
     $L \cdot 2(4 + 2L) = 8L + 4L^2 < 4 + 8L + 4L^2 = (2 + 2L)^2$. Both the strict reversal and the
     direct bound are proved in
     `Papers.arxiv_2305_05112.exp_doublyDisjunct_intermediate_step_counterexample` (and used in
     `Papers.arxiv_2305_05112.measureReal_not_isDoublyDisjunctMatrix_le`).
