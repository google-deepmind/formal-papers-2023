# Relationships Between Two Linearizations of the Box-Ball System (`arxiv-2301.00132`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of:

> Matteo Mucciconi, Makiko Sasada, Tomohiro Sasamoto, and Hayate Suda, *Relationships between two linearizations of the box-ball system: Kerov–Kirillov–Reshetikhin bijection and slot configuration*, Forum of Mathematics, Sigma **12** (2024), e46 (`arXiv:2301.00132v2`, `main.tex`).

## Formalization Notes

Each item below is a formalization note documenting a minor statement discrepancy in the source manuscript (`main.tex`, *Forum of Mathematics, Sigma* **12** (2024), e46, `arXiv:2301.00132v2`).

---

### Note 1: First-Entry vs. Largest-Entry Singular Row in the Sequential KKR Construction

1. **Exact source location**:
   `main.tex`, Section 4.1, lines 1031 and 1033:
   - Line 1031: *"In case $\mu_i(x)=k$ and $p_k(x) = J_{k,1}(x)$ for some $i$ and $k$, we say that $(\mu_i(x),J_{k,1}(x))$ is a singular row of length $k$ of $(\mu(x),\mathbf{J}(x))$."*
   - Line 1033: *"... we look for the singular row $(\mu(x),J_{k,1}(x))$ of $(\mu(x),\mathbf{J}(x))$ of maximal length $k$."*

2. **Mathematical explanation & counterexample**:
   In line 1005, each rigging array $J_k(x) = (J_{k,1}(x), \dots, J_{k,m_k}(x))$ is ordered **weakly increasingly**:
   $$-k \le J_{k,1}(x) \le \cdots \le J_{k,m_k}(x) \le p_k(x).$$
   Testing singularity via the **first** (smallest) entry $J_{k,1}(x) = p_k(x)$ instead of the **last** (largest) entry $J_{k,m_k}(x) = p_k(x)$ fails whenever $m_k(x) \ge 2$ and $J_{k,1}(x) < J_{k,m_k}(x) = p_k(x)$, contradicting both Section 4.3 of the same paper (`main.tex`, lines 1403 and 1473, which explicitly use the last entry $J^\sigma_{k, m^\sigma_k}(x) = p^\sigma_k(x)$), Proposition 2.2, and the authors' own Figure 7 (`fig_KKR_example.pdf`):
   - **Minimal 5-site counterexample**: For $\eta = 10011000\dots \in \Omega_{<\infty}$, at $x = 4$ one has $J_1(4) = (-1, 0)$ and $p_1(4) = 0 = J_{1,2}(4) \neq J_{1,1}(4) = -1$. Under the verbatim $J_{k,1}$ rule, no row is singular at $x = 4$, so reading $\eta(5) = 1$ creates a third row of length $1$ ($\mu(5) = (1,1,1)$, $m_1(5) = 3 \neq 1 = m^\uparrow_1(5)$, $m_2(5) = 0 \neq 1 = m^\uparrow_2(5)$), violating Proposition 2.2. Under the largest-entry rule $J_{1,2}(4) = 0 = p_1(4)$, row length $1$ is extended to length $2$, yielding $\mu(5) = (2,1)$, $J_1(5) = (-1)$, $J_2(5) = (-1)$, matching $m^\uparrow_1(5) = m^\uparrow_2(5) = 1$.
   - **Running-example counterexample (`paperExampleConfig`, Figure 7)**: For $\eta = 1100111011000110000\dots$, at $x = 14$ ($\eta(15) = 1$) one has $E_1(14) = 4$, $p_1(14) = 14 - 8 = 6$, and $J_1(14) = (3, 6)$, so $J_{1,1}(14) = 3 \neq 6 = p_1(14)$ while $J_{1,2}(14) = 6 = p_1(14)$; Figure 7 (`fig_KKR_example.pdf`) itself extends the $6$ entry to produce $J_1(15) = (3)$, $J_2(15) = (-2, 1)$.

3. **Compiling Lean counterexamples**:
   - `Papers.arxiv_2301_00132.RiggedConfig.IsFirstEntrySingular` (`Papers/arxiv_2301_00132/RiggedConfigDefs.lean`)
   - `Papers.arxiv_2301_00132.verbatimFirstEntryMaxSingularLen`, `Papers.arxiv_2301_00132.verbatimKKRStep`, `Papers.arxiv_2301_00132.verbatimKKRSeq` (`Papers/arxiv_2301_00132/Errata.lean`)
   - `Papers.arxiv_2301_00132.erratum1_minimal_counterexample` and `Papers.arxiv_2301_00132.erratum1_paperExampleConfig` (`Papers/arxiv_2301_00132/Errata.lean`)

