# Formalization of `arXiv:2303.04886`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Mihai-Silviu Lazorec, *"Some density results involving the average order of a finite group"* (`arXiv:2303.04886`, *Communications in Algebra*, DOI `10.1080/00927872.2023.2189962`), verified strictly **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero extra axioms and zero `sorry`s.

## Formalization Notes

Reference source: Mihai-Silviu Lazorec, *"Some density results involving the average order of a finite group"*, `arXiv:2303.04886` (`main.tex`, dated March 4, 2023; DOI `10.1080/00927872.2023.2189962`).

### Summary of Statement Discrepancies

#### Claims 2.5 and 2.6 fail for all integers $m \ge 3$ (`main.tex:103, 147-181`)

- **Compiled source statements**:
  - **Claim 2.5** (`main.tex:147-149`) asserts that for every integer $m \ge 2$, the set
    $$\left\{ \frac{o\bigl(\prod_{n \in I} C_{p_n}^m\bigr)}{o\bigl(\prod_{n \in I} C_{p_n}^{m-1}\bigr)} \;\middle|\; I \subset \mathbb{N}^*,\; |I| < \infty \right\}$$
    is dense in $[1, \infty)$.
  - **Claim 2.6** (`main.tex:176-178`) makes the same density claim for all integers $m \ge 2$ and every finite nonempty subset $J \subset \mathbb{N}^*$, restricting to finite subsets $I \subset \mathbb{N}^* \setminus J$.
  - The surrounding prose (`main.tex:103`) likewise refers to taking an arbitrary fixed integer $m \ge 2$.
- **Source of the discrepancy**: For a prime $p$ and integer $m \ge 1$, the average element order of $C_p^m$ is $o(C_p^m) = (p^{m+1} - p + 1) / p^m$. Consequently,
  $$\frac{o(C_{p_n}^m)}{o(C_{p_n}^{m-1})} = \frac{p_n^{m+1} - p_n + 1}{p_n(p_n^m - p_n + 1)} = \frac{p_n^{m+1} - p_n + 1}{p_n^{m+1} - p_n^2 + p_n}.$$
  In the proof of Claim 2.5 (`main.tex:152, 158`), the denominator was inadvertently written as $p_n^{m+1} - p_n^m + p_n^{m-1}$, which matches $p_n^{m+1} - p_n^2 + p_n$ only when $m = 2$.
  When $m = 2$, $x_n = \ln(o(C_{p_n}^2)/o(C_{p_n})) \sim 1/p_n$, so $\sum_{n=1}^\infty x_n = \infty$ and Claims 2.5 and 2.6 hold.
  When $m \ge 3$, however,
  $$\frac{o(C_{p_n}^m)}{o(C_{p_n}^{m-1})} - 1 = \frac{(p_n - 1)^2}{p_n(p_n^m - p_n + 1)} < \frac{2}{p_n^{m-1}} \le \frac{2}{p_n^2},$$
  so $0 < x_n < 2 / p_n^2 \le 2 / (n(n+1))$ for all $n \ge 1$. Hence for every finite subset $I \subset \mathbb{N}^*$,
  $$\sum_{n \in I} x_n < 2 \sum_{n=1}^\infty \frac{1}{n(n+1)} = 2,$$
  and therefore every element of the ratio set is strictly bounded above by $e^2 < 8$, preventing density in $[1, \infty)$ for all $m \ge 3$ and all $J$.
- **Formalized counterexamples (`Papers/arxiv_2303_04886/AbelianDensity.lean`)**:
  - `elemAbelian_single_ratio`: proves the exact formula $o(C_p^m)/o(C_p^{m-1}) = (p^{m+1} - p + 1)/(p^{m+1} - p^2 + p)$ for all $m \ge 1$ and primes $p$.
  - `elemAbelianRatioSet_subset_Iic_eight`: proves `elemAbelianRatioSet m J ⊆ Set.Iic 8` for every $m \ge 3$ and every finite $J \subset \mathbb{N}$.
  - `claim_2_6_not_dense_of_three_le` and `claim_2_6_not_subspace_dense_of_three_le`: prove that `elemAbelianRatioSet m J` is not dense in $[1, \infty)$ for any $m \ge 3$ and any finite $J$ (including nonempty $J \subset \mathbb{N}^*$).
  - `claim_2_5_not_dense_of_three_le`, `claim_2_5_not_subspace_dense_of_three_le`, and `claim_2_5_three_not_dense`: specialize the refutation to Claim 2.5 ($J = \emptyset$) for all $m \ge 3$ and explicitly for $m = 3$.
- **Adjusted formulation and downstream impact (`Papers/arxiv_2303_04886/AbelianDensity.lean`)**:
  - `claim_2_5_two`, `claim_2_5_two_dense`, `claim_2_6_two`, and `claim_2_6_two_dense` prove the amended Claims 2.5 and 2.6 at $m = 2$.
  - Corollaries 2.2 and 2.4, Claim 2.7, Theorem 1.2, and Corollary 1.3 only require the existence of one valid exponent ($m = 2$) and therefore remain unconditionally valid as stated.

## Source & Attribution

