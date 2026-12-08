# Formalization of *The kernel-subdivision number of a digraph* (`arXiv:2312.16651v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

This directory contains a Lean 4 formalization of *The kernel-subdivision number of a digraph*
(`arXiv:2312.16651v1`, `main.tex`) under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and all declarations placed inside
`namespace Papers.arxiv_2312_16651`; note that six compiled claims in Sections 1.1 and 3 are
formally refuted under the paper's stated hypotheses (see `## Formalization Notes`), with all sound
definitions, intermediate lemmas, unconditional theorems, standing-hypothesis non-vacuity witnesses,
and sharp repairs formalized in full and zero conditional wrappers.

## Source & Attribution

- **Title**: *The kernel-subdivision number of a digraph*
- **Author(s)**: Teresa I. Hoekstra-Mendoza, Miguel E. Licona-Velázquez, Rocío Rojas-Monroy
- **Copyright**: Copyright © 2023 Teresa I. Hoekstra-Mendoza, Miguel E. Licona-Velázquez, Rocío Rojas-Monroy (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.16651 (`arXiv:2312.16651v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Notes

During formalization of `main.tex` (`arXiv:2312.16651v1`), the
following statement divergences were verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) together with non-vacuity witnesses and sharp repairs:

### Refuted Statements and Sharp Repairs

1. **Tournament Equality (`main.tex:495–497`, `arXiv:2312.16651v1`)**: The paper states
   $\kappa(T) = \sum_{i=1}^{\alpha(T)-1} i = \binom{\alpha(T)}{2}$ for every tournament $T$. While
   $\alpha(T) - 1 \le \kappa(T) \le \binom{\alpha(T)}{2}$ holds for every finite tournament and
   equality holds whenever $\alpha(T) \le 2$, equality can fail for $\alpha(T) \ge 3$: the 7-vertex
   Paley tournament `paleyTournament7` has absorption number $\alpha = 3$ and kernel-subdivision
   number $\kappa = 2 \ne \binom{3}{2} = 3$ (the proof at `main.tex:505` obtains $\kappa(T) > |\Lambda'|$
   rather than equality). Disproofs:
   `Papers.arxiv_2312_16651.not_forall_tournament_kernelSubdivisionNumber_eq_choose_two`,
   `Papers.arxiv_2312_16651.not_forall_tournament_kernelSubdivisionNumber_eq_sum`,
   `Papers.arxiv_2312_16651.paleyTournament7_kernelSubdivisionNumber_ne_choose_two`; non-vacuity:
   `Papers.arxiv_2312_16651.nonempty_finite_tournament_witness`; sharp bounds/evaluations:
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_le_choose_two_of_isTournament`,
   `Papers.arxiv_2312_16651.absorbentNumber_sub_one_le_kernelSubdivisionNumber_of_isTournament`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_eq_choose_two_of_absorbentNumber_le_two`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_paleyTournament7`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_fig5Tournament`.
2. **Triangular Grids Even-Row Statements (Proposition 1.4, `main.tex:639–641`, and Theorem 1.5,
   `main.tex:701–707`, `arXiv:2312.16651v1`)**: Proposition 1.4 states
   $\kappa(T(n, m)) = \lceil n/2 \rceil$ for $n > 1$ and $m \in \{2, 4\}$, and Theorem 1.5 states
   $\kappa(T(n, m)) = k + \lceil n/2 \rceil$ for $m = 4k$ or $m = 4k + 2$ ($k \ge 1, n > 1$). The
   odd-row formula $\kappa(T(n, 4k \pm 1)) = k$ holds unconditionally for all $k \ge 1, n > 1$
   (including $T(n, 3)$ and $T(n, 5)$). In the even-row cases, alternating vertices across adjacent
   rows reduces the subdivision cost below $\lceil n/2 \rceil$:
   - For $m = 2$, $\kappa(T(3, 2)) = 1 < \lceil 3/2 \rceil = 2$, $\kappa(T(6, 2)) = 2 < 3$, and
     $\kappa(T(7, 2)) = 3 < 4$, with lower bound $\lfloor (2n + 2) / 5 \rfloor \le \kappa(T(n, 2))$.
   - For $m = 4$, $\kappa(T(7, 4)) \le 3 < \lceil 7/2 \rceil = 4$, and in general
     $\kappa(T(n, 4k)) \le k - 1 + \lceil n/2 \rceil$ (e.g., $3 < 5$ at $k = 1, n = 7$).
   - For $m = 4k + 2$, $\kappa(T(n, 4k + 2)) \le k + \lfloor n/2 \rfloor$, giving
     $\kappa(T(3, 6)) \le 2 < 1 + \lceil 3/2 \rceil = 3$ at $k = 1, n = 3$.
   Disproofs: `Papers.arxiv_2312_16651.not_forall_triangularGrid_two_eq_ceil_half`,
   `Papers.arxiv_2312_16651.not_forall_triangularGrid_four_eq_ceil_half`,
   `Papers.arxiv_2312_16651.not_forall_triangularGrid_two_four_eq_ceil_half`,
   `Papers.arxiv_2312_16651.not_forall_triangularGrid_four_mul_eq`,
   `Papers.arxiv_2312_16651.not_forall_triangularGrid_four_mul_add_two_eq`; non-vacuity:
   `Papers.arxiv_2312_16651.triangularGrid_nonempty_isLoopless`; sharp results:
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_triangularGrid_four_mul_sub_one`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_triangularGrid_four_mul_add_one`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_triangularGrid_four_mul_add_two_le`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_triangularGrid_four_mul_le`,
   `Papers.arxiv_2312_16651.le_kernelSubdivisionNumber_triangularGrid_two`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_triangularGrid_two_examples`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_triangularGrid_two_four`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_triangularGrid_seven_four_le_three`.
3. **Pithaya Digraphs Theorem (`main.tex:727–729`, `arXiv:2312.16651v1`)**: The paper states
   $\kappa(G) = n$ for a $(p_1, \dots, p_{n-1})$-pithaya graph with $p_i > 2$ (written $n_i > 2$ at
   `main.tex:728`). Without the vertical $y$-arcs depicted in Figure 8 (`main.tex:740–811`), the
   literal arc display at `main.tex:720–725` defines an acyclic digraph `pithayaDisplayDigraph`
   with $\kappa = 0$. Including the vertical $y$-arcs $y_{2r}^i \to y_{2r \pm 1}^i$ of Figure 8
   (`pithayaDigraph`), selecting every third hub vertex yields the exact formula
   $\kappa(G) = \lfloor (n + 1) / 3 \rfloor$ for all $n \ge 2$ and $p_i \ge 2$ (giving $\kappa = 1 \ne 2$
   for the $(3)$-pithaya graph and $\kappa = 1 \ne 3$ for the $(4, 4)$-pithaya graph of Figure 8).
   Disproofs: `Papers.arxiv_2312_16651.not_forall_pithayaDisplayDigraph_kernelSubdivisionNumber_eq`,
   `Papers.arxiv_2312_16651.not_forall_pithayaDigraph_kernelSubdivisionNumber_eq`; non-vacuity:
   `Papers.arxiv_2312_16651.pithayaDigraph_nonempty_isLoopless`; exact formulas:
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_pithayaDisplayDigraph`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_pithayaDigraph`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_pithayaDigraph_three`,
   `Papers.arxiv_2312_16651.kernelSubdivisionNumber_pithayaDigraph_four_four`.
4. **Monochromatic Directed Cycles Theorem (Theorem 3.1, `main.tex:1197–1199`,
   `arXiv:2312.16651v1`)**: The paper states that every non-heterochromatic $m$-colored directed
   cycle $C_n$ admits an $H$-kernel (by monochromatic paths). If two non-consecutive arcs on an odd
   cycle share a color while consecutive arcs remain differently colored—e.g. $C_5$ with arc colors
   `(0, 1, 0, 1, 2)`—every monochromatic path has length $1$, so no $Kmp$ exists. The sharp
   characterization is `Even n ∨ ¬ IsProperlyColored Dc`. Disproofs:
   `Papers.arxiv_2312_16651.not_forall_directedCycle_hasHKernel_of_not_isHeterochromatic`,
   `Papers.arxiv_2312_16651.exists_counterexample_literal_thm_cn`; non-vacuity:
   `Papers.arxiv_2312_16651.nonempty_nonheterochromatic_directedCycle_witness`; sharp repair:
   `Papers.arxiv_2312_16651.hasHKernel_monochromatic_directedCycle_iff`,
   `Papers.arxiv_2312_16651.hasHKernel_monochromatic_directedCycle_of_not_isProperlyColored`.
5. **Unicyclic Digraphs Corollary (Corollary 3.1, `main.tex:1220–1222`,
   `arXiv:2312.16651v1`)**: The paper states that a digraph $D$ with a unique cycle admits a $Kmp$
   unless the cycle is directed, heterochromatic, of odd length, and every cycle vertex has
   out-degree $1$. An arc leaving the unique directed cycle to an external sink can prevent
   extending a $Kmp$ even when the cycle has a vertex of out-degree $\ne 1$ or is even and
   non-heterochromatic (`exists_counterexample_literal_uniciclo_outDegree_ne_one` on $5$ vertices
   and `exists_counterexample_literal_uniciclo_even_nonhetero` on $7$ vertices). Forbidding arcs
   leaving the unique directed cycle repairs the result. Disproofs:
   `Papers.arxiv_2312_16651.not_forall_uniciclo_of_outDegree_ne_one`,
   `Papers.arxiv_2312_16651.not_forall_uniciclo_of_even_nonhetero`,
   `Papers.arxiv_2312_16651.exists_counterexample_literal_uniciclo_outDegree_ne_one`,
   `Papers.arxiv_2312_16651.exists_counterexample_literal_uniciclo_even_nonhetero`; non-vacuity:
   `Papers.arxiv_2312_16651.nonempty_unique_directedCycle_witness`; sharp repairs:
   `Papers.arxiv_2312_16651.hasHKernel_monochromatic_of_unique_directedCycle`,
   `Papers.arxiv_2312_16651.hasHKernel_monochromatic_of_unique_directedCycle_of_outDegree_eq_one`.
6. **General Split-Root Product Bound (`main.tex:1381–1384`, `arXiv:2312.16651v1`)**: The paper
   states $\kappa^H(G) \le \sum_{i=1}^n \kappa^H(G_i)$ for a split-root product of a tree $T$ with
   $\{G_i\}_{i=1}^n$ (in the monochromatic regime $H = \Delta_C$). Attaching tree arcs to vertices
   of $G_i$ can obstruct all kernels of $G_i$ intersecting the attachment vertices: taking the
   oriented path $T = (0 \to 1 \to 2)$ at $v_0 = 1$ with the 5-vertex strongly connected loopless
   component `splitRootCounterComp` (which has $\kappa_{\mathrm{mono}} = \kappa^{\Delta_C} = 0$
   for every coloring) produces a 7-vertex split-root product with no ordinary kernel, so under a
   heterochromatic coloring $1 \le \kappa_{\mathrm{mono}}(D), \kappa^{\Delta_C}(D)$ while
   $\sum_i \kappa(G_i) = 0$. Disproofs:
   `Papers.arxiv_2312_16651.not_forall_splitRootProduct_hKernelSubdivisionNumber_le_sum`,
   `Papers.arxiv_2312_16651.not_forall_splitRootProduct_monochromaticSubdivisionNumber_le_sum`;
   non-vacuity: `Papers.arxiv_2312_16651.nonempty_splitRootProduct_rootedTree_witness`. Both the
   downstream cycle/theta Corollary (`main.tex:1395–1397`) and Figure 9 Example
   (`main.tex:1399–1401`) hold unconditionally and are proved directly via single-arc feedback sets
   (`hKernelSubdivisionNumber_le_of_splitRootProduct_isDirectedCycle_or_isThetaDigraph`,
   `figure9_hKernelSubdivisionNumber_le_four`).

Downstream results not formalized (depend on refuted Proposition 1.4): the general
even-row equality clauses $m = 4k$ and $m = 4k + 2$ of Theorem 1.5
(`main.tex:701–707`), which are themselves refuted above. No other downstream results are omitted:
the Tournament sharp bounds (`kernelSubdivisionNumber_le_choose_two_of_isTournament`,
`absorbentNumber_sub_one_le_kernelSubdivisionNumber_of_isTournament`), triangular-grid odd-row
branches ($m = 4k \pm 1$) and even-row upper/2-row lower bounds, Pithaya exact formula
(`kernelSubdivisionNumber_pithayaDigraph`), sharp $C_n$ characterization
(`hasHKernel_monochromatic_directedCycle_iff`), repaired unicyclic corollary
(`hasHKernel_monochromatic_of_unique_directedCycle`), theta-type Theorem (`main.tex:1240–1242`),
unconditional split-root cycle/theta Corollary (`main.tex:1395–1397`), and Figure 9 Example
(`main.tex:1399–1401`) are all formalized unconditionally.

### Repairable Boundary Conditions and Notation Clarifications

1. **Proposition 1.1 on $R_n$ (`main.tex:340–343`)**: States $\kappa(R_n) = 1$ for
   $n \in \mathbb{N}$. At $n = 0$, $R_0$ has only the arc $(y, x)$ and admits kernel $\{x\}$, so
   $\kappa(R_0) = 0$ (`Papers.arxiv_2312_16651.kernelSubdivisionNumber_digraphR_zero`), while
   $\kappa(R_n) = 1$ holds for all $n \ge 1$ (`Papers.arxiv_2312_16651.kernelSubdivisionNumber_digraphR`).
2. **Triangular grid index conventions (`main.tex:543–545`, `631`, `636`)**: Line 544 swaps
   row/column indices in $(x_i^j, x_{i-1}^{j+1})$ relative to Figures 6 and 7,
   and lines 631 and 636 similarly swap row/column indices in the witness sets $N$. `triangularGrid`
   follows the consistent alternating orientation drawn in Figures 6–7 (`main.tex:550–622, 656–698`).
3. **Pithaya arc display (`main.tex:719–728`)**: Line 724 swaps index superscripts/subscripts and
   omits a comma in $(y_j^i x_j^i)$, line 728 writes $n_i > 2$ for $p_i > 2$, and lines 720–725
   omit the vertical $y$-arcs of Figure 8 (`main.tex:740–811`); both versions are formalized in
   `pithayaDisplayDigraph` and `pithayaDigraph`.
4. **Full $H$-subdivision Theorem 2.1 and Remark 2.1
   (`main.tex:816–822`)**:
   - When $A(H) = \emptyset$ ($H = \bot$), subdividing arcs of $C_3$ cannot form an $H$-walk of
     length $2$ (`Papers.arxiv_2312_16651.exists_counterexample_no_admitsHKernelSubdivision_bot`).
     Requiring `∃ c₁ c₂, H.Adj c₁ c₂` yields `0 ≤ κ^H(D) ≤ |A(D)|`
     (`Papers.arxiv_2312_16651.hKernelSubdivisionNumber_le_arcCount_of_exists_adj`).
   - On infinite digraphs, bounding outgoing color sets $|\xi^+_D(v)| \le k$ only on $D$ rather
     than $S_H(D)$ allows $S_H(D)$ to lack an $H$-kernel
     (`Papers.arxiv_2312_16651.exists_counterexample_literal_fullHSubdivision`). Requiring the
     bound on $S_H(D)$ (as in Theorem 2.3) gives
     `Papers.arxiv_2312_16651.FullHSubdivision.hasHKernel`.
5. **Asymmetric-step Lemma 2.4 (`main.tex:910–946`)**: Item V (`main.tex:929`) writes
   $a_{\lambda+1} \not\to^H x$ instead of $a_{\lambda+2} \not\to^H x$ (compare `main.tex:987`,
   which proves $a_{\lambda+2} \not\to^H x$), and Item IX (`main.tex:943`) asserts
   $V(P) \cap V(W'_j) = \{x\}$ for $j = 1$ and $\emptyset$ for $j \ge 2$ without guarding
   $y = x$ ($y \in A(D)$): when $y \notin A(D)$, $y \in V(P) \cap V(W'_1)$ violates
   $V(P) \cap V(W'_1) = \{x\}$ and intermediate vertices of $(y, W_\lambda, x)$ along $P$ can
   reappear in $W_{\lambda+j}$ for $j \ge 2$ (as can non-maximal $\lambda$).
   `Papers.arxiv_2312_16651.exists_counterexample_literal_lemma5` exhibits a counterexample to
   literal Items V/IX, while
   `Papers.arxiv_2312_16651.PartialHSubdivision.exists_repaired_step_of_asym_seq` proves the
   repaired step statement with Item IX guarded by `y = .inr x`; Lemma 2.5
   (`Papers.arxiv_2312_16651.PartialHSubdivision.hasInfiniteOutwardPath_of_asym_seq`) and
   Proposition 2.1 (`Papers.arxiv_2312_16651.PartialHSubdivision.hasKernel_partialAuxDigraph`)
   proceed directly via `Papers.arxiv_2312_16651.PartialHSubdivision.finite_walk_mem_of_asym_seq`.
6. **Color closed neighborhood notation (`main.tex:1379`)**: Writes
   $N_c^-[A] = \bigcup_{a \in A} N_c^-[A]$ (intended: $\bigcup_{a \in A} N_c^-[a]$, and similarly
   for $N_c^+[A]$), formalized as `colorClosedInNeighborSetSet` and `colorClosedOutNeighborSetSet`.
7. **Split-root Corollary symbol mismatch (`main.tex:1395–1397`)**: Introduces the split-root
   product as $D$ and concludes $\kappa^H(G) \le n$ (intended: $\kappa^H(D) \le n$).

## Module Map

Root umbrella module: `Papers/arxiv_2312_16651/` (`Papers.arxiv_2312_16651`).

| Module | Scope (`main.tex`) | Key Highlights |
| :--- | :--- | :--- |
| `Defs.lean` | Intro (`150–167`), core carriers | Kernels on `PaperLib` `Digraph.IsKernelSet`/`IsAbsorbingSet`/`absorbingNumber`, `subdivideArcs`, Topp's theorem (`hasKernel_fullSubdivision`), `ekernelSubdivisionNumber`, `kernelSubdivisionNumber`, core structures |
| `KernelSubdivisionCost.lean` | Intro & Sec. 1 foundations | Variational cost formula (`kernelSubdivisionCost`, `kernelSubdivisionNumber_eq_min_cost`), isomorphism invariance, feedback-vertex-set bound |
| `CycleBounds.lean` | Intro & Sec. 1 (`169–489`) | $\kappa(C_n)$, planar odd-cycle subdivision, chordless-cycle upper bound $\kappa(D) \le \mathrm{cic}(D)$, $R_n$, $S_n$, `(m, n)` realization, Figure 4 (`example1_2Digraph`), terminal SCC superadditivity |
| `Tournaments.lean` | Sec. 1.1 (`492–538`) | Sharp tournament bounds, equality for $\alpha(T) \le 2$, `fig5Tournament`, `paleyTournament7` disproof |
| `TriangularGridOdd.lean` | Sec. 1.1 (`540–637`, `701–717`) | `triangularGrid`, $\kappa(T(n, 4k \pm 1)) = k$, $\kappa(T(n, 3)) = \kappa(T(n, 5)) = 1$, general even-row upper bounds |
| `TriangularGridTwo.lean` | Sec. 1.1 (`639–717`) | Lower bound $\lfloor (2n + 2) / 5 \rfloor \le \kappa(T(n, 2))$, exact small evaluations, disproofs of Proposition 1.4 and even-row `4k`, `4k+2` equalities |
| `PithayaDigraphs.lean` | Sec. 1.1 (`719–811`) | `pithayaDisplayDigraph` ($\kappa = 0$), `pithayaDigraph` ($\kappa = \lfloor (n + 1) / 3 \rfloor$), `(3)` and `(4,4)` examples, disproofs |
| `HColored.lean` | Intro (`179–227`), Sec. 2 (`830–851`), Sec. 3 | $H$-colored digraphs, $H$-walks, $H$-kernels, $R_H^G(D)$, $D_R$, $\kappa^H(D)$, monochromatic feedback-arc bound |
| `PartialSubdivisionWalks.lean` | Sec. 2 (`856–908`, `1020–1074`) | Rojas-Monroy–Villarreal-Valdés theorem, no-ray transfer, Flower lemma, ray assembly from asymmetric steps |
| `PartialSubdivision.lean` | Sec. 2 (`816–822`, `910–1191`) | Main existence & uniqueness of $H$-kernels in $R_H^G(D)$, repaired $\kappa^H(D) \le \|A(G)\|$ and full subdivision theorem, repaired step lemma |
| `PartialSubdivisionCounterexamples.lean` | Sec. 2 (`816–822`, `910–946`) | Boundary counterexamples for $A(H) = \emptyset$, outgoing colors on $D$ vs. $S_H(D)$, and literal Lemma 2.4 Items V/IX |
| `MonochromaticCycles.lean` | Sec. 3 (`1194–1218`) | `IsHeterochromatic`, `IsProperlyColored`, sharp $C_n$ characterization, disproof of literal Theorem 3.1 |
| `MonochromaticUnicyclic.lean` | Sec. 3 (`1220–1222`) | Repaired unicyclic theorem (`hasHKernel_monochromatic_of_unique_directedCycle`) and two counterexamples to literal Corollary 3.1 |
| `ThetaDigraphs.lean` | Sec. 3 (`1236–1299`) | `IsThetaDigraph`, $\kappa^H(G) \le 1$ (`hKernelSubdivisionNumber_le_one_of_isThetaDigraph`), `thetaExample7` |
| `SplitRootProduct.lean` | Sec. 3 (`1301–1397`) | `splitRootDigraph`, `IsSplitRootProduct`, color neighborhoods, disproof of `main.tex:1381–1384`, unconditional cycle/theta corollary (`main.tex:1395–1397`) |
| `Figure9.lean` | Sec. 3 (`1305–1377`, `1399–1401`) | Explicit 29-vertex Figure 9 isomorphism `isSplitRootProduct_figure9Digraph` and bound $\kappa^{\Delta_C}(D) \le 4$ |

## Verification

Verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero
`sorry`s across `Papers.arxiv_2312_16651`. For compiled-source discrepancies and formal disproofs,
see `## Formalization Notes` above.