4. **Amended definitions, theorems & valid special cases**:
   - Repaired singular-row predicate `Papers.arxiv_2301_00132.RiggedConfig.IsSingularRow` (`List.getLast?`, `Papers/arxiv_2301_00132/RiggedConfigDefs.lean`), sequential step `Papers.arxiv_2301_00132.kkrStep`, `Papers.arxiv_2301_00132.kkrSeq` (`Papers/arxiv_2301_00132/SequentialKKR.lean`), two-sided bijection `Papers.arxiv_2301_00132.kkrEquiv` (`Papers/arxiv_2301_00132/InverseKKR.lean`), and Seat–KKR equivalence `Papers.arxiv_2301_00132.kkrSeq_eq_polarizedRiggedConfig_up` (`Papers/arxiv_2301_00132/InterlacingKKR.lean`).
   - Exact coincidence whenever all row multiplicities are at most $1$: `Papers.arxiv_2301_00132.isFirstEntrySingular_iff_isSingularRow_of_rowMult_le_one` and `Papers.arxiv_2301_00132.verbatimKKRStep_eq_kkrStep_of_rowMult_le_one` (`Papers/arxiv_2301_00132/Errata.lean`).

---

### Note 2: Missing Leading-Zero Run Exclusion in Appendix A Algorithm 1

1. **Exact source location**:
   `main.tex`, Appendix A, Algorithm 1, lines 1810–1817:
   - Lines 1813–1816: *"Considering only uncrossed elements of $\eta$, select the leftmost run whose length is at least as long as the length (denote it by $k$) of the run preceding it. Identify a soliton of size $k$, or simply $k$-soliton, consisting of the first $k$ letters of this run and the last $k$ letters of the run preceding it. Cross out these $2k$ letters from $\eta$."*

2. **Mathematical explanation & counterexample**:
   When a finite-ball configuration begins with $m_0 \ge 1$ empty boxes ($\eta(1) = \dots = \eta(m_0) = 0$, $\eta(m_0 + 1) = 1$), the initial $0$-run consists entirely of records ($W_\infty(x - 1) = W_\infty(x) = 0$, so $r(x) = 1$ and $\nu(x) = \infty$). Section 5.2 (`main.tex`, line 1585) explicitly excludes this leading $0$-run via the condition $i \neq 0$ on $0^{\otimes \mathsf{m}_i} 1^{\otimes \mathsf{m}_i}$, whereas Appendix A Algorithm 1 omits that guard.
   - **Minimal counterexample**: Let $\eta = 0011000\dots \in \Omega_{<\infty}$ (`leadingZeroTwoSolitonConfig`, with $m_0 = 2$ leading $0$s on $\{1, 2\}$ followed by $n_1 = 2$ balls on $\{3, 4\}$). Run 1 is $00$ (length $2$) and run 2 is $11$ (length $2 \ge 2$). Verbatim Algorithm 1 selects run 2 preceded by run 1 and crosses out sites $\{1, 2, 3, 4\}$ ($0011$) as a $2$-soliton, which would assign $\nu(1) = 0$ and $\nu(2) = 1$. However, sites $1$ and $2$ are records ($r(1) = r(2) = 1$, $\eta^\sigma_k(1) = \eta^\sigma_k(2) = 0$ for all $k, \sigma$), violating Proposition 2.3. Excluding the leading $0$-run extracts $\{3, 4, 5, 6\}$ ($1100$) as the unique $2$-soliton and assigns $\nu(1) = \nu(2) = \infty$.

3. **Compiling Lean counterexample**:
   - `Papers.arxiv_2301_00132.IsVerbatimTSRun` (`Papers/arxiv_2301_00132/SolitonSplicing.lean`)
   - `Papers.arxiv_2301_00132.connectedSolitonRun_witnesses` (`Papers/arxiv_2301_00132/SlotConfig.lean`)
   - `Papers.arxiv_2301_00132.erratum2_leadingZero_counterexample` (`Papers/arxiv_2301_00132/Errata.lean`)

