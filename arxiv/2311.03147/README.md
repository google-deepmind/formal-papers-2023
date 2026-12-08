# Local Fractional Metric Dimension for Toeplitz and Zero-Divisor Graphs (`arXiv:2311.03147v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *On Sharp Bounds of Local Fractional Metric Dimension for Certain Symmetrical Algebraic Structure Graphs* (Section 1 definitions, Lemma 1, amended Theorem 1, worked examples, Sections 3–5 Theorems 2–8 with repairs where needed, and Section 6 asymptotic boundedness summaries). All theorems are proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) using the canonical graph-theoretic and zero-divisor carriers in `Mathlib` and `PaperLib` (`SimpleGraph.localFracMetricDim`, `SimpleGraph.zeroDivisorGraph`).

## Formalization Notes

All entries below refer strictly to the compiled text of `arXiv:2311.03147v1`. Each discrepancy has a compiling counterexample on genuine intended-domain connected or algebraic graphs in [`ErrataWitnesses.lean`](Papers/arxiv_2311_03147/ErrataWitnesses.lean) and an amended theorem verified under standard Lean axioms.

### 1. Theorem 1 (Section 1, lines 257–266)

- **Source statement**: Claims `n / β(G) ≤ ldim_f(G)` for every finite simple graph `G` of order `n` (`β(G) = max_{e ∈ E(G)} |R{e}|`), citing Javaid–Zafar–Zhu–Alanazi. Throughout Sections 1 and 3–5 (lines 339, 471, 710, 834, 965, 1104, 1318, 1395, 1420, 1493, 1591, 1648, 1682), this inequality is invoked on non-vertex-transitive Toeplitz and zero-divisor graphs.
- **Note**: The inequality requires additional symmetry or resolving-degree regularity hypotheses (such as vertex-transitivity or constant `resolvingDegree v`) and does not hold for general connected finite simple graphs.
- **Lean witness (`ErrataWitnesses.lean`)**: `theoremNT_counterexample` constructs the connected `134`-vertex vertex blowup `B = theoremNT_baseGraph.blowup theoremNT_mult` of the connected `12`-vertex graph `theoremNT_baseGraph` with multiplicities `[21, 12, 12, 18, 15, 9, 1, 9, 18, 9, 9, 1]`, satisfying `β(B) = 89` and `ldim_f(B) ≤ 3 / 2 < 134 / 89 = n / β(B)`.
- **Amended theorems (`Basic.lean`)**: `theoremNT_vertexTransitive` (`n / β(G) ≤ ldim_f(G)` for vertex-transitive graphs) and `theoremNT_resolvingDegree` (`(min rdeg / max rdeg) * (n / β(G)) ≤ ldim_f(G)` for arbitrary finite graphs with an edge).

### 2. Theorem 3, Case 5 (Section 3, lines 493–494, 1102–1107; Tables 1 and 2, lines 1729–1730, 1774–1786)

- **Source statement**: States `w / (w - 1) ≤ ldim_f(T_w⟨1, 2, w - 1⟩) ≤ 4w / (3w - 5)` for `w ≡ 3 (mod 4)`, asserting in the proof that the minimum local resolving neighborhood cardinality is `(3w - 5) / 4`.
- **Note**: For `w = 7` (`0`-indexed vertices `0..6`), edges `{1, 2}` and `{4, 5}` satisfy `|R{1, 2}| = |R{4, 5}| = 3 < (3·7 - 5) / 4 = 4`. More generally, for every `w ≥ 7` with `w ≡ 3 (mod 4)`, `ldim_f(T_w⟨1, 2, w - 1⟩) = 2 > 4w / (3w - 5)` (whereas at `w = 3`, `T_3⟨1, 2, 2⟩ ≅ K_3` has `ldim_f = 3 / 2`).
- **Lean witness (`ErrataWitnesses.lean`)**: `theorem3_case5_counterexample` proves on connected `toeplitzGraph 7 {1, 2, 6}` that `4·7 / (3·7 - 5) = 7 / 4 < 2 ≤ ldim_f(T_7⟨1, 2, 6⟩)`.
- **Amended theorems (`ToeplitzOneTwo.lean`)**: `theorem3_case5_three` (`ldim_f = 3 / 2` at `w = 3`), `theorem3_case5_mod3_ge7` (exact `ldim_f = 2` for `w ≥ 7, w % 4 = 3`), and `theorem3_case5_mod3_bounds` (`w / (w - 1) ≤ ldim_f ≤ 2`).

