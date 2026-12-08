# Quantum Memory Error Correction Computation Based on Chamon Model (`arXiv:2303.05267v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Jian Zhao, Yu-Chun Wu, and Guo-Ping Guo,
*"Quantum memory error correction computation based on Chamon model"* (`arXiv:2303.05267v1`), built
directly over the canonical Pauli stabilizer carrier
`PaperLib.InformationTheory.QuantumCode.PauliStabilizer`.

## Formalization Notes

This document records verified discrepancies between the compiled LaTeX statements in Jian Zhao,
Yu-Chun Wu, and Guo-Ping Guo, *"Quantum memory error correction computation based on Chamon
model"* (`arXiv:2303.05267v1`, `main.tex`) and the mathematical
statements proved under standard Lean axioms in `Papers/arxiv-2303.05267/`.

---

### 1. Theorem 3 (`thm_d_coprime`, `main.tex:473–486`, `Appendix A`, `main.tex:941–949`): Code distance in the pairwise-coprime regime

- **Compiled statement**: For pairwise coprime $\alpha_x, \alpha_y, \alpha_z$ (under the standing
  Remark 1 non-degeneracy assumption $1 < \alpha_x, \alpha_y, \alpha_z$), Theorem 3 states that
  $$d = \min\{\alpha_x\alpha_y, \alpha_y\alpha_z, \alpha_z\alpha_x\}.$$
- **Note**: While the upper bound
  $d \le \min\{\alpha_x\alpha_y, \alpha_y\alpha_z, \alpha_z\alpha_x\}$ holds (`Papers.arxiv_2303_05267.theorem3_coprime_upper_bound`),
  the equality fails for general pairwise-coprime triples because low-weight non-half-plane
  three-string logical operators exist. The toric argument in `Appendix A` (`main.tex:941–949`)
  only inspects non-contractible single-coordinate half-plane chains and overlooks multi-direction
  closed chains combining $e_y^+ + e_z^+$, $e_x^+ + e_z^+$, and $e_x^+ + e_y^+$ segments.
- **Formal counterexample and non-vacuity** (`Papers/arxiv-2303.05267/DistanceCoprime.lean`):
  - `Papers.arxiv_2303_05267.theorem3_coprime_disproof` provides a formal counterexample to the universal equality
    under all standing Remark 1 ($1 < \alpha_x, \alpha_y, \alpha_z$) and pairwise-coprimality
    hypotheses, under standard Lean axioms.
  - `Papers.arxiv_2303_05267.theorem3_coprime_hypotheses_nonvacuous` exhibits `(10, 11, 21)` as
    a witness satisfying all standing and local hypotheses of Theorem 3.
  - `Papers.arxiv_2303_05267.theorem3_coprime_counterexample_10_11_21` and the infinite family
    `Papers.arxiv_2303_05267.theorem3_coprime_counterexample_family` (`(m, m + 1, 2m + 1)` for
    all `m ≥ 10`) construct a six-piece three-string zero-syndrome operator `(coprimeCounterX m,
    coprimeCounterZ m)` that anticommutes with `halfPlaneZOp 2` and has Pauli symplectic weight at
    most $10m + 5 < m(m + 1)$ (specifically weight $\le 105 < 110$ at $(10, 11, 21)$).
- **Dependent claims**: No downstream theorems in `main.tex` strictly rely on the exact equality
  of Theorem 3 (the general distance upper bound `main.tex:574–577` and Section 5 decoding are
  logically independent and formalized).

---

### Amended Statements and Counterexamples

### 2. Theorem 1 (`Thm_g=1`, `main.tex:296–303`): Omitted parity hypothesis `Odd αy`

- **Compiled statement**: States that for $\alpha = \gcd(\alpha_x, \alpha_y, \alpha_z) = 1$, the
  half-plane operators $X|_{\mathcal{D}_x^{g_i}}$ and $Z|_{\mathcal{D}_z^{g_i}}$ ($i = 0,1,2,3$)
  form $4$ logical qubits. The proof (`main.tex:300`) invokes the assumption that $\alpha_y$ is
  odd, which is omitted from the theorem box itself (`main.tex:296–298`).