4. **Amended definitions, theorems & valid general cases**:
   - Repaired connected-soliton predicate `Papers.arxiv_2301_00132.IsConnectedSolitonRun` (requiring `¬ (a = 1 ∧ η 1 = false)`, matching `main.tex` line 1585, `Papers/arxiv_2301_00132/SolitonSplicing.lean`), soliton decomposition `Papers.arxiv_2301_00132.tsSolitons` (`Papers/arxiv_2301_00132/SolitonDefs.lean`), and Proposition 2.3 (`Papers.arxiv_2301_00132.isSeat_or_iff_slotVal_eq` in `Papers/arxiv_2301_00132/SlotConfig.lean`; `Papers.arxiv_2301_00132.slotCount_eq_effectivePos` and `Papers.arxiv_2301_00132.slotDecomp_eq_seatDecomp` in `Papers/arxiv_2301_00132/SlotEquivalence.lean`).
   - Exact coincidence whenever $\eta(1) = 1$: `Papers.arxiv_2301_00132.isVerbatimTSRun_iff_isConnectedSolitonRun_of_eta_one_eq_true` (`Papers/arxiv_2301_00132/Errata.lean`).

---

### Note 3: Missing Parentheses in the First Display Equality of Lemma 5.1

1. **Exact source location**:
   `main.tex`, Section 5.2, Lemma 5.1, line 1561:
   $$\tilde{\zeta}_{k}(i) = \frac{1}{2} \sum_{y = \tilde{s}_{k}(i) + 1}^{\tilde{s}_{k}(i+1) - 1} \mathbf{1}_{\{\nu(y) = k - 1\}} - \mathbf{1}_{\{\nu(\tilde{s}_{k}(i+1)) = k\}}.$$

