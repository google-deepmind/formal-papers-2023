# A Bijection Between Strongly Stable and Totally Symmetric Partitions

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Seth Ireland's paper *A Bijection Between Strongly Stable and Totally Symmetric Partitions* (`arXiv:2302.02505v2`). All declarations live in `namespace Papers.arxiv_2302_02505`.

## Formalization Notes

Five verified statement and proof discrepancies in `arXiv:2302.02505v2` (`main.tex`) are documented with explicit mathematical explanations, compiling Lean counterexamples, and amended statements in [Formalization Notes](#formalization-notes):

1. **Example 2.3 (line 148)**: explicit cell list omits `(1, 0, 0)`, leaving 9 cells that fail downward closure (`Papers.arxiv_2302_02505.planeTenLiteralCells_card`, `Papers.arxiv_2302_02505.planeTenLiteralCells_not_isLowerSet`).
2. **Proof of Proposition 4.5 (line 420)**: intermediate arm length at $\tilde{\alpha} = \alpha - e_j$ is $h_j = 0$, not $h_j = 1$ (`Papers.arxiv_2302_02505.prop4_5_proof_armLength_counterexample`).
3. **Proof of Proposition 5.1 (line 459)**: intermediate exponent display applies pairwise differences $a_2 - a_1, \dots$ instead of cumulative prefix sums (`Papers.arxiv_2302_02505.prop5_1_proof_counterexample`).
4. **Proof of Proposition 5.2 (lines 478–492)**: intermediate Borel-move divisibility inequality $k_{d-1} \le c_d$ can fail for an arbitrary minimal generator $g = \mathbf{x}^c$ with $\psi(g) \mid \psi(m)$ (`Papers.arxiv_2302_02505.prop5_2_proof_counterexample`).
5. **Section 6, $q$-TSPP display (line 681)**: left-hand sum is written over minimal-side partitions $\tilde{\mathcal{T}}_3(n)$ rather than all totally symmetric plane partitions in the $n \times n \times n$ box $\bigcup_{k=0}^n \tilde{\mathcal{T}}_3(k)$ (`Papers.arxiv_2302_02505.sec6_qTSPP_minSide_counterexample_poly`, `Papers.arxiv_2302_02505.sec6_qTSPP_minSide_counterexample_rat`).

### Statement and Proof Discrepancies (`arXiv:2302.02505v2`)

This document records five verified statement and proof discrepancies identified while formalizing
Seth Ireland, *A Bijection Between Strongly Stable and Totally Symmetric Partitions*,
`arXiv:2302.02505v2` (`2023-02-05`, compiled source `main.tex`).
All statements are phrased relative to `arXiv:2302.02505v2`. Each entry gives the exact compiled
source location, the mathematical explanation, the compiling Lean counterexample (proved under
standard Lean axioms), and the repaired formalization.

### 1. Example 2.3: Omitted Cell in Plane Partition of 10 (`arXiv:2302.02505v2`, Section 2, line 148)

- **Source location**: `main.tex`, Section 2, Example 2.3, line 148
  (`arXiv:2302.02505v2`).
- **Note**: Example 2.3 introduces a "plane partition of 10" in $\mathcal{P}_3(3)$ and lists
  its cells explicitly as
  $$P = \{(0,0,0),(0,0,1),(0,1,0),(0,1,1),(1,1,0),(1,0,1),(1,2,0),(0,2,0),(2,0,0)\}.$$
  This explicit set has only $9$ elements and omits $(1,0,0)$. Because $(1,0,1)$ is listed and
  $(1,0,0) \le (1,0,1)$ in $\mathbb{N}^3$, the literal $9$-element set fails the downward-closure
  condition of Definition 2.1. The accompanying matrix display (lines 156–160) and Example 4.4
  (line 401, with ideal $(x^3, x^2 y, y^3, x^2 z, x y z, y^2 z, z^2)$) both correspond to the
  $10$-cell partition obtained by adjoining $(1,0,0)$.
- **Lean counterexample (`Partitions.lean`)**:
  - `Papers.arxiv_2302_02505.planeTenLiteralCells_card` proves `planeTenLiteralCells.card = 9`.
  - `Papers.arxiv_2302_02505.planeTenLiteralCells_not_isLowerSet` proves
    `¬ IsLowerSet (planeTenLiteralCells : Set (Fin 3 → ℕ))`.
- **Amended formalization (`Partitions.lean` and `Examples.lean`)**:
  - `Papers.arxiv_2302_02505.planeTenRepairedPartition` adjoins `![1, 0, 0]` to
    `planeTenLiteralCells`, yielding a valid `MultidimYoungDiagram 3` with
    `Papers.arxiv_2302_02505.planeTenRepairedPartition_mem` ($\in \mathcal{P}_3(3)$),
    `Papers.arxiv_2302_02505.volume_planeTenRepairedPartition` (`volume = 10`), and
    `Papers.arxiv_2302_02505.artinianIdealEquivPartition_planeTenIdeal` matching Example 4.4.

### 2. Proof of Proposition 4.5: Arm Length Value and Set Typo (`arXiv:2302.02505v2`, Section 4, line 420)

- **Source location**: `main.tex`, Section 4, proof of
  Proposition 4.5, line 420 (`arXiv:2302.02505v2`).
- **Note**: In the reverse direction ($\varphi(I)$ strongly stable $\implies I$ strongly
  stable), for $\mathbf{x}^\alpha \in G(I)$ divisible by $x_j$, the proof sets
  $\tilde{\alpha} = (a_1, \dots, a_j - 1, \dots, a_d) \in \varphi(I)$ with hook vector
  $H(\tilde{\alpha}) = (h_1, \dots, h_d)$ and writes "$h_j = 1$ because $\alpha \notin P$".
  By Definition 2.4 (line 165), the $j$-th arm length of $\tilde{\alpha} \in P$ is the largest
  integer $h_j$ such that $\tilde{\alpha} + h_j e_j \in P$. Since $\tilde{\alpha} \in P$ and
  $\tilde{\alpha} + e_j = \alpha \notin P$, the $j$-th arm length is $h_j = 0$ rather than $1$.
  Strong stability then gives $h_i \le h_j = 0$ for $i < j$, whence
  $(a_1, \dots, a_i + 1, \dots, a_j - 1, \dots, a_d) \notin \varphi(I)$ (note also that the
  penultimate sentence of line 420 prints `∉ I` instead of `∉ P = φ(I)` before concluding
  $\mathbf{x}^\alpha x_i / x_j \in I$). The statement of Proposition 4.5 itself remains true.
- **Lean counterexample (`IdealsAndPartitions.lean`)**:
  - `Papers.arxiv_2302_02505.prop4_5_proof_armLength_counterexample` constructs
    $I = (X_0, X_1) \in \mathcal{B}_2(1)$ with minimal generator $\alpha = e_1 \in G(I)$ and
    shows that $\tilde{\alpha} = (0, 0) \in \varphi(I)$ satisfies `armLength 0 1 = 0`.
- **Amended formalization (`IdealsAndPartitions.lean`)**:
  - `Papers.arxiv_2302_02505.isDescStronglyStable_iff_idealToPartition` and
    `Papers.arxiv_2302_02505.stronglyStableIdealEquivPartition` establish the full equivalence via
    the Borel-exchange characterization `MultidimYoungDiagram.isStronglyStable_iff_notMem_exchange`.

### 3. Proof of Proposition 5.1: Pairwise Differences in Intermediate Display (`arXiv:2302.02505v2`, Section 5, line 459)

- **Source location**: `main.tex`, Section 5, proof of
  Proposition 5.1, line 459 (`arXiv:2302.02505v2`).
- **Note**: In verifying $\psi(m x_{q+1} / x_q) = \psi(m) / x_q$ for
  $m = \mathbf{x}^{(a_1, \dots, a_d)}$, line 459 prints the intermediate right-hand side as
  $$\mathbf{x}^{(a_1, a_2 - a_1, a_3 - a_2, \dots, a_q - a_{q-1} - 1, a_{q+1} - a_q, a_{q+2} - a_{q+1}, \dots, a_d - a_{d-1})},$$
  substituting pairwise differences (as in $\psi^{-1}$ from line 449) in place of the cumulative
  partial sums $(a_1, a_1 + a_2, \dots, (a_1 + \cdots + a_q) - 1, a_1 + \cdots + a_{q+1}, \dots,
  a_1 + \cdots + a_d)$ defined by $\psi$ at line 445. Even when $a_1 \le a_2 \le \cdots \le a_d$
  and $a_q > a_{q-1}$ so that all differences are nonnegative, the two vectors disagree: for
  $d = 3$, $\alpha = (1, 2, 2)$, and 1-indexed $q = 2$ (0-indexed $q = 1$), $\psi(\alpha - e_1 +
  e_2) = (1, 2, 5) \ne (1, 0, 0)$. The statement of Proposition 5.1 and its final equality remain
  true.
- **Lean counterexample (`IdealBijection.lean`)**:
  - `Papers.arxiv_2302_02505.prop5_1_proof_counterexample` constructs
    $\alpha = (1, 2, 2) \in \mathbb{N}^3$ with $0 < \alpha_1$ and $\alpha_0 + 1 \le \alpha_1 \le
    \alpha_2$, proving
    `prefixSum (α - single 1 1 + single 2 1) ≠ equivFunOnFinite.symm ![α 0, α 1 - α 0 - 1, α 2 - α 1]`.
- **Amended formalization (`IdealBijection.lean`)**:
  - `Papers.arxiv_2302_02505.prefixSum_exchange_succ` and
    `Papers.arxiv_2302_02505.monomial_prefixSum_exchange_succ` prove Proposition 5.1 directly via
    cumulative prefix sums (`MvPolynomial.prefixSum_sub_single_add_single_succ`).

### 4. Proof of Proposition 5.2: Intermediate Inequality $k_{d-1} \le c_d$ (`arXiv:2302.02505v2`, Section 5, lines 478–492)

- **Source location**: `main.tex`, Section 5, proof of
  Proposition 5.2, lines 478–492 (`arXiv:2302.02505v2`).
- **Note**: In the reverse direction ($\psi(m) \in \psi(I) \implies m \in I$), given an
  arbitrary minimal monomial generator $g = \mathbf{x}^c \in G(I)$ and monomial $m = \mathbf{x}^a$
  satisfying $\psi(g) \mid \psi(m)$, the proof defines
  $k_i := (a_1 + \cdots + a_i) - (c_1 + \cdots + c_i)$ and claims on line 492 that
  $k_{d-1} = (a_1 + \cdots + a_{d-1}) - (c_1 + \cdots + c_{d-1}) \le c_d$, so that the displayed
  monomial $\tilde{g}$ is obtained from $g$ by a valid Borel move without negative exponents.
  This inequality can fail for an arbitrary pair $(g, m)$ with $\psi(g) \mid \psi(m)$: for
  example, taking $I = (x_1, x_2^2) \in \mathcal{B}_2(2)$, $g = x_2^2$ ($c = (0, 2) \in G(I)$),
  and $m = x_1^3$ ($a = (3, 0)$), we have $m \in I$ and $\psi(c) = (0, 2) \le (3, 3) = \psi(a)$,
  yet $k_1 = a_1 - c_1 = 3 > 2 = c_2$. The statement of Proposition 5.2 remains true by passing
  to a degree-equalized witness or using the degree-equalized characterization of Borel moves.
- **Lean counterexample (`IdealBijection.lean`)**:
  - `Papers.arxiv_2302_02505.prop5_2_proof_counterexample` constructs
    $I = (X_0, X_1^2) \in \mathcal{B}_2(2)$, $c = (0, 2) \in G(I)$, and $a = (3, 0)$ satisfying
    `monomial a 1 ∈ I` and `prefixSum c ≤ prefixSum a` while `c 1 < a 0 - c 0` (`2 < 3`).
- **Amended formalization (`IdealBijection.lean`)**:
  - `Papers.arxiv_2302_02505.mem_prefixSumIdeal_iff_of_isDescStronglyStable` proves
    Proposition 5.2 cleanly using the degree-and-prefix-sum characterization of Borel moves
    (`MvPolynomial.IsDescStronglyStable.mem_monomialUpperSet_iff_prefixSum`).

### 5. Section 6, $q$-TSPP Display: Minimal-Side vs. Full-Box Index Set (`arXiv:2302.02505v2`, Section 6, line 681)

- **Source location**: `main.tex`, Section 6, line 681
  (`arXiv:2302.02505v2`).
- **Note**: Line 681 displays the $q$-TSPP orbit-counting identity as
  $$\sum_{P \in \tilde{\mathcal{T}}_3(n)} q^{|P / S_3|} =
    \prod_{1 \le i \le j \le k \le n} \frac{1 - q^{i+j+k-1}}{1 - q^{i+j+k-2}}.$$
  In Section 2 (lines 127 and 206), $\tilde{\mathcal{T}}_3(n)$ is defined as the set of totally
  symmetric plane partitions whose *minimal* bounding-box side length equals $n$ (attaining
  coordinate $n - 1$). However, the Koutschan–Kauers–Zeilberger $q$-TSPP product on the
  right-hand side is the generating function over all totally symmetric plane partitions fitting
  inside the $n \times n \times n$ box—namely $\bigcup_{k=0}^n \tilde{\mathcal{T}}_3(k)$,
  matching the prose in line 683. At $n = 1$, $\tilde{\mathcal{T}}_3(1)$ consists solely of the
  single-cell diagram (1 orbit), so the left-hand side of line 681 equals $q$, whereas the
  right-hand product equals $(1 - q^2)/(1 - q) = 1 + q$ (omitting the empty partition from
  $\tilde{\mathcal{T}}_3(0)$).
- **Lean counterexamples (`Enumerations.lean`)**:
  - `Papers.arxiv_2302_02505.sec6_qTSPP_minSide_counterexample_poly` proves that in $\mathbb{Z}[X]$,
    the denominator-cleared polynomial identity indexed over `TotallySymmetricPartitionBox 3 1`
    fails ($X \cdot 1 \ne 1 + X$).
  - `Papers.arxiv_2302_02505.sec6_qTSPP_minSide_counterexample_rat` proves that at $q = 2 \in
    \mathbb{Q}$, every denominator factor $1 - 2^{i+j+k-2}$ is nonzero yet the sum over
    `TotallySymmetricPartitionBox 3 1` evaluates to $2 \ne 3$.
- **Amended formalizations (`Enumerations.lean` and `SymmetricPlanePartition.lean`)**:
  - `MultidimYoungDiagram.koutschanKauersZeilberger_qTSPP_div` (and
    `koutschanKauersZeilberger_qTSPP`, `koutschanKauersZeilberger_qTSPP_one_sub`) state the $q$-TSPP
    identity over all totally symmetric plane partitions fitting in the $n$-box
    (`{D : BoxMultidimDiagram 3 n // D.1.IsTotallySymmetric}`).
  - `Papers.arxiv_2302_02505.qTSPP_totallySymmetric_graded_div` and
    `Papers.arxiv_2302_02505.qTSPP_totallySymmetric_graded_one_sub` express the same corrected
    identity as the graded sum $\sum_{k=0}^n \sum_{P \in \tilde{\mathcal{T}}_3(k)} q^{|P/S_3|}$.
  - `Papers.arxiv_2302_02505.qSSPP_stronglyStable_poly`,
    `Papers.arxiv_2302_02505.qSSPP_stronglyStable_one_sub`,
    `Papers.arxiv_2302_02505.qSSPP_stronglyStable_div`, and
    `Papers.arxiv_2302_02505.qSSPP_stronglyStable_graded_div` establish the corresponding strongly
    stable cell-counting generating functions over the full $n$-box and graded sum.

## Source & Attribution

- **Title**: *A Bijection Between Strongly Stable and Totally Symmetric Partitions*
- **Author**: Seth Ireland (Department of Mathematics, Colorado State University)
- **Copyright**: Copyright © 2023 Seth Ireland (retained under the source paper license)
- **Source**: [https://arxiv.org/abs/2302.02505](https://arxiv.org/abs/2302.02505) (`arXiv:2302.02505v2`, dated `2023-02-05`; source TeX at `main.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) ([legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: Pursuant to Section 5 of CC BY 4.0 ([legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)), the original source material and this adapted formalization are provided "as-is" without warranties or representations of any kind.
- **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2302_02505/`, `Papers/arxiv_2302_02505/*.lean`), and `README.md` constitute an AI-generated adapted work derived from Seth Ireland's preprint (`arXiv:2302.02505v2`), translating and formalizing its mathematical definitions, examples, theorems, and proofs in Lean 4 (with minor repairs documented in `## Formalization Notes`). No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope Notes

Informal literature remarks: Section 1 provides background motivation, and Section 6 line 685 notes that no closed-form formula for $B_d(n) = T_d(n)$ is known for $d \ge 4$.

## Section-to-Module Mapping

| Source section (`main.tex`) | Content | Lean module(s) |
|:--- |:--- |:--- |
| Section 2 (lines 115–231) | $d$-dimensional partitions, $\mathcal{P}_d(n)$, hook vectors, $\tilde{\mathcal{B}}_d(n)$, $\tilde{\mathcal{T}}_d(n)$, 2D characterizations, Examples 2.2, 2.3, 2.6, 2.9 (and Examples 2.7, 2.10 via Example 5.9) | `Defs.lean`, `Partitions.lean`, `Examples.lean` |
| Section 3 (lines 239–357) | Borel-fixed and descending strongly stable ideals, Borel moves, Borel generators, symmetric ideals, Artinian sets $\mathcal{A}_d(n)$, $\mathcal{B}_d(n)$, $\mathcal{T}_d(n)$, Propositions 3.2–3.16, Examples 3.4, 3.10 | `Defs.lean`, `IdealsAndPartitions.lean`, `Examples.lean` |
| Section 4 (lines 360–434) | Complement bijection $\varphi : \mathcal{A}_d(n) \simeq \mathcal{P}_d(n)$, Propositions 4.1–4.6, Examples 4.3–4.4 | `IdealsAndPartitions.lean`, `Examples.lean` |
| Section 5 (lines 441–637) | Monotone generator antichains $\mathcal{F}_d(n)$, prefix sum $\psi$, Propositions 5.1–5.6, bijections $\Lambda$ and $\Omega$, Theorem 1, Remark 5.8, Examples 5.7, 5.9 | `Defs.lean`, `IdealBijection.lean`, `Bijection.lean`, `Examples.lean` |
| Section 6 (lines 641–685) | Counts $B_d(n)$ and $T_d(n)$, $B_d(n) = T_d(n)$, Hawkes' duality, $d = 1, 2$ formulas, Stembridge $d = 3$ formulas, $q$-TSPP and cell-counting $q$-SSPP generating functions | `Defs.lean`, `Enumerations.lean` |
| Umbrella export | Public re-export of all paper modules | `Papers/arxiv_2302_02505/` |

Supporting foundational infrastructure is imported from `PaperLib.Combinatorics.BoxPartition.Basic`, `PaperLib.Combinatorics.BoxPartition.SymmetricPlanePartition`, `PaperLib.Combinatorics.Young.DoubledPartition`, `PaperLib.RingTheory.BorelIdeal.Basic`, `PaperLib.RingTheory.BorelIdeal.PrefixSum`, and `PaperLib.RingTheory.Groebner.InitialIdealDim`.