- **Counterexample & repair** (`Papers/arxiv-2303.05267/LogicalQubits.lean`):
  - `theorem1_even_alphaY_counterexample` proves at $(\alpha_x, \alpha_y, \alpha_z) = (3, 2, 5)$
    (where $\gcd(3, 2, 5) = 1$ and $\alpha_y = 2$ is even) that $X|_{\mathcal{D}_x^{g_0}}$ and
    $Z|_{\mathcal{D}_z^{g_0}}$ commute and therefore fail to form a logical qubit family.
  - `theorem1_halfPlane_logicalQubits` proves the amended statement with explicit hypothesis
    `(hodd : Odd αy)` (in fact valid without assuming $\gcd = 1$).

### 3. Equation (4), Lemma 1, Theorem 2, and Corollary 1 (`main.tex:339–416`): Definition typo, sign convention, and `Odd βy`

- **Compiled statement**:
  1. `main.tex:342` prints $Z_{Li}^j = Z|_{\mathcal{D}_x^{i,j}}$, a typographical subscript error
     for $Z|_{\mathcal{D}_z^{i,j}}$.
  2. Eq. (4) (`main.tex:340–342`) specifies signs
     $\mu_{ij} = (-1)^{\lfloor i/2 \rfloor}$ and
     $\nu_{ij} = (-1)^{\lceil i/2 \rceil \bmod 2}$ (`paperMu`/`paperNu`), i.e.,
     $(1, 1, -1, -1)$ and $(1, -1, -1, 1)$. With $g_{i,j}$ and `+` in $e_y^{\pm}$ / $e_z^+$ /
     $e_x^+$, $X_{L1}^0$ and $Z_{L0}^0$ at $(3, 3, 3)$ intersect at $(1, 1, 0)$ and anticommute
     (whereas `Fig_XLZL` [`Fig_xlzl1.pdf`, `Fig_xlzl2.pdf`] uses the negated sign convention
     $\mu'_i = (-1, -1, 1, 1)$ and $\nu'_i = (-1, 1, 1, -1)$).
  3. Theorem 2 (`general`, `main.tex:394–396`) and its downstream Corollary 1 (`Co_rigid`,
     `main.tex:407–416`) omit from their statements the assumption that $\beta_y = \alpha_y / \alpha$
     is odd (which is selected WLOG at `main.tex:380`).
- **Counterexamples & repairs** (`Papers/arxiv-2303.05267/SquareOperators.lean`, `Papers/arxiv-2303.05267/SquareCorollaries.lean`):
  - `lemma1_literal_signs_counterexample` verifies that at $(3, 3, 3)$, `paperMu` and `paperNu`
    yield `litX (1, 0) ⬝ᵥ litZ (0, 0) = 1`, violating off-diagonal commutativity.
  - `theorem2_even_betaY_counterexample` proves at $(6, 4, 10)$ ($\alpha = 2$, $\beta_y = 2$ even)
    that $X_{L0}^0$ and $Z_{L0}^0$ commute.
  - `lemma1_equal_dims_logicalQubits` and `theorem2_general_logicalQubits` prove Lemma 1 and
    Theorem 2 under the negated sign convention `repairedMu`/`repairedNu` matching `Fig_XLZL` and
    with `(hodd : Odd (αy / chamonGcd αx αy αz))`.
  - `corollary1_rigidChainX` and `corollary1_rigidChainZ` (in `SquareCorollaries.lean`) inherit
    Theorem 2's `(hodd : Odd (αy / chamonGcd αx αy αz))` requirement in general dimensions (and
    hold unconditionally for equal dimensions in `corollary1_rigidChainX_equal` and
    `corollary1_rigidChainZ_equal`).

### 4. Corollary 2 (`Co_adjacent4`, `main.tex:425–442`): Untiled square operator in general dimensions

- **Compiled statement**: Corollary 2 states the adjacent-4 relations (`eq_4sqrare_ver_I`) for the
  single-tile square operator $X_{\mathrm{sq}}(g)$ with $\lambda, \lambda' \in \mathbb{Z}_\alpha$.
- **Note**: For general $(\alpha_x, \alpha_y, \alpha_z)$ with $\beta_y > 1$ or $\beta_z > 1$,
  a single $\alpha \times \alpha$ square tile does not wrap periodically across the plane, so the
  adjacent-4 product around a stabilizer site need not commute with all stabilizers (it leaves
  unpaired boundary excitations).
