# Maximal Diameter of Integral Circulant Graphs (`arXiv:2307.09081v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Milan Bašić, Aleksandar Ilić, and Aleksandar Stamenković, *Maximal diameter of integral circulant graphs* (`arXiv:2307.09081v1`), built under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero external axiomatized theorems and zero `sorry`s.

## Source & Attribution

- **Title**: *Maximal diameter of integral circulant graphs*
- **Author(s)**: Milan Bašić, Aleksandar Ilić, Aleksandar Stamenković
- **Copyright**: Copyright © 2024 Milan Bašić, Aleksandar Ilić, Aleksandar Stamenković (retained under CC BY 4.0; arXiv preprint dated 2023-07-18, journal publication *Information and Computation* 2024).
- **Source**: https://arxiv.org/abs/2307.09081 (`arXiv:2307.09081v1`); arXiv math.CO; *Information and Computation* (2024), DOI: https://doi.org/10.1016/j.ic.2024.105208
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Scope**: Formalizes all mathematical definitions, lemmas, propositions, theorems, remarks, Figure 1 (`n = 12`) graphs, and worked examples (`(i)`–`(v)` and special prime-power families) from Sections 1–4 of `elsarticle-template-1-num.tex`, including sharp repairs and concrete Lean counterexamples for compiled statement discrepancies detailed in [Formalization Notes](#formalization-notes).
- **Non-theorem prose boundaries**: Historical background on interconnection networks/hydrocarbons, the multi-qubit XY-Hamiltonian single-excitation projection prose (`\mathcal{S}_G` in Section 1), and the heuristic asymptotic remark at line 332 (`diam(ICG_n(D)) = O(\ln \ln n)` citing Hardy and Wright's average order of `ω(n)`) are prose context rather than mathematical theorems; the pointwise bound `diam(ICG_n(D)) ≤ r(n) + 1 ≤ 2k + 1` is formally proved in `MaximalDiameter.lean`.

## Canonical Carriers Reused

- `SimpleGraph.icgGraph`, `SimpleGraph.circulantGraph` (`PaperLib.NumberTheory.PseudoCographsPolar.UnitaryCayley`)
- `SimpleGraph.adjMatrix`, `SimpleGraph.spectrumMultiset`, `SimpleGraph.spectralProj`, `SimpleGraph.quantumWalk`, `SimpleGraph.IsPeriodicGraph`, `SimpleGraph.HasPerfectStateTransfer`, `SimpleGraph.HasPerfectStateTransferAt` (`PaperLib.Combinatorics.SpectralGraph.QuantumStateTransfer`)
- `ZMod.intRamanujanSum` (`PaperLib.NumberTheory.DirichletCharacter.RamanujanSum`)
- `SimpleGraph.diam`, `AddSubgroup.closure`, `Nat.totient`, `Nat.primeFactors`, `padicValNat`, `ZMod` (`Mathlib`)

## Module Map

| Module | Summary |
| :--- | :--- |
| [`Papers/arxiv_2307_09081/`](Papers/arxiv_2307_09081/) | Root umbrella exporting all 16 submodules under `Papers.arxiv_2307_09081` |
| [`Defs.lean`](Papers/arxiv_2307_09081/Defs.lean) | `gcdLayer`, Euler-totient degree formula, connectedness iff `D.gcd id = 1`, congruence-walk distance equivalence |
| [`DivisorBounds.lean`](Papers/arxiv_2307_09081/DivisorBounds.lean) | `maxDiamBound` (`r(n)`), `simplePrimeCount` (`s(n)`), `privatePrimes`, minimal-connected reduction, Figure 1 (`n = 12`) |
| [`ModularSums.lean`](Papers/arxiv_2307_09081/ModularSums.lean) | Prime-factor gcd equivalences, CRT lifting, prime-power splitting, Lemma 3.3 + `n = 6, d = 1, l = 2` parity obstruction |
| [`CoprimeExtension.lean`](Papers/arxiv_2307_09081/CoprimeExtension.lean) | Theorem 3.4 (`2 < diam` coprime order extension) and even coprime extensions of complete graphs |
| [`FullRankBound.lean`](Papers/arxiv_2307_09081/FullRankBound.lean) | Lemma 3.1, `FullRankExtremalCondI`, `FullRankExtremalCondII`, Theorem 3.2 upper bound (`diam < r(n)` off extremal conditions) |
| [`FullRankExtremal.lean`](Papers/arxiv_2307_09081/FullRankExtremal.lean) | Theorem 3.2 lower bounds, exact iff characterization, full-rank attainability, `n = 18` & `90` counterexamples, Examples `(i)`–`(v)` |
| [`SpecialFamilies.lean`](Papers/arxiv_2307_09081/SpecialFamilies.lean) | Remark 3.5 low-diameter coprime extensions + `m = 2`, odd-`m`, `l = 0` counterexamples; Theorem 3.7 special families |
| [`SubRankBound.lean`](Papers/arxiv_2307_09081/SubRankBound.lean) | Theorem 3.8 `(i)`–`(iv)` upper bounds and Remark 3.9 small-cardinality regime bounds (`t < k`) |
| [`SubRankExtremal.lean`](Papers/arxiv_2307_09081/SubRankExtremal.lean) | Theorem 3.8 `(iii)`–`(iv)` exact `2t` and `2t + 1` characterizations (`SubRankOddTwoMulCond`, `SubRankEvenTwoMulAddOneCond`) |
| [`SubRankModLower.lean`](Papers/arxiv_2307_09081/SubRankModLower.lean) | `SubRankModFourTwoExtremalCond`, `SubRankNonModFourTwoExtremalCond`, odd-injection equivalence, CRT lower bounds |
| [`SubRankModUpper.lean`](Papers/arxiv_2307_09081/SubRankModUpper.lean) | Strict sub-rank distance bound when some prime factor of `n` is not private to any divisor in `D` |
| [`SubRankModExtremal.lean`](Papers/arxiv_2307_09081/SubRankModExtremal.lean) | Theorem 3.8 `(i)`–`(ii)` exact `r(n)` and `r(n) + 1` characterizations |
| [`SubRankCounterexamples.lean`](Papers/arxiv_2307_09081/SubRankCounterexamples.lean) | Boundary counterexamples for Theorem 3.8 at `n = 1575`, `180`, `60`, and `420` |
| [`QuantumAndLowerBounds.lean`](Papers/arxiv_2307_09081/QuantumAndLowerBounds.lean) | Ramanujan-sum eigenvalues, walk periodicity, Section 4 PST obstruction (`n > 4` minimal-connected) + `n = 4, 24` examples, `diam = 2` sharpness + `n = 6` counterexample |
| [`CoprimeMaximal.lean`](Papers/arxiv_2307_09081/CoprimeMaximal.lean) | Theorem 1.1 generator bounds, Eq. (1) sharpness (`D ⊂ n.properDivisors`), Theorem 3.6, `2k + 1` coprime characterization |
| [`MaximalDiameter.lean`](Papers/arxiv_2307_09081/MaximalDiameter.lean) | Seven-branch formula, `n = 270` non-minimal counterexample, global maximal diameter + `n = 2, 18` counterexamples |

## Formalization Notes

All notes below concern the compiled LaTeX source `elsarticle-template-1-num.tex` (`arXiv:2307.09081v1`, *Maximal diameter of integral circulant graphs* by Milan Bašić, Aleksandar Ilić, and Aleksandar Stamenković). Each discrepancy is accompanied by a verified Lean 4 counterexample theorem and repaired formulation under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2307_09081`.

### 1. Introduction Global Maximum Parity Swap (Section 1, line 324)

- **Compiled statement**: Line 324 states that the maximal diameter of integral circulant graphs of order $n$ is $r(n) + 1$ if $n \notin 4\mathbb{N} + 2$, and $r(n)$ if $n \in 4\mathbb{N} + 2$.
- **Discrepancy**: The two parity regimes are swapped relative to both the paper's Abstract (line 162) and Section 3 (line 1240). For instance, at $n = 6 \in 4\mathbb{N} + 2$ we have $r(6) = 2$ and $\mathrm{diam}(\mathrm{ICG}_6(\{1\})) = 3 = r(6) + 1$, while at $n = 12 \notin 4\mathbb{N} + 2$ we have $r(12) = 3$ and every connected divisor set has diameter at most $3 = r(12)$.
- **Formal witness and repair**: `diam_icgGraph_two_mul_odd_prime_one` (`SpecialFamilies.lean`), `counterexample_sec4_six_card_one` (`QuantumAndLowerBounds.lean`), `diam_icgGraph_twelve_three_four` (`DivisorBounds.lean`), and `diam_icgGraph_le_globalMax` / `exists_diam_eq_globalMax` (`MaximalDiameter.lean`).

### 2. Simple-Prime Condition for `n ∈ 4ℕ + 2` Global Maximum (Abstract line 162, Section 1 line 324, Section 3 line 1240)

- **Compiled statement**: Abstract (line 162) and Section 3 (line 1240) state without further restriction that the maximal diameter over all integral circulant graphs of order $n \in 4\mathbb{N} + 2$ is $r(n) + 1$.
- **Discrepancy**: Attaining $r(n) + 1$ requires at least two simple prime factors ($s(n) \ge 2$, i.e. $n$ has at least one odd prime factor of multiplicity $1$ in addition to $2 \parallel n$). When $n \in 4\mathbb{N} + 2$ and $s(n) = 1$, Theorem 3.8 `(iv)` bounds sub-rank diameters by $2t + 1 \le 2(k - 1) + 1 = 2k - 1 = r(n)$, and Theorem 3.2 bounds full-rank diameters by $r(n)$. Thus at $n = 2$ ($r(2) = 1$) and $n = 18 = 2 \cdot 3^2$ ($r(18) = 3$), the global maximum is $r(n)$ rather than $r(n) + 1$.
- **Formal witness and repair**: `counterexample_global_max_two`, `counterexample_global_max_eighteen`, `diam_icgGraph_le_globalMax`, and `exists_diam_eq_globalMax` (`MaximalDiameter.lean`).

### 3. Proper-Subset Guard on the Lower Bound of Eq. (1) (Section 1, line 317)

- **Compiled statement**: Eq. (1) states $2 \le \mathrm{diam}(\mathrm{ICG}_n(D)) \le 2|D| + 1$.
- **Discrepancy**: For the complete integral circulant graph $D = D_n$ (for example $n = 2$, $D = \{1\}$ or any prime $p$ with $D = \{1\}$), $\mathrm{diam}(\mathrm{ICG}_n(D)) = 1 < 2$.
- **Formal witness and repair**: `diam_icgGraph_two_one`, `two_le_diam_icgGraph_iff` (proving $2 \le \mathrm{diam}(\mathrm{ICG}_n(D)) \iff D \subsetneq D_n$ for connected $D \subseteq D_n$ with $n \ge 2$, in `CoprimeMaximal.lean`), and `diam_icgGraph_properDivisors` (`CoprimeExtension.lean`).

### 4. Index Exclusion and Multiplicity Guard in Theorem 3.2 `(ii)` (Section 3, lines 594–596)

- **Compiled statement**: Line 595 writes $S_{p_j}(d_i) > 1$ for $2 \le i \le k$, and line 594 requires a unique $2 \le j \le k$ with $p_j \parallel d_1$.
- **Discrepancy**:
  1. For $i = j$, the minimal-connected condition requires $p_j \nmid d_j$ ($S_{p_j}(d_j) = 0$), so $S_{p_j}(d_i) > 1$ holds only for $i \notin \{1, j\}$ (illustrated at $n = 18, D = \{3, 2\}$, where $d_2 = 2$ has $S_3(2) = 0$ and $\mathrm{diam} = 3 = r(18)$).
  2. Uniqueness of $p_j \parallel d_1$ applies only to higher-multiplicity prime factors ($\alpha_j > 1$); simple prime factors ($\alpha_m = 1$) dividing $d_1$ to the first power do not lower the diameter (illustrated at $n = 90, D = \{15, 10, 18\}$, where $3 \parallel 15$ with $\alpha_3 = 2$ and $5 \parallel 15$ with $\alpha_5 = 1$, yet $\mathrm{diam} = 4 = r(90)$).
- **Formal witness and repair**: `counterexample_thm32_ii_eighteen`, `counterexample_thm32_ii_ninety`, `diam_icgGraph_eq_maxDiamBound_iff_of_full_rank` (`FullRankExtremal.lean`), and `FullRankExtremalCondII` (`FullRankBound.lean`).

### 5. Parity Obstruction in Lemma 3.3 Three-Summand Form (Section 3, lines 816–825 and 850–855)

- **Compiled statement**: Lemma 3.3 asserts that for any $d \mid n$ with $n/d \in 2\mathbb{N}$ and any $l$ divisible by $d$, there exist $y_1, y_2$ with $\gcd(dy_i, n) = d$ such that $d(y_1 + y_2 + 1) \equiv l \pmod n$.
- **Discrepancy**: When $n/d$ is even, $\gcd(y_i, n/d) = 1$ forces $y_1$ and $y_2$ to be odd, so $y_1 + y_2 + 1$ is odd. Consequently, no solution exists when $2d \mid l$ (for example at $n = 6, d = 1, l = 2$). As noted in the paper's proof (lines 850–851), $d(y_1 + y_2 + 1) \equiv l \pmod n$ holds if and only if $2d \nmid l$, while the two-summand form $d(y_1 + y_2) \equiv l \pmod n$ solves the $2d \mid l$ case.
- **Formal witness and repair**: `not_exists_three_summands_six_one_two`, `exists_three_summands_of_even_div`, `exists_two_summands_of_two_mul_dvd`, and `exists_two_or_three_summands_of_dvd` (`ModularSums.lean`).

### 6. Low-Diameter Coprime Extension Edge Cases in Remark 3.5 (Section 3, lines 987–994)

- **Compiled statements and discrepancies**:
  1. Line 989 asserts $\mathrm{diam}(\mathrm{ICG}_{mn'}(D_m)) = 2$ for odd $n'$ coprime to $m$; at $m = 2, n' = 3$, $\mathrm{ICG}_2(\{1\})$ has no two-step walk from $0$ to $1$ and $\mathrm{diam}(\mathrm{ICG}_6(\{1\})) = 3$. The assertion holds for $m \ge 3$.
  2. Line 991 asserts $\mathrm{diam}(\mathrm{ICG}_{mn'}(D)) = 3$ when $\mathrm{diam}(\mathrm{ICG}_m(D)) = 2$ and $m \in 2\mathbb{N} + 1$, omitting the condition $n' \in 2\mathbb{N}$. When $n'$ is odd, the diameter remains $2$ (for example $m = 9, D = \{1\}, n' = 5$ gives $\mathrm{diam}(\mathrm{ICG}_{45}(\{1\})) = 2$).
  3. Line 992 restricts the intermediate vertex $l_1$ in the two-step walk $0 - l_1 - l$ (for even $m$ and $\mathrm{diam}(\mathrm{ICG}_m(D)) = 2$) to $0 \le l_1 \le l \le m - 1$. At $l = 0$ (e.g. $m = 6, D = \{1, 2\}, n' = 5$), $l_1 \le 0$ forces $l_1 = 0$, which is not adjacent to $0$ in a simple graph, whereas $\mathrm{diam}(\mathrm{ICG}_{30}(\{1, 2\})) = 2$ because every $l \in \mathbb{Z}_6$ (including $l = 0$) admits an unrestricted two-step walk $0 - l_1 - l$.
- **Formal witness and repair**: `counterexample_rem35_complete_two`, `counterexample_rem35_odd_m_odd_n'`, `counterexample_rem35_even_m_zero`, and `diam_icgGraph_properDivisors_mul_coprime_of_odd` / `diam_icgGraph_mul_coprime_of_diam_eq_two_of_odd_left` / `diam_icgGraph_mul_coprime_eq_two_iff_of_diam_le_two` (`SpecialFamilies.lean`).

### 7. Lower-Diameter Guard (`diam > 2` / `k ≥ 2`) in the `2k + 1` Coprime Characterization (Section 3, lines 1031–1038)

- **Compiled statement**: Lines 1031–1038 state without explicit reference to $k \ge 2$ or $\mathrm{diam}(\mathrm{ICG}_n(D)) > 2$ that $\mathrm{diam}(\mathrm{ICG}_{n\cdot n'}(d_1,\dots,d_k)) = 2k + 1$ holds if and only if $n' \in 2\mathbb{N}$, $\alpha_1 > 1,\dots,\alpha_k > 1$ (and $d_j$ odd, $p_j \nmid d_j$, $p_i^2 \mid d_j$ for $i \ne j$).
- **Discrepancy**: The characterization inherits Theorem 3.6's standing hypothesis $\mathrm{diam}(\mathrm{ICG}_n(D)) > 2$ (which implies $k \ge 2$). At $k = 1$: (a) $n = 3, n' = 2, D = \{1\}$ has $\alpha_1 = 1$ and $\mathrm{diam}(\mathrm{ICG}_3(\{1\})) = 1$, yet $\mathrm{diam}(\mathrm{ICG}_6(\{1\})) = 3 = 2k + 1 > \mathrm{diam}(\mathrm{ICG}_3(\{1\})) + 1 = r(3) + 1$; (b) $n = 2, n' = 3, D = \{1\}$ has odd $n'$, yet $\mathrm{diam}(\mathrm{ICG}_6(\{1\})) = 3 = 2k + 1$.
- **Formal witness and repair**: `counterexample_two_k_add_one_three_two`, `counterexample_two_k_add_one_two_three`, `diam_icgGraph_mul_coprime_eq_two_mul_card_add_one_iff_of_two_le_card`, and `diam_icgGraph_mul_coprime_eq_two_mul_card_add_one_iff_of_two_lt_diam` (`CoprimeMaximal.lean`).

### 8. Multi-Prime Private Sets in Theorem 3.8 `(i)`, `(iii)`, and `(iv)` (Section 3, lines 1077–1101)

- **Compiled statement**: Theorem 3.8 characterizes equality in the sub-rank regime $t < k$ by requiring: in `(i)` ($n \notin 4\mathbb{N}+2$, $s(n) \ge 2$), $p_1,\dots,p_t$ odd, Condition `(i)` of Theorem 3.2 (forcing $4 \mid d_i$ for all $d_i$ not protected by $2$ when $4 \mid n$), and an injection $f : \{t+1,\dots,k\} \to \{1,\dots,t\}$ pairing simple primes; in `(iii)` ($n \in 2\mathbb{N}+1$, $s(n) \le 1$), $p_i^2 \mid d_j$ for all $i \ne j$; and in `(iv)` ($n \in 2\mathbb{N}$, $s(n) \le 1$), $p_1,\dots,p_t$ odd and $p_i^2 \mid d_j$ for all $i \ne j$.
- **Discrepancy**: All three conditions are sufficient (under the relevant cardinality/simple-prime assumptions) but not necessary when a divisor $d \in D$ has $|\mathrm{priv}(d)| \ge 2$:
  - `(i)` at $n = 60 = 2^2 \cdot 3 \cdot 5$, $D = \{15, 4\}$ ($t = 2 < 3$, $s(60) = 2$): $\mathrm{priv}(15) = \{2\}$ and $\mathrm{priv}(4) = \{3, 5\}$ achieve $\mathrm{diam} = 4 = r(60)$ with $2$ among the private primes and no simple-prime pairing injection.
  - `(i)` at $n = 420 = 2^2 \cdot 3 \cdot 5 \cdot 7$, $D = \{21, 70, 30\}$ ($t = 3 < 4$): $\mathrm{priv}(21) = \{2, 5\}$ achieves $\mathrm{diam} = 5 = r(420)$ even though $4 \nmid 70$ and $4 \nmid 30$.
  - `(iii)` at $n = 1575 = 3^2 \cdot 5^2 \cdot 7$, $D = \{35, 9\}$ ($t = 2 < 3$, odd $n$, $s(1575) = 1$): $\mathrm{priv}(35) = \{3\}$ and $\mathrm{priv}(9) = \{5, 7\}$ achieve $\mathrm{diam} = 4 = 2t$ even though $5^2 \nmid 35$.
  - `(iv)` at $n = 180 = 2^2 \cdot 3^2 \cdot 5$, $D = \{9, 10\}$ ($t = 2 < 3$, even $n$, $s(180) = 1$): $\mathrm{priv}(9) = \{2, 5\}$ achieves $\mathrm{diam} = 5 = 2t + 1$ with $2$ private to $9$ and $4 \nmid 10$.
- **Formal witness and repair**: `counterexample_thm38_i_60`, `counterexample_thm38_i_420`, `counterexample_thm38_iii_1575`, `counterexample_thm38_iv_180` (`SubRankCounterexamples.lean`), and the exact necessary-and-sufficient characterizations `diam_icgGraph_eq_maxDiamBound_iff_of_sub_rank` (`SubRankNonModFourTwoExtremalCond`), `diam_icgGraph_eq_maxDiamBound_add_one_iff_of_sub_rank` (`SubRankModFourTwoExtremalCond`), `diam_icgGraph_eq_two_mul_iff_of_odd` (`SubRankOddTwoMulCond`), and `diam_icgGraph_eq_two_mul_add_one_iff_of_even` (`SubRankEvenTwoMulAddOneCond`) (`SubRankModExtremal.lean`, `SubRankExtremal.lean`).

### 9. Minimal-Connectedness Hypothesis on the `t = k` Branch of Eq. (Section 3, line 1214)

- **Compiled statement**: Eq. (`\label{eqn:main}`, line 1214) writes $\max(\mathrm{diam}(\mathrm{ICG}_n(D))) = r(n)$ for $t = k$.
- **Discrepancy**: For non-minimal connected divisor sets of cardinality $t = k$, deleting a redundant divisor leaves a connected sub-rank set of size $t' < k$, which can attain diameter $r(n) + 1$ when $n \in 4\mathbb{N} + 2$ and $s(n) \ge 2$. Specifically, at $n = 270 = 2 \cdot 3^3 \cdot 5$ ($r(270) = 4$), $D = \{9, 10, 90\}$ has $|D| = 3 = k$ and is connected, yet $\mathrm{diam}(\mathrm{ICG}_{270}(D)) = 5 > 4 = r(270)$. The $t = k$ formula holds over minimal connected (private-prime) divisor sets of cardinality $k$, as assumed on lines 448–450.
- **Formal witness and repair**: `counterexample_eqn_main_270`, `diam_icgGraph_le_maxDiamByOrderCard_of_private`, `diam_icgGraph_le_maxDiamByOrderCard_of_lt_card`, and `exists_private_diam_eq_maxDiamByOrderCard` (`MaximalDiameter.lean`).

### 10. Perfect State Transfer Exceptions at Diameter `r(n)` (Section 4, lines 1257–1268)

- **Compiled statement**: Line 1257 claims that no $\mathrm{ICG}_n(D)$ with $|D| \le k$ exhibiting perfect state transfer (PST) can attain diameter $r(n)$.
- **Discrepancy**: The proof invokes the minimal-connectedness conditions and overlooks the $n = 4$ boundary case:
  1. At $n = 4, D = \{1\}$ ($|D| = 1 = k$, minimal-connected), $\mathrm{ICG}_4(\{1\})$ has PST between $0$ and $2$ at $\tau = \pi/2$ and attains $\mathrm{diam} = 2 = r(4)$.
  2. At $n = 24, D = \{1, 12\}$ ($|D| = 2 = k$, non-minimal connected), $\mathrm{ICG}_{24}(\{1, 12\})$ has PST between $0$ and $12$ at $\tau = \pi/2$ and attains $\mathrm{diam} = 3 = r(24)$.
  Under minimal connectedness and $n > 4$, no $\mathrm{ICG}_n(D)$ exhibits PST at all (so in particular cannot attain $r(n)$ or $r(n) + 1$).
- **Formal witness and repair**: `hasPerfectStateTransfer_icgGraph_four_one`, `hasPerfectStateTransfer_icgGraph_twentyFour_one_twelve`, `not_hasPerfectStateTransfer_of_minimal_connected_gt_four`, and `not_diam_eq_maxDiamBound_of_minimal_pst_gt_four` (`QuantumAndLowerBounds.lean`).

### 11. Cardinality Lower Bound `t ≥ 2` for `diam = 2` on Even Non-Power-of-Two Orders (Section 4, lines 1273–1300)

- **Compiled statement**: Lines 1273–1299 claim that the lower bound $\mathrm{diam}(\mathrm{ICG}_n(D)) = 2$ in Eq. (1) is attainable for every prescribed $n$ and every prescribed divisor-set cardinality $t$ (with $D \subset D_n$). (Line 1276 also contains a minor subscript typo writing $\alpha \ge 1$ for $\alpha_1 \ge 1$.)
- **Discrepancy**: When $n$ is even and not a power of $2$, the construction $D = \{1, 2^{\alpha_1}, d_3, \dots, d_t\}$ requires $t \ge 2$. At $t = 1$, the unique connected proper-divisor set is $D = \{1\}$, whose diameter is at least $3$ (e.g. $n = 6, D = \{1\}$ has $\mathrm{diam} = 3$).
- **Formal witness and repair**: `counterexample_sec4_six_card_one` and `exists_diam_eq_two_of_card` (`QuantumAndLowerBounds.lean`).
