# The Minimax Property in Infinite Two-Person Win-Lose Games

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Ron Holzman, *"The minimax property in infinite two-person win-lose games"*
(`arXiv:2310.19314v1`).

## Source & Attribution

- **Title**: *The minimax property in infinite two-person win-lose games*
- **Author**: Ron Holzman (Department of Mathematics, Technion – Israel Institute of Technology)
- **Copyright**: Copyright © 2023 Ron Holzman (retained by the author under CC BY 4.0)
- **Source**: [arXiv:2310.19314v1](https://arxiv.org/abs/2310.19314)
  (`https://arxiv.org/abs/2310.19314`, submitted 2023-10-30; `cs.GT`, `econ.TH`, `math.CO`)
- **Source Paper License**:
  [Creative Commons Attribution 4.0 International (CC BY 4.0)](https://creativecommons.org/licenses/by/4.0/)
  (`https://creativecommons.org/licenses/by/4.0/`; full legal code at
  `https://creativecommons.org/licenses/by/4.0/legalcode`)
- **Disclaimer of Warranties**: The original paper and this adapted work are provided as-is
  without warranties of any kind (see Section 5 of the CC BY 4.0 legal code at
  `https://creativecommons.org/licenses/by/4.0/legalcode`).
- **Modifications / Adaptation Notice**: This Lean 4 formalization (the Lean modules under
  `Papers/arxiv_2310_19314/` and `Papers/arxiv_2310_19314/`, together with `README.md` and
  `## Formalization Notes`) is an AI-generated adaptation translated and formalized in Lean 4 from the source
  preprint. No endorsement by or affiliation with the original author or copyright holder is
  implied.

## Scope & Overview

This formalization covers all definitions, theorems, propositions, corollaries, and formal
examples in Sections 1–4 of `arXiv:2310.19314v1` under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) and zero `sorry`s:

- **Section 1 (Introduction)**: Two-person win-lose games $G = (S, T, \pi)$ with $\pi : S \times T \to \{0, 1\}$, countably supported mixed strategies $\Delta(S), \Delta(T)$, lower and upper values, the minimax property, the larger number game (LNG) failure of minimax, subgames, and the total minimax property.
- **Section 2 (Countable Games)**: Row-win and column-loss set families $\mathcal{B}^1(G), \mathcal{B}^2(G)$ and their downward closures $\mathcal{B}^1_{\mathrm{down}}(G), \mathcal{B}^2_{\mathrm{down}}(G)$; ascending-union closure; minimax attainment (`Theorem 2.2` and dual `Theorem 2.11`); equivalence with ascending-chain absence and LNG-freeness in the finite-support case (`Proposition 2.9`, `Corollary 2.10`, `Corollary 2.12`); and the sharpness examples and rational finite-support approximation remarks (`Remarks 2.3–2.6`).
- **Section 3 (Totally Minimax Games)**: Characterization of totally minimax win-lose games over arbitrary (possibly uncountable) strategy sets as precisely the LNG-free games (`Theorem 3.1`), together with the four row/column finiteness and boundedness counting criteria (`Corollary 3.2`).
- **Section 4 (Connections and Applications)**:
  - **§4.1**: Uniform summability bounds (`Proposition 4.2`) and existence of infinite ascending chains (`Theorem 4.3`) for downward-closed convergence-enforcing families of finite subsets of $\mathbb{N}$.
  - **§4.2**: Separation of row upper and column lower asymptotic densities in $\mathbb{N} \times \mathbb{N}$ binary matrices forces a fully lower-triangular submatrix (`Theorem 4.5`).
  - **§4.3**: Reciprocal identities $\underline{v}(G(H)) = \tau^*(H)^{-1}$ and $\overline{v}(G(H)) = \nu^*(H)^{-1}$ and characterization of hereditary weak duality $\nu^*(H') = \tau^*(H')$ in infinite hypergraphs via exclusion of the tail hypergraph (`Theorem 4.7`).
  - **§4.4**: Game-theoretic characterization of stability for first-order theories via total minimax of the formula evaluation game $G(\mathcal{L}, T, \varphi, \mathcal{M})$ (`Theorem 4.9`).

Expository remarks that state no formal theorems in the source (`Remark 2.7` on real-valued $[0,1]$ payoffs, `Remark 3.3` on Hanneke's real-valued discretization, and `Section 4.5` surveying Littlestone dimension and online learning) are omitted as prose commentary.

## Module Structure & Source Correspondence

All declarations live in `namespace WinLoseGame.Arxiv231019314` and are re-exported by
`Papers/arxiv_2310_19314/`.

| Module | Paper Section | Source Labels | Key Declarations |
|:--- |:--- |:--- |:--- |
| `Papers/arxiv_2310_19314/Defs.lean` | §§1–2 | `def:11`, `def:12`, `ex:13`, `def:14`, `def:21`, `def:28` | `Game`, `Game.IsCountable`, `Game.lowerValue`, `Game.upperValue`, `Game.HasMinimaxProperty`, `largerNumberGame`, `not_largerNumberGame_hasMinimaxProperty`, `Game.subgame`, `Game.IsTotallyMinimax`, `IsAscendingUnionClosed`, `Game.Iso`, `Game.IsLNGFree` |
| `Papers/arxiv_2310_19314/CountableMinimax.lean` | §2 | `thm:22`, `pro:29`, `cor:210`, `thm:211`, `cor:212` | `minimax_attainment_of_ascendingUnionClosed_rowWinDown`, `minimax_of_ascendingUnionClosed_rowWinDown`, `ascendingUnionClosed_rowWinDown_tfae`, `minimax_eq_zero_of_finite_rowWinSet`, `minimax_attainment_of_ascendingUnionClosed_colLoseDown`, `minimax_eq_one_of_finite_colLoseSet` |
| `Papers/arxiv_2310_19314/CountableExamples.lean` | §2 | `com:23`, `com:24`, `com:25`, `com:26` | `extendedLNG`, `remark24Game`, `diagGame`, `exists_rat_finset_pmf_approx` |
| `Papers/arxiv_2310_19314/TotallyMinimax.lean` | §3 | `thm:31`, `cor:32` | `hasMinimaxProperty_of_isLNGFree`, `isTotallyMinimax_iff_isLNGFree`, `isTotallyMinimax_of_counting_conditions` |
| `Papers/arxiv_2310_19314/Applications.lean` | §§4.1–4.2 | `def:41`, `pro:42`, `thm:43`, `def:44`, `thm:45` | `IsConvergenceEnforcing`, `exists_tsum_le_of_isConvergenceEnforcing`, `exists_strictMono_chain_of_isConvergenceEnforcing`, `HasSeparatedDensities`, `ContainsLowerTriangularSubmatrix`, `containsLowerTriangularSubmatrix_of_hasSeparatedDensities` |
| `Papers/arxiv_2310_19314/HypergraphDuality.lean` | §4.3 | `def:46`, `eq13`, `thm:47` | `fractionalMatchingNumber`, `fractionalCoverNumber`, `HasWeakDuality`, `hypergraphGame`, `tailHypergraph`, `hypergraphGame_lowerValue_eq_inv_cover`, `hypergraphGame_upperValue_eq_inv_matching`, `forall_partialSub_hasWeakDuality_iff` |
| `Papers/arxiv_2310_19314/ModelStability.lean` | §4.4 | `def:48`, `thm:49` | `HasOrderPropertyGEIn`, `HasOrderPropertyGE`, `hasOrderPropertyGE_iff_hasOrderProperty`, `formulaGame`, `formulaGame_isTotallyMinimax_of_isStable`, `isStable_iff_forall_formulaGame_isTotallyMinimax` |