- **Counterexample & repairs** (`Papers/arxiv-2303.05267/SquareCorollaries.lean`):
  - `corollary2_untiled_counterexample` proves at $(2, 3, 5)$ ($\alpha = 1$) that the untiled
    adjacent-4 product around $s = (1, 0, 0)$ anticommutes with $S_{(1, 2, 0)}$ and lies outside
    $N(\mathcal{S}_{\mathcal{D}})$.
  - `sqXSingle_adjacent4_equal` and `sqZSingle_adjacent4_equal` prove the literal single-square
    identities in the equal-dimension case $\alpha_x = \alpha_y = \alpha_z = \alpha$.
  - `tiledSqXOp_adjacent4` and `tiledSqZOp_adjacent4` prove the general-dimension relations for
    the $\beta_y \times \beta_z$ (resp. $\beta_y \times \beta_x$) tiled square operators.

### 5. Theorem 4 (`main.tex:528–535`): Equal-dimension boundary case $\alpha = 1$

- **Compiled statement**: For $\alpha_x = \alpha_y = \alpha_z = \alpha$, states $d = 2\alpha$.
- **Note**: Under Remark 1 (`main.tex:240`), general statements restrict to
  $\alpha_x, \alpha_y, \alpha_z > 1$. When $\alpha = 1$, $+1 = -1$ in $\mathbb{Z}_2$, so every
  stabilizer generator $S_s$ collapses to the identity operator and the actual code distance is
  $d = 1 \ne 2 \cdot 1$.
- **Counterexample & repair** (`Papers/arxiv-2303.05267/DistanceEqual.lean`):
  - `theorem4_alpha_one_counterexample` proves `stabilizerMinDist (chamonStabilizer 1 1 1) = 1`
    and `≠ 2 * 1`.
  - `theorem4_equal_dims_distance` proves `stabilizerMinDist (chamonStabilizer α α α) = 2 * α`
    for all `2 ≤ α`.

### 6. Lemma 3, Step 4, and Appendix B (`main.tex:687–766, 952–971`): Index-range off-by-one, `αy ≥ 3`, and `Odd αy`

- **Compiled statements & discrepancies**:
  1. **Lemma 3 (`lem_cijinlin`, `main.tex:687–690`)**: Requires $\alpha_y \ge 3$ so that
     the two second-nearest neighbors $s_0 \pm 2 e_y^+$ are distinct; at $\alpha_y = 2$ they
     coincide in $\mathbb{Z}_4$ (`lemma3_alphaY_two_counterexample` in `Decoding.lean`).
  2. **Appendix B (`main.tex:962–963`)**: Defines the chain index range as
     $\lambda \in \mathcal{Z}_{2\alpha_x n_{xy} - 1}$ (`L = 2αx n_{xy} - 1`), which leaves the
     final qubit omitted and excites four spurious stabilizers instead of $s_0 \pm 2e_y^+$
     (contrary to `Example 1` and `fig_chainjifa-12/13/14.pdf`, which show $12$ qubits at
     $(3, 5)$, i.e., $L = 2\alpha_x n_{xy}$). Verified by `appendixB_off_by_one_counterexample`
     at $(3, 5, 2)$ in `Decoding.lean`, and repaired with `L = 2 * αx * coprimeInv αx αy` in
     `lemma3_secondNeighborZ_syndrome`.
  3. **Step 4 of Error Elimination (`main.tex:731–735`)**: States $\alpha_y - 1$ is even
     (`main.tex:735`), which requires $\alpha_y$ to be odd. When $\alpha_y$ is even (e.g.
     $(3, 4, 2)$), `P_Z(c)` preserves the parity of excitations at even $y$-indices on a $y$-line
     and cannot eliminate an odd pair of excitations at $k = 2, 3$
     (`step4_even_alphaY_counterexample` in `ErrorElimination.lean`). Repaired under
     `(hodd : Odd αy)` in `errorElimination_correct` and `shiftedErrorElimination_correct`.

### 7. Minor typographical notes in Appendix C (`main.tex:977, 998`)

- `main.tex:977` writes $1 \le w_x \le 4$ for the greedy weights $w_x \in \{0, 1, 2, 3, 4\}$, and
  `main.tex:998` writes $v_p \le 1$ where the algorithm stalls when all weights satisfy $w_p \le 1$.
  Both are noted in docstrings in `Papers/arxiv-2303.05267/GreedyDecoder.lean`, where the exact
  update identity, well-founded termination, linear step bounds (sharpening $O(N^3)$ to $O(N^2)$),
  and $w_p \le 1$ stall characterization are proved.