### 3. Theorem 4 and Asymptotic Classification (Section 3, lines 1111–1324; Abstract line 99; Section 6, Tables 1 and 3, lines 1733–1734, 1827–1858)

- **Source statement**: States `2^k / (2^k - 2) ≤ ldim_f(T_{2^k}⟨1, 2^{k-2}, 2^{k-1}⟩) ≤ 2^k / 8 = 2^{k-3}` for `k ≥ 3` (also misprinting `T_℘⟨1, 2, ℘ - 1⟩` inside the display formulas on lines 1116 and 1320), and accordingly classifies the sequence as unbounded in the Abstract and Tables 1 and 3.
- **Note**: For all `k ≥ 3`, `{0, 2^{k-2}}` is a `2`-element local metric generator (`ldim_f ≤ 2`, so the sequence is bounded rather than unbounded) and `{0, 1, 2}` (at `k = 3`) or `{0, 2^{k-2}, 2^{k-1}}` (for `k ≥ 4`) forms a triangle (`3 / 2 ≤ ldim_f`). At `k = 3`, `ldim_f(T_8⟨1, 2, 4⟩) = 5 / 3` strictly exceeds both the stated upper bound `2^3 / 8 = 1` and the stated lower bound `8 / 6 = 4 / 3` (so the stated interval `[4/3, 1]` is empty; in the proof on line 1238, `|R{i, h}| = 8` holds at `k = 4`, where `ℓ = 8`, but fails at `k = 3`, where `ℓ = 4`).
- **Lean witness (`ErrataWitnesses.lean`)**: `theorem4_counterexample` proves on connected `toeplitzGraph 8 {1, 2, 4}` that `ldim_f = 5 / 3 > 1` and `5 / 3 > 4 / 3`.
- **Amended theorems (`ToeplitzPowers.lean`)**: `toeplitz_four_step_bounds` and `theorem4_toeplitz_pow2_repaired` establish `2^k / (2^k - 2) ≤ ldim_f(T_{2^k}⟨1, 2^{k-2}, 2^{k-1}⟩) ≤ 2` for all `3 ≤ k`.

### 4. Theorem 6 (Section 3, lines 1403–1425)

- **Source statement**: Claims `ldim_f(T_{3p}⟨3, p⟩) = 1` for every prime `p`.
- **Note**: The hypothesis omits `p ≥ 5` (i.e., `p ≠ 2, 3`). At `p = 2`, `T_6⟨3, 2⟩` is connected and contains the odd `5`-cycle `0–3–1–4–2–0` (`ldim_f = 5 / 4 ≠ 1`). At `p = 3`, `T_9⟨3, 3⟩` splits into three disconnected `P_3` components `{0, 3, 6}`, `{1, 4, 7}`, `{2, 5, 8}`, giving `ldim_f = 3 ≠ 1`.
- **Lean witnesses (`ErrataWitnesses.lean`)**: `theorem6_counterexample_two` (`5 / 4 ≤ ldim_f(T_6⟨3, 2⟩)`) and `theorem6_counterexample_three` (`ldim_f(T_9⟨3, 3⟩) = 3`).
- **Amended theorems (`ToeplitzBasic.lean`)**: `theorem6_toeplitz_three_odd` (`5 ≤ p`, `Odd p`, `¬ 3 ∣ p`) and `theorem6_toeplitz_three_prime` (`p.Prime`, `5 ≤ p`).

### 5. Theorem 7 (Section 4, lines 1439–1498)

