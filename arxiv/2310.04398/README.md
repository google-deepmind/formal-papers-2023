# Analysis and Algorithmic Construction of Self-Assembled DNA Complexes

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Cory Johnson and Andrew Lavengood-Ryan, *Analysis and Algorithmic
Construction of Self-Assembled DNA Complexes* (`arXiv:2310.04398`, version `v1`, submitted
October 6, 2023).

## Formalization Notes

Source evaluated: Cory Johnson and Andrew Lavengood-Ryan, *Analysis and Algorithmic Construction of
Self-Assembled DNA Complexes*, `arXiv:2310.04398` (version `v1`, submitted October 6, 2023;
compiled source files in the source archive).

All counterexamples below are constructed on the paper's canonical multigraph and tile carriers and
satisfy every standing hypothesis of Section 3 (`0 < e₁`, `1 < e₂`, `e₂ ≤ e₁`).

### 1. Converse of Theorem 1 (gcd-$d$ Order Theorem, `Results.tex`, lines 141--173)

- **Source statement**: For $P = \{\{a^{e_1}\}, \{\hat{a}^{e_2}\}, \{\hat{a}\}\}$, if
  $\gcd(e_1 + 1, -e_2 + 1) = d \neq 1$, then $P$ realizes a graph of order $n$ if and only if
  $n = k d$ for some $k \in \mathbb{Z}_{\ge 0}$ with $n \ge m_P$.
- **Note**: The forward implication holds unconditionally
  (`dvd_and_minOrder_le_of_realizesOrder` and `exists_mul_gcd_and_minOrder_le_of_realizesOrder` in
  `Papers/arxiv-2310.04398/Orders.lean`). In the converse direction, the proof reduces to the linear
  Diophantine equation $(e_1 + 1)x + (-e_2 + 1)y = n$ (Equation (9)), where divisibility by $d$
  only guarantees integer solutions $(x, y) \in \mathbb{Z}^2$ rather than nonnegative tile counts
  $x, y, z = e_1 x - e_2 y \in \mathbb{Z}_{\ge 0}$. (Note that Corollary 1 appeals to this
  theorem in its proof, though its own statement holds unconditionally via `(k, k, 0)`, proved
  directly in `realizesOrder_singleBondPot_odd_self_iff`.)
- **Lean counterexample** (`Papers/arxiv-2310.04398/Orders.lean`): For $e_1 = 9$, $e_2 = 7$
  ($0 < 9$, $1 < 7$, $7 \le 9$), one has $d = \gcd(10, -6) = 2 \neq 1$ and $m_P = 4$ (realized with
  tile distribution $(1, 1, 2)$), yet $n = 6 = 3 \cdot 2 \ge m_P$ is not realized by
  `singleBondPot 9 7` (`not_realizesOrder_singleBondPot_nine_seven_six`,
  `counterexample_mainthm_converse`, and full classification `< 10` in
  `realizesOrder_singleBondPot_nine_seven_lt_ten`). Any solution to $10 x - 6 y = 6$ with $x, y \ge 0$
  requires $x \ge 3$ and $y \ge 4$, violating $x + y + z = 6$ ($z = 9x - 7y < 0$).
- **Formalization**: Exact characterization `realizesOrder_singleBondPot_iff_dvd_and_diophantine`
  and threshold sufficiency `realizesOrder_of_dvd_of_ge_etaBound_div`: every multiple $n$ of $d$
  satisfying $n \ge \eta / d$ (here $\eta / 2 = 80/9 < 9$, so every even $n \ge 10$) is realized.

### 2. Converse of the gcd-$d$ Disconnected-Order Corollary (`Results.tex`, lines 465--482)

- **Source statement**: Let $\gcd(e_1 + 1, -e_2 + 1) = d \neq 1$. The pot $P$ realizes a
  disconnected graph of order $n$ if and only if $n = n_1 + n_2 + \cdots + n_\ell$ where
  $n_i = k_i d$ for some $k_i \in \mathbb{Z}_{\ge 0}$ and $n_i \ge m_P$.
