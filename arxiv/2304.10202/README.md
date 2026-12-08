# Bounds on Maximum Weight Directed Cut (`arXiv:2304.10202`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of all definitions, constructions, lemmas, propositions, theorems,
corollaries, and exact small-order extremal constructions from the compiled text (`main.tex`, lines
`1–1430` up to `\end{document}`, excluding post-`\end{document}` lines `1431–1493`) of Jiangdong
Ai, Stefanie Gerke, Gregory Gutin, Anders Yeo, and Yacong Zhou, *Bounds on Maximum Weight Directed
Cut* (`arXiv:2304.10202`).

Every theorem is proved **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`)
with zero `sorry`s and zero external axiomatized megatheorems (including full proofs of Bondy's 1976
chromatic-circumference theorem and the Gallai–Hasse–Roy–Vitaver theorem). Two statement
discrepancies in the preprint—non-monotonicity of $h_\omega(w)$ and the $|V| \ge 2$ boundary in
Bondy's theorem—are formally disproved and repaired in full; see `## Formalization Notes`.

## Formalization Notes

The notes below record statement discrepancies encountered while formalizing Jiangdong Ai, Stefanie
Gerke, Gregory Gutin, Anders Yeo, and Yacong Zhou, *Bounds on Maximum Weight Directed Cut*
(`arXiv:2304.10202`, compiled source `main.tex`, lines `1–1430`),
together with explicit counterexample theorems proved under standard Lean axioms and adjusted formulations.

1. **Non-monotonicity of $h_\omega(w)$** (`main.tex:211, 642`, `arXiv:2304.10202`)
   - **Compiled claim**: In Section 1 (`main.tex:211`) and the deduction of Corollary 3.2
     (`main.tex:642`), the paper appeals to "monotonicity of $h_\omega(w)$" to obtain
     $h_\omega(w) = w / 4 + O(w^{3/4})$ from Theorem 3.1 ($h_\mu(m) = m / 4 + O(m^{3/4})$).
   - **Discrepancy & counterexample**: The function $h_\omega$ is not non-decreasing on
     $[1, \infty)$. Every acyclic digraph $D \in \mathcal{D}_\omega(3/2)$ has all arc weights at
     least $1$ and total weight $3/2$, so $D$ contains a single arc of weight $3/2$ and satisfies
     $\mathrm{mac}(D) = 3/2$; hence $h_\omega(3/2) = 3/2$. On the other hand, the directed path
     $0 \to 1 \to 2$ with unit arc weights belongs to $\mathcal{D}_\omega(2)$ and has maximum
     dicut weight $1$, giving $h_\omega(2) \le 1 < 3/2$.
   - **Lean witnesses** (`Papers/arxiv_2304_10202/AcyclicMultigraph.lean`, standard Lean axioms):
     - `Papers.arxiv_2304_10202.hOmega_three_halves`: `hOmega (3 / 2 : ℝ) = 3 / 2`.
     - `Papers.arxiv_2304_10202.hOmega_two_le_one`: `hOmega 2 ≤ 1`.
     - `Papers.arxiv_2304_10202.not_monotoneOn_hOmega`: `¬ MonotoneOn hOmega (Set.Ici (1 : ℝ))`.
   - **Formalization**: Rather than monotonicity of $h_\omega(w)$ itself, the normalized ratio
     $w \mapsto h_\omega(w) / w$ is non-increasing on $[1, \infty)$ by uniform arc-weight scaling:
     given $1 \le w_1 \le w_2$, scaling every weight of a member of $\mathcal{D}_\omega(w_1)$ by
     $w_2 / w_1 \ge 1$ stays inside $\mathcal{D}_\omega(w_2)$ and scales $\mathrm{mac}$ by
     $w_2 / w_1$, yielding $h_\omega(w_2)/w_2 \le h_\omega(w_1)/w_1$
     (`Papers.arxiv_2304_10202.hOmega_div_antitone`). Applying this at $w_1 = \lfloor w \rfloor$
     and $w_2 = w$ together with $h_\omega(\lfloor w \rfloor) \le h_\mu(\lfloor w \rfloor)$
     (`hOmega_nat_le_hMu`) and Theorem 3.1 (`hMu_le_quarter_add_rpow`) proves Corollary 3.2
     (`Papers.arxiv_2304_10202.hOmega_le_quarter_add_rpow`) cleanly.

