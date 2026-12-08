# The Sierpiński Domination Number (`arXiv:2309.15409v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The following compiled mathematical statements in `main.tex`
(`arXiv:2309.15409v1`) require minor repairs under the paper's standing assumptions. Both are
witnessed by compiling counterexamples and repaired cleanly in Lean without affecting the main
theorems.

1. **Theorem 2.2 (`thm:equ-upper`, `main.tex:148-156`)**: The characterization
   $\Gamma_{\mathrm{S}}(G, H) = n(G)\gamma(H) \iff \exists x \in V(H),\ \gamma(H|x) = \gamma(H)$
   omits the hypothesis that $G$ has at least one edge ($E(G) \ne \emptyset$), which is implicitly
   used in the proof (`main.tex:155`: *"For an arbitrary edge $g_1 g_2 \in E(G)$"*). When $G$ is
   edgeless, $G \otimes_f H$ has no connecting edges, so $\Gamma_{\mathrm{S}}(G, H) = n(G)\gamma(H)$
   holds unconditionally even if $\gamma(H|x) < \gamma(H)$ for every $x \in V(H)$.
   - **Counterexample**: `upperSierpinskiDominationNumber_eq_card_mul_iff_counterexample_edgeless`
     in `Papers/arxiv-2309.15409/ElementaryBounds.lean` proves that for $G = \overline{K_2}$
     (`⊥ : SimpleGraph (Fin 2)`) and $H = C_4$, $\Gamma_{\mathrm{S}}(G, C_4) = 2\gamma(C_4) = 4$,
     while $\gamma(C_4 | x) < \gamma(C_4)$ for every $x \in V(C_4)$.
   - **Formalization**: Adding the sharp hypothesis `∃ g₁ g₂ : V, G.Adj g₁ g₂` (and `[Nonempty W]`),
     `upperSierpinskiDominationNumber_eq_card_mul_iff` establishes the equivalence (while the
     sufficiency direction `upperSierpinskiDominationNumber_eq_card_mul_of_exists_relVertexDominationNumber_eq`
     remains unconditional).

2. **Subclaim 3.1(a) and proof details at `main.tex:570, 576` (`claim-3k2dom-1.1`, `main.tex:561-577`)**:
   In the proof of Claim 3 (`claim-3k2dom-1`), Subclaim 3.1(a) (`main.tex:565`) asserts for a
   $\gamma$-set $D$ of $C_n \otimes_f C_{3k+2}$ that if $d(x_i, y_i) \equiv 1 \pmod 3$, then
   $|D_i| = k$ and both $x_i$ and $y_i$ are dominated from outside $H_i$. Because adjacent layers
   cannot both achieve size $k$ (`main.tex:576`), this forward implication fails whenever every
   layer satisfies $d(x_i, y_i) \equiv 1 \pmod 3$. Moreover, in the proof of Subclaim 3.1
   (`main.tex:570`) and Claim 3 (`main.tex:576`), local minimality of $D$ does not prevent a
   $\gamma$-set slice from having size $k + 2$ when $x_i$ and $y_i$ are both dominated inside $H_i$
   while $d(x_i, y_i) \equiv 1 \pmod 3$ (even adjacent to slices of size $k$), whereas literal
   Subclaim 3.1(b) (`main.tex:566`) does hold for every $\gamma$-set because a $(k+1)$-element
   $\gamma$-set of $C_{3k+2}$ containing both $x_i$ and $y_i$ always exists when
   $d(x_i, y_i) \not\equiv 1 \pmod 3$.
   - **Counterexamples**:
     - `subclaim_3_1_a_counterexample` in `Papers/arxiv-2309.15409/CycleModTwoLower.lean` proves
       that for $G = C_4$, $H = C_5$ ($n = 4, k = 1$), and $f = (0, 0, 1, 1)$, every layer
       $i \in \mathrm{Fin}\ 4$ has $d_{C_5}(x_i, y_i) = 1 \equiv 1 \pmod 3$, yet every dominating
       set $D$ of $C_4 \otimes_f C_5$ (in particular, every $\gamma$-set) has some layer $i$ with
       $|D_i| \ge 2 \ne 1$.
     - `layerSlice_eq_add_two_gammaSet_example` in `Papers/arxiv-2309.15409/CycleModTwoLower.lean`
       exhibits a $\gamma$-set $D$ of $C_5 \otimes_f C_5$ ($n = 5, k = 1$) with
       $d_{C_5}(x_1, y_1) = 1 \equiv 1 \pmod 3$, $|D_0| = |D_2| = k = 1$, and
       $|D_1| = k + 2 = 3$.
   - **Formalization**: Literal Subclaim 3.1(b) for $\gamma$-sets is proved via an explicit slice
     replacement in `exists_gammaSet_mem_cycleGraph_three_mul_add_two_of_dist_mod_three_ne_one` and
     `subclaim_3_1_b_card_layerSlice_eq_add_one` (`CycleModTwoLower.lean`). The proof of Claim 3
     (`main.tex:576`) only requires the converse of Subclaim 3.1(a) together with the lower bounds
     $|D_{i-1}|, |D_{i+1}| \ge k + 1$: if $|D_i| = k$, then $x_i \ne y_i$,
     $d(x_i, y_i) \equiv 1 \pmod 3$, both $x_i$ and $y_i$ are dominated from outside $H_i$, and
     $|D_{i-1}|, |D_{i+1}| \ge k + 1$, along with the general lower bound
     $d(x_i, y_i) \not\equiv 1 \pmod 3 \implies |D_i| \ge k + 1$. These are formalized in
     `card_layerSlice_succ_of_card_layerSlice_eq_k`,
     `subclaim_3_1_mod_three_eq_one_of_card_layerSlice_eq_k`,
     `subclaim_3_1_add_one_le_card_layerSlice_of_mod_three_ne_one`, and
     `two_mul_k_add_one_le_add_card_layerSlice` (`CycleModTwoSubclaim.lean`), yielding Claim 3
     (`claim_3_le_sierpinskiDominationNumber_cycleGraph_three_mul_add_two` in
     `CycleModTwoLower.lean`) without modification.