2. **Mathematical explanation & counterexample**:
   Line 1562 immediately rewrites the right-hand side as
   $$\frac{1}{2} \sum_{y = \tilde{s}_{k}(i) + 1}^{\tilde{s}_{k}(i+1)} \left(\mathbf{1}_{\{\nu(y) = k - 1\}} - \mathbf{1}_{\{\nu(y) = k\}} \right),$$
   in which the endpoint term $-\mathbf{1}_{\{\nu(\tilde{s}_k(i+1)) = k\}}$ is multiplied by $\frac{1}{2}$ (matching the proof on line 1569: *"half of the number of $k-1$-slots in $(\tilde{s}_k(i), \tilde{s}_k(i+1))$ minus one"*, i.e., $\frac{1}{2}(\# - 1)$, where $\#$ is odd when $\nu(\tilde{s}_k(i+1)) = k$). Without parentheses around the difference in line 1561, the expression subtracts $1$ instead of $\frac{1}{2}$ whenever $\nu(\tilde{s}_k(i+1)) = k$, producing a half-integer $\tilde{\zeta}_k(i) - \frac{1}{2} \notin \mathbb{Z}$.
   - **Minimal counterexample**: Let $\eta = 11000\dots \in \Omega_{<\infty}$ (`singleSolitonConfig 2`, one $2$-soliton on $\{1,2,3,4\}$ with $\nu(1) = 0, \nu(2) = 1, \nu(3) = 0, \nu(4) = 1$) at $k = 1, i = 0$. Then $\tilde{s}_1(0) = 0$, $\tilde{s}_1(1) = 2$, $\nu(1) = 0$, $\nu(2) = 1$, and $\tilde{\zeta}_1(0) = 0$. The unparenthesized formula on line 1561 evaluates to $\frac{1}{2} \cdot 1 - 1 = -\frac{1}{2} \neq 0$, whereas the parenthesized formula $\frac{1}{2}(1 - 1) = 0$ and line 1562 both equal $\tilde{\zeta}_1(0) = 0$.

3. **Compiling Lean counterexample**:
   - `Papers.arxiv_2301_00132.erratum3_lem_repoftilde_counterexample` (`Papers/arxiv_2301_00132/Errata.lean`)

4. **Amended theorem & valid special case**:
   - Amended Lemma 5.1 proving both parenthesized rational equalities and the integer $2 \tilde{\zeta}_k(i)$ identity: `Papers.arxiv_2301_00132.two_mul_slotDecomp_eq_sum` and `Papers.arxiv_2301_00132.slotDecomp_rat_eq_half_sum` (`Papers/arxiv_2301_00132/SolitonLaminarity.lean`).
   - Exact coincidence whenever $\nu(\tilde{s}_k(i+1)) \neq k$: `Papers.arxiv_2301_00132.lem_repoftilde_unparenthesized_eq_parenthesized_of_slotVal_ne` (`Papers/arxiv_2301_00132/Errata.lean`).

## Source & Attribution

- **Title**: *Relationships between two linearizations of the box-ball system: Kerov–Kirillov–Reshetikhin bijection and slot configuration*
- **Author(s)**: Matteo Mucciconi, Makiko Sasada, Tomohiro Sasamoto, Hayate Suda
- **Copyright**: Copyright © 2024 Matteo Mucciconi, Makiko Sasada, Tomohiro Sasamoto, Hayate Suda (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.00132v2 (`arXiv:2301.00132v2`); DOI: https://doi.org/10.1017/fms.2024.39; Forum of Mathematics, Sigma **12** (2024), e46
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespaces**: `Papers.arxiv_2301_00132` (paper-specific formalization) and `YoungDiagram` (`PaperLib/Combinatorics/Young/Interlacing.lean`).
- **Source discrepancies**: Three minor statement discrepancies in `main.tex` are logged in `## Formalization Notes` with formalized counterexamples, amended definitions, and special-case coincidences in `Papers/arxiv_2301_00132/Errata.lean`.

---

## Module Architecture

### Shared Combinatorics (`PaperLib/`)

- `PaperLib/Combinatorics/Young/Interlacing.lean`: Column-difference characterization `YoungDiagram.interlacedBy_iff_colLen` of `YoungDiagram.InterlacedBy` (`TauCeti.Combinatorics.Young.Interlacing`), column-prefix energy `YoungDiagram.colPrefixSum` with row-min sum `YoungDiagram.colPrefixSum_eq_sum_min_rowLen` and discrete second-difference concavity `YoungDiagram.colPrefixSum_secondDiff_eq_rowMult`, alternating indices `YoungDiagram.interlacedUpIndex` and `YoungDiagram.interlacedDownIndex`, and single-box column increment `YoungDiagram.incrementCol` preserving interlacing (Lemma 4.1).

### Paper Modules (`Papers/arxiv_2301_00132/`)

1. `Defs.lean`: Half-line configurations `BBSConfig`, $\Omega_{<\infty}$ (`HasFiniteBalls`), `rightShift`, polarity `SeatPolarity`, unified capacity-$\ell$ carrier loads `carrierLoad` ($W_\ell$), evolution `bbsStep` ($T_\ell$) for $\ell \in \mathbb{N} \cup \{\infty\}$, and local conservation.
2. `Seats.lean`: Seat loads `seatLoad` ($\mathcal{W}_k$), $(k,\sigma)$-seats `isSeat` ($\eta_k^\sigma$), records `isRecord` ($r$), and infinite-record configuration space `HasInfinitelyManyRecords` ($\Omega_r$).
3. `SeatPartition.lean`: Lemma 3.1, site uniqueness and record partition, and `bbsStep` seat-sum formulas (`bbsStep_coe_toNat_eq_sum_isSeat`, `bbsStep_top_toNat_eq_sum_isSeat_down`).
4. `CarrierInvariants.lean`: Finite-ball and infinite-record preservation (`HasFiniteBalls.bbsStep`, `HasFiniteBalls.hasInfinitelyManyRecords`), ball conservation (`totalBalls_bbsStep`), prefix congruence, right-shift shift identities, and concrete witnesses including `paperExampleConfig`.
5. `SeatCounts.lean`: Capacity shift `capShift`, seat counts `seatCount`, multiplicities `seatMult` ($m_k^\sigma$), matching points `matchingPoint` ($\tau_k(j)$), effective positions `effectivePos` ($\xi_k$), slot positions `seatSlotPos` ($s_k(i)$), and seat decompositions `seatDecomp` / `seatDecompInt` ($\zeta_k$).
6. `SeatConservation.lean`: Carrier-load complementarity (Lemmas 3.2 and 3.3), seat-flip theorem `isSeat_up_bbsStep_top` (Proposition 3.1), and global seat conservation `totalSeats_bbsStep_top` (Section 3.1).
7. `SeatLinearization.lean`: Slot-boundary balance (Lemma 3.4), monotonicity (Lemma 3.5), multiplicity representations (Lemma 3.6), matching-point characterizations (Proposition 2.1), Lemma 3.7, and infinite-capacity seat linearization (Theorem 2.1).
8. `StripCompression.lean`: Positive-site congruence, capacity-`0` invariance, right-shift shift laws, `normEta`, `isKeptSite`, and `10`-elimination `piStrip` with seat-index shift invariants.
9. `StripThreshold.lean`: Threshold `k = 1` slot-gap formula `seatDecomp_one_eq_div`, `piStrip` intertwining under `bbsStep (l + 1)`, and base-case `k = 1` linearization.
10. `StripLinearization.lean`: Inductive `10`-elimination proof of general capacity-$\ell$ seat linearization `seatDecomp_bbsStep` and `seatDecompInt_bbsStep` across all $\ell \in \mathbb{N} \cup \{\infty\}$ (`main.tex` Section 2.1 Remark, lines 566–572).
11. `RiggedConfigDefs.lean`: Rank-one rigged configurations `RiggedConfig`, vacancy `vacancy` ($p_k$), largest-entry singular rows `RiggedConfig.IsSingularRow` alongside `IsFirstEntrySingular`, extremal singular lengths, admissibility, and discrete concavity.
12. `SequentialKKR.lean`: Sequential KKR update `kkrStep`, prefix sequence `kkrSeq`, asymptotic limit `kkr`, and crystal local energy `crystalLocalEnergy` (Remark 4.1, line 1078).
13. `InverseKKR.lean`: Inverse KKR step `kkrInvStep`, reconstruction `kkrInv`, two-sided inverse identities `kkr_kkrInv` and `kkrInv_kkr`, and bijection `kkrEquiv`.
14. `InterlacingSeq.lean`: Growing interlacing Young diagram pairs `interlacingDiag` (Proposition 4.1, `colLen_interlacingDiag_eq_seatCount`) and alternating index seat-load extrema.
15. `PolarizedRiggings.lean`: Polarized energies `polarizedEnergy`, polarized vacancies `polarizedVacancy` (Lemma 4.2), `polarizedRiggings`, and `lastSeatTime` (Proposition 4.2).
16. `InterlacingKKR.lean`: Bundled `polarizedRiggedConfig`, maximal singular length characterization (Proposition 4.3), Proposition 2.2 Seat–KKR (`kkrSeq_eq_polarizedRiggedConfig_up`), and $\downarrow$-projection Markovian closure `downKKRStep`.
17. `SolitonSplicing.lean`: Block deletion `spliceOut`, site lifting `liftSite`, connected soliton runs `IsConnectedSolitonRun` vs `IsVerbatimTSRun`, and leftmost soliton parameters `firstSolitonStart` and `firstSolitonSize`.
18. `SpliceInvariance.lean`: Left-neighbor run-length bounds and splice invariance of `carrierLoad`, `seatLoad`, `isSeat`, and `isRecord`.
19. `SolitonDefs.lean`: Bundled soliton type `Soliton`, coordinates `Soliton.coords`, and iterative Takahashi-Satsuma extraction `tsSolitons` (Appendix A).
20. `SlotConfig.lean`: Slot configuration `slotVal` ($\nu$), pointwise Seat–Slot equivalence `isSeat_or_iff_slotVal_eq` (Proposition 2.3), $k$-slots `isSlot`, `slotCount` ($\tilde{\xi}_k$), `slotPos` ($\tilde{s}_k$), and `slotDecomp` / `slotDecompInt` ($\tilde{\zeta}_k$).
21. `SolitonLaminarity.lean`: Soliton laminarity between consecutive $k$-slots, `sum_slotDecomp_eq_count_solitons`, and amended Lemma 5.1 (`two_mul_slotDecomp_eq_sum`, `slotDecomp_rat_eq_half_sum`).
22. `SlotEquivalence.lean`: Proposition 2.3 Seat–Slot (`slotCount_eq_effectivePos`, `slotPos_coe_eq_seatSlotPos`, `slotDecomp_eq_seatDecomp`), Theorem 5.1 / FNRW Theorem 1.4 (`slotDecompInt_bbsStep_top`), and Proposition 5.2 (`isSlot_iff_carrierLoad_sInf`).
23. `SolitonCounts.lean`: Proposition 5.1 (`exists_soliton_max_eq_iff_exists_matchingPoint`), prefix/global soliton-multiplicity formulas (Section 2.1), and sharpness counterexample `prefix_soliton_nonrecord_counterexample`.
24. `KostyLinearization.lean`: Crystal energy sum `colPrefixSum_kkrSeq_eq_sum_crystalLocalEnergy` (Remark 4.1, line 1074), Theorem 2.2 KKR–Slot (`slotDecomp_eq_count_kkr_riggings`), Theorem 2.3 (`slotDecomp_bbsStep`), and KOSTY Theorem 4.1 (`riggings_kkr_bbsStep`, `shape_kkr_bbsStep`).
25. `RecordBijectionDefs.lean`: Admissible slot/seat table space `TildeOmegaR` ($\tilde{\Omega}_r$), forward map `toTildeOmegaR`, finite column/rigging reconstruction maps, and `rcAt`.
26. `RecordBijection.lean`: Finite approximating configurations `approxConfig`, stabilization to `omegaRInv`, both inverse identities, and explicit record-space bijection `omegaREquiv` ($\Omega_r \simeq \tilde{\Omega}_r$).
27. `Errata.lean`: Compiling counterexamples and special-case coincidences for all three source discrepancies documented in `## Formalization Notes`.
28. `RunningExample.lean`: Complete worked verifications on `paperExampleConfig` ($\eta = 1100111011000110000\dots$, Figures 3, 5, 6, 7, 8, 9, 10).