- **Source statement**: For the zero-divisor graph `G(ℤ_n)` (`SimpleGraph.zeroDivisorGraph (ZMod n)`), states: (i) `ldim_f(G(ℤ_{2p})) = 1` for prime `p`; (ii) `ldim_f(G(ℤ_{kp})) = 1` for `p > 2, k > 2` (proof displays `gcd(α, 3p) ≠ 1` as in the `k = 3` illustration `G(ℤ_{33})`); and (iii) `ldim_f(G(ℤ_{p^k})) = (p^{k-1} - 1) / 2` for prime `p > 3`.
- **Discrepancies**:
  1. When `n = 2p` at `p = 2` (`n = 4`), `G(ℤ_4)` has a single vertex `{2}` and no edges (`ldim_f = 0 ≠ 1`).
  2. When `n = kp` (`p > 2` prime, `k > 2`), `G(ℤ_{kp})` has `ldim_f = 1` **if and only if** `k` is a prime `≠ p`, `k = 4`, or `k = p = 3`. Coprimality and squarefreeness are neither sufficient (e.g., `k = 6, p = 5`, giving coprime `gcd(6, 5) = 1` and squarefree `n = 30 = 2 · 3 · 5`, contains triangle `{6, 10, 15}` and satisfies `3 / 2 ≤ ldim_f(G(ℤ_{30})) ≠ 1`) nor necessary (`k = 4` gives `n = 4p`, and `k = p = 3` gives `n = 9`, both satisfying `ldim_f = 1`). Other composite or square examples such as `k = 6, p = 3` (`n = 18`, triangle `{3, 6, 12}`, `3 / 2 ≤ ldim_f`) and `k = 5, p = 5` (`n = 25`, `K_4`, `ldim_f = 2`) likewise fail to have `ldim_f = 1`.
  3. When `n = p^k` with `k > 2` (`p > 3` prime), the displayed cardinality claim in the proof of Theorem 7 asserts `|R{α, β}| = 2` for every edge, which holds for `k = 2` (`G(ℤ_{p^2}) ≅ K_{p-1}`) but fails for all `k ≥ 3` on mixed edges between distinct `p`-adic valuation strata. For all primes `p ≥ 3` and `k ≥ 2`, the exact value is `(p^{k/2} - 1) / 2` when `k` is even and `p^{(k-1)/2} / 2` when `k` is odd (e.g., `ldim_f(G(ℤ_{125})) = 5 / 2 ≠ 12` at `p = 5, k = 3`, and `ldim_f(G(ℤ_{625})) = 12 ≠ 62` at `p = 5, k = 4`), rather than `(p^{k-1} - 1) / 2`.
- **Lean witnesses (`ErrataWitnesses.lean`)**: `theorem7_counterexample_four`, `theorem7_counterexample_eighteen`, `theorem7_counterexample_twentyFive`, `theorem7_counterexample_thirty`, and `theorem7_counterexample_cube125`.
- **Amended theorems (`ZeroDivisor.lean`, `ZeroDivisorPowers.lean`)**: `theorem7_zeroDivisor_two_mul_prime` (`p ≥ 3`), `zeroDivisorGraph_zmod_mul_primes_localFracMetricDim` (distinct primes `p ≠ q`), `theorem7_zeroDivisor_four_mul_prime` (`p ≥ 3`), `theorem7_zeroDivisor_nine`, `theorem7_zeroDivisor_kp_eq_one_iff` (complete iff characterization for `k ≥ 3, p ≥ 3`), `theorem7_zeroDivisor_prime_sq` (`n = p^2`, `p ≥ 3`), `theorem7_zeroDivisor_prime_cube` (`n = p^3`), and `theorem7_zeroDivisor_prime_pow` (`n = p^k`, `p ≥ 3, k ≥ 2`).

### 6. Theorem 8 (Section 5, lines 1597–1689)

- **Source statement**: For `n = 3^k` (`k > 1`), states `(3^k - 1) / (3^{k-1} + 1) ≤ ldim_f(G(ℤ_n^*)) ≤ (3^k - 1) / 2`.
- **Note**: In `G(ℤ_{3^k}^*)`, the non-units have cardinality `3^{k-1} - 1` and the units have cardinality `φ(3^k) = 2 · 3^{k-1}`, so mixed edges between a unit and a non-unit have local resolving neighborhood size `2 · 3^{k-1} + 1` rather than `3^{k-1} + 1`. At `k = 2` (`n = 9`), the exact value is `ldim_f(G(ℤ_9^*)) = 3 / 2`, which is strictly less than the stated lower bound `(3^2 - 1) / (3^1 + 1) = 8 / 4 = 2`.
- **Lean witness (`ErrataWitnesses.lean`)**: `theorem8_counterexample_nine` proves on connected `unitComplementZeroDivisorGraph 9` that `ldim_f ≤ 3 / 2 < (3^2 - 1) / (3^(2 - 1) + 1) = 2`.
- **Amended theorems (`ZeroDivisor.lean`)**: `theorem8_pow_three_exact` (exact `3^{k-1} / 2`) and `theorem8_pow_three_repaired_bounds` (`(3^k - 1) / (2 · 3^{k-1} + 1) ≤ ldim_f ≤ (3^k - 1) / 2` for `k ≥ 2`).