2. **Singleton boundary in Bondy's theorem** (, `main.tex:999–1001`,
   `arXiv:2304.10202`)
   - **Compiled claim**: Theorem 5.1 (, citing Bondy 1976) states without vertex
     count restriction: "For all strong digraphs $D$ we have $\chi(D) \le \circ(D)$."
   - **Discrepancy & counterexample**: Under the standard digraph terminology of Bang-Jensen and
     Gutin (`\cite{BJG09}`, `main.tex:223`), a digraph on $1$ vertex with no arcs is loopless and
     vacuously strongly connected. Its underlying simple graph has chromatic number $\chi(D) = 1$,
     whereas $D$ has no directed cycles and hence circumference $\mathrm{circ}(D) = 0$, violating
     $\chi(D) \le \mathrm{circ}(D)$. (Finiteness and looplessness are also standard standing
     hypotheses: infinite strong digraphs need not be finitely colorable, and self-loops alter
     cycle counts without contributing to the underlying simple graph.)
   - **Lean witnesses** (standard Lean axioms):
     - `Papers.arxiv_2304_10202.bondy_singleton_counterexample` in
       `Papers/arxiv_2304_10202/BoundedCircumference.lean`.
     - `Digraph.not_colorable_toSimpleGraphInclusive_circumference_bot_fin_one` in
       `PaperLib/Combinatorics/Digraph/Circumference.lean`.
   - **Formalization**: Adding the nontriviality hypothesis $|V| \ge 2$ (`[Nontrivial V]`, alongside
     `[Finite V]` and `D.IsLoopless`) restores Bondy's theorem
     (`Papers.arxiv_2304_10202.colorable_toSimpleGraphInclusive_circumference_of_isStronglyConnected`
     and `Papers.arxiv_2304_10202.chromaticNumber_le_circumference_of_isStronglyConnected`). All
     downstream results in Section 5 (`mac_ge_of_acyclicPowerBound`, `mac_ge_rpow_of_circumference_le`,
     and `exists_pos_mac_ge_of_circumference_le`) hold without loss of generality because any
     singleton strong component contains no intra-component arcs in $A_s$, so Bondy's inequality
     is needed only on strong components with at least two vertices.

## Source & Attribution

- **Title**: *Bounds on Maximum Weight Directed Cut*
- **Author(s)**: Jiangdong Ai, Stefanie Gerke, Gregory Gutin, Anders Yeo, Yacong Zhou
- **Copyright**: Copyright © 2024 Jiangdong Ai, Stefanie Gerke, Gregory Gutin, Anders Yeo, Yacong Zhou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.10202 (`arXiv:2304.10202v1`); DOI: https://doi.org/10.1137/23m1567394; SIAM Journal on Discrete Mathematics (Rank #105)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Architecture