- **Note**: First, the displayed condition omits the requirement $\ell \ge 2$ (for $\ell = 1$
  and $n = n_1 = m_P$, no graph of minimum order $m_P$ can be disconnected). Second, even when
  $\ell \ge 2$ and every $k_i > 0$, the converse inherits the omitted nonnegativity gap from
  Theorem 1 because an individual summand $n_i = k_i d \ge m_P$ need not be a realized
  order. (The forward direction holds unconditionally:
  `exists_sum_mul_gcd_of_realizesDisconnectedOrder` in `Papers/arxiv-2310.04398/Disconnected.lean`.)
- **Lean counterexample** (`Papers/arxiv-2310.04398/Disconnected.lean`): At $e_1 = 9$, $e_2 = 7$
  ($d = 2 \neq 1$, $m_P = 4$), $n = 10$ writes with $\ell = 2$ summands as $10 = 4 + 6$, with
  $4 = 2 \cdot 2 \ge m_P$ and $6 = 3 \cdot 2 \ge m_P$. Although `singleBondPot 9 7` realizes a
  connected star graph of order $10$, it realizes no disconnected graph of order $10$
  (`not_realizesDisconnectedOrder_singleBondPot_nine_seven_ten`,
  `counterexample_disconnected_gcd_converse`), because the only realized orders strictly less than
  $10$ are $4$ and $8$.
- **Formalization**: `realizesDisconnectedOrder_of_sum_dvd_of_ge_etaBound_div` proves sufficiency
  whenever $\ell \ge 2$, $n = \sum_{i=1}^\ell n_i$, and each $n_i$ is a multiple of $d$ with
  $n_i \ge \eta / d$.

### 3. Order $5$ vs. Order $6$ Typo in `(6, 4)` Discussion (`Results.tex`, line 275)

- **Source text**: Following Example 7, the text states *"It appears $P$ realizes a graph
  for all orders $n$, except when $n = 1, 2, 3, 6$. Notice the smallest order graph realized by $P$
  is order 4, but $P$ does not realize a graph of order 5."*
- **Note**: The second sentence writes "order 5" in place of the excluded "order 6" cited in
  the preceding sentence; $P = \{\{a^6\}, \{\hat{a}^4\}, \{\hat{a}\}\}$ realizes order $5$ with tile
  distribution $(2, 3, 0)$.
- **Lean verification** (`Papers/arxiv-2310.04398/Orders.lean`):
  `realizesOrder_singleBondPot_six_four_five` proves `RealizesOrder (singleBondPot 6 4) 5` and
  `¬ RealizesOrder (singleBondPot 6 4) 6`, and `realizesOrder_singleBondPot_six_four_iff` proves
  that $n$ is realized by `singleBondPot 6 4` if and only if $4 \le n$ and $n \neq 6$ (with
  $m_P = 4$ and $\zeta = 7$).

### 4. Intermediate Step Bound in Theorem 2 (`Results.tex`, lines 358--362)

- **Source proof step**: In proving Theorem 2 (which is itself valid), the proof defines
  $(x_1, f(x_1)) = \min \{(x, f(x)) \in \mathbb{Z}^2 \mid x \ge e_2 - 1 \text{ and } f(x) \ge e_1 +
  1\}$ and states that the slope $\frac{e_1 + 1}{e_2 - 1}$ guarantees
  $0 \le x_1 - (e_2 - 1) < e_2 - 1$ alongside $0 \le f(x_1) - (e_1 + 1) < e_1 + 1$.
- **Note**: While the vertical inequality $0 \le f(x_1) - (e_1 + 1) < e_1 + 1$ holds and
  already suffices to place $(x_1 - (e_2 - 1), f(x_1) - (e_1 + 1))$ in the target rectangle when
  $n \ge \eta$, the horizontal upper bound $x_1 - (e_2 - 1) < e_2 - 1$ can fail when $n$ is large
  because the condition $f(x) \ge e_1 + 1$ forces $x_1 \ge (e_2 - 1) + \frac{n}{e_1 + 1}$.