## Source & Attribution

- **Title**: *On Sharp Bounds of Local Fractional Metric Dimension for Certain Symmetrical Algebraic Structure Graphs*
- **Author(s)**: Amal S. Alali, Shahbaz Ali, Muhammad Adnan, Delfim F. M. Torres
- **Copyright**: Copyright © 2023 the author(s)
- **Source**: https://arxiv.org/abs/2311.03147 (`arXiv:2311.03147v1`); DOI: https://doi.org/10.3390/sym15101911; *Symmetry* 15 (2023), no. 10, Art. 1911, 25pp
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Coverage

Every formalizable definition, lemma, theorem, and worked graph example in Sections 1 and 3–6 of `arXiv:2311.03147v1` is formalized inside `namespace Papers.arxiv_2311_03147` under standard Lean axioms (Sections 2 and 7 contain narrative application surveys and open problems with no formal theorems):

- **Section 1 (General bounds & `T_{16}⟨1, 4, 8⟩`)**: `toeplitzGraph`, `SimpleGraph.zeroDivisorGraph (ZMod n)`, `lemma1_inequalities`, `lemma1_bipartite_iff`, repaired Theorem 1 bounds (`theoremNT_vertexTransitive` and `theoremNT_resolvingDegree`), and `toeplitz16_localFracMetricDim_bounds` (`8/7 ≤ ldim_f(T_{16}⟨1, 4, 8⟩) ≤ 2`, Figure 3, noting the Figure 3 caption typo `{1, 2, 8}` vs. `{1, 4, 8}`).
- **Section 3 (Toeplitz families — Theorems 2–6)**:
  - **Theorem 2 (`T_w⟨1, w - 2⟩`)**: `1` for odd `w ≥ 3`; `w / (w - 1) ≤ ldim_f ≤ w / (w - 2)` for even `w ≥ 4`.
  - **Theorem 3 (`T_w⟨1, 2, w - 1⟩`)**: exact closed-form geodesic distance `t12wDist` and all five residue-mod-4 cases (`w = 4`, `w ≡ 0, 1, 2 (mod 4)`, and amended Case 5 `ldim_f = 3/2` at `w = 3` and exact `ldim_f = 2` for `w ≥ 7, w ≡ 3 (mod 4)`). Note that in Case 2 (`w ≡ 0 (mod 4)`) and Case 3 (`w ≡ 1 (mod 4)`), the stated bounds remain true and are proved directly via LP feasibility and triangle duality even though actual minimum resolving-set cardinalities (`ℓ = 5 < 6 = w / 2` at `w = 12` and `ℓ = 4 < 5 = (w + 1) / 2` at `w = 9`) are strictly smaller than the `ℓ = w / 2` and `ℓ = (w + 1) / 2` formulas stated in the text.
  - **Theorem 4 (`T_{2^k}⟨1, 2^{k-2}, 2^{k-1}⟩`, `3 ≤ k`)**: amended bounds `2^k / (2^k - 2) ≤ ldim_f ≤ 2` via single-source geodesic certification for `{0, 2^{k-2}}` and triangle duality (showing the sequence is bounded by `2`, rather than growing as `2^{k-3}`).
  - **Theorem 5 (`T_{2p}⟨2, p⟩`)**: `2p / (2p - 1) ≤ ldim_f ≤ p / (p - 1)` for all odd `p ≥ 3` via closed-form geodesic distance, plus `p = 2` (`ldim_f(T_4⟨2, 2⟩) = 2`).
  - **Theorem 6 (`T_{3p}⟨3, p⟩`)**: `ldim_f = 1` for primes `p ≥ 5` (and all odd `p ≥ 5` with `¬ 3 ∣ p`).
