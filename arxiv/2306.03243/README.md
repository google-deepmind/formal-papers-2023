# Equilibration of Coordinating Imitation and Best-Response Dynamics

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of:

- **Title**: *Equilibration of Coordinating Imitation and Best-Response Dynamics*
- **Authors**: Nazanin Hasheminejad, Pouria Ramazi
- **Preprint**: [`arXiv:2306.03243v3`](https://arxiv.org/abs/2306.03243)
- **Journal Publication**: *IEEE Control Systems Letters*, vol. 7, pp. 3078–3083, 2023 ([DOI: `10.1109/LCSYS.2023.3292049`](https://doi.org/10.1109/LCSYS.2023.3292049))
- **Lean Namespace**: `Papers.arxiv_2306_03243`

## Formalization Notes

- **Paper Title**: *Equilibration of Coordinating Imitation and Best-Response Dynamics*
- **Authors**: Nazanin Hasheminejad, Pouria Ramazi
- **Source Version**: [`arXiv:2306.03243v3`](https://arxiv.org/abs/2306.03243) (*IEEE Control Systems Letters*, vol. 7, pp. 3078–3083, 2023)

### 1. Statement Discrepancy in Appendix Lemma `lem_SectionReduction_in_general_paths`

- **Location**: Appendix, Lemma `lem_SectionReduction_in_general_paths` (`main.tex:718-721`).
- **Compiled Source Statement**: Let a network admit a linear graph $(1, 2, \ldots, m)$, meaning $(1, 2, \ldots, m)$ is a path in the network and every interior vertex $2, \ldots, m-1$ has degree $2$. The literal wording in `main.tex:718-721` states that *"the number of sections in the interior of the linear graph does not increase if each of the ending agents $1$ and $m$ either are a leaf or its strategy does not change under the activation sequence,"* where the interior is defined at `main.tex:717` as $(2, \ldots, m-1)$.
- **Why the Literal Interior-Only Statement Fails**: Keeping the boundary agents $1$ and $m$ fixed at a strategy $\mathtt{B}$ prevents new sections from being created inside the *full* linear graph $(1, \ldots, m)$, because $1$ and $m$ are included as endpoints of $(1, \ldots, m)$. However, restricting the section count to the *interior* $(2, \ldots, m-1)$ drops the boundary context provided by $1$ and $m$: if $(2, \ldots, m-1)$ initially plays a uniform strategy $(\mathtt{A}, \ldots, \mathtt{A})$ ($1$ interior section) while $1$ and $m$ play $\mathtt{B}$, an update at $2$ (or $m-1$) toward $\mathtt{B}$ splits the interior into $(\mathtt{B}, \mathtt{A}, \ldots, \mathtt{A})$ ($2$ interior sections) while leaving $1$ and $m$ unchanged.
- **Formalized Counterexample**: Proved in [`Papers/arxiv_2306_03243/Sections.lean`](Papers/arxiv_2306_03243/Sections.lean) as `Papers.arxiv_2306_03243.exists_counterexample_interior_sectionReduction`:
  - Network: the $6$-vertex path graph `SimpleGraph.pathGraph 6` on vertices $\{0, 1, 2, 3, 4, 5\}$, admitting the subpath $(1, 2, 3, 4)$ (`m = 4`), whose interior is $(2, 3)$.
  - Payoffs and update rules: every agent has the identical opponent-coordination payoff matrix $R_i = 2, S_i = 0, T_i = 0, P_i = 10$ (so $\min\{R_i, P_i\} = 2 > 0 = \max\{T_i, S_i\}$) and follows myopic best-response.
  - Activation sequence and initial state: under the persistent round-robin activation sequence $a_t = (t + 2) \bmod 6$ starting from $\bm{x}(0) = (\mathtt{B}, \mathtt{B}, \mathtt{A}, \mathtt{A}, \mathtt{B}, \mathtt{B})$, agents $1$ and $4$ remain fixed at $\mathtt{B}$ for all $t \ge 0$ (each is reinforced by its leaf neighbor $0$ or $5$ playing $\mathtt{B}$). At $t = 0$, active agent $2$ switches from $\mathtt{A}$ to $\mathtt{B}$, yielding $\bm{x}(1) = (\mathtt{B}, \mathtt{B}, \mathtt{B}, \mathtt{A}, \mathtt{B}, \mathtt{B})$, before agent $3$ switches to $\mathtt{B}$ at $t = 1$ and the trajectory reaches the all-$\mathtt{B}$ equilibrium at $t = 2$.
  - Section count on the interior $(2, 3)$: at $t = 0$, the interior profile is $(\mathtt{A}, \mathtt{A})$ with $1$ section; at $t = 1$, the interior profile is $(\mathtt{B}, \mathtt{A})$ with $2$ sections, strictly increasing from $1$ to $2$ even though both endpoints $1$ and $4$ never change strategy.
- **Resolution in the Formalization**: In [`Papers/arxiv_2306_03243/Sections.lean`](Papers/arxiv_2306_03243/Sections.lean), `Papers.arxiv_2306_03243.lem_SectionReduction_in_general_paths` states that under the exact same hypotheses—each endpoint $1$ and $m$ of an admitted linear graph $(1, \ldots, m)$ either has degree at most $1$ or does not switch strategies during $[t_1, t_2)$—the number of sections on the **full** admitted linear graph $(1, \ldots, m)$ does not increase (`numSections (trajectory ... t₂ ∘ v) ≤ numSections (trajectory ... t₁ ∘ v)`). This matches the proof in `main.tex:722-724` (which invokes Lemma `lem_numberOfSectionsDoesNotIncrease` on the path $(1, \ldots, m)$ with stationary endpoints) and supports every application in Section 3.3 (`prop_starlike`) and Section 3.4 (`th_sparseThree`).

## Source & Attribution

- **Title**: *Equilibration of Coordinating Imitation and Best-Response Dynamics*
- **Author(s)**: Nazanin Hasheminejad, Pouria Ramazi
- **Copyright**: Copyright © 2023 Nazanin Hasheminejad, Pouria Ramazi (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.03243 (`arXiv:2306.03243v3`); DOI: https://doi.org/10.1109/LCSYS.2023.3292049; IEEE Control Systems Letters, vol. 7, pp. 3078-3083, 2023
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, intermediate lemmas, propositions, and main theorems of `arXiv:2306.03243v3` (Section 2, Section 3, and the Appendix) are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no custom axioms or external axiomatized pillars:

- **Model & Symmetries**: Heterogeneous $2 \times 2$ opponent-coordination payoff matrices ($\min\{R_i, P_i\} > \max\{T_i, S_i\}$), mixed populations of imitators and myopic best-responders with tie-retention, asynchronous trajectories under persistent activation sequences, strategy-swap ($\mathtt{A} \leftrightarrow \mathtt{B}$) and graph-isomorphism invariance, Appendix impossibility lemma (`lem_impossible`), and eventual periodicity extraction (`lem_periodic_activation_seq`).
- **Linear Graphs & Rings**: Left/right border agents, sections and section-count potential (`lem_numberOfSectionsDoesNotIncrease`), one-way border movement (`lem_leftBordersOnlyMoveLeft`), equilibration of linear graphs (`prop_equlibrationOfPathStructuredPopulations`), and equilibration of ring networks (`prop_ring_equilibrates`, proved directly for all $n \in \mathbb{N}$ via border-movement and utility-comparison analysis).
- **Starlike & Sparse Trees**: Maximal non-branching branch decomposition, golden-branch overlap theorem, equilibration of starlike networks (`lem_starlike_branchingAgent`, `prop_starlike`), and the main equilibration theorem for sparse trees (`th_sparseThree`).
- **Formalization notes Repair**: In the Appendix of `arXiv:2306.03243v3`, Lemma `lem_SectionReduction_in_general_paths` literally asserts section-count non-increase on the *interior* $(2, \dots, m-1)$ of an admitted linear graph $(1, \dots, m)$ when endpoints $1$ and $m$ do not switch. As documented in `## Formalization Notes`, we formalize an explicit counterexample (`exists_counterexample_interior_sectionReduction`) showing that the interior section count can increase, and we prove the amended lemma (`lem_SectionReduction_in_general_paths`) on the full admitted linear graph $(1, \dots, m)$, matching the paper's proof and all downstream applications in Section 3.

## Module Map

- [`Papers/arxiv_2306_03243/`](Papers/arxiv_2306_03243/): Top-level module re-exporting all eight submodules.
- [`Papers/arxiv_2306_03243/Model.lean`](Papers/arxiv_2306_03243/Model.lean): Binary strategies, update rules, opponent-coordination payoffs, utilities, asynchronous dynamics, equilibrium/persistence/eventual-periodicity predicates, and `IsSparseTree` (over `SimpleGraph.IsBranchVertex` and `SimpleGraph.IsStarlike`).
- [`Papers/arxiv_2306_03243/CoreLemmas.lean`](Papers/arxiv_2306_03243/CoreLemmas.lean): Strategy-swap symmetry, graph-isomorphism transport, Appendix Lemma `lem_impossible`, and Lemma `lem_periodic_activation_seq`.
- [`Papers/arxiv_2306_03243/Sections.lean`](Papers/arxiv_2306_03243/Sections.lean): Border agents, sections, Figure 1 verification, `AdmitsLinearGraph`, Lemma `lem_numberOfSectionsDoesNotIncrease`, amended Lemma `lem_SectionReduction_in_general_paths`, and counterexample `exists_counterexample_interior_sectionReduction`.
- [`Papers/arxiv_2306_03243/LinearGraph.lean`](Papers/arxiv_2306_03243/LinearGraph.lean): Ordered left/right section borders $L_s(t), R_s(t)$, one-way border movement (`lem_leftBordersOnlyMoveLeft`), and linear-graph equilibration (`prop_equlibrationOfPathStructuredPopulations`).
- [`Papers/arxiv_2306_03243/Ring.lean`](Papers/arxiv_2306_03243/Ring.lean): Equilibration of ring networks `SimpleGraph.cycleGraph n` (`prop_ring_equilibrates`).
- [`Papers/arxiv_2306_03243/TreeStructure.lean`](Papers/arxiv_2306_03243/TreeStructure.lean): Finite tree leaf existence, maximal non-branching paths (`BranchPath`), golden-branch overlap theorem (`exists_branch_endpoint_not_mem_or_golden_branch`), and vertex coverage.
- [`Papers/arxiv_2306_03243/BranchPeriod.lean`](Papers/arxiv_2306_03243/BranchPeriod.lean): Periodic telescoping analysis for branch section counts, Case 1 and Case 2 endpoint bounds, and neighbor-freezing bounds for settling branching agents.
- [`Papers/arxiv_2306_03243/StarlikeAndSparseTree.lean`](Papers/arxiv_2306_03243/StarlikeAndSparseTree.lean): Lemma `lem_starlike_branchingAgent`, Proposition `prop_starlike`, main Theorem `th_sparseThree`, and non-vacuity checks (reusing `SimpleGraph.IsStarlike` and `SimpleGraph.IsTree.nonempty_iso_pathGraph_of_degree_le_two`).

## Paper-to-Lean Correspondence

All declarations live in `namespace Papers.arxiv_2306_03243`.

| Paper Reference (`main.tex`) | Lean Declaration(s) | Module | Notes |
|:--- |:--- |:--- |:--- |
| Section 2, strategies $\{\mathtt{A}, \mathtt{B}\}$ (`main.tex:133`) | `Strategy` | `Model.lean` | Two-element strategy type with involution `Strategy.other` |
| Section 2, Eq. `(1)` (`coordinationPayoffMatrix`, `main.tex:136-140`) & Remark 1 (`main.tex:168-172`) | `IsCoordinatingPayoff`, `IsCoordinatingPayoff.lt_diag`, `IsCoordinatingPayoff.lt_diag_other` | `Model.lean` | Opponent-coordination condition $\min\{R_i, P_i\} > \max\{T_i, S_i\}$ |
| Section 2, utility $u_i(\bm{x})$ (`main.tex:142-145`) | `utility`, `neighborStrategyCount` | `Model.lean` | Accumulated payoff over neighbors |
| Section 2, Eqs. `(2)`–`(3)` (`imitatorsUpdateRule`, `bestRespondersUpdateRule`, `main.tex:149-167`) | `UpdateRule`, `ImitatorPrefers`, `updateAgent` | `Model.lean` | Imitation and myopic best-response rules with tie-retention |
| Section 2, asynchronous dynamics & activation sequence (`main.tex:205-206`) | `step`, `trajectory` | `Model.lean` | Single-agent asynchronous update along $a : \mathbb{N} \to V$ |
| Section 2, equilibrium & persistence (`main.tex:207-218`) | `IsEquilibrium`, `Equilibrates`, `IsPersistent` | `Model.lean` | Finite-time equilibration under persistent activation sequences |
| Section 3, branching agent & sparse tree (`main.tex:231-234`) | `SimpleGraph.IsBranchVertex`, `IsSparseTree` | `PaperLib` (`DistanceSpectrum.Starlike`), `Model.lean` | Reuses `SimpleGraph.IsTree`, `SimpleGraph.IsBranchVertex`, and `SimpleGraph.dist` |
| Section 3, Theorem `th_sparseThree` (`main.tex:235-237, 640-663`) | `th_sparseThree` | `StarlikeAndSparseTree.lean` | Main theorem: every finite sparse tree equilibrates |
| Section 3.1, linear graph & Border agent (`main.tex:242-248`) | `IsRightBorder`, `IsLeftBorder`, `IsBorder` | `Sections.lean` | Left, right, and general border agents on `SimpleGraph.pathGraph n` |
| Section 3.1, Figure 1 (`fig:line1`, `main.tex:250-261`) | `fig1Profile`, `numSections_fig1Profile`, `not_isBorder_fig1Profile_three`, `isSection_fig1Profile_blocks`, `isBorder_fig1Profile_endpoints` | `Sections.lean` | Verification of the 8-agent, 5-section linear profile |
| Section 3.1, Section (`main.tex:262-266`) | `IsSection`, `numSections` | `Sections.lean` | Maximal consecutive same-strategy blocks and section count |
| Section 3.1, Lemma `lem_numberOfSectionsDoesNotIncrease` (`main.tex:269-287`) | `lem_numberOfSectionsDoesNotIncrease` | `Sections.lean` | Monotonicity of `numSections` on `SimpleGraph.pathGraph n` |
| Section 3.1, ordered borders $L_s(t), R_s(t)$ (`main.tex:295-296`) | `leftBorder`, `rightBorder` | `LinearGraph.lean` | Ascending enumeration of section borders |
| Section 3.1, Lemma `lem_leftBordersOnlyMoveLeft` (`main.tex:306-392`) | `lem_leftBordersOnlyMoveLeft`, `lem_rightBordersOnlyMoveRight` | `LinearGraph.lean` | One-way border movement once `numSections` stabilizes |
| Section 3.1, Proposition `prop_equlibrationOfPathStructuredPopulations` (`main.tex:398-416`) | `prop_equlibrationOfPathStructuredPopulations` | `LinearGraph.lean` | Finite-time equilibration of linear graphs |
| Section 3.2, Proposition (Rings) (`main.tex:418-432`) | `prop_ring_equilibrates` | `Ring.lean` | Finite-time equilibration of `SimpleGraph.cycleGraph n` for all $n \in \mathbb{N}$ |
| Section 3.3, starlike & branch (`main.tex:437-438`) | `SimpleGraph.IsStarlike`, `BranchPath`, `branchPath` | `PaperLib` (`DistanceSpectrum.Starlike`), `TreeStructure.lean` | Reuses `SimpleGraph.IsStarlike` and maximal non-branching paths |
| Section 3.3, Definition `def_eventuallyPeriodicActivationSequence` (`main.tex:452-461`) | `IsEventuallyPeriodic` | `Model.lean` | Eventual joint periodicity of activation sequence and state trajectory |
| Section 3.3, Lemma `lem_periodic_activation_seq` (`main.tex:462-464`) | `lem_periodic_activation_seq`, `exists_persistent_eventuallyPeriodic_after` | `CoreLemmas.lean` | Existence of a persistent eventually periodic non-equilibrating sequence |
| Section 3.3, Lemma `lem_starlike_branchingAgent` (`main.tex:496-502`) | `lem_starlike_branchingAgent` | `StarlikeAndSparseTree.lean` | Equilibration of starlike trees when the branching agent switches finitely often |
| Section 3.3, Proposition `prop_starlike` (`main.tex:510-628`) | `prop_starlike` | `StarlikeAndSparseTree.lean` | Finite-time equilibration of starlike networks |
| Section 3.4, golden branch (`main.tex:636, 650`) | `exists_branch_endpoint_not_mem_or_golden_branch` | `TreeStructure.lean` | Overlapping special branches between two branching agents |
| Appendix, Lemma `lem_impossible` (`main.tex:678-711`) | `lem_impossible` | `CoreLemmas.lean` | Impossibility of opposing switches for a degree-$2$ agent under non-decreasing neighbor utility |
| Appendix, admitted linear graph & Lemma `lem_SectionReduction_in_general_paths` (`main.tex:716-724`) | `AdmitsLinearGraph`, `lem_SectionReduction_in_general_paths`, `exists_counterexample_interior_sectionReduction` | `Sections.lean` | Repaired on full admitted linear graph $(1, \dots, m)$; see `## Formalization Notes` |
