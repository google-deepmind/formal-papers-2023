# Intersection Theorems for Uniform Subfamilies of Hereditary Families

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`, with zero external axioms or open-conjecture assumptions) of:

> **Andrey Kupavskii**, *Intersection theorems for uniform subfamilies of hereditary families*, `arXiv:2311.02246v1` (2023).

## Formalization Notes

All notes below pertain to the compiled LaTeX source `main.tex` of Andrey Kupavskii, *Intersection theorems for uniform subfamilies of hereditary families*, `arXiv:2311.02246v1` (submitted November 3, 2023; single arXiv version).

### 1. Star-Complement Notation in Theorem 1 (`main.tex` lines 81–82, 227, 247)

- **Source location**: `main.tex`, lines 81–82 (Theorem 1), compared with lines 69–70 and lines 227, 247 (`arXiv:2311.02246v1`).
- **Note**: On line 69–70, $\mathcal{A}(B) = \{F \setminus B : F \in \mathcal{A},\; B \subseteq F\}$ denotes the link and $\mathcal{A}[B] = \{F \in \mathcal{A} : B \subseteq F\}$ denotes the star. In the stability clause of Theorem 1 (line 81), the distance parameter is written $m = \min_{T \in \binom{[N]}{t}} |\mathcal{F}(T) \setminus \mathcal{C}^{(k)}(T)|$. Because $\mathcal{F} \subseteq \mathcal{C}^{(k)}$ implies $\mathcal{F}(T) \subseteq \mathcal{C}^{(k)}(T)$ for every $T$, the link set difference $\mathcal{F}(T) \setminus \mathcal{C}^{(k)}(T)$ is always empty (`Papers.arxiv_2311_02246.linkAt_sdiff_uniformLayer_eq_empty`). In the proof of Theorem 1 (lines 227 and 247), the author defines $\mathcal{F}'' = \mathcal{F} \setminus \mathcal{C}^{(k)}[T]$ and sets $m := |\mathcal{F}''|$, confirming that the intended quantity is the minimum star-complement size $m = \min_{T \in \binom{[N]}{t}} |\mathcal{F} \setminus \mathcal{C}^{(k)}[T]|$ (and similarly $\mathcal{F} = \mathcal{C}^{(k)}[T]$ in Theorem 6, line 179).
- **Formalization**: Formalized as `Papers.arxiv_2311_02246.minStarDist` in `Papers/arxiv_2311_02246/MainTheorem.lean`, with `kupavskii_hereditary_stability` and `kupavskii_hereditary_theorem_fin` proving the full quantitative stability inequality.

### 2. Parameter-Domain Condition $r\delta > 1$ in Theorem 2 (`main.tex` lines 100–102)

- **Source location**: `main.tex`, lines 100–102 (Theorem 2, `arXiv:2311.02246v1`).
- **Note**: Theorem 2 states that for $n, r, k \ge 1$, an $r$-spread family $\mathcal{F} \subseteq \binom{[n]}{\le k}$, and an $(m\delta)$-random subset $W \subseteq [n]$, one has $\Pr[\exists F \in \mathcal{F} : F \subseteq W] \ge 1 - (5 / \log_2(r\delta))^m k$, leaving implicit that $\mathcal{F}$ is nonempty, $m \ge 1$ with $0 < \delta$ and $m\delta \le 1$, and $r\delta > 1$ (so $\log_2(r\delta) > 0$). When $0 < r\delta < 1$ and $m$ is an odd positive integer, $\log_2(r\delta) < 0$ makes $1 - (5 / \log_2(r\delta))^m k > 1$, which exceeds any probability. For example, on a $2$-element ground set with $r = 2$, $k = 1$, $m = 1$, $\delta = 1/4$ ($r\delta = 1/2$), and $\mathcal{F} = \{\{0\}, \{1\}\}$, the right-hand side equals $1 - (-5) = 6 > 1$ while the containment probability is $7/16$. Both applications of Theorem 2 in the paper (lines 141–142 and line 243) satisfy $m = \log_2(2k) \ge 1$, $m\delta = 1/2$, and $r\delta > 2^{10} > 1$.
- **Counterexample & amended theorem**: Verified by `Papers.arxiv_2311_02246.exists_counterexample_tao_spread_r_mul_delta_le_one` and proved under $r\delta > 1$ in `Papers.arxiv_2311_02246.tao_spread_lemma` and `Papers.arxiv_2311_02246.tao_spread_lemma_nat` (`Papers/arxiv_2311_02246/TaoSpread.lean`).

### 3. Restriction-Size Bounds in Lemma 7 (`main.tex` lines 185–196) and Nonempty Complexes

- **Source location**: `main.tex`, lines 185–196 (Lemma 7, `arXiv:2311.02246v1`), and lines 60, 80–83.
- **Note**:
  1. Lemma 7 states that for positive integers $n, s, k, t$, a simplicial complex $\mathcal{C}$ of rank $n$, $|T| = t$, and $|F| = s$, one has $|\mathcal{C}^{(k)}(T, F \cup T)| \ge (1 - \frac{k - t}{n - s - t})^s |\mathcal{C}^{(k)}(T)|$, without bounding $k + s$ or $s + t$ relative to $n$. Its proof (line 193) applies Lemma 4 to $\mathcal{C}(T, F \cup T_{i - 1})$ of rank at least $n - s - t$ and uniformity $k - t$, which requires $k + s \le n$ and $s + t < n$. Without those bounds—even when $t \le k \le n$ and $n - s - t \ne 0$—the inequality need not hold: on the pure complex $\mathcal{C} = 2^{[3]}$ of exact rank $n = 3$ with $s = 3$, $k = 2$, $t = 1$, $T = \{0\}$, and $F = \{0, 1, 2\}$, the denominator is $n - s - t = -1 \ne 0$, the left-hand side is $0$, and the right-hand side is $(1 - \frac{1}{-1})^3 \cdot 2 = 16 > 0$. In all uses of Lemma 7 in Section 3 (lines 233 and 239), $s = |U| \le k$ and $n \ge 2^{13} k \log_2(2k)$, so $k + s \le 2k < n$ and $s + t < 2k < n$ hold automatically.
  2. Under the clause "all maximal sets in $\mathcal{C}$ have size at least $n$" (line 60), the empty family $\mathcal{C} = \emptyset$ satisfies the maximal-set condition vacuously for arbitrary $n$; if $N < t$, $[N]$ contains no $t$-element subset $T$. Requiring $\mathcal{C}$ to be nonempty (standard for simplicial complexes) ensures the existence of a maximal face of size at least $n$, whence $t \le n \le N$.
- **Counterexamples & amended statements**: Verified by `Papers.arxiv_2311_02246.exists_counterexample_lem4_unbounded_s` and `Papers.arxiv_2311_02246.exists_counterexample_empty_complex_lt_t`, and proved under $k + s \le n$, $s + t < n$ in `Papers.arxiv_2311_02246.card_restrictAt_uniformLayer_ge` (`Papers/arxiv_2311_02246/ComplexSpread.lean`).

### 4. Ground-Set Size Condition $t \le |V|$ in Theorem 3 (`main.tex` lines 108–132)

- **Source location**: `main.tex`, lines 108–132 (Theorem 3, `arXiv:2311.02246v1`).
- **Note**: Clause (iii) of Theorem 3 asserts the existence of a $t$-element subset $T$ of the ground set $V$ satisfying $|\mathcal{F}'| \le r^{q + 1} r_0^{t - q - 1} |\mathcal{A}(T)|$. In the empty-remainder branch ($\mathcal{F}' = \emptyset$), a $t$-element subset $T \subseteq V$ exists if and only if $t \le |V|$. When $|V| < t$, the ambient family $\mathcal{A} = \emptyset$ and $\mathcal{F} = \emptyset$ satisfy all remaining hypotheses vacuously yet no $t$-element subset $T \subseteq V$ exists.
- **Formalization**: `Papers.arxiv_2311_02246.kupavskii_zakharov_spread_approx` (`Papers/arxiv_2311_02246/MainTheorem.lean`) makes the implicit ground-set size condition `ht_card : t ≤ Fintype.card α` explicit, which holds automatically in all intended applications where a nonempty $t$-intersecting family or nonempty complex of rank $\ge n \ge t$ lives on the ground set.

## Source & Attribution

- **Title**: *Intersection theorems for uniform subfamilies of hereditary families*
- **Author(s)**: Andrey Kupavskii
- **Copyright**: Copyright © 2023 Andrey Kupavskii (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.02246 (`arXiv:2311.02246v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all compiled definitions, lemmas, and theorems across Sections 1–3 of `arXiv:2311.02246v1` under standard Lean axioms, including self-contained proofs of the two cited external results stated in the paper (Tao's quantitative spread lemma and the Kupavskii–Zakharov nontrivial $t$-intersecting core star-union bound). All paper-specific declarations reside in `namespace Papers.arxiv_2311_02246`.

### Main Formalized Results

1. **Main Hereditary $t$-Intersection and Stability Theorem** (Theorem 1, Section 1, lines 80–83, and Section 3, lines 206–248):
   - `kupavskii_hereditary_stability`, `kupavskii_hereditary_intersecting`, and the `Fin N` specialization `kupavskii_hereditary_theorem_fin`: for positive integers $N, n, k, t$ satisfying $n \ge 2^{13} k \log_2(2k)$ and $n \ge 2^{19} t k \log_2^2(n / k)$, any nonempty hereditary family (simplicial complex) $\mathcal{C} \subseteq 2^{[N]}$ whose maximal faces all have size at least $n$, and any $t$-intersecting subfamily $\mathcal{F} \subseteq \mathcal{C}^{(k)}$, there exists a $t$-element subset $T \subseteq [N]$ with $|\mathcal{F}| \le |\mathcal{C}^{(k)}(T)|$, and with $m = \min_{|T| = t} |\mathcal{F} \setminus \mathcal{C}^{(k)}[T]|$ (`minStarDist`),
     $$|\mathcal{F}| \le \max\left\{\max_{|T| = t} |\mathcal{C}^{(k)}(T)| - m \, 2^{2^{-20} \frac{n}{k \log_2(n / k)}},\; 0.6 \max_{|T| = t} |\mathcal{C}^{(k)}(T)|\right\}.$$
   - `exists_intended_domain_kupavskii_theorem`: verifies joint satisfiability of all hypotheses on a genuine non-boolean two-facet simplicial complex of rank $n = 2^{32}$ in $2^{[2^{33}]}$ and a nonempty non-star $3$-uniform intersecting subfamily with $m \ge 1$.
2. **Tao's Quantitative Spread Lemma** (Theorem 2, Section 2, lines 100–102):
   - `tao_spread_lemma` (for real round parameter $m \ge 1$) and `tao_spread_lemma_nat` (for integer $m \ge 1$): proved under standard Lean axioms via size-bucketed minimal residual fragment induction on $r$-spread probability distributions under the $p$-biased product measure `BooleanFunction.pBiasedMeasure`.
3. **Kupavskii–Zakharov $(r_0, t)$-Spread Approximation Theorem** (Theorem 3, Section 2, lines 108–145):
   - `kupavskii_zakharov_spread_approx`: extracts a $t$-intersecting family $\mathcal{S}$ of cores of size at most $q$, nonempty $r$-spread link witnesses $\mathcal{F}_B \subseteq \mathcal{F}$ for each $B \in \mathcal{S}$, and a remainder $\mathcal{F}' \subseteq \mathcal{F}$ bounded by $r^{q + 1} r_0^{t - q - 1} |\mathcal{A}(T)|$.
4. **Uniform-Layer Spreadness, Nontrivial Cores, Baseline Extremal Bound, and Restriction Lower Bound** (Section 3, lines 150–196):
   - `mul_card_starAt_singleton_uniformLayer_le`, `card_starAt_linkAt_uniformLayer_le`, `isWeaklySpread_uniformLayer`, and `isRQSpread_uniformLayer` (Lemma 4).
   - `starUnion_le_of_nontrivially_tIntersecting` and `starUnion_le_of_nontrivially_tIntersecting_of_le_card` (Theorem 5).
   - `card_le_half_starAt_of_nontrivially_tIntersecting` and `thmnew1` (Theorem 6).
   - `card_restrictAt_uniformLayer_ge` (Lemma 7).

## Section-to-Module Mapping

| Paper Section | Source Items (`main.tex`) | Lean Module |
|:--- |:--- |:--- |
| Section 1 (Introduction & Main Result) | Set-family restrictions, hereditary rank $\ge n$, Theorem 1 | `Papers/arxiv_2311_02246/ComplexSpread.lean`, `Papers/arxiv_2311_02246/MainTheorem.lean` |
| Section 2 (Preliminaries) | $r$-spread & $(r, q)$-spread families, Theorem 2, Theorem 3 | `Papers/arxiv_2311_02246/TaoSpread.lean`, `Papers/arxiv_2311_02246/MainTheorem.lean` |
| Section 3 (Proof of Theorem 1) | Lemma 4, Theorem 5, Theorem 6, Lemma 7, Proof of Theorem 1 | `Papers/arxiv_2311_02246/ComplexSpread.lean`, `Papers/arxiv_2311_02246/MainTheorem.lean` |
| Paper Umbrella | Re-exports all paper modules | `Papers/arxiv_2311_02246/` |