- **Section 4 (Zero-divisor graphs `G(ℤ_n)` — Theorem 7)**: formalized on `SimpleGraph.zeroDivisorGraph (ZMod n)` (matching Figure 1, the Section 4 zero-divisor graph figures, and Section 1 line 200 rather than the prose slip on line 1435): `ldim_f = 1` for `n = 2p` (`p ≥ 3`), complete characterization of `n = kp` (`p ≥ 3, k ≥ 3`) proving `ldim_f = 1` iff `k` is a prime `≠ p`, `k = 4`, or `k = p = 3`, and general repaired prime-power formulas for all `n = p^k` (`p ≥ 3, k ≥ 2`): `(p^{k/2} - 1) / 2` when `k` is even and `p^{(k-1)/2} / 2` when `k` is odd (plus `p = 2, k = 3` giving `ldim_f = 1 = 2 / 2`).
- **Section 5 (Zero-divisor graphs `G(ℤ_n^*)` — Theorem 8)**: formalized on `unitComplementZeroDivisorGraph n`: `unitComplement12_localFracMetricDim_bounds` (`11/5 ≤ ldim_f(G(ℤ_{12}^*)) ≤ 11/2`, Section 5 worked example), general exact split-complete-join formula `(n - φ(n)) / 2` for all composite `n ≥ 4`, and Theorem 8 cases `n = 2^k` (`k ≥ 3`, exact `2^{k-2}`), `n = 3^k` (`k ≥ 2`, exact `3^{k-1}/2` with repaired lower-bound denominator `2 * 3^{k-1} + 1`), and `n = p^2` (`p` prime, exact `p/2` and sharp bounds).
- **Section 6 (Asymptotic classification, Table 1)**: constant (`T_{3p}⟨3, p⟩`, `G(ℤ_{2p})`, and `G(ℤ_{kp})` on the bipartite families `k` prime `≠ p`, `k = 4`, `k = p = 3`), bounded (`T_w⟨1, w - 2⟩`, `T_w⟨1, 2, w - 1⟩`, `T_{2^k}⟨1, 2^{k-2}, 2^{k-1}⟩` bounded by `2`, `T_{2p}⟨2, p⟩`), and unbounded (`G(ℤ_{p^k})` for `k ≥ 2, p ≥ 3` with exact formula `(p^{k/2} - 1) / 2` for even `k` and `p^{(k-1)/2} / 2` for odd `k`, `G(ℤ_{2^k}^*)`, `G(ℤ_{3^k}^*)`, `G(ℤ_{p^2}^*)`) behaviors follow directly from the proved bounds and exact formulas above.

## Module Structure

- [`Papers/arxiv_2311_03147/`](Papers/arxiv_2311_03147/): Top-level public export module.
- [`Papers/arxiv_2311_03147/Basic.lean`](Papers/arxiv_2311_03147/Basic.lean): Graph definitions, geodesic & lower-bound helpers, Lemma 1, amended Theorem 1, `T_{16}⟨1, 4, 8⟩`, and `G(ℤ_{12}^*)`.
- [`Papers/arxiv_2311_03147/ToeplitzBasic.lean`](Papers/arxiv_2311_03147/ToeplitzBasic.lean): Theorems 2, 5, and 6.
- [`Papers/arxiv_2311_03147/ToeplitzOneTwo.lean`](Papers/arxiv_2311_03147/ToeplitzOneTwo.lean): Exact `T_w⟨1, 2, w - 1⟩` distance and Theorem 3 (Cases 1–5, amended Case 5).
- [`Papers/arxiv_2311_03147/ToeplitzPowers.lean`](Papers/arxiv_2311_03147/ToeplitzPowers.lean): Amended Theorem 4 for `T_{2^k}⟨1, 2^{k-2}, 2^{k-1}⟩` (`3 ≤ k`).
- [`Papers/arxiv_2311_03147/ZeroDivisor.lean`](Papers/arxiv_2311_03147/ZeroDivisor.lean): Theorems 7 (`n = 2p, pq, 4p, 9, p^2, p^3`) and 8, plus exact split-complete-join formulas.
- [`Papers/arxiv_2311_03147/ZeroDivisorPowers.lean`](Papers/arxiv_2311_03147/ZeroDivisorPowers.lean): Exact `n = kp` bipartite iff characterization and general `n = p^k` (`k ≥ 2`) prime-power formulas for Theorem 7.
- [`Papers/arxiv_2311_03147/ErrataWitnesses.lean`](Papers/arxiv_2311_03147/ErrataWitnesses.lean): Compiling counterexamples on genuine connected and algebraic domain graphs for all six items in `## Formalization Notes`.
