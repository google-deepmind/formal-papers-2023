# Topological Games in Ramsey Spaces (`arXiv:2305.09611v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Julián C. Cano and Carlos A. Di Prisco, *"Topological games in Ramsey spaces"* (`arXiv:2305.09611v2`), built on `Mathlib` and `PaperLib` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external `megatheorem` axioms.

## Source & Attribution

- **Title**: *Topological games in Ramsey spaces*
- **Author(s)**: Julián C. Cano, Carlos A. Di Prisco
- **Copyright**: Copyright © 2023 Julián C. Cano, Carlos A. Di Prisco (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.09611 (`arXiv:2305.09611v2`); Annals of Pure and Applied Logic
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

This section records verified mathematical discrepancies found while formalizing Julián C. Cano and Carlos A. Di Prisco, *"Topological games in Ramsey spaces"* (`arXiv:2305.09611v2`, `Topological_games_in_Ramsey_spaces__final_version_.tex`).

### 1. Literal diagonalization and selectivity exclude the Ellentuck space $[\mathbb{N}]^\omega$

- **Location**: `Topological_games_in_Ramsey_spaces__final_version_.tex`, lines 346 and 965–977 (`arXiv:2305.09611v2`).
- **Source claim**:
  - Definition 5.3 (`Topological_games_in_Ramsey_spaces__final_version_.tex:965–967`) defines $D_\infty \in [a, B]$ to be a *diagonalization* of $\{D_n\}_{n \in \mathbb{N}} \subseteq [a, B]$ if $\emptyset \neq [b, D_\infty] \subseteq [b, D_{n_b}]$ for every $b \in \mathcal{AR} \restriction [a, D_\infty]$, where $n_b = \mathrm{depth}_B(b) - \mathrm{depth}_B(a)$.
  - Definition 5.4 (`Topological_games_in_Ramsey_spaces__final_version_.tex:971–973`) defines $(\mathcal{R}, \le, r)$ to be *selective* if every decreasing sequence $\{D_n\}_{n \in \mathbb{N}} \subseteq [a, B]$ admits a diagonalization $D_\infty \in [a, B]$.
  - The prose remark at `Topological_games_in_Ramsey_spaces__final_version_.tex:346` states that *"theorem \ref{KastanasTheorem} is just a particular case of our theorem \ref{Abstract-Kastanas-Theorem}"*, and `Topological_games_in_Ramsey_spaces__final_version_.tex:977` remarks that *"many well known examples of axiomatized topological Ramsey spaces are selective"*.
- **Note**:
  Under the literal condition $[b, D_\infty] \subseteq [b, D_{n_b}]$ for all $b \in \mathcal{AR} \restriction [a, D_\infty]$, taking $b = r_{d_0 + n}(D_\infty)$ (where $d_0 = \mathrm{depth}_B(a)$) gives $D_\infty \in [b, D_\infty] \subseteq [b, D_{n_b}]$ and hence $D_\infty \le D_{n_b}$. By strict finitization (**A.2(3)**), $d_0 + n = |b| \le \mathrm{depth}_B(b)$, so $n \le n_b$ and therefore $D_\infty \le D_n$ for every $n \in \mathbb{N}$. Thus any axiomatized topological Ramsey space with strict finitization containing a decreasing sequence $\{D_n\}_{n \in \mathbb{N}} \subseteq [a, B]$ with no common lower bound in $\mathcal{R}$ cannot be selective under Definition 5.3–5.4. In particular, in the Ellentuck space $[\mathbb{N}]^\omega$, the decreasing sequence $D_n = \{k \in \mathbb{N} \mid k \ge n\} \in [\emptyset, \mathbb{N}]$ has empty intersection and therefore no lower bound in $[\mathbb{N}]^\omega$.
- **Formalized disproof & non-vacuity** (standard Lean axioms only, in `Papers/arxiv_2305_09611/SelectiveSpaces.lean`):
  - `Papers.arxiv_2305_09611.isDiagonalization_le_all`: any diagonalization $D_\infty$ of an antitone sequence $\{D_n\}$ satisfies $D_\infty \le D_n$ for all $n$.
  - `Papers.arxiv_2305_09611.not_isSelective_of_antitone_no_lowerBound`: any space with strict finitization admitting an antitone sequence in some nonempty $[a, B]$ without a lower bound fails `IsSelective`.
  - `Papers.arxiv_2305_09611.not_isSelective_infSubNat`: $\neg\,\mathrm{IsSelective}\;\mathrm{InfSubNat}\;(\mathrm{Finset}\;\mathbb{N})$.
  - `Papers.arxiv_2305_09611.exists_selective_topologicalRamseySpace`: confirms that `IsSelective` together with `HasStrictFinitization` is nevertheless non-vacuous (witnessed by `boolTopologicalRamseySpace`).
- **Resolution in formalization**:
  1. Definitions 5.3–5.4, Lemma 5.5 (`game_lemma`), Proposition 5.6 (`strategy_II`), and Theorem 5.7 (`abstract_kastanas_theorem`) are all formalized verbatim as stated in the paper under `[IsSelective R AR]` and hold with zero modifications.
  2. To establish Theorem 2.5 (`KastanasTheorem`) on $[\mathbb{N}]^\omega$ without invoking the false specialization `IsSelective InfSubNat (Finset ℕ)`, `Papers/arxiv_2305_09611/SelectiveSpaces.lean` factors Proposition 5.6 and Theorem 5.7 through the Matet-style game lemma (`strategy_II_of_game_lemma`, `abstract_kastanas_of_game_lemma`), and `Papers/arxiv_2305_09611/KastanasEquivalence.lean` proves that game lemma unconditionally on `InfSubNat` (`game_lemma_infSubNat`) via direct diagonalization, establishes the exact strategy-preserving bijection between the classical and abstract Kastanas games (`isDeterminedKastanas_iff_abs`), and deduces `kastanas_theorem` unconditionally.

## Module Structure

- `Papers/arxiv_2305_09611/`: Root export module for the formalization.
- `Papers/arxiv_2305_09611/EllentuckSpace.lean`: Section 2 — Infinite Ramsey's theorem (`ramsey_theorem`), Ellentuck basic open sets (`paperBasicOpen`), Ramsey and Ramsey-null subsets (`IsPaperRamsey`, `IsPaperRamseyNull`), Ellentuck's theorem (`ellentuck_theorem_part1`, `ellentuck_theorem_part2`, `ellentuck_theorem_part3`), and the classical Kastanas game (`IsLegalKastanasRun`, `PlayerIHasWinningStrategyKastanas`, `PlayerIIHasWinningStrategyKastanas`, `IsDeterminedKastanas`).
- `Papers/arxiv_2305_09611/TopologicalRamseyMetric.lean`: Section 3 — Combinatorial structures (`CombinatorialStructure`), Ramsey/Ramsey-null subsets (`CombinatorialStructure.IsRamsey`, `CombinatorialStructure.IsRamseyNull`), Todorčević's topological Ramsey spaces (`CombinatorialStructure.IsTopologicalRamseySpace`), bridge from axiomatized topological Ramsey spaces (`isTopologicalRamseySpace_of_axiomatized`) and non-axiomatized witness (`exists_nonAxiomatized_todorcevicTopologicalRamseySpace`), explicit complete ultrametric $\rho(A, B) = 1 / 2^k$ (`trsDist`, `trsMetricSpace`, `isUltrametricDist_trs`, `completeSpace_trs`), approximation restriction (`approxRestrict`), spaces without isolated points (`HasNoIsolatedPoints`), Todorčević's axiom-of-choice construction of a non-Ramsey set (`exists_not_isCompletelyRamsey_of_noIsolatedPoints`), general fusion limit uniqueness (`fusion_limit_existsUnique`), and Todorčević's Abstract Ellentuck Theorem (`abstract_ellentuck_theorem_part1`, `abstract_ellentuck_theorem_part2`, `abstract_ellentuck_theorem_part3`).
- `Papers/arxiv_2305_09611/StrongRamseySpaces.lean`: Section 4 — Open slices $\langle b, B \rangle_m^A$ (`openSlice`), strong amalgamation and `StrongTopologicalRamseySpace` (including the constructor `mkTopologicalRamseySpaceOfStrongAmalg`, equivalence of **A.3*.1** with infinite one-step approximation images `strongAmalg_nonempty_iff_infinite_approxImage`, non-isolation `hasNoIsolatedPoints_of_strong`, and the canonical instance `instStrongTopologicalRamseySpaceInfSubNat`), accepting sets and Small Lemma (`small_lemma`), Abstract Matet Lemma (`abstract_matet_lemma`), and the alternative proof of the Abstract Ellentuck Theorem (`abstract_ellentuck_1`, `abstract_ellentuck_2`, `abstract_ellentuck_3`, `abstract_ellentuck_3_fin`).
- `Papers/arxiv_2305_09611/AbstractKastanasGame.lean`: Section 5.1 — The abstract Kastanas game $\mathcal{G}_{[a_0, B_0]}(\mathcal{X})$ (`IsLegalAbsRun`, `absOutcome`, `PlayerIHasWinningStrategyAbs`, `PlayerIIHasWinningStrategyAbs`, `IsDeterminedAbs`), fusion-limit identification of outcomes (`isGenFusionSeq_of_isLegalAbsRun`, `iInter_cyl_absOutcome`), and the characterization of Player I winning strategies (`strategy_I`).
- `Papers/arxiv_2305_09611/SelectiveSpaces.lean`: Section 5.2 — Diagonalizations (`IsDiagonalization`), selective axiomatized topological Ramsey spaces (`IsSelective`), non-vacuity witness (`exists_selective_topologicalRamseySpace`), Matet-style game lemma (`game_lemma`), Player II winning strategy characterization (`strategy_II`), the Abstract Kastanas Theorem (`abstract_kastanas_theorem`), and the counterexample showing that $[\mathbb{N}]^\omega$ fails literal selectivity (`isDiagonalization_le_all`, `not_isSelective_of_antitone_no_lowerBound`, `not_isSelective_infSubNat`).
- `Papers/arxiv_2305_09611/KastanasEquivalence.lean`: Unconditional Matet-style game lemma on `InfSubNat` (`game_lemma_infSubNat`), strategy-preserving equivalence between the classical and abstract Kastanas games (`playerIHasWinningStrategyKastanas_iff_abs`, `playerIIHasWinningStrategyKastanas_iff_abs`, `isDeterminedKastanas_iff_abs`), and Kastanas's theorem (`kastanas_theorem`, `kastanas_theorem_unrestricted`).

Reusable paper-independent theory in `PaperLib`:
- `PaperLib/SetTheory/TopologicalRamseySpace/StrictFinitization.lean`: Strict initial segments (`IsStrictInitSegAR`), direct approximation images (`approxImage`), the abstract Baire property (`HasAbstractBaire`), general fusion sequences (`IsGenFusionSeq` and `IsGenFusionSeq.limit`), Todorčević's strict finitization Axiom **A.2(3)** (`HasStrictFinitization` with canonical instance `instHasStrictFinitizationInfSubNat`), and three-way Abstract Ellentuck equivalences (`isRamseyNull_tfae`, `isCompletelyRamsey_tfae`, `abstractEllentuck_partition`).

## Scope & Key Results

Every compiled definition, lemma, proposition, theorem, and corollary in Sections 2–5 of `arXiv:2305.09611v2` (`Topological_games_in_Ramsey_spaces__final_version_.tex`) is formalized inside `namespace Papers.arxiv_2305_09611` on the canonical `Descriptive.TopologicalRamseySpace` and `Descriptive.InfSubNat` carriers:

| Source (`Topological_games_in_Ramsey_spaces__final_version_.tex`) | Formalized Declaration (`Papers.arxiv_2305_09611.*`) |
| --- | --- |
| Theorem 2.1 (`RamseyTheorem`, L262–264) | `ramsey_theorem` |
| Definition 2.2 (`RamseyProperty`, L272–274) | `IsPaperRamsey`, `IsPaperRamseyNull` |
| Theorem 2.3 (`EllentuckTheorem`, L282–303) | `ellentuck_theorem_part1`, `ellentuck_theorem_part2`, `ellentuck_theorem_part3` |
| Definition 2.4 (`KastanasGame`, L307–330) | `IsLegalKastanasRun`, `kastanasOutcome`, `PlayerIHasWinningStrategyKastanas`, `PlayerIIHasWinningStrategyKastanas`, `IsDeterminedKastanas` |
| Theorem 2.5 (`KastanasTheorem`, L334–342) | `kastanas_theorem`, `kastanas_theorem_unrestricted` |
| Section 3 metric & AC non-Ramsey set (L405, L480) | `trsMetricSpace`, `completeSpace_trs`, `exists_not_isCompletelyRamsey_of_noIsolatedPoints` |
| Definition 3.1 (`RamseySet`, L454–456) | `CombinatorialStructure.IsRamsey`, `CombinatorialStructure.IsRamseyNull`, `isRamsey_ofTopologicalRamseySpace_iff`, `isRamseyNull_ofTopologicalRamseySpace_iff` |
| Definition 3.2 (Todorčević topological Ramsey space, L464–466) | `CombinatorialStructure.IsTopologicalRamseySpace`, `isTopologicalRamseySpace_of_axiomatized`, `exists_nonAxiomatized_todorcevicTopologicalRamseySpace` |
| Definition 3.3 (Axiomatized topological Ramsey space, L474–476) | `Descriptive.TopologicalRamseySpace` + `HasStrictFinitization` |
| Definition 3.4 (`FusionSequence`, L488–499) | `IsGenFusionSeq`, `fusion_limit_existsUnique` |
| Theorem 3.5 (`Abstract-Ellentuck-Theorem`, L507–528) | `abstract_ellentuck_theorem_part1`, `abstract_ellentuck_theorem_part2`, `abstract_ellentuck_theorem_part3` |
| Definition 4.1 (`Strong-topological-Ramsey-space`, L568–570) | `StrongTopologicalRamseySpace`, `mkTopologicalRamseySpaceOfStrongAmalg`, `instStrongTopologicalRamseySpaceInfSubNat` |
| Lemma 4.2 (`Small-Lemma`, L593–595) | `small_lemma` |
| Lemma 4.3 (`Abstract-Matet-Lemma`, L603–605) | `abstract_matet_lemma` |
| Proposition 4.4 (`Abstract_Ellentuck_1`, L723–732) | `abstract_ellentuck_1` |
| Proposition 4.5 (`Abstract_Ellentuck_2`, L740–749) | `abstract_ellentuck_2` |
| Corollary 4.6 (`Abstract_Ellentuck_3`, L766–768) | `abstract_ellentuck_3`, `abstract_ellentuck_3_fin` |
| Definition 5.1 (`abstract-Kastanas-game`, L782–805) | `IsLegalAbsRun`, `absOutcome`, `PlayerIHasWinningStrategyAbs`, `PlayerIIHasWinningStrategyAbs`, `IsDeterminedAbs` |
| Proposition 5.2 (`strategy-I`, L821–823) | `strategy_I` |
| Definitions 5.3–5.4 (Selectivity, L965–973) | `IsDiagonalization`, `IsSelective`, `exists_selective_topologicalRamseySpace` |
| Lemma 5.5 (`game-lemma`, L985–987) | `game_lemma` (and `game_lemma_infSubNat`) |
| Proposition 5.6 (`strategy-II`, L1043–1045) | `strategy_II` (and `strategy_II_infSubNat`) |
| Theorem 5.7 (`Abstract-Kastanas-Theorem`, L1179–1187) | `abstract_kastanas_theorem` (and `abstract_kastanas_infSubNat`) |

### Note on Selectivity

Under the paper's literal Definitions 5.3–5.4 (`Topological_games_in_Ramsey_spaces__final_version_.tex:965–973`), every diagonalization $D_\infty$ of a decreasing sequence $\{D_n\}$ must satisfy $D_\infty \le D_n$ for all $n \in \mathbb{N}$ (`isDiagonalization_le_all`). Consequently, while `IsSelective` is non-vacuous (`exists_selective_topologicalRamseySpace`) and Lemma 5.5, Proposition 5.6, and Theorem 5.7 all hold as stated, the canonical Ellentuck space $[\mathbb{N}]^\omega$ is **not** selective under that literal definition (`not_isSelective_infSubNat`), so the unnumbered prose remark at `Topological_games_in_Ramsey_spaces__final_version_.tex:346` asserting that Theorem 2.5 is a direct specialization of Theorem 5.7 does not hold via `IsSelective InfSubNat (Finset ℕ)`. Theorem 2.5 (`kastanas_theorem`) is instead proved unconditionally via `game_lemma_infSubNat` and `isDeterminedKastanas_iff_abs`. See `## Formalization Notes` for full details.
