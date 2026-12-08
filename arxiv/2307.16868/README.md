# A Solution to the 7-Prince's Tour Problem (`arXiv:2307.16868v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of the definitions, chessboard graphs, small-board tours and obstructions, $8 \times 8$ and $2n \times 2n$ ($1 \le n \le 4$) classifications, constructive asymptotic $k$-prince tour theorem, and general open problem from Lorenzo Mella, *A solution to the 7-prince's tour problem* (`arXiv:2307.16868v1`, 2023).

## Source & Attribution

- **Title**: *A solution to the 7-prince's tour problem*
- **Author(s)**: Lorenzo Mella
- **Copyright**: Copyright © 2023 Lorenzo Mella (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.16868 (`arXiv:2307.16868v1`); arXiv math.GM (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Formalized scope**:
  - Canonical chessboard graphs (`leaperAdj`/`leaperGraph`, `knightAdj`/`knightGraph`, `genKnightAdj`/`genKnightGraph`, `princeAdj`/`princeGraph`) on `squareBoard`/`rectBoard`, bridging `princeGraph 1 (rectBoard m n)` to `rectGridGraph m n`, odd-step bipartiteness, and even-step parity obstructions (`PaperLib.Combinatorics.Chessboard.PrinceGraph`), together with permutation cycle-factor 4-cycle merging (`PaperLib.Combinatorics.SimpleGraph.CycleMerging`).
  - Sequence-based open and closed tour definitions matching the preprint (`IsOpenTourSeq`, `IsClosedTourSeq`, `ExistsOpenTourSeq`, `ExistsClosedTourSeq`), equivalences with `SimpleGraph.IsHamiltonian` (`3 ≤ Fintype.card V`) and `SimpleGraph.IsCycleFactorOn`, general connectedness/parity/isolation obstructions, and an explicit closed $1$-prince tour on `squareBoard (2 * n)` for every `1 ≤ n`.
  - Explicit closed knight and $k$-prince tours on `squareBoard 4`, `squareBoard 6`, and `squareBoard 8` (including entry-by-entry verification against Mella's three visitation-order tables), the non-existence of a closed knight's tour on `squareBoard 4`, and the full classifications on $8 \times 8$ and $2n \times 2n$ for $1 \le n \le 4$.
  - Constructive proof of Mella's asymptotic theorem for every `n ≥ 1` and odd `k` with `(k - 1) * (3 * k - 2) ≤ n`, via Frobenius/Sylvester decomposition `n = a * (2 * k - 1) + b * k`, horizontal $(2k - 1) \times 2n$ and $2k \times 2n$ cycle factors (`exists_oddStripFactor`, `exists_evenStripFactor`), and vertical 4-cycle merging (`exists_fullBoardCycleFactor`), plus the generalized $k$-knight monotonicity remark and the open problem statement `princesTourOpenProblem`.

## Module Structure

| Module | Source Correspondence | Content |
|:--- |:--- |:--- |
| `Papers/arxiv_2307_16868/` | All | Root export module re-exporting all formalization leaves |
| `Papers/arxiv_2307_16868/TourDefs.lean` | Section 1 definitions, `1`P tours | `IsOpenTourSeq`/`IsClosedTourSeq`, Hamiltonian and `IsCycleFactorOn` bridges, `Bool`-list validators, obstructions, explicit `1`P tour on `2n × 2n` |
| `Papers/arxiv_2307_16868/SmallBoards.lean` | `KN`, `PN`, `\label{prop:all2468}` | $4 \times 4$, $6 \times 6$, $8 \times 8$ explicit tours, table-matching checks, $4 \times 4$ knight impossibility, small-board classifications |
| `Papers/arxiv_2307_16868/OddStripFactor.lean` | Asymptotic theorem strip blocks | Coordinate helpers `boardPt`, strip sets, inductive chain merger, `(2k - 1) × 2n` strip cycle factors |
| `Papers/arxiv_2307_16868/EvenStripFactor.lean` | Asymptotic theorem ladder strips | `(2k) × 2n` strip cycle factors by spanning-tree merging of $k^2$ ladder cycles |
| `Papers/arxiv_2307_16868/AsymptoticTour.lean` | Theorem (`n ≥ (k - 1)(3k - 2)`), `OP` | Frobenius decomposition, full-board vertical strip stacking, asymptotic existence theorems, and `princesTourOpenProblem` |
