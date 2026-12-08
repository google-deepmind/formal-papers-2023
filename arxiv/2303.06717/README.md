# Tilings of Finite Subsets of $\mathbb{Z}^{d}$ With Tiles of Fixed Size (`arXiv:2303.06717v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jesse Stern, *"On the Number of Distinct Tilings of Finite Subsets of $\mathbb{Z}^{d}$ With Tiles of Fixed Size"* (`arXiv:2303.06717v2`, 2023-03-12).

## Formalization Notes

All references below are to the compiled LaTeX source `main.tex` of Jesse Stern, *"On the Number of Distinct Tilings of Finite Subsets of $\mathbb{Z}^{d}$ With Tiles of Fixed Size"*, `arXiv:2303.06717v2` (2023-03-12). Every discrepancy below is accompanied by a compiling Lean 4 counterexample on canonical carriers in `Papers/arxiv_2303_06717/Errata.lean` and a repaired formalization in `namespace Papers.arxiv_2303_06717`.

---

### 1. Recursive Rift Definition Index (`main.tex:178`, Section 2)

- **Compiled statement (`arXiv:2303.06717v2`, `main.tex:178`)**: For $i > 1$, the $i$-th rift is defined as
  $$r_{(i,j)} \triangleq \left\{x \in C \setminus A : \max[r_{i-1}] < x < \min\left[A \setminus \left(\bigcup_{k=1}^{i-1} s_k\right)\right]\right\}.$$
- **Note**: Taking the union only up to $k = i - 1$ leaves $s_i$ inside $A \setminus \bigcup_{k=1}^{i-1} s_k$. Since $s_i$ lies immediately after $r_{i-1}$ with $\min[s_i] = \max[r_{i-1}] + 1$, the strict inequality $\max[r_{i-1}] < x < \min[s_i]$ has no integer solutions, making the printed set empty whenever $s_i$ is nonempty. The intended definition—matching the prose and running example at `main.tex:183`—removes $\bigcup_{k=1}^{i} s_k$ (equivalently, filters elements of $C \setminus A$ strictly between $\max[s_i]$ and $\min(A \setminus \bigcup_{k=1}^i s_k)$).
- **Lean counterexample (`Papers/arxiv_2303_06717/Errata.lean`)**: `erratum_rift_index_counterexample` evaluates both expressions at $i = 2$ on the paper's own running example $A = \{1, 2, 5, 6, 9, 10\}$, $B = \{0, 2\}$, $C = [12]$ (`main.tex:183`), showing that the literal upper bound $\min(A \setminus s_1) = 5$ produces $\emptyset$, while replacing $i - 1$ by $i$ gives the intended second rift $r_2 = \{7, 8\}$.
- **Amended formalization (`Papers/arxiv_2303_06717/Segments.lean`)**: `segment` and `rift` implement the corrected recursion where $r_i$ lies between $\max[s_i]$ and the next element of $A$ strictly above $\max[s_i]$.

---

### 2. Boundary Case $n = 1$ in Lemma  (`main.tex:302–305`, Section 3)

- **Compiled statement (`arXiv:2303.06717v2`, `main.tex:302–305`)**:
  $$|\mathcal{T}(\alpha, [n])| = \sum_{k \in [n]} \sum_{v \in \mathcal{P}_{(n,k)}} (-1)^{k+1}\left(|\mathcal{T}(\alpha, [n/v])| + |\mathcal{T}(\alpha/v, [n/v])|\right),$$
  where $\mathcal{P}_{(n,k)}$ is the set of products of $k$ distinct prime divisors of $n$.
- **Note**: When $n = 1$ and $\alpha = 1$, $1$ has no prime divisors, so $\mathcal{P}_{(1, 1)} = \emptyset$ and the right-hand sum equals $0$, whereas $|\mathcal{T}(1, [1])| = 1$ (witnessed by $(\{1\}, \{0\})$). In addition, when $v \nmid \alpha$, the term $|\mathcal{T}(\alpha/v, [n/v])|$ is only meaningful as $0$ (in Lean, natural-number division truncates $\alpha / v$ rather than yielding a non-integer, so an explicit $v \mid \alpha$ guard is included).
- **Lean counterexample (`Papers/arxiv_2303_06717/Errata.lean`)**: `erratum_tightBound2_n_eq_one_eval` and `erratum_tightBound2_n_eq_one` show that at $n = 1, \alpha = 1$, the left-hand side equals $1$ while the right-hand side equals $0$.
- **Amended formalization (`Papers/arxiv_2303_06717/InclusionExclusion.lean`)**: `lemma_tightBound2` assumes $2 \le n$ (and $0 < \alpha$) and guards the second summand with `if v ∣ α then ((tilings (α / v) (interval (n / v))).card : ℤ) else 0`.