## Source & Attribution

- **Title**: *Quantum memory error correction computation based on Chamon model*
- **Author(s)**: Jian Zhao, Yu-Chun Wu, Guo-Ping Guo
- **Copyright**: Copyright © 2023 Jian Zhao, Yu-Chun Wu, Guo-Ping Guo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.05267 (`arXiv:2303.05267v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope and Overview

All definitions, constructions, lemmas, propositions, theorems, corollaries, and examples from the
compiled LaTeX manuscript (`main.tex`, including `Appendix A`,
`Appendix B`, and `Appendix C`) are formalized under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`), with one key result (Theorem 3, `thm_d_coprime`,
`main.tex:473–486`) formally refuted via an explicit three-string counterexample family
(`Papers.arxiv_2303_05267.theorem3_coprime_disproof`) and several local statement discrepancies
repaired with accompanying counterexamples (documented in `## Formalization Notes`).

Simulation-only Monte Carlo plots (`Section 5.2` `fig_whole_pth` and `Section 5.3` `fig_mix_pth`)
and prose summary remarks in `Section 6` (`Conclusion`) are numerical/expository prose rather than
mathematical theorems; the probabilistic greedy pretreatment algorithm of `Section 5.3` and
`Appendix C` is formalized via its transition system, exact syndrome-weight update identity,
well-founded termination, linear step bounds, and weight-`≤ 1` stall characterization.

---

## Module Map