- **Lean counterexample & repair** (`Papers/arxiv-2310.04398/Orders.lean`): For $e_1 = 7$, $e_2 = 4$
  ($\gcd(8, -3) = 1$) and $n = 20 \ge \eta = 88/7$, the minimal lattice point on $8x - 3y = 20$
  with $x \ge 3$ and $y \ge 8$ is $(x_1, y_1) = (7, 12)$, for which $x_1 - (e_2 - 1) = 4 \ge 3 =
  e_2 - 1$ (`counterexample_thm_lwrbnd_proof_step`). Theorem 2 itself holds
  unconditionally and is proved via minimal remainder stepping in `realizesOrder_of_ge_etaBound`.

### 5. Strict Inequality in Cycle Algorithm Proof (`Algorithm.tex`, lines 186 and 193)

- **Source proof step**: Under the regime $R_1 \le R_2$ (`Algorithm.tex`, line 147), the proof of
  the Cycle Algorithm (Sec. 4.2) states that sufficiency requires $R_2 - R_1 < R_1(e_1 - e_2)$ and
  writes $R_1(e_1 - e_2) = R_3 + e_2(R_2 - R_1) \ge e_2(R_2 - R_1) > R_2 - R_1$.
- **Note**: Both strict inequalities fail when $R_1 = R_2$ (a valid case in the algorithm's
  $R_1 \le R_2$ regime, where Steps 3--5 perform zero attachments and Step 6 matches all $R_3$
  remaining $a$-half-edges directly), because both sides equal $0$.
- **Lean counterexample & repair** (`Papers/arxiv-2310.04398/CycleAlgorithm.lean`): At
  $e_1 = e_2 = 3$, $R_1 = R_2 = 1$, and $R_3 = 0$, every standing and algorithm hypothesis holds
  and the constructed multigraph succeeds (`cycleAlgorithmGraph_connected_and_realizes`), yet
  $R_1(e_1 - e_2) = 0 = R_2 - R_1$ and $e_2(R_2 - R_1) = 0 = R_2 - R_1$
  (`counterexample_cycleAlg_strict_ineq`). Non-strict inequality $R_2 - R_1 \le R_1(e_1 - e_2)$
  holds across the full $R_1 \le R_2$ regime (`cycleAlg_remaining_t2_le_free_a`), while strict
  inequality holds whenever $R_1 < R_2$ (`cycleAlg_remaining_t2_lt_free_a`).

## Source & Attribution

