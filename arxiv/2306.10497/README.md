# Explicit Formulas for Matrices Associated to Ladder, Circular Ladder, and Möbius Ladder Graphs (`arXiv:2306.10497v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of all definitions, lemmas, theorems, corollaries, and proofs from `main.tex` (`arXiv:2306.10497v1`, submitted 2023-06-18).

## Formalization Notes

The notes below record statement-level and proof-display discrepancies observed while formalizing `main.tex` (`arXiv:2306.10497v1`, submitted 2023-06-18). All counterexamples below are formalized and verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in [`Papers/arxiv_2306_10497/Errata.lean`](Papers/arxiv_2306_10497/Errata.lean).

### Note

#### 1. Missing Ordering Condition `i ≤ j` in Ladder Resistance Formula

- **Source location**: `main.tex:339-342`, Section 3.
- **Note**: The theorem states that for vertices `u_i^\varepsilon, u_j^{\varepsilon'}` of `L_n`,
  $$r(u_i^\varepsilon, u_j^{\varepsilon'}) = \frac{d}{2} - \varepsilon\varepsilon'\frac{a_i a_{n - j + 1}}{2 s_n} + \alpha(i, j),$$
  where `d = d(u_i^+, u_j^+)` and `\alpha(i, j) = (s(L_n / f_i) + s(L_n / f_j)) / (4 s_n)`. The middle term `a_i a_{n - j + 1}` is not symmetric in `(i, j)`, and the proof (`main.tex:344`) assumes `1 ≤ i < j ≤ n`, whereas the theorem display omits the ordering hypothesis `i ≤ j`.
- **Counterexample (`Papers.arxiv_2306_10497.ladder_resistance_unordered_counterexample`)**: On `L_2` (`n = 2`, connected) with `u_2^+` (`(1, true)`) and `u_1^+` (`(0, true)`), we have `d(u_2^+, u_1^+) = 1`, `s_2 = 4`, `s(L_2 / f_1) = s(L_2 / f_2) = 3`, and true effective resistance `R_eff(u_2^+, u_1^+) = 3 / 4`, whereas evaluating the literal unordered right-hand side with `i = 2, j = 1` gives `1 / 2 - (3 · 3) / 8 + (3 + 3) / 16 = -1 / 4 ≠ 3 / 4`.
- **Formalization repair**:
  - `Papers.arxiv_2306_10497.ladder_effectiveResistance_of_le` (`Ladder.lean`) proves the exact formula under the explicit ordering condition `i ≤ j`.
  - `Papers.arxiv_2306_10497.ladder_effectiveResistance`, `ladder_effectiveResistance_dist`, `ladderSimple_effectiveResistance`, and `ladderBoxProd_effectiveResistance` (`Ladder.lean`) prove the general unordered symmetric formula with `min i j` and `max i j` in place of `i` and `j`.

#### 2. Left-Hand Side Graph Label Typo in Möbius Ladder Kirchhoff Index Corollary

- **Source location**: `main.tex:775-778`, Section 5.
- **Note**: For `n ≥ 3`, the corollary prints
  $$Kf(CL_n) = n^2 \cdot \frac{a_{n+1} - a_n}{a_{n+1} + a_n + 2} + \frac{1}{6} n (n^2 - 1),$$
  printing `Kf(CL_n)` on the left-hand side where `Kf(M_n)` is intended from the preceding Section 5 corollary.
- **Counterexample (`Papers.arxiv_2306_10497.mobius_kirchhoff_cl_typo_counterexample`)**: At `n = 3`, both `CL_3` (`circularLadderNet 3`) and `circularLadderSimpleGraph 3` satisfy `Kf(CL_3) = 47 / 5`, whereas the displayed right-hand side evaluates to `Kf(M_3) = 9 ≠ 47 / 5`.
- **Formalization repair**: `Papers.arxiv_2306_10497.mobiusLadder_kirchhoffIndex` (`1 ≤ n`) and `Papers.arxiv_2306_10497.mobiusLadderSimple_kirchhoffIndex` (`2 ≤ n`, `MobiusLadder.lean`) state and prove the identity for `M_n`.

### Proof-Display Discrepancies (Statements Valid)

#### 3. Sign Typo in Proof of Circular Ladder Spanning Tree Formula

- **Source location**: `main.tex:490`, proof of Theorem `\label{circular ladder: spanning trees}` (`main.tex:483-486`).
- **Note**: The theorem statement (`main.tex:485`) correctly gives `s(CL_n) = (1 / 2) n (a_{n+1} + a_n - 2)`, while the intermediate display in the proof (`main.tex:490`) prints `(1 / 2) n (a_{n+1} - a_n - 2)` with `- a_n` in place of `+ a_n`.
- **Counterexample (`Papers.arxiv_2306_10497.circularLadder_spanningTreeCount_proof_typo_counterexample`)**: At `n = 3`, `s(CL_3) = 75`, whereas `(3 / 2)(a_4 - a_3 - 2) = 42 ≠ 75`.

#### 4. Denominator Index Typo in Proof of Even Circular Ladder Ratio Corollary

- **Source location**: `main.tex:573`, proof of the odd/even spanning-tree corollary (`main.tex:563-568`).
- **Note**: The corollary statement (`main.tex:567`) correctly gives the denominator `s(L_{k+1}) - s(L_{k-1})` for `n = 2k`, while the intermediate proof display (`main.tex:573`) prints `s_{k+1} - s_k` in the denominator.
- **Counterexample (`Papers.arxiv_2306_10497.circularLadder_even_ratio_proof_typo_counterexample`)**: At `k = 1` (`n = 2`), `(a_3 + a_2 - 2) / (a_3 - a_2) = 3 / 2`, whereas `(s_2 + 2 s_1 + s_0) / (s_2 - s_1) = 2 ≠ 3 / 2`.

### Minor Typographical Notes in Proofs

The following minor notational typos appear only inside proof prose of `main.tex` without affecting the corresponding theorem statements:

- `main.tex:110`: prints `\beta_b` for `\beta_a` in the Binet formula for `a_n`.
- `main.tex:248`: prints `s_k` for `s_i` in the `(u_i^+, u_j^+)` entry expansion of `QH`.
- `main.tex:274`: prints `(HQ)_{f_j, e_i}` omitting the superscript `+` on `e_i^+`.
- `main.tex:325`: swaps the summation roles of `i` and `j` when expanding `\sum_{i=1}^n q^+_{f_i, u_j^+}` using the symmetric matrix `B = [b_{i,j}]`.
- `main.tex:350`: prints the upper summation limit as `j` instead of `j - 1` when summing `q^+_{e_k^+, u_i^+}` along the `d = j - i` path `e_i^+, ..., e_{j-1}^+`.
- `main.tex:512`: prints `\delta_{i+1, j}` in place of `\delta_{i, j+1}` (modulo `n`) in the cut-set recurrence for `q^+_{e_{j+1}^+, u_i^+}`.

## Source & Attribution

- **Title**: *Explicit formulas for matrices associated to ladder, circular ladder, and Mobius ladder graphs*
- **Author(s)**: Ali Azimi, Mohammad Farrokhi Derakhshandeh Ghouchan
- **Copyright**: Copyright © 2023 Ali Azimi, Mohammad Farrokhi Derakhshandeh Ghouchan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.10497 (`arXiv:2306.10497v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Verification

- **Axioms**: Every declaration across `Papers/arxiv-2306.10497` and its supporting `PaperLib` modules is verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero extra axioms.
- **Canonical carriers**:
  - `(4, 1)`-recurrences `a_n` and `s_n` are built directly on `LinearRecurrence.orderTwo`, `LinearRecurrence.horadam`, `LinearRecurrence.lucasU`, and `LinearRecurrence.lucasV`.
  - Oriented multigraphs and resistor networks use `TauCeti`'s `Graph` and `ElectricalNetwork.ResistorNetwork`, bridged to `SimpleGraph` realizations (`(pathGraph n).boxProd (pathGraph 2)` for `L_n`, `(cycleGraph n).boxProd (pathGraph 2)` for `CL_n` with `n ≥ 3`, and `mobiusLadderSimpleGraph n` for `M_n` with `n ≥ 2`).
  - General undirected/directed electrical-network bridges (`KirchhoffIndex`, `IncidencePseudoInverse`) connect `Matrix.pinv`, `Matrix.hermitianPseudoInverse`, spanning-tree counts, and directed-walk effective resistance formulas.
- **Discrepancies handled**: Two statement-level typographical discrepancies in `main.tex` (`arXiv:2306.10497v1`)—the omitted `i ≤ j` ordering condition on `r(u_i^ε, u_j^{ε'})` for `L_n` (`main.tex:339-342`) and the `Kf(CL_n)` left-hand side typo for `Kf(M_n)` (`main.tex:775-778`)—are amended in the main theorems and refuted on genuine graph carriers in [`Papers/arxiv_2306_10497/Errata.lean`](Papers/arxiv_2306_10497/Errata.lean). See `## Formalization Notes` for full details and proof-display notes.

## Module Structure

All paper declarations reside in `namespace Papers.arxiv_2306_10497`:

- [`Papers/arxiv_2306_10497/`](Papers/arxiv_2306_10497/): umbrella module re-exporting all nine submodules.
- [`Sequences.lean`](Papers/arxiv_2306_10497/Sequences.lean): Section 2 `(4, 1)`-recurrences `seqA` (`a_n`) and `seqS` (`s_n`), all six identities of Lemma `\label{sequences}`, positivity/nonvanishing bounds, real hyperbolic Binet formulas (`lambdaSeq`, `seqA_binet_real`, `seqS_binet_real`), and odd/even ratio identities.
- [`Graphs.lean`](Papers/arxiv_2306_10497/Graphs.lean): oriented incidence sign convention `Q = directedIncidenceMatrix tgt src`, directed walk resistance (`orientedWalkResistance_forward` / `_backward`), Klein–Randić trace bridge, edge-cut pseudoinverse identities, and canonical multigraph/simple-graph models + isomorphisms for `L_n`, `CL_n`, and `M_n`.
- [`LadderSpanningTrees.lean`](Papers/arxiv_2306_10497/LadderSpanningTrees.lean): rank-one Matrix-Tree shift, Boolean sum-difference congruence, tridiagonal determinants, and exact spanning-tree counts `s(L_n) = s_n` and `s(L_n / f_i) = a_i a_{n - i + 1}`.
- [`Ladder.lean`](Papers/arxiv_2306_10497/Ladder.lean): Section 3 Moore–Penrose inverse `Q(L_n)⁺ = H`, `\mathcal{B}` eigenvalue and diagonal identities, effective resistance matrix formulas (repaired `i ≤ j` `ladder_effectiveResistance_of_le` and general `min`/`max` `ladder_effectiveResistance`), and `Kf(L_n)`.
- [`CircularLadder.lean`](Papers/arxiv_2306_10497/CircularLadder.lean): Section 4 Moore–Penrose inverse `Q(CL_n)⁺`, effective resistance distances `r(u_i^ε, u_{i+t}^{ε'})`, Kirchhoff index `Kf(CL_n)`, and Laplacian Moore–Penrose inverse `L(CL_n)⁺`.
- [`CircularLadderSpanningTrees.lean`](Papers/arxiv_2306_10497/CircularLadderSpanningTrees.lean): circulant/corner-updated tridiagonal determinants, Section 4 spanning-tree counts `s(CL_n / f_i) = n s_n` and `s(CL_n) = (n / 2)(a_{n+1} + a_n - 2)`, and odd/even ladder-ratio corollaries.
- [`MobiusLadder.lean`](Papers/arxiv_2306_10497/MobiusLadder.lean): Section 5 Moore–Penrose inverse `Q(M_n)⁺`, effective resistance distances `r(u_i, u_{i+t})`, repaired Kirchhoff index `Kf(M_n)`, and Laplacian Moore–Penrose inverse `L(M_n)⁺`.
- [`MobiusLadderSpanningTrees.lean`](Papers/arxiv_2306_10497/MobiusLadderSpanningTrees.lean): twisted Boolean block congruence and Section 5 spanning-tree counts `s(M_n) = s(CL_n) + 2n = (n / 2)(a_{n+1} + a_n + 2)` and `s(M_n / f_i) = s(CL_n / f_i) = n s_n`.
- [`Errata.lean`](Papers/arxiv_2306_10497/Errata.lean): compiling counterexamples on `L_2`, `CL_3`, and `(4, 1)`-sequences for all statement and proof-display discrepancies documented in `## Formalization Notes`.

Supporting paper-independent electrical-network prerequisites added to `PaperLib`:

- [`PaperLib/Combinatorics/ElectricalNetwork/KirchhoffIndex.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/ElectricalNetwork/KirchhoffIndex.lean): Kirchhoff index for finite resistor networks and simple graphs, Klein–Randić trace identity, and `P_n`/`C_n` formulas.
- [`PaperLib/Combinatorics/ElectricalNetwork/IncidencePseudoInverse.lean`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/ElectricalNetwork/IncidencePseudoInverse.lean): directed-multigraph resistor-network bridges, isomorphism/simple-graph spanning-tree and resistance invariance, directed incidence pseudoinverse calculus, and signed/directed/reversed walk resistance formulas.

## Verification Command

```bash
lake build
```
