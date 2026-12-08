# The Odd Hummer Principle (`arXiv:2308.02684v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Sergio Fernandez de soto Guerrero, *The Odd Hummer Principle* (`arXiv:2308.02684v2`), studying CATO (Cut And Turn Over) and DATO (Deal And Turn Over) card shuffles as signed-permutation group actions and establishing Hummer's principle, its odd-deck generalization, Baby Hummer invariants, three-attribute reconstruction laws, and odd-packet-flip alternation principles.

## Source & Attribution

- **Title**: *The Odd Hummer Principle*
- **Author(s)**: Sergio Fernandez de soto Guerrero (printed in TeX header as Sergio Alejandro Fernandez de soto Guerreo)
- **Copyright**: Copyright © 2023 Sergio Fernandez de soto Guerrero (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.02684 (`arXiv:2308.02684v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` documentation are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

- `Papers/arxiv_2308_02684/`: root umbrella importing all submodules.
- `Papers/arxiv_2308_02684/Defs.lean`: card colors and four-suit attributes (`CardColor`, `CardSuit`), canonical signed-permutation carrier `SignedPerm n` (`PaperLib.Combinatorics.SignedPermutation.Basic`) and its wreath-product isomorphism `wreathEquivSignedPerm` and imprimitive action `permOfSigned` via `TauCeti.WreathProduct (Equiv.Perm Bool) (Fin n)` (`TauCeti.GroupTheory.Perm.WreathProduct.Basic`), deck action `shuffleDeck` (`MulAction`), elementary shuffles (`cutOne`, `cutAt`, `flipTop` via `SignedPerm.signedRevRange`, `flipTopTwo`, `topReverseUnsig` via `SignedPerm.revRangePerm`, `dealComplete`, `lambdaCut`, `omegaCut`), malorientation predicates (`HasMalorientedCardCount`, `IsMalorientedCardAt`), and shuffle subgroups (`catoSubgroup`, `catoEvenGenSubgroup`, `datoSubgroup`, `oddFlipCatoSubgroup`, `oddFlipDatoSubgroup`).
- `Papers/arxiv_2308_02684/CatoAndHummer.lean`: cyclic-cut index formulas (`cutAt_perm_val`), Red-black separation (`red_black_separation`), Hummer's principle (`hummer_principle`, `intro_hummers_principle`) proved from Red-black separation as outlined in Remark 2.4, reduction of CATO shuffles to $\langle \alpha, \beta \rangle$ (`cato_flipTop_mem_closure_alpha_beta`, `catoSubgroup_eq_closure_alpha_beta`), Remark 3.2 prefix-reversal identities (`catoPrefixWord_eq`, `cutOne_mul_flipTopTwo_ne_comm`), and Section 4 Baby Hummer invariants (`proposition_4_2_one_maloriented_invariant`, `proposition_4_3_baby_hummer_card_three_dist_two`).
- `Papers/arxiv_2308_02684/DatoAndOddHummer.lean`: explicit $\gamma_j$ dealing formulas (`dealComplete_perm_val`, `dealComplete_inv_perm_val`, `dealComplete_inv_one_based_val`, `dealComplete_inv_parity_preserved`), DATO parity invariance (`datoSubgroup_le_zeroParitySubgroup`), the Odd Hummer Principle (`odd_hummer_principle`, `intro_odd_hummer_principle`, `odd_hummer_principle_nonvacuous`, `odd_hummer_faceDown_parity`, `dato_shuffleDeck_orient_pos_xor`), failure of 1-card cuts on odd decks (`cutOne_odd_split_parity`), and Remark 5.3 cut-like maps (`lambdaCut_apply_false`, `lambdaCut_cardParityBit_odd`, `lambdaCut_mul_mem_zeroParitySubgroup`, `omegaCut_apply_false`, `omegaCut_mem_zeroParitySubgroup`).
- `Papers/arxiv_2308_02684/MagicalIdeas.lean`: Corollary 6.1 three-attribute determination (`coro_tree_caulities_odd`, `coro_tree_caulities_uniform`), Example 6.2 suited 6-card trace (`example_6_2_six_card_cato`), Example 6.3 combined CATO/DATO pile splitting and recombination (`dato_and_cato_together`, `example_6_3_twenty_split_seven_thirteen`), Theorem 6.4 odd-packet-flip alternation (`theorem_6_4_more_than_dato_even`, `theorem_6_4_more_than_dato_odd`), and Example 6.5 (`example_6_5_seventeen_cards`, `example_6_5_twenty_cards`).
- `Papers/arxiv_2308_02684/Counterexamples.lean`: concrete counterexamples and non-vacuity witnesses documenting the statement refinements below.

## Source-to-Lean Correspondence

| Source Item (`main.tex`, `arXiv:2308.02684v2`) | Lean 4 Declarations |
| --- | --- |
| Unnumbered Theorem `[Hummer's principle]` (`main.tex:L72-L79`) | `Papers.arxiv_2308_02684.intro_hummers_principle`, `Papers.arxiv_2308_02684.hummer_principle` |
| Unnumbered Theorem `[Odd Hummer Principle]` (`main.tex:L88-L94`) | `Papers.arxiv_2308_02684.intro_odd_hummer_principle`, `Papers.arxiv_2308_02684.odd_hummer_principle` |
| Definition 2.1 (`\label{def:cato-shuffle}`, `main.tex:L105-L112`) & 6-card example (`main.tex:L114`) | `Papers.arxiv_2308_02684.catoGenSet`, `Papers.arxiv_2308_02684.catoSubgroup`, `Papers.arxiv_2308_02684.catoEvenGenSubgroup`, `Papers.arxiv_2308_02684.cutAt`, `Papers.arxiv_2308_02684.flipTop`, `Papers.arxiv_2308_02684.flipTop_six_four_signedVal` |
| Theorem 2.2 (`\label{theorem:hummer-principle}`, `main.tex:L116-L123`) & Remark 2.4 (`main.tex:L141-L144`) | `Papers.arxiv_2308_02684.hummer_principle` |
| Theorem 2.3 (`\label{theorem:red-black-separation}`, `main.tex:L127-L132`) | `Papers.arxiv_2308_02684.red_black_separation` |
| Proposition 3.1 (`\label{proposition:cato-as-actions}`, `main.tex:L172-L178`) | `Papers.arxiv_2308_02684.cato_flipTop_mem_closure_alpha_beta`, `Papers.arxiv_2308_02684.catoSubgroup_eq_closure_alpha_beta` |
| Remark 3.2 (`main.tex:L180-L186`) | `Papers.arxiv_2308_02684.cutOne_mul_flipTopTwo_ne_comm`, `Papers.arxiv_2308_02684.catoPrefixWord_eq` |
| Definition 4.1 `[Maloriented cards]` (`main.tex:L199-L201`) & examples (`main.tex:L203`) | `Papers.arxiv_2308_02684.HasMalorientedCardCount`, `Papers.arxiv_2308_02684.IsMalorientedCardAt`, `Papers.arxiv_2308_02684.exampleMalorientedDeckOne_spec`, `Papers.arxiv_2308_02684.exampleMalorientedDeckTwo_spec` |
| Proposition 4.2 (`main.tex:L209-L211`) | `Papers.arxiv_2308_02684.proposition_4_2_one_maloriented_invariant` |
| Proposition 4.3 (`main.tex:L213-L215`) | `Papers.arxiv_2308_02684.proposition_4_3_baby_hummer_card_three_dist_two` |
| Definition 5.1 (`\label{def:dato}`, `main.tex:L223-L230`) | `Papers.arxiv_2308_02684.dealComplete`, `Papers.arxiv_2308_02684.datoGenSet`, `Papers.arxiv_2308_02684.datoSubgroup` |
| Theorem 5.2 (`\label{theorem:dsoto-principle}`, `main.tex:L247-L278`) | `Papers.arxiv_2308_02684.odd_hummer_principle`, `Papers.arxiv_2308_02684.odd_hummer_principle_nonvacuous`, `Papers.arxiv_2308_02684.odd_hummer_faceDown_parity`, `Papers.arxiv_2308_02684.dato_shuffleDeck_orient_pos_xor`, `Papers.arxiv_2308_02684.dealComplete_perm_val`, `Papers.arxiv_2308_02684.dealComplete_inv_perm_val`, `Papers.arxiv_2308_02684.dealComplete_inv_one_based_val`, `Papers.arxiv_2308_02684.dealComplete_inv_parity_preserved` |
| Remark 5.3 (`main.tex:L283-L298`) | `Papers.arxiv_2308_02684.lambdaCut_apply_false`, `Papers.arxiv_2308_02684.lambdaCut_cardParityBit_odd`, `Papers.arxiv_2308_02684.lambdaCut_mul_mem_zeroParitySubgroup`, `Papers.arxiv_2308_02684.omegaCut_apply_false`, `Papers.arxiv_2308_02684.omegaCut_mem_zeroParitySubgroup` |
| Corollary 6.1 (`\label{coro:tree-caulities}`, `main.tex:L307-L313`) | `Papers.arxiv_2308_02684.coro_tree_caulities_odd`, `Papers.arxiv_2308_02684.coro_tree_caulities_uniform` |
| Example 6.2 (`main.tex:L316-L323`) | `Papers.arxiv_2308_02684.example_6_2_six_card_cato` |
| Example 6.3 (`main.tex:L326-L332`) | `Papers.arxiv_2308_02684.dato_and_cato_together`, `Papers.arxiv_2308_02684.example_6_3_twenty_split_seven_thirteen` |
| Theorem 6.4 (`main.tex:L348-L354`) | `Papers.arxiv_2308_02684.theorem_6_4_more_than_dato_even`, `Papers.arxiv_2308_02684.theorem_6_4_more_than_dato_odd` |
| Example 6.5 (`main.tex:L357-L359`) | `Papers.arxiv_2308_02684.example_6_5_seventeen_cards`, `Papers.arxiv_2308_02684.example_6_5_twenty_cards` |

## Formalization Notes

### One-Based Deck Positions on Zero-Based `Fin n`

In `main.tex`, deck positions in $(1, 2, \ldots, n)$ are 1-indexed (so the top card is at odd position `1`). On Lean's 0-indexed `Fin n`, 1-based position parity is written explicitly as `Even (i.val + 1)` and `Odd (i.val + 1)`, and signed card labels in `{±1, ..., ±n}` are given by `SignedPerm.signedVal`.

### Deck-Wide Cut-Parity Bit in Even-Sized CATO Shuffles (`Corollary 6.1` and `main.tex:L238`)

For odd `n` under `datoSubgroup n`, the ternary parity bit `cardParityBit g i` is identically `false` at every position, so `Papers.arxiv_2308_02684.coro_tree_caulities_odd` holds unconditionally with a fixed reconstruction formula from the pre-shuffle deck alone. On an even-sized deck `2 * n`, however, a single 1-card cut $\alpha = \mathrm{cutOne}\ (2n) \in \mathrm{catoSubgroup}\ n$ shifts every position by `1` modulo `2 * n` without flipping orientations, toggling `cardParityBit` uniformly across all `2 * n` cards (`cutOne_cardParityBit_even`). Consequently:

- In `main.tex:L238` (`arXiv:2308.02684v2`), the prose remark that CATO shuffles on an even deck preserve the individual face-up parity condition (`face-up at odd position ↔ originally even`) without a global cut-parity bit is refuted on 6 cards by `Papers.arxiv_2308_02684.counterexample_cato_faceUp_parity_literal` (and is already visible in Example 6.2's own output $(\overline{5\spadesuit}, \overline{4\heartsuit}, \overline{3\spadesuit}, A\spadesuit, 6\heartsuit, \overline{2\heartsuit})$ after one odd cut $\alpha$).
- In `Corollary 6.1` (`\label{coro:tree-caulities}`, `main.tex:L307-L313`, `arXiv:2308.02684v2`), no single function of a card's post-shuffle `(orientation, position parity)` alone can determine its color across both `1` and `cutOne 6` in `catoEvenGenSubgroup 6`, as proved in `Papers.arxiv_2308_02684.counterexample_coro_tree_caulities_even_cato_literal` (with joint hypothesis non-vacuity witness `Papers.arxiv_2308_02684.nonvacuous_coro_tree_caulities_even_cato`). Instead, `Papers.arxiv_2308_02684.coro_tree_caulities_uniform` establishes that `xor color (xor orient (Even pos))` takes a single uniform deck-wide value `b : Bool` across all `n` cards (`b = false` for all odd-`n` DATO shuffles and even-cut CATO shuffles, and `b` determined by the cut-shift parity or by inspecting any one reference card in the shuffled deck), uniquely determining any third attribute from the other two.

### Product Indexing in Proposition 3.1 Proof and Remark 3.2 (`main.tex:L177, L183-L185`)

The statement of `Proposition 3.1` (`\label{proposition:cato-as-actions}`, `main.tex:L172-L174`) holds verbatim (`Papers.arxiv_2308_02684.cato_flipTop_mem_closure_alpha_beta` and `Papers.arxiv_2308_02684.catoSubgroup_eq_closure_alpha_beta`). In `main.tex:L177` (`arXiv:2308.02684v2`), permutation compositions are read from left to right (matching `shuffleDeck_mul`), and the explicit formulas for $k = 2, 4, 6$ have $i = 0$ factor $\beta$ in descending order $i = k - 2, \ldots, 0$, whereas the summary notation writes $\beta_0 = I_d$ (which would give $1 \neq \beta$ at $k = 2$, witnessed by `Papers.arxiv_2308_02684.counterexample_prop31_proof_beta0_one`) and `Remark 3.2` (`main.tex:L183-L185`) prints upper index $k$ in place of $k - 2$. `Papers.arxiv_2308_02684.catoPrefixWord_eq` proves both the even-$k$ ($\delta_k$) and odd-$k$ (unsigned prefix reversal) formulas of `Remark 3.2` for the descending left-to-right product over $i = k - 2, \ldots, 0$ with factor $\beta (\alpha \beta)^i \alpha^{-i}$.

### Dealing Formula $\gamma_j$ in Theorem 5.2 Proof (`main.tex:L270-L274`)

In the proof of `Theorem 5.2` (`main.tex:L270-L274`, `arXiv:2308.02684v2`), the card-destination map `(dealComplete n j)⁻¹` is written as $\gamma_j(i) = i - j$ for $i \ge j$ and $n + 1 - i$ for $i < j$. At the 1-based boundary $i = j$ (with $2 \le j \le n$ even), the $i \ge j$ branch evaluates to $i - j = 0 \notin \{1, \ldots, n\}$, whereas under $(1, \ldots, j, \ldots, n) \mapsto (j + 1, \ldots, n, j, \ldots, 1)$ card $j$ moves to position $n + 1 - j$ (witnessed on `n = 5`, `j = 2` by `Papers.arxiv_2308_02684.counterexample_gamma_j_proof_boundary_v2`). With the sharp 1-based inequality split $i > j$ vs. $i \le j$ (0-based `j ≤ i.val` vs. `i.val < j`), `Papers.arxiv_2308_02684.dealComplete_inv_one_based_val` and `Papers.arxiv_2308_02684.dealComplete_inv_parity_preserved` establish the exact card-destination formula and its parity-preservation conclusion (`main.tex:L276`).

### Cut-Like Action $\lambda_l$ in Remark 5.3 (`main.tex:L288-L290`)

In `Remark 5.3` (`main.tex:L288-L293`, `arXiv:2308.02684v2`), for odd `n` and odd `l`, $\omega_l$ preserves `cardParityBit = false` directly (`Papers.arxiv_2308_02684.omegaCut_mem_zeroParitySubgroup`), whereas a single application of $\lambda_l$ shifts `cardParityBit` uniformly to `true` across all `n` cards (`Papers.arxiv_2308_02684.lambdaCut_cardParityBit_odd` and concrete 5-card witness `Papers.arxiv_2308_02684.counterexample_lambdaCut_single_oddHummer`), acting as the exact odd-deck analogue of a 1-card CATO cut $\alpha$, with any two applications $\lambda_{l_1} \lambda_{l_2}$ returning to `zeroParitySubgroup n` (`Papers.arxiv_2308_02684.lambdaCut_mul_mem_zeroParitySubgroup`).
