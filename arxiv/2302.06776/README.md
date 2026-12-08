# Minimum-link $C$-Oriented Paths Visiting a Sequence of Regions in the Plane (`arXiv:2302.06776`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of all definitions, claims, lemmas, algorithms, and theorems from *"Minimum-link $C$-Oriented Paths Visiting a Sequence of Regions in the Plane"* by Kerem Geva, Matthew J. Katz, Joseph S. B. Mitchell, and Eli Packer (`arXiv:2302.06776`).

All declarations live in `namespace Papers.arxiv_2302_06776`, reuse `EuclideanSpace ℝ (Fin 2)` and `segment ℝ` from `Mathlib` together with `Cslib.Algorithms.Lean.TimeM` for running-time accounting, and compile with zero `sorry` under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Minimum-link $C$-Oriented Paths Visiting a Sequence of Regions in the Plane*
- **Author(s)**: Kerem Geva, Matthew J. Katz, Joseph S. B. Mitchell, Eli Packer
- **Copyright**: Copyright © 2023 Kerem Geva, Matthew J. Katz, Joseph S. B. Mitchell, Eli Packer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.06776 (`arXiv:2302.06776v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

- `Papers/arxiv_2302_06776/` — Top-level module re-exporting all submodules.
- `Papers/arxiv_2302_06776/Orientations.lean` — Planar linear algebra (`Plane`, `det2`, `dot2`, Cramer's rule) and clockwise-ordered symmetric spanning orientation sets (`OrientationSet`, `cwDir`, `cwNext`, `cwPrev`, `phi`).
- `Papers/arxiv_2302_06776/Defs.lean` — $C$-oriented segments (`OrientedSegment`), sub-intervals (`SubInterval`), rays/lines, `PT`, `psi`, `deltaRegion`, $C$-oriented paths (`COrientedPath`), tours (`IsTour`, `IsMinLinkTour`, `AllLinksPos`), and `ProblemInstance` with `minLinkDist`, `reachableSet`, `IMax`, `IPlusMax`, and `deltaSet`.
- `Papers/arxiv_2302_06776/PathSurgery.lean` — Path appending/concatenation (`appendLinks`, `concat`), prefix/suffix splitting (`takePos`, `dropPos`), zero-length link simplification (`simplify`), and single-link segment steps (`segStepPath`).
- `Papers/arxiv_2302_06776/Prelims.lean` — Existence of minimum-link tours, Claims 1, 2, 5, and Lemmas 3.1, 3.2.
- `Papers/arxiv_2302_06776/IntervalOps.lean` — Sorted pairwise-disjoint `IntervalList`, linear-time coalescing/merging (`coalesceSortedM`, `mergeSortedM`), unimodal interval extraction (`unimodalToIntervalListM`), and interval-count bounds from convex complements and internal hits.
- `Papers/arxiv_2302_06776/Intersections.lean` — Exact `PT`, `ψ`, and `Δ` segment intersections (`ptIntersect`, `psiIntersect`, `deltaIntersectM`) and linear-time `TimeM` mappings (`mapPtListM`, `mapPsiListM`, `deltaIntersectM`).
- `Papers/arxiv_2302_06776/Geometry.lean` — Convexity of `PT`/`ψ` and of `Δᶜ`, Lemmas 4.1 & 4.2, and Claims 3 & 4.
- `Papers/arxiv_2302_06776/StageI.lean` — Stage I (`stepStageIM`, `runStageIM`) in `Cslib.Algorithms.Lean.TimeM`.
- `Papers/arxiv_2302_06776/StageIProof.lean` — Layer invariant `StageILayerInv`, Claim 6 (`claim6_interval_count_bounds`), and the $O(|C|^2 (n+1)^2)$ Stage I running-time bound (`runStageIM_time_le`).
- `Papers/arxiv_2302_06776/StageIExact.lean` — Exact Stage I link-distance recovery (`runStageIM_dist_eq`) via Claim 1 prefix tracking and Lemma 4.1 strict turnback shortening.
- `Papers/arxiv_2302_06776/StageIIScans.lean` — Path head-direction helpers, `O(1)` 1–4 link builders (`mkPath1`–`mkPath4`, `mkPath3OfDelta`, `mkPath3OfNonAdj`, `mkPath4OfClaim5`), and Stage II `TimeM` scanning primitives.
- `Papers/arxiv_2302_06776/StageII.lean` — Stage II / Algorithm 1 (`recoveryStepM`, `runStageIIM`), the $O(|C| (n+1)^2)$ Stage II time bound (`runStageIIM_spec`), complete two-stage algorithm (`computeMinLinkTourM`), and the $O(|C|^2 n^2)$ Main Theorem (`main_theorem_minLink_tour_algorithm`, `main_theorem_minLink_tour_algorithm_pos`).
- `Papers/arxiv_2302_06776/Witnesses.lean` — Concrete 4- and 8-orientation witnesses (`axisOrientationSet`, `octagonalOrientationSet`, `witnessInstanceOct2_main_theorem`) and compiling witnesses for the two items in `## Formalization Notes`.

## Source-to-Lean Theorem Mapping

| Source item (`main.tex`) | Lean declaration(s) | Notes |
| :--- | :--- | :--- |
| Symmetric orientation set $C$ & clockwise order (`main.tex:107, 132`) | `Papers.arxiv_2302_06776.OrientationSet`, `.cwDir`, `.cwNext`, `.cwPrev`, `.phi`, `.four_le_card` | Canonical `EuclideanSpace ℝ (Fin 2)` unit vectors |
| $C$-oriented segments, tours, $l(e_i)$, $I(e_i, c_j)$, $I^+(e_i, c_j)$, $PT$, $\psi$, $\delta(b)$ (`main.tex:110–141`) | `Papers.arxiv_2302_06776.OrientedSegment`, `COrientedPath`, `COrientedPath.IsTour`, `COrientedPath.IsMinLinkTour`, `ProblemInstance`, `.minLinkDist`, `.reachableSet`, `.IMax`, `.IPlusMax`, `PT`, `psi`, `deltaRegion`, `ProblemInstance.deltaSet` | `SubInterval.toSet_eq_segment` connects to Mathlib `segment ℝ` |
| Claim 1 (, `main.tex:147–150`) | `Papers.arxiv_2302_06776.ProblemInstance.claim1_exists_minLinkTour_prefix_le`, `.exists_minLinkTour_all_prefixes_le` | Simultaneous bound for all $1 \le i \le n$ |
| Claim 2 (, `main.tex:153–156`) | `Papers.arxiv_2302_06776.ProblemInstance.claim2_minLinkDist_bounds` | Proved for all $1 \le i \le n + 1$ |
| Stage I algorithm (`main.tex:164–188`) | `Papers.arxiv_2302_06776.stepStageIM`, `runStageIM`, `runStageIM_dist_eq`, `runStageIM_time_le` | Exact link distances and $O(\lvert C\rvert^2 (n+1)^2)$ ticks; see Note 1 |
| Redundant vertex simplification (`main.tex:199`) | `Papers.arxiv_2302_06776.COrientedPath.simplify`, `COrientedPath.exists_posLen_tour_of_tour` | Yields `AllLinksPos` without increasing length |
| Lemma 3.1 (, `main.tex:207–210`) | `Papers.arxiv_2302_06776.ProblemInstance.lemma3_1_reachable_turn` | Zero-length turn inclusion |
| Lemma 3.2 (, `main.tex:218–221`) | `Papers.arxiv_2302_06776.lemma3_2_pt_disjoint`, `ProblemInstance.lemma3_2` | Opposite pass-through slabs are disjoint on $e_{i+1}$ |
| Claim 3 (, `main.tex:230–233, 762–780`) | `Papers.arxiv_2302_06776.claim3_master_internal_hit`, `claim3_intervalList_bound` | $\le \max\{\lvert I(e_i,\overline{c_j})\rvert, \lvert I^+(e_i,c_j)\rvert\} + 2$ |
| Lemma 4.1 (, `main.tex:426–429`) | `Papers.arxiv_2302_06776.lemma4_1_opp_first_turn_dichotomy`, `ProblemInstance.lemma4_1_opp_first_turn_redundant` | Shortening or containment in $\psi(I^+(e_i,\overline{c_a}), c_j)$ |
| Lemma 4.2 (, `main.tex:479–482`) | `Papers.arxiv_2302_06776.lemma4_2_two_turn_covers_plane`, `ProblemInstance.lemma4_2` | Full-plane 2-turn coverage for $c_j \notin \{c_{a-1}, c_a, c_{a+1}\}$ |
| Claim 4 (, `main.tex:541–544`) | `Papers.arxiv_2302_06776.claim4_intervalList_bound` | $\le \lvert I^+(e_i,\overline{c_j})\rvert + 2$ |
| Claim 5 (, `main.tex:555–558`) | `Papers.arxiv_2302_06776.ProblemInstance.claim5_exists_path_len_add_three` | Every $q \in e_{i+1}$ reachable in $l(e_i) + 3$ links ending in $c_j$ |
| Claim 6 (, `main.tex:565–568`) | `Papers.arxiv_2302_06776.claim6_interval_count_bounds` | $\lvert I(e_i,c_j)\rvert \le 2i + 1$ and $\lvert I^+(e_i,c_j)\rvert \le 2i + 1$ |
| Running time analysis (`main.tex:596–605`) | `Papers.arxiv_2302_06776.runStageIM_time_le`, `runStageIIM_spec` | Stage I in $O(\lvert C\rvert^2 (n+1)^2)$, Stage II in $O(\lvert C\rvert (n+1)^2)$ |
| Main Theorem (`main.tex:607–609`) | `Papers.arxiv_2302_06776.computeMinLinkTourM`, `main_theorem_minLink_tour_algorithm`, `main_theorem_minLink_tour_algorithm_pos` | Minimum-link `AllLinksPos` tour in $O(\lvert C\rvert^2 n^2)$ ticks |
| Algorithm 1 / Stage II (, `main.tex:699–759`) | `Papers.arxiv_2302_06776.recoveryStepM`, `recoveryStepM_spec`, `runStageIIM`, `runStageIIM_spec` | Exact subpath recovery in $O(\lvert C\rvert (i+1))$ per step; see Note 2 |

## Formalization Notes

During formalization of `arXiv:2302.06776`, two minor boundary-condition discrepancies in the pseudocode specifications of Stage I and Algorithm 1 were identified, witnessed concretely on valid instances in `Papers/arxiv_2302_06776/Witnesses.lean`, and repaired while preserving the paper's exact asymptotic bounds and main theorem:

1. **Stage I base distance at $e_0$ (`main.tex:179`, `arXiv:2302.06776`)**:
   In `main.tex:179`, Stage I initializes $l(e_0) = 0$ while inserting $e_0 = \{s\}$ into $I(e_0, c_j)$ for every $c_j \in C$ with label $l_a = 0$. Because a $+0$-interval from $I(e_0, c_j)$ already consumes one link in orientation $c_j$ (and a $+1$-interval consumes two links, turning from $c_a$ to $c_j$), propagating labels from $l(e_0) = 0$ shifts every computed distance $l(e_i)$ ($i \ge 1$) down by $1$ (recording turn counts instead of link counts).
   - **Witness**: `Papers.arxiv_2302_06776.witness_stageI_zero_init_off_by_one` (`Witnesses.lean`) constructs the 4-orientation instance `axisInitInstance` ($s = (0,0)$, $e_1 = \{1\} \times [1, 2]$, $t = (2,0)$), proves `axisInitInstance.minLinkDist 1 = 2`, and proves that running `stepStageIM` from a `dist = 0` base layer at $e_0$ produces `dist = 1 ≠ 2`.
   - **Repair**: Initializing the directional layer state at $e_0$ with base distance `1` (`initLayer0`, representing a zero-length initial link in orientation $c_j$) makes `runStageIM` recover the exact link distance `((runStageIM inst).ret ⟨m, _⟩).dist = inst.minLinkDist m` for all $1 \le m \le n + 1$ (`runStageIM_dist_eq`), while `ProblemInstance.minLinkDist 0 = 0` still satisfies Claim 2 verbatim.

2. **Algorithm 1 $+1$-case backward ray test (`main.tex:712–715`, `arXiv:2302.06776`)**:
   In the $l_a = l(e_{i-1}) + 1$ branch of Algorithm 1 (, `main.tex:711–716`), the pseudocode tests whether $Ray(p, \overline{c_a}) \cap e_{i-1} \neq \emptyset$, sets $p' \gets Ray(p, \overline{c_a}) \cap e_{i-1}$, and looks up the interval $b \in I^+(e_{i-1}, c_a)$ containing $p'$. When $p$ is reached via a single turn from $I(e_{i-1}, c_b)$ ($c_b \neq c_a$), the backward ray $Ray(p, \overline{c_a})$ can intersect $e_{i-1}$ solely outside $I^+(e_{i-1}, c_a)$, causing the `if` branch to trigger even though no $b \in I^+(e_{i-1}, c_a)$ contains $p'$.
   - **Witness**: `Papers.arxiv_2302_06776.witness_alg1_ray_hits_outside_IPlus` (`Witnesses.lean`) constructs the 8-orientation 2-segment instance `witnessInstanceOct2` ($s = (0,0)$, $e_1 = \{0\} \times [1, 2]$, $e_2 = \{(3u/5, 3 + 4u/5) \mid u \in [0, 1]\}$, $t = (-1, 17/5)$), proves $l(e_2) = 1$ and $t \in \mathrm{reachableSet}(e_3, 2, (-1, 0))$, proves $Ray(t, (1, 0)) \cap e_2 = \{(3/10, 17/5)\} \neq \emptyset$, and proves that $Ray(t, (1, 0))$ is completely disjoint from $I^+(e_2, (-1, 0))$.
   - **Repair**: In `recoveryStepM` (`StageII.lean`), the $\Delta d = 1$ branch tests `Ray(p, -c_a)` directly against the intervals of `I^+(e_{i-1}, c_a)` (`findPtInListM`) before falling through to the $\psi$-scan over `I(e_{i-1}) \setminus I(e_{i-1}, c_a)`. This preserves the exact $O(\lvert I(e_{i-1})\rvert + \lvert I^+(e_{i-1})\rvert) = O(\lvert C\rvert \cdot i)$ step time (`recoveryStepM_spec`) and guarantees exact minimum-link tour recovery (`runStageIIM_spec`).