- **Title**: *Analysis and Algorithmic Construction of Self-Assembled DNA Complexes*
- **Author(s)**: Cory Johnson, Andrew Lavengood-Ryan
- **Copyright**: Copyright © 2023 Cory Johnson, Andrew Lavengood-Ryan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.04398 (`arXiv:2310.04398v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Complete scope**: Every formalizable definition, construction, lemma, theorem, corollary, and
  benchmark example in Sections 2--4 (`DNA_Graphs.tex`, `Results.tex`, `Algorithm.tex`) of
  `arXiv:2310.04398` (`v1`, 2023-10-06) is formalized in Lean 4 inside
  `namespace Papers.arxiv_2310_04398` and re-exported by `Papers.arxiv_2310_04398`
  (`Papers/arxiv_2310_04398/`).
- **Discrepancies & repairs**: Two converse claims in Section 3 (for $\gcd(e_1 + 1, -e_2 + 1) = d
  \ne 1$), one numerical prose observation in the `(6, 4)` example, and two intermediate proof-step
  inequalities (in the proofs of Theorem 2 in Section 3 and the Cycle Algorithm in Section 4.2)
  admit verified discrepancies in the source text; each is documented in
  `## Formalization Notes` with compiling counterexamples and amended theorems on the paper's
  genuine multigraph and tile carriers.
- **Section 4 scope note**: The Path and Cycle algorithms are formalized constructively via explicit
  half-edge bijections on `Fin R₁ × Fin e₁ ≃ (Fin R₂ × Fin e₂) ⊕ Fin R₃`, proving looplessness,
  connectedness, exact vertex counts, alternating spine paths / central cycles, and pot realization
  distributions across both `R₂ ≤ R₁` and `R₁ < R₂` regimes.

## Paper-to-Module Map

| Source section (`arXiv:2310.04398` v1) | Lean module | Main formalized content |
|:--- |:--- |:--- |
| Sec. 2 (`DNA_Graphs.tex` lines 7--48) | `Papers/arxiv-2310.04398/Defs.lean` | `CohesiveEnd`, `Tile`, `IsPot`, `ofDirectedEdges`, `AssemblyDesign`, `tileAt`, `assemblingPot`, `tileCount`, `mapIso`, `restrictClosed` |
| Sec. 2 (`DNA_Graphs.tex` lines 54--65) & Sec. 3 (`Results.tex` line 3) | `Papers/arxiv-2310.04398/Realizes.lean` | `Realizes`, `RealizesWithDist`, `HalfEdge`, `realizes_iff_exists_halfEdge_bijection`, looplessness and bipartiteness for pure polarity, `RealizesOrder`, `RealizesDisconnectedOrder` |
| Sec. 2 (`DNA_Graphs.tex` lines 69--154) & Sec. 3 (`Results.tex` lines 1--10, 277--279) | `Papers/arxiv-2310.04398/ConstructionMatrix.lean` | Conservation/net-charge equations, `constructionMatrix`, `spectrum`, `exists_realizesWithDist_of_mem_spectrum` (Lemma 1), `minOrder`, `lowerDensityBound`, `singleBondTiles`, `singleBondPot`, `(3, 3)` nonisomorphic order-`4` multigraphs (Example 1) |
| Sec. 3.0 (`Results.tex` lines 1--134) | `Papers/arxiv-2310.04398/Spectrum.lean` | Polarity-swap duality (`singleBondDualTiles`), `singleBondRrefMatrix`, `spectrum_singleBondTiles` (Lemma 2), universal orders `q + r + 1`, `1 + e₁`, `e₁ + e₂` and `(9, 6)` orders `5, 10, 15`, `2 ≤ minOrder`, `graphOfHalfEdgeEquiv` |
| Sec. 3.1 (`Results.tex` lines 135--391) | `Papers/arxiv-2310.04398/Orders.lean` | Linear Diophantine equations, forward gcd-$d$ necessity, `(9, 7)` order-`6` counterexample & repaired $\eta / d$ sufficiency, Corollary 1, `(3, 3)` even orders, `(6, 4)` classification (`m_P = 4`, `ζ = 7`), `etaBound` ($\eta$), Theorem 2, `ζ ≤ ⌈η⌉` |
| Sec. 3.2 (`Results.tex` lines 392--553) | `Papers/arxiv-2310.04398/Disconnected.lean` | Theorem 3 arbitrary-pot disconnected characterization, gcd-$d$ necessity, `(9, 7)` order-`10` counterexample & repaired $\eta / d$ sufficiency, Corollary 3, `(7, 4)` classification (`m_P = 5`, `ζ = 7`, disconnected orders `15` and `12`), Theorem 4 (`1 + R₂ * (e₂ - 1) < R₁`) |
| Sec. 4.1 (`Algorithm.tex` lines 14--136) | `Papers/arxiv-2310.04398/PathAlgorithm.lean` | `pathAlgorithmGraph` (Path Algorithm), correctness & spine path, connected realization sufficiency `R₁ ≤ 1 + R₂ * (e₂ - 1)` across all boundary/swapped regimes, `(4, 3)` order-`29` benchmark, `(3, 3)` orders `2, 6` |
| Sec. 4.2 (`Algorithm.tex` lines 143--227) | `Papers/arxiv-2310.04398/CycleAlgorithm.lean` | `cycleAlgorithmGraph` (Cycle Algorithm), central alternating `2 * R₁`-cycle correctness (`R₁ ≤ R₂`), `(6, 4)` order-`19` benchmark (`14`-cycle) |