---

### 3. Small-$n$ and $\varepsilon'$ Quantifier Issues in Corollary  (`main.tex:413–416`, Section 4)

- **Compiled statement (`arXiv:2303.06717v2`, `main.tex:413–416`)**:
  > For $C = [n]$, all $n$, and any $\epsilon > 0$ we have that
  > $$\max_{\alpha}[|\mathcal{T}(\alpha, C)|] \le \left(2^{\frac{(1+\epsilon)\log n}{\log\log\sqrt{n}}} - 2^{\frac{\log \sqrt{n}}{\log\log\sqrt{n}}+1} + 2\right)^{\log n} < n^{\frac{(1+\epsilon')\log n}{\log\log n}}.$$
- **Note**:
  1. The quantifier *"all $n$"* is too strong: Wigert's upper bound $\sigma_0(n) < 2^{(1+\varepsilon)\log_2 n / \log_2 \log_2 n}$ (cited at `main.tex:408–409` from Hardy & Wright, Theorem 317) holds only for sufficiently large $n$ (depending on $\varepsilon$), and the iterated logarithm $\log_2 \log_2 \sqrt{n}$ is non-positive for $n \le 4$. Even at $n = 16$, where $\log_2 \log_2 \sqrt{16} = 1 > 0$ and $\log_2 \log_2 16 = 2 > 0$, both Wigert's upper bound (at $\varepsilon = 1/10$) and the stated second inequality (at $\varepsilon = 1/4, \varepsilon' = 1/2$) fail.
  2. The parameter $\varepsilon'$ on the right-hand side is unbound in the statement; setting $\varepsilon' = \varepsilon$ causes the second inequality to fail at $n = 16$ for every $\varepsilon > 0$ (and indeed for all sufficiently large $n$, since $\log_2 \log_2 \sqrt{n} = \log_2 \log_2 n - 1 < \log_2 \log_2 n$).
- **Lean counterexamples (`Papers/arxiv_2303_06717/Errata.lean`)**:
  - `erratum_upperBoundCalculation_counterexample`: at $n = 16$, $\varepsilon = 1/4$, $\varepsilon' = 1/2$, both iterated-logarithm denominators are strictly positive ($1$ and $2$), yet the middle expression equals $456{,}976$ while the right-hand side equals $4{,}096$.
  - `erratum_upperBoundCalculation_eq_eps_counterexample`: at $n = 16$ with $\varepsilon' = \varepsilon$, the second inequality fails for every $\varepsilon > 0$.
  - `erratum_wigert_upper_not_all_n`: at $n = 16$ and $\varepsilon = 1/10$, $\sigma_0(16) = 5 > 2^{11/5}$.
- **Amended formalization (`Papers/arxiv_2303_06717/Bounds.lean`)**: `cor_upperBoundCalculation` proves the asymptotic bound (matching the section overview at `main.tex:320` and abstract at `main.tex:83`): for every $\varepsilon > 0$, for all sufficiently large $n$ (`∀ᶠ n : ℕ in Filter.atTop`) and every $\alpha > 0$,
  $$|\mathcal{T}(\alpha, [n])| < n^{\frac{(1 + \varepsilon)\log_2 n}{\log_2 \log_2 n}},$$
  using Wigert's theorem proved from first principles in `PaperLib.NumberTheory.ArithmeticFunction.WigertBound`.

---

### 4. Target Interval Typo in Lemma  (`main.tex:489–491`, Section 4)

- **Compiled statement (`arXiv:2303.06717v2`, `main.tex:489–491`)**:
  > For $k \in \mathbb{Z}^{+}$, for $\alpha = 2^{\lfloor k/2 \rfloor} \cdot 3$, we have that $|\mathcal{T}(\alpha, [2^k])| = \omega(2^{0.79 k})$.
- **Note**: The target interval is printed as $[2^k]$ rather than $[2^k \cdot 3^2]$ (which appears in the immediately preceding paragraph at `main.tex:487` and throughout the proof at `main.tex:495`). Because $3 \mid 2^{\lfloor k/2 \rfloor} \cdot 3$ while $3 \nmid 2^k$, no valid tiling exists and $|\mathcal{T}(2^{\lfloor k/2 \rfloor} \cdot 3, [2^k])| = 0$ for every $k \in \mathbb{N}$.
- **Lean counterexamples (`Papers/arxiv_2303_06717/Errata.lean`)**: `erratum_2k9case_literal_zero` proves `(tilings (2 ^ (k / 2) * 3) (interval (2 ^ k))).card = 0` for all $k \in \mathbb{N}$, and `erratum_2k9case_literal_not_isLittleO` provides a counterexample to the literal $\omega(2^{0.79 k})$ claim.
- **Amended formalization (`Papers/arxiv_2303_06717/Bounds.lean`)**: `lemma_2k9case` proves $|\mathcal{T}(2^{\lfloor k/2 \rfloor} \cdot 3, [2^k \cdot 3^2])| = \omega(2^{0.79 k})$.

---

### 5. Sharp Exponent Ceiling $c \le 1$ in Lemma  (`main.tex:553–556`, Section 4)

- **Compiled statement (`arXiv:2303.06717v2`, `main.tex:553–556`)**:
  > For all $c \in \mathbb{R}$ there exists an $m \in \mathbb{Z}^{+}$ such that, for $k \in \mathbb{Z}^{+}$ and $\alpha = 2^{\lfloor k/2 \rfloor} \prod_{i=2}^{m} p_i$, we have that
  > $$\left|\mathcal{T}\left(\alpha, \left[2^k \prod_{i=2}^{m} p_i^2\right]\right)\right| = \omega(2^{ck}).$$
- **Note**: For every fixed $m \in \mathbb{Z}^{+}$, writing $P_m = \prod_{i=2}^m p_i$, the tiling count satisfies
  $$\left|\mathcal{T}\left(2^{\lfloor k/2 \rfloor} P_m, \left[2^k P_m^2\right]\right)\right| \le 4\,(2(k + m - 1))^{2(m-1)} \cdot 2^k = O_m\!\left(k^{2(m-1)} \cdot 2^k\right),$$
  which is $o(2^{ck})$ as $k \to \infty$ for every $c > 1$. (Already by the elementary quadratic bound $|\mathcal{T}(\alpha, [n])| \le 2 n^2$, the claim fails for every $c \ge 2$.)
  In the proof at `main.tex:565–569`, the central binomial coefficient $\binom{k / (2w)}{k / (4w)}$ for $0 < w \le 1$ has magnitude $\approx 2^{k/(2w)}$ only if the row index is $k / (2w) \le k$ (which forces $w \ge 1/2$, not arbitrarily small $w$), while the alternative binary-entropy estimate $\binom{k}{wk/2} \approx 2^{k H(w/2)}$ scales the remaining $2$-exponent by $1 - w/2$ only when $i \approx w k / 2$ of $k$ steps are used, yielding $H(w/2)$ rather than unbounded growth as $w \to 0$. Thus, with $m$ held fixed as $k \to \infty$, the exponent $c$ cannot exceed $1$.
- **Lean counterexamples (`Papers/arxiv_2303_06717/Errata.lean`)**:
  - `erratum_lowerBoundCalculation_false_for_two`: direct refutation for all $c \ge 2$ via `card_tilings_le_two_mul_sq`.
  - `orderedFactorization_mul_prime_le`, `card_tilings_le_four_mul_orderedFactorization`, and `card_tilings_oddPrimeSqProd_le`: prove the sharp $4 (2(k + m - 1))^{2(m-1)} \cdot 2^k$ upper bound via Kalmár's ordered-factorization function.
  - `erratum_lowerBoundCalculation_false_of_one_lt`: refutes the stated claim for every real $c > 1$.
- **Amended formalization (`Papers/arxiv_2303_06717/Bounds.lean`)**: `lemma_lowerBoundCalculation` proves the sharp valid threshold: for every $c \le 1$, there exists $m \in \mathbb{Z}^{+}$ (in fact $m = 3$ suffices, using $\binom{k}{2}\binom{k}{\lfloor k/2 \rfloor} = \Theta(k^{3/2} 2^k)$) such that
  $$\left|\mathcal{T}\left(2^{\lfloor k/2 \rfloor} \prod_{i=2}^{m} p_i, \left[2^k \prod_{i=2}^{m} p_i^2\right]\right)\right| = \omega(2^{ck}).$$
  Because Lemma  is the basis for the super-polynomial lower bound described in the abstract (`main.tex:85–87`) and Section 4 overview (`main.tex:321`), this sharp ceiling at $c = 1$ means that a super-polynomial lower bound cannot be obtained by fixing $m$ and letting $k \to \infty$.

## Source & Attribution

- **Title**: *On the Number of Distinct Tilings of Finite Subsets of $\mathbb{Z}^{d}$ With Tiles of Fixed Size*
- **Author(s)**: Jesse Stern
- **Copyright**: Copyright © 2023 Jesse Stern (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.06717 (`arXiv:2303.06717v2`, 2023-03-12); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Verification Status

- **Axioms**: Every theorem in `Papers.arxiv_2303_06717` and in the supporting library module `PaperLib.NumberTheory.ArithmeticFunction.WigertBound` is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external megatheorems.
- **Coverage**: All compiled definitions, lemmas, and corollaries of `arXiv:2303.06717v2` (`main.tex`, Sections 2–5) are formalized inside `namespace Papers.arxiv_2303_06717`, and the open conjecture  is formalized as the `Prop` predicate `intervalMaxTilingsConjecture` (without assuming it as an axiom).
- **Documented Statement Discrepancies**: Five statements in `arXiv:2303.06717v2` fail literally as printed and are formalized in sharp amended form, accompanied by compiling Lean counterexamples in `Papers/arxiv_2303_06717/Errata.lean` and detailed notes in `## Formalization Notes`:
  1. Recursive rift index (`main.tex:178`): $\bigcup_{k=1}^{i-1} s_k$ corrected to $\bigcup_{k=1}^{i} s_k$.
  2. Inclusion-exclusion formula  (`main.tex:302–305`): repaired with $n \ge 2$ and an explicit divisibility guard $v \mid \alpha$ on the $\alpha / v$ term.
  3. Asymptotic upper bound  (`main.tex:413–416`): repaired to hold for all sufficiently large $n$ (`∀ᶠ n in Filter.atTop`) for every $\varepsilon > 0$.
  4. Lemma  (`main.tex:489–491`): target interval repaired from $[2^k]$ to $[2^k \cdot 3^2]$.
  5. Lemma  (`main.tex:553–556`): the fixed-$m$ family $|\mathcal{T}(2^{\lfloor k/2 \rfloor} \prod_{i=2}^m p_i, [2^k \prod_{i=2}^m p_i^2])|$ is proved to be $\omega(2^{ck})$ for every $c \le 1$ (already witnessed by $m = 3$), while every $c > 1$ is refuted sharply via the upper bound $O_m(k^{2(m-1)} \cdot 2^k)$. Note that because of this sharp threshold at $c = 1$, the super-polynomial lower bound announced in the abstract (`main.tex:85–87`) is not established by the fixed-$m$ construction in Section 4.
- **Supporting Library Prerequisites**:
  - Wigert's upper bound on the divisor function $\sigma_0(n)$ (Hardy & Wright, Theorem 317) is proved from first principles in `PaperLib.NumberTheory.ArithmeticFunction.WigertBound`.
  - Kalmár's ordered-factorization function is imported from `PaperLib.NumberTheory.ArithmeticFunction.OrderedFactorization`.
  - Finite subsets, Minkowski sums, intervals, Cartesian boxes, divisors, prime factorizations, and asymptotics use canonical `Mathlib` types (`Finset ℤ`, `Finset (Fin d → ℤ)` with `Pointwise`, `Finset.Icc`, `Fintype.piFinset`, `ArithmeticFunction.sigma 0`, `Nat.primeFactors`, `Nat.factorization`, `Nat.nth Nat.Prime`, `Real.logb 2`, and `Asymptotics.IsLittleO`).

## Module Structure & Section Mapping

All paper declarations live in `namespace Papers.arxiv_2303_06717` under `Papers/arxiv_2303_06717/`.

| Paper Section & Item (`main.tex`) | Module | Lean Declaration(s) | Notes |
|:--- |:--- |:--- |:--- |
| §2 Def.  (L136) | `Defs.lean` | `interval`, `box`, `IsContiguous` | Intervals $[n]$ and boxes $\prod_i [x_i]$ |
| §2 Def.  (L142) | `Defs.lean` | `IsValidTiling` | $A + B = C$ and $\lvert C \rvert = \lvert A \rvert \lvert B \rvert$ |
| §2 Def.  (L148) | `Defs.lean` | `IsCongruent`, `congruenceClass`, `IsCanonical`, `existsUnique_canonical_1d`, `existsUnique_canonical_box` | Translation equivalence and canonical representatives |
| §2 Unlabeled Def. (L154) | `Defs.lean` | `tilings`, `projTilings` | $\mathcal{T}(\alpha, C)$ and $\mathcal{T}((\alpha_1, \dots, \alpha_d), C)$ |
| §2 Def.  (L160) | `Defs.lean` | `tilingLt`, `tilingLinearOrder` | Total order on 1D tilings |
| §2 Unlabeled Def. (L166–186) | `Segments.lean` | `firstSegment`, `firstSegSize`, `firstRift`, `firstRiftSize`, `segment`, `rift`, `tilingsWithSeg`, `tilingsWithSegRift` | Repaired recursive rift index (Note 1) |
| §3 Lem.  (L200) | `SegmentRift.lean` | `baseShiftSet`, `lemma_segmentRiftSize` | Constant segment size and $k_s \mid \lvert r_i \rvert$ |
| §3 Def.  (L219) | `Enumeration.lean` | `validSegSizes`, `validRiftSizes`, `psiCount` | $\mathcal{S}$, $\mathcal{R}_{k_s}$, and $\Psi_{(\alpha, [n], (k_s, k_r))}$ |
| §3 Lem.  (L235) | `Enumeration.lean` | `lemma_tightBound` | Exact recursive enumeration |
| §3 Lem.  (L243) | `Enumeration.lean`, `BlockStructure.lean` | `expandTiling`, `expandEquiv`, `lemma_lowerBound` | Lower bound via block expansion |
| §3 Def.  (L259) | `BlockStructure.lean` | `metaPoint`, `compressA`, `compressB`, `metaSegment`, `metaRift` | Meta-points of size $k_s + k_r$ |
| §3 Lem.  (L270) | `Enumeration.lean`, `BlockStructure.lean` | `block_structure_of_mem_tilings`, `compressTiling_spec`, `lemma_recurUpperBound` | Recursive upper bound and exact match |
| §3 Lem.  (L286) | `Enumeration.lean` | `canonicalContiguousTiling`, `lemma_nonRecurUpperBound` | Base cases $\alpha \nmid n$ and $k_r = 0$ |
| §3 Lem.  (L302) | `ScalingMaps.lean`, `InclusionExclusion.lean` | `scaleA`, `scaleB`, `primeProducts`, `lemma_tightBound2`, `card_tilings_prime_pow`, `palindromic_of_mem_tilings` | Repaired for $n \ge 2$ with $v \mid \alpha$ guard (Note 2) |
| §4 Cor.  (L326) | `Defs.lean` | `abSwapMap`, `abSwapEquiv`, `cor_abSwap` | Bijection $\mathcal{T}(\alpha, [\alpha\beta]) \simeq \mathcal{T}(\beta, [\alpha\beta])$ |
| §4 Lem.  (L338) | `PartialOrder.lean` | `orderedFactorizationsOfLen`, `ordFactCount`, `ordFactSum`, `card_tilings_eq_sum_ordFactSum`, `ordFactSum_log_submod`, `lemma_partialOrder` | Strict monotonicity $\lvert\mathcal{T}(\alpha/p, [n])\rvert < \lvert\mathcal{T}(\alpha, [n])\rvert$ |
| §4 Lem.  (L394) | `Bounds.lean` | `lemma_divisorsToTilings` | Divisor-branch upper bound |
| §4 Cor.  (L413) | `Bounds.lean` | `cor_upperBoundCalculation` | Repaired to hold eventually in $n$ (Note 3) |
| §4 Lem.  (L426) | `Bounds.lean` | `card_tilings_prime_pow_choose`, `lemma_2kcase` | $\lvert\mathcal{T}(2^{\lfloor k/2 \rfloor}, [2^k])\rvert > 2^{0.58(k-2)}$ |
| §4 Lem.  (L451) | `Bounds.lean` | `lemma_IE2k9` | Generalizes source (omits unused $3^2 \nmid \alpha$) |
| §4 Lem.  (L489) | `Bounds.lean` | `lemma_2k9case` | Repaired target $[2^k \cdot 3^2]$ (Note 4) |
| §4 Lem.  (L517) | `Bounds.lean` | `oddPrimeProd`, `oddPrimeSqProd`, `lemma_tightBound2PartialLowerBound`, `pascal_double_sum_lowerBound` | Three disjoint embeddings into $\mathcal{T}(\alpha, [2^k \prod_{i=2}^m p_i^2])$ |
| §4 Lem.  (L553) | `Bounds.lean` | `lemma_lowerBoundCalculation` | Repaired to sharp threshold $c \le 1$ (Note 5) |
| §5 Lem.  (L578) | `HigherDim.lean` | `lemma_overlap`, `lemma_overlap_swap` | 1D overlap dichotomy |
| §5 Lem.  (L588) | `HigherDim.lean` | `box_tiling_eq_piFinset`, `mem_projTilings_box`, `card_projTilings_box`, `overlap_of_mem_projTilings_box`, `lemma_dDim` | Product structure, cardinality, and $d$-D overlap |
| §5 Lem.  (L610) | `HigherDim.lean` | `radixWeight`, `flattenShift`, `flattenPt`, `card_tilings_box_le_interval`, `lemma_dcount` | Mixed-radix flattening injection |
| §5 Cor.  (L633) | `HigherDim.lean` | `cor_nodeq_witness`, `cor_nodeq` | Strict inequality for $[3] \times [2]$ vs. $[6]$ |
| §6 Conj.  (L648) | `NonContiguous.lean` | `intervalMaxTilingsConjecture`, `intervalMaxTilingsConjecture_def` | Open conjecture formalized as a `Prop` |
| §6 Cor.  (L654) | `NonContiguous.lean` | `cor_minRift` | Minimum rift length $\lvert r_1 \rvert \le \lvert r_i \rvert$ |
| §6 Cor.  (L662) | `NonContiguous.lean` | `cor_initialOrNone` | Sharp meta-point support characterization |
| §6 Lem.  (L675) | `NonContiguous.lean` | `lemma_tileTilings` | 1D tile compression $\lvert\mathcal{T}(\alpha', A)\rvert \le \lvert\mathcal{T}(\alpha', [\alpha])\rvert$ |
| §6 Cor.  (L709) | `NonContiguous.lean` | `cor_dTileTiling`, `card_tilings_tile_le_box` | $d$-D tile compression (projected and unprojected) |
| Formalization notes & witnesses | `Errata.lean` | `erratum_*`, `witness_*` | Compiling counterexamples and intended-domain witnesses |

## Intended-Domain Non-Vacuity Witnesses

`Papers/arxiv_2303_06717/Errata.lean` establishes explicit non-degenerate witnesses confirming that the main theorems' hypotheses are jointly satisfied on concrete objects:

- `witness_tilings_twelve`: the paper's running example $A = \{1, 2, 5, 6, 9, 10\}$, $B = \{0, 2\}$ in $\mathcal{T}(6, [12])$, verifying all segment and rift decompositions.
- `witness_partialOrder_36`: $\alpha = 6, n = 36, p = 2$ satisfying `lemma_partialOrder`, yielding $|\mathcal{T}(3, [36])| < |\mathcal{T}(6, [36])|$.
- `witness_dDim_box`: $d = 2$, $C = [4] \times [6]$, $\alpha = (2, 2)$ satisfying `lemma_dDim`, with $|\mathcal{T}((2, 2), [4] \times [6])| = 4$ and explicit product tiling $(\{1, 2\} \times \{1, 4\}, \{0, 2\} \times \{0, 1, 2\})$.
- `witness_tile_noncontiguous_tiling`: $A = \{1, 2, 5, 6, 9, 10\}$ (non-contiguous tile of $[12]$) tiled by $\{1, 2\} + \{0, 4, 8\}$, achieving strict inequality $|\mathcal{T}(2, A)| = 1 < 2 = |\mathcal{T}(2, [6])|$.