- **Title**: *Some density results involving the average order of a finite group*
- **Author(s)**: Mihai-Silviu Lazorec
- **Copyright**: Copyright © 2023 Mihai-Silviu Lazorec (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.04886 (`arXiv:2303.04886v1`); DOI: https://doi.org/10.1080/00927872.2023.2189962; Communications in Algebra
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification

All definitions, preliminary lemmas, main theorems, and corollaries of the compiled source (`main.tex`) are formalized inside `namespace Papers.arxiv_2303_04886` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Axiom footprint**: Strictly standard Lean axioms; no external axiomatized theorems and no unproved conjectures are assumed.
- **Constructive $p$-group family for Claim 2.7**: Rather than invoking external bounds on secretive $p$-groups from Khukhro–Moretó–Zarrin / Wall, `PGroupRatio.lean` constructs an explicit semidirect product family $G_p = N_p \rtimes C_p$ (where $N_p$ is the additive subgroup of zero-sum functions $\mathbb{Z}/p\mathbb{Z} \to \mathbb{Z}/p^3\mathbb{Z}$ under cyclic shift by $C_p$), proving $G_p$ is a finite $p$-group with $o(G_p) / o(N_p) \le 1/p + 2/p^2 \to 0$.
- **Amended Claims 2.5 and 2.6**: In the source preprint, Claims 2.5 and 2.6 are stated for all integers $m \ge 2$, but the elementary abelian ratio $o(C_{p_n}^m)/o(C_{p_n}^{m-1})$ is bounded so that finite prime products stay strictly below $e^2 < 8$ for every $m \ge 3$ (see `## Formalization Notes`). The formalization repairs both claims sharply to $m = 2$ and proves formal counterexamples for all $m \ge 3$. Corollaries 2.2 and 2.4, Claim 2.7, Theorem 1.2, and Corollary 1.3 remain unconditionally valid via $m = 2$.
- **Question 2.8**: The open question asking whether $O_{\mathcal{P}}$ is dense in $[0, \infty)$ is not assumed; the remark that an affirmative answer would imply Theorem 1.2 is formalized unconditionally in `question_2_8_implies_theorem_1_2`.

## Module Map

### Paper Modules (`Papers/arxiv_2303_04886/`)

- [`Papers/arxiv_2303_04886/`](Papers/arxiv_2303_04886/): Top-level module re-exporting all paper formalization files.
- [`Defs.lean`](Papers/arxiv_2303_04886/Defs.lean): Finite group classes ($\mathcal{F}$, $\mathcal{N}$, $\mathcal{A}$, $\mathcal{P}$), average-order ratio sets $O_{\mathcal{C}}$ and their reciprocals, universe-transfer lemmas, 1-indexed primes $p_n$, and elementary abelian prime-product families $\prod_{n \in I} C_{p_n}^m$.
- [`PrelimLemmas.lean`](Papers/arxiv_2303_04886/PrelimLemmas.lean): Lemma 2.1 (density of finite subsums of divergent positive null sequences in $[0, \infty)$, including tail-restricted subsums) and Lemma 2.3(i)–(iv) (coprime multiplicativity of $o(-)$, divergence of $\sum 1/p_n$, limit comparison test, and preservation of equal closures under continuous maps).
- [`AbelianDensity.lean`](Papers/arxiv_2303_04886/AbelianDensity.lean): Exact single-prime ratio formula for $o(C_p^m)/o(C_p^{m-1})$, amended Claims 2.5 and 2.6 at $m = 2$, sequence extraction for Claim 2.7, formal refutation of Claims 2.5 and 2.6 for all $m \ge 3$, Corollary 2.2 (with its intermediate-class remark), and Corollary 2.4.
- [`PGroupRatio.lean`](Papers/arxiv_2303_04886/PGroupRatio.lean): Explicit $p$-group family $G_p = N_p \rtimes C_p$, cardinality and $p$-group verification, element orders outside $N_p$, lower bound $o(N_p) \ge p^3 / 2$, and ratio bound $o(G_p)/o(N_p) \le 1/p + 2/p^2 \to 0$.
- [`NilpotentDensity.lean`](Papers/arxiv_2303_04886/NilpotentDensity.lean): Claim 2.7, Theorem 1.2 ($\overline{O_{\mathcal{N}}} = [0, \infty)$), Corollary 1.3 ($\overline{O_{\mathcal{C}}} = [0, \infty)$ for $\mathcal{N} \subseteq \mathcal{C}$ and in particular $\mathcal{F}$), and the Question 2.8 implication.

### Reusable Mathematical Foundations (`PaperLib/`)

- [`PaperLib/GroupTheory/ElementOrderSum/AverageOrder.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/GroupTheory/ElementOrderSum/AverageOrder.lean): Average element order $o(M) = \psi(M)/|M|$, coprime direct-product multiplicativity, elementary abelian $p$-group evaluation, normal-quotient monotonicity $o(G/N) \le o(G)$, finite abelian subgroup monotonicity $o(H) \le o(G)$, and the non-abelian $S_3$ sharpness witness.
- [`PaperLib/Analysis/SpecificLimits/SubsumDensity.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/SpecificLimits/SubsumDensity.lean): General density theorem in $[0, \infty)$ for finite tail subsums of nonnegative divergent null sequences, with harmonic witness and sharpness counterexamples.