| Module | Contents & Scope |
|:--- |:--- |
| [Papers/arxiv_2304_10202/](Papers/arxiv_2304_10202/) | Top-level umbrella re-exporting all seven paper modules |
| [PaperLib/Combinatorics/Digraph/Circumference.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Combinatorics/Digraph/Circumference.lean) | Digraph circumference (`Digraph.circumference`), full basic API, Bondy's 1976 chromatic-circumference theorem, orientation corollaries, and tightness/necessity witnesses |
| [Defs.lean](Papers/arxiv_2304_10202/Defs.lean) | Canonical definitions on `Digraph`, `SimpleGraph`, and `Quiver`: arc-weight predicates (`IsNonnegArcWeight`, `IsGeOneArcWeight`, `InWeightClassOmega`), `totalWeight`, `imbalance`, `rPlus`, `dicutWeight`, `mac`, `minDicutWeight`, `underlyingWeight`, `graphCutWeight`, `macGraph`, `theta`, `lFun`, `fTheta`, `MultiplicityQuiver`, `hMu`, `hOmega`, `maxPathOrder`, `cNu`, `nStar`, `kTwo` |
| [BasicBounds.lean](Papers/arxiv_2304_10202/BasicBounds.lean) | Section 1 Eqs. (1)–(2) and Section 2.1: Theorem 2.1(a)–(d), strong-digraph balanced weight construction, Proposition 2.2 with regular-tournament $T_k$ tightness, Theorem 2.3 (Gallai–Hasse–Roy–Vitaver), Theorem 2.4 with $T_k$ tightness, class $\mathcal{B}(D)$, Lemma 2.5, and Corollary 2.6 |
| [ThetaBounds.lean](Papers/arxiv_2304_10202/ThetaBounds.lean) | Section 2.2: Lemma 2.7 (`lFun_theta_mul_totalWeight_le_mac`), Lemma 2.8 (`quadCutFun` maximization), Theorem 2.9 (two-tournament sharpness family), Definition 2.10, and Theorem 2.11 (`fTheta_eq_lFun`, continuity on $[0, 1]$) |
| [SmallPathExact.lean](Papers/arxiv_2304_10202/SmallPathExact.lean) | Appendix: source-peeling contraction to strict order digraphs, dicut-table lower bounds for $2 \le \nu \le 8$, Figure 2 tightness witnesses (`tightDigraphTwo`..`tightDigraphEight`), and Appendix Theorem A (`cNu_two`..`cNu_eight`, `theorem_A_exact_cNu`) |
| [AcyclicMultigraph.lean](Papers/arxiv_2304_10202/AcyclicMultigraph.lean) | Section 1 weight normalization & Section 3 upper bounds: Theorem 3.1 (`exists_acyclic_multigraph_mac_le`, `hMu_le_quarter_add_rpow`), $h_\omega(m) \le h_\mu(m)$ (`hOmega_nat_le_hMu`), normalized ratio antitonicity (`hOmega_div_antitone`), Corollary 3.2 (`hOmega_le_quarter_add_rpow`), and non-monotonicity disproof (`hOmega_three_halves`, `hOmega_two_le_one`, `not_monotoneOn_hOmega`) |
| [BoundedCircumference.lean](Papers/arxiv_2304_10202/BoundedCircumference.lean) | Section 5: Theorem 5.1 (Bondy's theorem + `Fin 1` singleton counterexample), intra-/inter-SCC decomposition (`strongCompSubdigraph`, `acyclicPartSubdigraph`), Theorem 5.2 (`mac_ge_of_acyclicPowerBound`), Corollary 5.3 (`mac_ge_rpow_of_circumference_le`), and `exists_pos_mac_ge_of_acyclicPowerBound_rpow` |
| [BoundedPathLength.lean](Papers/arxiv_2304_10202/BoundedPathLength.lean) | Section 4 & Theorem 3.3: $c_\nu$ boundedness and antitonicity ($\nu \ge 2$), unboundedness witness at $\nu = 1$, Theorem 4.2 (`cNu_le_upperBr`), Theorem 4.3 (`claimA_nat_ineq`, `claimB_rpow_le_nStar`, `claimC_exists_cut_ge`, `cNu_nStar_ge`), Theorem 4.4 (`cNu_ge_kTwo`, `mac_ge_kTwo_of_maxPathOrder_eq`), Theorem 3.3 (`mac_ge_of_inWeightClassOmega_isAcyclic`, `hOmega_ge_quarter_add_rpow`), and the bounded-circumference $w(D)^{0.6}$ theorem (`exists_pos_mac_ge_of_circumference_le`) |

## Source Correspondence

| Source Reference | Lines (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2304_10202.*`) |
|:--- |:--- |:--- |
| Section 1, Eqs. (1)–(2) | 58–95, 203–224 | `rPlus`, `dicutWeight`, `mac`, `sum_imbalance_eq_dicutWeight_sub`, `sum_imbalance_le_mac`, `rPlus_le_mac`, `exists_inWeightClassOmega_scale_of_isAcyclic` |
| Theorem 2.1 & remark | 236–276 | `rPlus_add_minDicutWeight_le_mac`, `mac_bounds_underlying`, `mac_bounds_underlying_refined`, `mac_ge_of_chromaticNumber_{even,odd}`, `exists_balanced_pos_weight_of_isStronglyConnected` |
| Proposition 2.2 & $T_k$ tightness | 278–291 | `isSubgraphDegenerate_toSimpleGraphInclusive_of_{out,in}Degree_le`, `mac_ge_of_maxSemidegree_le`, `regularTournament`, `mac_regularTournament_one` |
| Theorem 2.3 | 296–299 | `colorable_toSimpleGraphInclusive_maxPathOrder`, `exists_isDirectedPath_chromaticNumber` |
| Theorem 2.4 & $T_k$ tightness | 300–303 | `mac_ge_of_maxPathOrder_{odd,even}`, `mac_ge_of_maxPathOrder`, `maxPathOrder_regularTournament`, `mac_regularTournament_one_eq_maxPathOrder_bound` |
| Lemma 2.5 | 305–315 | `InBipartiteIndepClass`, `mac_ge_of_inBipartiteIndepClass` |
| Corollary 2.6 | 319–321 | `IsArcMatching`, `mac_ge_of_isArcMatching` |
| Lemma 2.7 | 346–403 | `lFun_theta_mul_totalWeight_le_mac` |
| Lemma 2.8 | 406–425 | `quadCutFun`, `quadCutFun_max_of_le_half`, `quadCutFun_max_of_gt_half_lt_one`, `quadCutFun_max_of_gt_half` |
| Theorem 2.9 | 427–497 | `twoTournamentDigraph`, `twoTournamentWeight`, `exists_digraph_mac_lt_one_add_eps_mul_lFun`, `exists_digraph_mac_eq_theta_mul_totalWeight` |
| Definition 2.10 & Theorem 2.11 | 499–508 | `fTheta`, `fTheta_eq_lFun`, `fTheta_zero`, `fTheta_one_third`, `fTheta_one`, `continuousOn_lFun`, `continuousOn_fTheta` |
| Theorem 3.1 & Corollary 3.2 | 514–645 | `exists_acyclic_multigraph_mac_le`, `hMu_le_quarter_add_rpow`, `hOmega_nat_le_hMu`, `hOmega_div_antitone`, `hOmega_le_quarter_add_rpow` |
| Theorem 3.3 | 646–668 | `mac_ge_of_inWeightClassOmega_isAcyclic`, `hOmega_ge_quarter_add_rpow`, `acyclicPowerBound_three_fifths` |
| Section 4 remark ($c_\nu$ monotone) | 697–699 | `cNu_bddAbove`, `cNu_antitone_step`, `cNu_antitone`, `not_bddAbove_cNu_one_set`, `cNu_one_eq_zero` |
| Theorem 4.2 | 703–724 | `upperBrDigraph`, `upperBrWeight`, `cNu_le_upperBr` |
| Theorem 4.3 (, Claims A–C) | 739–951 | `claimA_nat_ineq`, `claimB_nat_sq_ge_cube`, `claimB_rpow_le_nStar`, `claimC_exists_cut_ge`, `cNu_nStar_ge` |
| Theorem 4.4 | 952–982 | `cNu_ge_kTwo`, `mac_ge_kTwo_of_maxPathOrder_eq`, `mac_ge_kTwo_of_maxPathOrder_ge_one` |
| Theorem 5.1 | 999–1001 | `colorable_toSimpleGraphInclusive_circumference_of_isStronglyConnected`, `chromaticNumber_le_circumference_of_isStronglyConnected`, `bondy_singleton_counterexample` |
| Theorem 5.2 | 1005–1049 | `AcyclicPowerBound`, `strongCompSubdigraph`, `acyclicPartSubdigraph`, `mac_ge_of_acyclicPowerBound` |
| Corollary 5.3 | 1054–1076 | `mac_ge_rpow_of_circumference_le` |
| Section 5 Theorem ($w(D)^{0.6}$ bound) | 1079–1082 | `exists_pos_mac_ge_of_circumference_le` |
| Appendix Theorem A & Figure 2 | 1167–1424 | `exists_strictOrder_contraction_of_isAcyclic`, `tightDigraph{Two..Eight}`, `cNu_{two..eight}`, `theorem_A_exact_cNu` |

## Formalization Domain Notes & Non-Theorem Remarks

- **Loopless digraph convention (`\cite{BJG09}`, `main.tex:223`)**: Following Bang-Jensen and Gutin,
  general theorems involving the underlying simple graph or $\theta(D)$ (`Theorem 2.1(d)`,
  `Proposition 2.2`, `Theorem 2.4`, `Lemma 2.7`, `Theorem 2.9`, `Definition 2.10` / `Theorem 2.11`,
  and `Theorem 5.1`) carry `D.IsLoopless` explicitly (a self-loop contributes to $w(D)$ while
  leaving cuts and `UG(D)` unchanged, which would violate $l(0) w(D) \le \mathrm{mac}(D)$).
- **Nontrivial directed cuts (`Theorem 2.1(a)`)**: `minDicutWeight` minimizes over nontrivial
  partitions `(X, Xᶜ)` with `X.Nonempty` and `Xᶜ.Nonempty` under `[Nontrivial V]`.
- **Positive total weight in `fTheta` (`Definition 2.10`)**: `theta D w = rPlus D w / totalWeight D w`
  requires `0 < totalWeight D w` inside `fTheta` to avoid Lean's `0 / 0 = 0` totalization.
- **Range of $Q$ in `Lemma 2.8` (`main.tex:408`)**: Lemma 2.8 states `1/2 < Q < 1`, whereas its
  proof (`main.tex:424`) and application in Theorem 2.9 (`main.tex:496`, where
  $Q = \theta(1 - 1/k)/(1 - \theta)$ exceeds $1$ for large $k$ whenever $\theta > 1/2$) hold for all
  $Q > 1/2$. Both `quadCutFun_max_of_gt_half_lt_one` and `quadCutFun_max_of_gt_half` are provided.
- **Boundary $\nu = 1$ for $c_\nu$ (`main.tex:693–696, 953`)**: Every finite acyclic digraph with
  `maxPathOrder D = 1` has zero arcs (`totalWeight D w = 0`), so $c \cdot w(D) \le \mathrm{mac}(D)$
  holds for every $c \ge 0$. Thus the supremum is $+\infty$ in $\overline{\mathbb{R}}$, which
  Lean's `Real.sSup` totalizes to `0` (`not_bddAbove_cNu_one_set`, `cNu_one_eq_zero`). Accordingly,
  `cNu_ge_kTwo` is stated for $\nu \ge 2$, while `mac_ge_kTwo_of_maxPathOrder_eq` verifies the cut
  bound $(1/4 + k_2 \nu^{-2/3}) w(D) \le \mathrm{mac}(D)$ for all $\nu \ge 1$.
- **Unformalized remarks and open problems**:
  - `main.tex:1428` reports computer-computed values $c_9 = 13/37$, $c_{10} = 9/26$, and
    $c_{11} = 31/92$ without written proofs.
  - Open problems stated in the paper are the exact values of $\alpha_0$ (,
    `main.tex:686–688`), exact values of $c_\nu$ in general (,
    `main.tex:693–696`), and whether $\alpha_U = \alpha_L$ in Section 4 (`main.tex:987–992`).