## Source & Attribution

- **Title**: *The Sierpi\'{n}ski Domination Number*
- **Author(s)**: Michael A. Henning, Sandi Klavžar, Elżbieta Kleszcz, Monika Pilśniak
- **Copyright**: Copyright © 2023 Michael A. Henning, Sandi Klavžar, Elżbieta Kleszcz, Monika Pilśniak (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.15409 (`arXiv:2309.15409`, version `arXiv:2309.15409v1`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a complete, `sorry`-free Lean 4 formalization of `arXiv:2309.15409v1` (*The Sierpiński Domination Number* by Michael A. Henning, Sandi Klavžar, Elżbieta Kleszcz, and Monika Pilśniak). Every compiled definition, observation, claim, subclaim, proposition, theorem, corollary, and proof in `main.tex` (including the circulant family $C_{k(2p+1)+1}\langle [p] \rangle \in \mathcal{H}_k$ and the explicit $C_{18} \otimes_f C_7$ construction in the Concluding remarks, as well as counterexamples and adjusted formulations for two minor formalization notes documented in `## Formalization Notes`) is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2309_15409` on canonical `SimpleGraph`, `SimpleGraph.cycleGraph`, `SimpleGraph.pathGraph`, `SimpleGraph.circulantGraph`, `SimpleGraph.deleteVertex`, `SimpleGraph.IsDominatingSet`, `SimpleGraph.dominationNumber`, and `SimpleGraph.subsetDominationNumber` carriers.

## Module Structure

- `Papers/arxiv-2309.15409/Defs.lean`: Section 1 definitions (`sierpinskiProduct`, `IsType1Edge`, `IsType2Edge`, `hLayer`, `IsConnectingVertex`, `sierpinskiDominationNumber`, `upperSierpinskiDominationNumber`), Section 1.1 relative domination numbers (`relDominationNumber`, `relVertexDominationNumber`), Definition 3.4 (`InClassHk`), layer slices/reassembly (`layerSlice`, `layerBiUnion`), and Observation 3.1 (`dominationNumber_cycleGraph`, `observation_3_1`, reusing `SimpleGraph.dominationNumber_pathGraph` from `PaperLib.Combinatorics.Domination.Tree`).
- `Papers/arxiv-2309.15409/ElementaryBounds.lean`: Section 2 elementary bounds and properties: Theorem 2.1 (`thm:elementary`), Theorem 2.2 (`thm:equ-upper`, repaired with $E(G) \ne \emptyset$ together with edgeless counterexample `upperSierpinskiDominationNumber_eq_card_mul_iff_counterexample_edgeless`), and Proposition 2.3.
- `Papers/arxiv-2309.15409/CycleModOne.lean`: Section 3.1 (`main.tex:214-325`) upper Sierpiński domination numbers for $H \in \mathcal{H}_k$ and $C_{3k+1}$: Proposition 3.5 (`p:prop1`), Claim 1 (`claim:1`), Claim 2 (`claim:2`), Theorem 3.6 (`t:thm1`), and Corollary 3.7 (`t:thm-3k1Udom`).
- `Papers/arxiv-2309.15409/CirculantClass.lean`: Circulant family $C_{k(2p+1)+1}\langle [p] \rangle \in \mathcal{H}_k$ (`main.tex:242`) on Mathlib's `SimpleGraph.circulantGraph` (`circulantGraph_inClassHk`, `circulantGraph_three_mul_add_one_singleton_inClassHk`, `upperSierpinskiDominationNumber_cycleGraph_circulant`).
- `Papers/arxiv-2309.15409/CycleModTwoSubclaim.lean`: Layer-slice bounds for Subclaim 3.1 (`claim-3k2dom-1.1`, `main.tex:561-577`), including `dist_cycleGraph_three_mul_add_two_mod_three_eq_one_iff`, `card_layerSlice_succ_of_card_layerSlice_eq_k`, the repaired converse `subclaim_3_1_mod_three_eq_one_of_card_layerSlice_eq_k`, the lower bound `subclaim_3_1_add_one_le_card_layerSlice_of_mod_three_ne_one`, and `two_mul_k_add_one_le_add_card_layerSlice`.
- `Papers/arxiv-2309.15409/CycleModTwoLower.lean`: Literal Subclaim 3.1(b) equality for $\gamma$-sets (`exists_gammaSet_mem_cycleGraph_three_mul_add_two_of_dist_mod_three_ne_one`, `subclaim_3_1_b_card_layerSlice_eq_add_one`), counterexample to literal Subclaim 3.1(a) (`subclaim_3_1_a_counterexample`), $k + 2$ slice witness (`layerSlice_eq_add_two_gammaSet_example`), and Claim 3 (`claim_3_le_sierpinskiDominationNumber_cycleGraph_three_mul_add_two`).
- `Papers/arxiv-2309.15409/CycleModTwoZero.lean`: Section 3.2 (`main.tex:516-681`) Theorem 3.9 (`t:thm-3k2Udom`), Claim 4 (`claim-3k2dom-2`), and Theorem 3.10 (`t:thm-3k2dom`).
- `Papers/arxiv-2309.15409/MainTheorems.lean`: Theorem 3.8 (`t:thm-3k1dom`), Section 3.3 Theorem 3.11 (`t:thm-3kdom`), headline Theorems 3.2 (`t:thm-main-1`) and 3.3 (`t:thm-main-2`), and the Concluding remarks example (`concludingRemarksF`, `dominationNumber_sierpinskiProduct_concludingRemarksF`, `sierpinskiDominationNumber_cycleGraph_eighteen_cycleGraph_seven`).
- `Papers/arxiv_2309_15409/`: Root umbrella module re-exporting all submodules.

## Paper-to-Lean Correspondence

| Paper Reference | Label / Location | Description | Lean Declaration(s) in `Papers.arxiv_2309_15409` | Module |
|:--- |:--- |:--- |:--- |:--- |
| Section 1 | `main.tex:97-105` | Sierpiński product $G \otimes_f H$, type-1 / type-2 edges, $H$-layers, connecting vertices | `sierpinskiProduct`, `IsType1Edge`, `IsType2Edge`, `hLayer`, `IsConnectingVertex` | `Defs.lean` |
| Section 1 | `main.tex:107-114` | Lower and upper Sierpiński domination numbers $\gamma_{\mathrm{S}}(G, H)$ and $\Gamma_{\mathrm{S}}(G, H)$ | `sierpinskiDominationNumber`, `upperSierpinskiDominationNumber` | `Defs.lean` |
| Section 1.1 | `main.tex:126-127` | Relative domination numbers $\gamma(G\|S)$ and $\gamma(G\|x)$ | `relDominationNumber`, `relVertexDominationNumber` | `Defs.lean` |
| Theorem 2.1 | `thm:elementary` (`main.tex:135-144`) | $n(G)\gamma(H) - m(G) \le \gamma_{\mathrm{S}}(G, H) \le \Gamma_{\mathrm{S}}(G, H) \le n(G)\gamma(H)$ | `card_mul_dominationNumber_le_dominationNumber_sierpinskiProduct_add_card_edgeFinset`, `card_mul_dominationNumber_sub_card_edgeFinset_le_sierpinskiDominationNumber`, `upperSierpinskiDominationNumber_le_card_mul_dominationNumber`, `sierpinskiDominationNumber_elementary_bounds` | `ElementaryBounds.lean` |
| Theorem 2.2 | `thm:equ-upper` (`main.tex:148-156`) | For $G$ with $E(G) \ne \emptyset$ and nonempty $H$, $\Gamma_{\mathrm{S}}(G, H) = n(G)\gamma(H)$ iff $\exists x \in V(H),\ \gamma(H\|x) = \gamma(H)$ (repaired; see `## Formalization Notes`) | `upperSierpinskiDominationNumber_eq_card_mul_of_exists_relVertexDominationNumber_eq`, `upperSierpinskiDominationNumber_lt_card_mul_of_forall_relVertexDominationNumber_lt`, `upperSierpinskiDominationNumber_eq_card_mul_iff`, `upperSierpinskiDominationNumber_eq_card_mul_iff_counterexample_edgeless` | `ElementaryBounds.lean` |
| Proposition 2.3 | `main.tex:160-166` | If $\Delta(G) < n(H)$ and $\gamma(H) = 1$, then $\Gamma_{\mathrm{S}}(G, H) = \gamma_{\mathrm{S}}(G, H) = n(G)$ | `card_le_sierpinskiDominationNumber_of_maxDegree_lt_card`, `upperSierpinskiDominationNumber_eq_sierpinskiDominationNumber_eq_card` | `ElementaryBounds.lean` |
| Observation 3.1 | `main.tex:173-175` | For $n \ge 3$, $\gamma(P_n) = \gamma(C_n) = \lceil n / 3 \rceil$ | `dominationNumber_cycleGraph`, `observation_3_1` (using `SimpleGraph.dominationNumber_pathGraph`) | `Defs.lean` |
| Theorem 3.2 | `t:thm-main-1` (`main.tex:179-193`) | $\gamma_{\mathrm{S}}(C_n, C_{3k+p})$ for $p \in \{0, 1, 2\}$ and exact value when $n \equiv 0 \pmod 4$ | `sierpinskiDominationNumber_cycleGraph_main`, `sierpinskiDominationNumber_cycleGraph_main_of_mod_four_eq_zero` | `MainTheorems.lean` |
| Theorem 3.3 | `t:thm-main-2` (`main.tex:195-208`) | $\Gamma_{\mathrm{S}}(C_n, C_{3k+p})$ for $p \in \{0, 1, 2\}$ | `upperSierpinskiDominationNumber_cycleGraph_main` | `MainTheorems.lean` |
| Definition 3.4 | `defn1` (`main.tex:219-226`) | The class $\mathcal{H}_k$ | `InClassHk` | `Defs.lean` |
| Proposition 3.5 | `p:prop1` (`main.tex:230-239`) | For every $k \ge 1$, $C_{3k+1} \in \mathcal{H}_k$ | `cycleGraph_three_mul_add_one_inClassHk` | `CycleModOne.lean` |
| Section 3.1 circulants | `main.tex:242` | For $k \ge 1$ and $p \ge 1$, $C_{k(2p+1)+1}\langle [p] \rangle \in \mathcal{H}_k$ (in particular $C_{3k+1}\langle \{1\} \rangle \in \mathcal{H}_k$) and Theorem 3.6 corollary | `circulantGraph_inClassHk`, `circulantGraph_three_mul_add_one_singleton_inClassHk`, `upperSierpinskiDominationNumber_cycleGraph_circulant` | `CirculantClass.lean` |
| Claim 1 | `claim:1` (`main.tex:255-283`) | $\Gamma_{\mathrm{S}}(C_n, H) \ge kn + \lceil n / 3 \rceil$ for $H \in \mathcal{H}_k$ | `claim_1_le_upperSierpinskiDominationNumber` | `CycleModOne.lean` |
| Claim 2 | `claim:2` (`main.tex:285-310`) | $\Gamma_{\mathrm{S}}(C_n, H) \le kn + \lceil n / 3 \rceil$ for $H \in \mathcal{H}_k$ | `claim_2_upperSierpinskiDominationNumber_le` | `CycleModOne.lean` |
| Theorem 3.6 | `t:thm1` (`main.tex:244-314`) | $\Gamma_{\mathrm{S}}(C_n, H) = kn + \lceil n / 3 \rceil$ for $H \in \mathcal{H}_k$ | `upperSierpinskiDominationNumber_cycleGraph_of_inClassHk` | `CycleModOne.lean` |
| Corollary 3.7 | `t:thm-3k1Udom` (`main.tex:319-325`) | $\Gamma_{\mathrm{S}}(C_n, C_{3k+1}) = kn + \lceil n / 3 \rceil$ | `upperSierpinskiDominationNumber_cycleGraph_three_mul_add_one` | `CycleModOne.lean` |
| Theorem 3.8 | `t:thm-3k1dom` (`main.tex:331-507`) | $\gamma_{\mathrm{S}}(C_n, C_{3k+1}) \in \{kn, kn + 1\}$, and $= kn$ if $n \equiv 0 \pmod 4$ | `le_sierpinskiDominationNumber_cycleGraph_three_mul_add_one`, `sierpinskiDominationNumber_cycleGraph_three_mul_add_one_le`, `sierpinskiDominationNumber_cycleGraph_three_mul_add_one_mem`, `sierpinskiDominationNumber_cycleGraph_three_mul_add_one_of_mod_four_eq_zero` | `MainTheorems.lean` |
| Theorem 3.9 | `t:thm-3k2Udom` (`main.tex:516-525`) | $\Gamma_{\mathrm{S}}(C_n, C_{3k+2}) = (k + 1)n$ | `upperSierpinskiDominationNumber_cycleGraph_three_mul_add_two` | `CycleModTwoZero.lean` |
| Subclaim 3.1 | `claim-3k2dom-1.1` (`main.tex:561-574`) | Repaired converse of (a) and literal (b) for $\gamma$-sets in $C_n \otimes_f C_{3k+2}$ (plus counterexample to literal (a) and $k + 2$ slice witness; see `## Formalization Notes`) | `dist_cycleGraph_three_mul_add_two_mod_three_eq_one_iff`, `card_layerSlice_succ_of_card_layerSlice_eq_k`, `subclaim_3_1_mod_three_eq_one_of_card_layerSlice_eq_k`, `subclaim_3_1_add_one_le_card_layerSlice_of_mod_three_ne_one`, `exists_gammaSet_mem_cycleGraph_three_mul_add_two_of_dist_mod_three_ne_one`, `subclaim_3_1_b_card_layerSlice_eq_add_one`, `subclaim_3_1_a_counterexample`, `layerSlice_eq_add_two_gammaSet_example` | `CycleModTwoSubclaim.lean`, `CycleModTwoLower.lean` |
| Claim 3 | `claim-3k2dom-1` (`main.tex:546-577`) | $\gamma_{\mathrm{S}}(C_n, C_{3k+2}) \ge kn + \lfloor n / 2 \rfloor$ | `two_mul_k_add_one_le_add_card_layerSlice`, `claim_3_le_sierpinskiDominationNumber_cycleGraph_three_mul_add_two` | `CycleModTwoSubclaim.lean`, `CycleModTwoLower.lean` |
| Claim 4 | `claim-3k2dom-2` (`main.tex:623-678`) | $\gamma_{\mathrm{S}}(C_n, C_{3k+2}) \le kn + \lfloor n / 2 \rfloor + \lceil n / 4 \rceil - \lfloor n / 4 \rfloor$ | `claim_4_sierpinskiDominationNumber_cycleGraph_three_mul_add_two_le` | `CycleModTwoZero.lean` |
| Theorem 3.10 | `t:thm-3k2dom` (`main.tex:529-681`) | $\gamma_{\mathrm{S}}(C_n, C_{3k+2}) \in \{kn + \lfloor n / 2 \rfloor, kn + \lfloor n / 2 \rfloor + 1\}$, and $= kn + \lfloor n / 2 \rfloor$ if $n \equiv 0 \pmod 4$ | `sierpinskiDominationNumber_cycleGraph_three_mul_add_two_mem`, `sierpinskiDominationNumber_cycleGraph_three_mul_add_two_of_mod_four_eq_zero` | `CycleModTwoZero.lean` |
| Theorem 3.11 | `t:thm-3kdom` (`main.tex:687-705`) | $\gamma_{\mathrm{S}}(C_n, C_{3k}) = \Gamma_{\mathrm{S}}(C_n, C_{3k}) = kn$ | `dominationNumber_sierpinskiProduct_cycleGraph_three_mul`, `sierpinskiDominationNumber_cycleGraph_three_mul`, `upperSierpinskiDominationNumber_cycleGraph_three_mul` | `MainTheorems.lean` |
| Concluding remarks | `main.tex:707-723` | Explicit $f : V(C_{18}) \to V(C_7)$ with $\gamma(C_{18} \otimes_f C_7) = 36$, giving $\gamma_{\mathrm{S}}(C_{18}, C_7) = 36$ | `concludingRemarksF`, `dominationNumber_sierpinskiProduct_concludingRemarksF`, `sierpinskiDominationNumber_cycleGraph_eighteen_cycleGraph_seven` | `MainTheorems.lean` |
