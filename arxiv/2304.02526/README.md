# Lean 4 Formalization of *On the average hitting times of $\mathrm{Cay}(\mathbb{Z}_N, \{+1, +2\})$*

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On the average hitting times of Cay($Z_N,\{+1,+2\}$)*
- **Author(s)**: Yuuho Tanaka
- **Copyright**: Copyright © 2023 Yuuho Tanaka (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.02526v2 (`arXiv:2304.02526v2`, submitted 2023-04-05, updated 2023-11-05); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers all definitions, preliminary identities, matrix-inversion theorems, and average hitting-time theorems in `main.tex` (`arXiv:2304.02526`), with all proofs completed with zero `sorry`s. Four repairable statement discrepancies identified in the source preprint are accompanied by compiling counterexamples on genuine carriers and proved sharp repairs, detailed under [Formalization Notes](#formalization-notes) below.

## Canonical Mathematical Objects

Statements are formulated on shared library types:

- **Jacobsthal numbers, Lucas sequences & Fibonacci numbers**: `Nat.jacobsthal` ([`PaperLib/NumberTheory/FibonacciPolynomial/Lucas.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumberTheory/FibonacciPolynomial/Lucas.lean)), [`PaperLib/NumberTheory/FibonacciPolynomial/JacobsthalIdentities.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumberTheory/FibonacciPolynomial/JacobsthalIdentities.lean), `LinearRecurrence.lucasU` / `LinearRecurrence.lucasUZ` / `LinearRecurrence.lucasVZ` ([`PaperLib/Algebra/LinearRecurrence/TwoSidedLucas.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Algebra/LinearRecurrence/TwoSidedLucas.lean)), and `Nat.fib` from Mathlib.
- **Graphs, adjacency & Laplacians**: `SimpleGraph.circulantGraph` and `SimpleGraph.addCayley` (for the undirected Cayley graph $\mathrm{Cay}(\mathbb{Z}_N, \{\pm 1, \pm 2\})$), `Digraph.twoArcCirculant` ([`PaperLib/Combinatorics/Digraph/Circulant.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Digraph/Circulant.lean)) and `Digraph.cayley` ([`PaperLib/Combinatorics/Digraph/Cayley.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Digraph/Cayley.lean)) (for the directed Cayley graph $\mathrm{Cay}(\mathbb{Z}_N, \{+1, +2\})$), `Digraph.adjMatrix` ([`PaperLib/Combinatorics/Digraph/ExpanderMixing.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Digraph/ExpanderMixing.lean)), and `Digraph.outLaplacianMatrix` ([`PaperLib/Probability/RandomWalk/DigraphWalk.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/RandomWalk/DigraphWalk.lean), built on `Matrix.outLaplacian` in [`PaperLib/Combinatorics/Digraph/WeightedLaplacian.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Digraph/WeightedLaplacian.lean)).
- **Markov kernels & hitting times**: `SimpleGraph.randomWalkKernel` ([`PaperLib/Probability/RandomWalk/ElectricalNetwork/Basic.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/RandomWalk/ElectricalNetwork/Basic.lean)), `Digraph.randomWalkKernel` ([`PaperLib/Probability/RandomWalk/DigraphWalk.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/RandomWalk/DigraphWalk.lean)), `ProbabilityTheory.IsProbDist` ([`PaperLib/Probability/ProbabilityMassFunction/Basic.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/ProbabilityMassFunction/Basic.lean)), and `ProbabilityTheory.Kernel.meanHittingTime` ([`PaperLib/Probability/CoveringHittingTimes/MeanHitting.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Probability/CoveringHittingTimes/MeanHitting.lean)) over `ZMod N`.

## Module Structure

All declarations live strictly inside `namespace Papers.arxiv_2304_02526` under [`Papers/arxiv_2304_02526/`](Papers/arxiv_2304_02526/):

- [`Jacobsthal.lean`](Papers/arxiv_2304_02526/Jacobsthal.lean): Jacobsthal numbers (`jacobsthal`, `jacobsthalZ`), Binet and addition identities (Eqs. (2.1)–(2.4)), Lemma 2.1 (Eqs. (2.5)–(2.7), including the repaired alternating sum `sum_neg_one_pow_mul_jacobsthal`), and the Fibonacci four-neighbor recurrence `fib_four_neighbor_identity`.
- [`MatrixInverse.lean`](Papers/arxiv_2304_02526/MatrixInverse.lean): directed Cayley graph `cayley12Digraph` and its isomorphism `cayley12DigraphIso` to `Digraph.cayley`, out-Laplacian `cayley12Laplacian`, reduced transpose matrix `HMat`, explicit candidate inverse `SMat`, and proofs of `HMat_mul_SMat`, `SMat_mul_HMat`, and `HMat_inv_eq_SMat` (Theorem 3.1, $H_N^{-1} = S_N$).
- [`MainTheorem.lean`](Papers/arxiv_2304_02526/MainTheorem.lean): Theorem 1.1 (`doi_undirCayley12_meanHittingTime` and `doi_undirCayley12_meanHittingTime_toReal`), the directed random walk Markov kernel `cayley12Kernel`, translation invariance (`cayley12Kernel_meanHittingTime_symm`), Poisson system (`HMat_mulVec_hVec` and `hVec_eq_two_mul_sum_SMat`), and repaired Theorem 3.2 in paper-parallel (`cayley12Kernel_meanHittingTime_toReal`, `cayley12Kernel_meanHittingTime`) and simplified (`cayley12Kernel_meanHittingTime_simplified_toReal`, `cayley12Kernel_meanHittingTime_simplified`) closed forms.
- [`Errata.lean`](Papers/arxiv_2304_02526/Errata.lean): compiling counterexamples on genuine carriers for the four source statement discrepancies, together with concrete sanity evaluations at $N = 4$ and $N = 5$ and the joint standing-hypothesis non-vacuity witness `standing_hypotheses_nonempty`.

## Formalization Notes

Source inspected: `main.tex` (`arXiv:2304.02526v2`, submitted 2023-04-05, updated 2023-11-05). All counterexamples and repaired statements below are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in [`Errata.lean`](Papers/arxiv_2304_02526/Errata.lean), [`Jacobsthal.lean`](Papers/arxiv_2304_02526/Jacobsthal.lean), and [`MainTheorem.lean`](Papers/arxiv_2304_02526/MainTheorem.lean).

1. **Alternating Jacobsthal sum in Eq. (2.7) of Lemma 2.1 (`main.tex:176`, `arXiv:2304.02526v2`)**:
   - *Printed statement*: $\sum_{j=1}^n (-1)^{n+j} J_j = \frac{1}{3}\bigl(n J_{n-1} - (n - 2) J_n\bigr)$.
   - *Explanation*: In `main.tex:201–203`, the sign of $-\sum_{j=1}^n (-1)^{n+j}(-1)^j = -n (-1)^n$ is inverted inside the leading minus, and line 203 substitutes $(-1)^n = J_n - J_{n-1}$ when citing Eq. (2.3), whereas Eq. (2.3) ($J_{n+1} - 2 J_n = (-1)^n$) together with $J_{n+1} = J_n + 2 J_{n-1}$ gives $(-1)^n = 2 J_{n-1} - J_n$.
   - *Disproofs*: `Papers.arxiv_2304_02526.lemma_lj3_counterexample_one` ($1 \ne 1/3$ at $n = 1$), `Papers.arxiv_2304_02526.lemma_lj3_counterexample_two` ($0 \ne 2/3$ at $n = 2$), `Papers.arxiv_2304_02526.lemma_lj3_counterexample_three` ($3 \ne 0$ at $n = 3$), and `Papers.arxiv_2304_02526.lemma_lj3_ne_paper_all_pos` (mismatch for every $n \ge 1$).
   - *Repaired statement*: For all $n \in \mathbb{N}$ over any characteristic-zero field $K$, $\sum_{j=1}^n (-1)^{n+j} J_j = \frac{1}{3}\bigl((n + 2) J_n - 2 n J_{n-1}\bigr)$, proved in `Papers.arxiv_2304_02526.three_mul_sum_neg_one_pow_mul_jacobsthal` and `Papers.arxiv_2304_02526.sum_neg_one_pow_mul_jacobsthal`.

2. **Closed-form average hitting time in Theorem 3.2 (`main.tex:414–420`, `arXiv:2304.02526v2`)**:
   - *Printed statement*: $h(\mathrm{Cay}(\mathbb{Z}_N, \{+1, +2\}); 0, l) = \frac{1}{3 J_N}\bigl(2 J_{l-1}(3 l J_{N-l-1} + 2 l J_{N-l}) + J_l((N + l + 3) J_{N-l-1} + (N + 3l + 1) J_{N-l})\bigr)$.
   - *Explanation*: For $1 \le l \le N - 2$, `main.tex:433–434` substitutes the printed Eq. (2.7) expression from item 1 and omits a factor of $2$ on the third sum $2 J_l \sum_{j=1}^{N-l-1} 2^j J_{N-l-j-1}$. At the boundary $l = N - 1$ (`main.tex:444–458`), the derivation does not invoke Eq. (2.7) and matches the true hitting time (`Papers.arxiv_2304_02526.theorem_3_2_agrees_at_N_sub_one`).
   - *Disproofs*: On `cayley12Kernel N`, `Papers.arxiv_2304_02526.theorem_3_2_counterexample_N3_l1` ($2 \ne 14/9$ at $N = 3, l = 1$), `Papers.arxiv_2304_02526.theorem_3_2_counterexample_N4_l1` ($14/5 \ne 32/15$ at $N = 4, l = 1$), and `Papers.arxiv_2304_02526.theorem_3_2_ne_paper_all` (mismatch for every $N \ge 3$ and $1 \le l \le N - 2$).
   - *Repaired statement*: For all $N \ge 2$ and $1 \le l \le N - 1$,
     $$h(\mathrm{Cay}(\mathbb{Z}_N, \{+1, +2\}); 0, l) = \frac{1}{3 J_N}\bigl(4 l J_{l-1} J_{N-l} + 2 J_l((N + 2l) J_{N-l-1} + (N + l) J_{N-l})\bigr) = \frac{2}{3}\left(l + N \cdot 2^{N - l - 1} \frac{J_l}{J_N}\right),$$
     proved in `Papers.arxiv_2304_02526.cayley12Kernel_meanHittingTime_toReal`, `Papers.arxiv_2304_02526.cayley12Kernel_meanHittingTime`, `Papers.arxiv_2304_02526.cayley12Kernel_meanHittingTime_simplified_toReal`, and `Papers.arxiv_2304_02526.cayley12Kernel_meanHittingTime_simplified`.

3. **Directed Cayley graph edge convention (`main.tex:111` vs. `main.tex:225–227`, `arXiv:2304.02526v2`)**:
   - *Printed convention*: `main.tex:111` defines a directed edge $g \to h$ when $\exists s \in S$ with $g = s h$ (in additive $\mathbb{Z}_N$, $h = g - s$), whereas Section 3 (`main.tex:225–227`) steps forward from $x$ to $x + 1$ and $x + 2$ ($h = g + s$), matching `Digraph.cayley`.
   - *Disproof*: `Papers.arxiv_2304_02526.cayley12LeftKernel` formalizes the $h = g - s$ walk; `Papers.arxiv_2304_02526.cayley12LeftKernel_meanHittingTime_eq` proves the reversal identity and `Papers.arxiv_2304_02526.cayley12LeftKernel_counterexample_N4_l1` shows that at $N = 4, l = 1$ the reversed walk has mean hitting time $18 / 5$ whereas the forward Section 3 walk gives $14 / 5$.

4. **Laplacian diagonal entry at $N = 2$ (`main.tex:214–218`, `arXiv:2304.02526v2`)**:
   - *Printed convention*: `main.tex:214–218` sets $L(i, i) = \deg(i)$ and $L(i, j) = -1$ for $i \ne j$ with an arc $i \to j$. For all $N \ge 3$, `cayley12Digraph N` is loopless (`Papers.arxiv_2304_02526.cayley12Digraph_isLoopless`) and `cayley12Laplacian` (defined via `Digraph.outLaplacianMatrix`) agrees entrywise (`Papers.arxiv_2304_02526.cayley12Laplacian_eq_paper`). At $N = 2$, the self-loop $1 + 2 = 1$ in $\mathbb{Z}_2$ gives $\mathrm{outDegree}(1) = 2$ instead of $1$, so under the literal diagonal entry $H_2 = [2]$ fails $H_2 S_2 = I_1$, whereas `Digraph.outLaplacianMatrix` gives $H_2 = [1]$ and $H_N S_N = I_{N-1}$ for all $N \ge 2$ (`Papers.arxiv_2304_02526.HMat_mul_SMat_of_two_le`).
   - *Disproof*: `Papers.arxiv_2304_02526.paperLiteralH2_mul_SMat_ne_one` verifies `paperLiteralH2 0 0 = 2`, `(paperLiteralH2 * SMat 2) 0 0 = 2`, `paperLiteralH2 * SMat 2 ≠ 1`, and `HMat 2 * SMat 2 = 1`.

## Verification

```bash
lake build
lake exe runLinter --no-build
lake env .lake/build/bin/module-system 'Papers.arxiv_2304_02526'
```