| Module | Source Sections / Labels | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2303_05267/` | Umbrella export | Imports all 13 modules of the formalization |
| `Papers/arxiv-2303.05267/Model.lean` | `Section 2` (`Def. 1`, `eq_S_d`, `Remark 1`, `Sec. 2.2`) | `ChamonSite`, `ChamonData`, `ChamonStabSite`, `chamonStabGen`, `chamonStabilizer`, `chamonStabGen_alphaY_eq_one`, `chamonStabGen_comm`, `isStabilizerSubgroup_chamonStabilizer`, `chamonEigenspace`, `chamonStabSpace`, `mem_normalizer_chamon_iff`, `mem_center_sup_chamon_iff` |
| `Papers/arxiv-2303.05267/LogicalQubits.lean` | `Section 3.1` (`Thm_g=1`, `eq_D_half`, translation) | `IsLogicalQubitFamily`, `logicalY`, `halfPlaneXOp`, `halfPlaneZOp`, `theorem1_halfPlane_logicalQubits`, `theorem1_even_alphaY_counterexample`, `halfPlaneXOp_translate_equiv`, `halfPlaneZOp_translate_equiv` |
| `Papers/arxiv-2303.05267/EigenspaceDim.lean` | `Section 2.2` ($\dim \mathcal{E}_r = 2^{4\alpha}$), `Section 3` bridge | `mem_ker_chamonStabMap_iff`, `finrank_ker_chamonStabMap_le`, `le_finrank_ker_chamonStabMap_of_canonicalPairs`, `finrank_stabilizerCodespace_chamon`, `chamonCodespaceEquivEigenspace`, `finrank_chamonEigenspace_eq`, `chamonStabSpace_sup_logicalSpan_eq_ker`, `mem_chamonStabSpace_of_symplecticPairing_eq_zero` |
| `Papers/arxiv-2303.05267/SquareOperators.lean` | `Section 3.2` (`Lem_alphax=alphayz`, `general`, $(3,3,3)$ example) | `repairedMu`, `repairedNu`, `paperMu`, `paperNu`, `eqSquareXOp`, `eqSquareZOp`, `squareXOp`, `squareZOp`, `lemma1_equal_dims_logicalQubits`, `theorem2_general_logicalQubits`, `theorem2_even_betaY_counterexample`, `example_333_sqX`, `lemma1_literal_signs_counterexample` |
| `Papers/arxiv-2303.05267/SquareCorollaries.lean` | `Section 2.2` unconditional rank, `Section 3.2` (`Co_rigid`, `Co_adjacent4`) | `finrank_ker_chamonStabMap_eq_four_mul_gcd`, `finrank_stabilizerCodespace_chamon_eq`, `finrank_chamonEigenspace_eq_pow`, `corollary1_rigidChainX`, `corollary1_rigidChainZ`, `tiledSqXOp_adjacent4`, `tiledSqZOp_adjacent4`, `sqXSingle_adjacent4_equal`, `sqZSingle_adjacent4_equal`, `corollary2_untiled_counterexample` |
| `Papers/arxiv-2303.05267/HalfPlaneSquare.lean` | `Section 3.2` (`eq_XZhalf-square-relation`) | `sum_squareXVec_eq_halfPlaneXVec`, `sum_squareZVec_eq_halfPlaneZVec`, `prod_squareXOp_eq_halfPlaneXOp`, `prod_squareZOp_eq_halfPlaneZOp`, `noncommProd_squareXOp_eq_halfPlaneXOp`, `noncommProd_squareZOp_eq_halfPlaneZOp`, `halfPlaneXOp_translate_mem_closure_squareXOp`, `halfPlaneZOp_translate_mem_closure_squareZOp` |
| `Papers/arxiv-2303.05267/CentralizerSpanning.lean` | `Section 3` (`\mathcal{C}(\mathcal{S})`, square generation) | `theorem1_centralizer_eq_closure`, `theorem2_centralizer_eq_closure`, `tiledSqXOp_mem_squareClosure`, `tiledSqZOp_mem_squareClosure` |
| `Papers/arxiv-2303.05267/Decoding.lean` | `Section 5.1–5.2` (`Def. 3`, `lem_22222`, `lem_cijinlin`, `exa_chainexcit`, `Appendix B`) | `depolarizingChannel`, `depolarizingChannel_eq_kraus`, `IsBelowThreshold`, `thresholdErrorRate`, `stabClass`, `lemma2_even_excitations_in_class`, `secondNeighborZOp`, `lemma3_secondNeighborZ_syndrome`, `lemma3_alphaY_two_counterexample`, `appendixB_off_by_one_counterexample`, `example1_chain_excitations` |
| `Papers/arxiv-2303.05267/ErrorElimination.lean` | `Section 5.2` (Steps 1–4, `Example 2`, randomization & parity check) | `step1Recovery`, `step2Recovery`, `step3Recovery`, `step4Recovery`, `errorEliminationRecovery`, `errorElimination_correct`, `step4_even_alphaY_counterexample`, `example2_step4_alphaY_five`, `shiftedErrorElimination_correct`, `zPlaneXParity_halfPlaneX_odd` |
| `Papers/arxiv-2303.05267/GreedyDecoder.lean` | `Section 5.3` & `Appendix C` | `syndromeWeight`, `greedyWeight`, `flipSyndrome`, `syndromeWeight_flipSyndrome`, `GreedyState`, `GreedyStep`, `GreedyRun`, `greedyStep_wellFounded`, `greedyRun_step_bounds`, `greedyStep_stuck_of_weights_le_one` |
| `Papers/arxiv-2303.05267/ToricRepresentation.lean` | `Appendix A` (toric hexagon tessellation & `Example 3`) | `stabHexVertices_injective`, `stabHexVertices_couplings`, `dataIncidentStabs_injective`, `toricStabEquiv`, `toricLayerEquiv`, `card_stabHexVertices_inter_diagStepStab`, `example3_toric_2_3_5`, `fullPlaneZChain_mem_normalizer`, `fullPlaneZChain_not_mem_center_sup`, `halfChain_weights` |
| `Papers/arxiv-2303.05267/DistanceCoprime.lean` | `Section 4` (`Def. 2`, `thm_d_coprime` upper bound & disproof) | `chamonStabilizerMinDist_le_of_syndrome_zero`, `chamonStabilizerMinDist_le_of_anticomm`, `halfPlaneYOp`, `theorem3_coprime_upper_bound`, `theorem3_coprime_counterexample_family`, `theorem3_coprime_counterexample_10_11_21`, `theorem3_coprime_disproof`, `theorem3_coprime_hypotheses_nonvacuous` |
| `Papers/arxiv-2303.05267/DistanceEqual.lean` | `Section 4` (Theorem 4 & general upper bound) | `theorem4_equal_dims_upper_bound`, `theorem4_equal_dims_lower_bound`, `theorem4_equal_dims_distance`, `theorem4_alpha_one_counterexample`, `general_distance_upper_bound` |
