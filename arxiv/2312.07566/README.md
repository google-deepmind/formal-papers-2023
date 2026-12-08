# Formalization of `arXiv:2312.07566`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the symbolic-arithmetic color system, red-black tree invariants,
double-black node removal procedure, exact soundness boundary, structural impossibility results,
and worked deletion illustrations from `arXiv:2312.07566v1`, verified strictly under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *A symbolic-arithmetic for teaching double-black node removal in red-black trees*
- **Author(s)**: Kennedy E. Ehimwenma, Junfeng Wang, Ze Zheng, Hongyu Zhou
- **Copyright**: Copyright © 2023 Kennedy E. Ehimwenma, Junfeng Wang, Ze Zheng, Hongyu Zhou (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.07566 (`arXiv:2312.07566v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

This formalization models red-black trees and extended double-black states over Mathlib's
`BinaryTree` and `Cslib.DataStructure.SearchTree.{elements, Ordered}` from `CslibFrontier`, and
establishes the exact mathematical behavior of the paper's symbolic-arithmetic deletion method:

- **Sound definitions, algebra, and BST semantics**: All seven red-black tree properties (Section
  2.1(a)–(g)), the symbolic color operations Eq. (1)–(6) (Section 3.1), weight conservation and
  invertibility on Eq. (1)–(4), failure of weight conservation on Eq. (5)–(6), the Section 3.1
  non-transposition remark (`paper.md:89`), BST predecessor-splicing deletion (`bstDeleteRaw`),
  exact key-set semantics (`elements_symbolicDelete`), BST preservation (`isBST_symbolicDelete`),
  and height-bounded termination (`removeDBSteps_le_height`) are proved unconditionally under
  standard Lean axioms.
- **Exact soundness characterization**: The paper's rotation-free bottom-up symbolic transfer
  procedure (`doubleBlackRemoval` / `symbolicDelete`) yields a valid red-black tree **if and only
  if** every sibling encountered along the upward propagation of `DB` (until absorption at a red
  ancestor or termination at the root) is a black internal node with two black children
  (`RBTree.isRedBlackTree_doubleBlackRemoval_iff`, `RBTree.isRedBlackTree_symbolicDelete_iff`).
  All seven worked deletion illustrations from Section 4.1 (Figs. 4–10 and Tables 1–3, 5) satisfy
  this condition and are formally verified.
- **Refutation of unrestricted rotation-free balancing**: The paper's unrestricted claim in
  Section 4 (`paper.md:111`) and Algorithm `DoubleBlack Removal` (`paper.md:247-279`) that the
  rotation-free symbolic-arithmetic procedure balances *any* red-black tree after deletion is
  disproved by concrete valid red-black trees (see `## Disproved Unrestricted Claims` and
  `## Formalization Notes` below), and proved irreparable without tree rotations
  (`no_redBlackColoring_of_nil_left_deep_right`).

## Disproved Unrestricted Claims

- **Section 4 (`paper.md:111`, `arXiv:2312.07566`)** — the claim that the rotation-free
  symbolic-arithmetic rules rebalance any red-black tree is disproved for full red-black validity
  (`NoConsecutiveRed` / Properties 2.1(d) & (f)) by
  `Papers.arxiv_2312_07566.RBTree.refuted_symbolicDelete_preserves_isRedBlackTree` on the
  verified 4-node red-black tree `Papers.arxiv_2312_07566.RBTree.cexRedNephewTree` (deleting
  black leaf `5` when black sibling `20` has red child `15` yields consecutive red nodes `20` and
  `15`), and proved structurally irreparable without tree rotations by
  `Papers.arxiv_2312_07566.RBTree.no_rotationFree_recoloring_cexRedNephew`.
- **Algorithm `DoubleBlack Removal` (`paper.md:247-279`, `arXiv:2312.07566`)** — black-height
  balancing under Eq. (6) (`red - black = black`) is disproved for `BlackBalanced` (Property
  2.1(e)) by `Papers.arxiv_2312_07566.RBTree.refuted_symbolicDelete_preserves_blackBalanced` on
  the verified 5-node red-black tree `Papers.arxiv_2312_07566.RBTree.cexRedSiblingTree` (deleting
  black leaf `5` when sibling `20` is red yields root-to-leaf path black weights
  `[2, 4, 4, 4, 4]`), and proved structurally irreparable without tree rotations by
  `Papers.arxiv_2312_07566.RBTree.no_rotationFree_recoloring_cexRedSibling` (both instances of
  `Papers.arxiv_2312_07566.RBTree.no_redBlackColoring_of_nil_left_deep_right`).
  Standing-hypothesis non-vacuity for the exact rotation-free characterization is witnessed on a
  7-node height-3 red-black tree with multi-level upward `DB` propagation by
  `Papers.arxiv_2312_07566.RBTree.nonvacuity_multiStep_rotationFree`.
- **Downstream coverage**: all Section 4.1 worked illustrations (Figs. 4–10 and Tables 1–3, 5)
  lie inside the verified `RotationFreeDB` regime and are proved in full; Section 4.3 reports
  qualitative student feedback rather than mathematical claims.

## Module Overview

- `Papers/arxiv_2312_07566/`: top-level re-export module.
- `Papers/arxiv_2312_07566/Defs.lean`: `Color`, `RBTree`, Section 2.1 invariants (a)–(g)
  (`IsRedBlackTree`), and intermediate `ValidDBState`.
- `Papers/arxiv_2312_07566/ColorAlgebra.lean`: Section 3.1 Eq. (1)–(6), weight conservation on
  Eq. (1)–(4), non-conservation on Eq. (5)–(6), and non-transposition proofs (`paper.md:89`).
- `Papers/arxiv_2312_07566/Algorithm.lean`: `clearRootDB`, `symbolicTransferLocal`,
  `removeDBUpward`, `removeDBSteps`, `doubleBlackRemoval`, `bstDeleteRaw`, `symbolicDelete`,
  unconditional `bstDeleteRaw_spec`, BST/element preservation, and `removeDBSteps_le_height`.
- `Papers/arxiv_2312_07566/Soundness.lean`: local transfer `↔` characterizations
  (`blackBalanced_symbolicTransferLocal_*_iff`, `noConsecutiveRed_symbolicTransferLocal_*_iff`),
  exact global characterizations (`isRedBlackTree_doubleBlackRemoval_iff`,
  `isRedBlackTree_symbolicDelete_iff`), and DB-free deletion soundness.
- `Papers/arxiv_2312_07566/Refutations.lean`: structural impossibility theorems, concrete
  counterexample refutations, formal verification of Section 4.1 Figs. 4–10 and Tables 1–3 & 5,
  and multi-step non-vacuity witness.

## Main Formalized Results

| Source item (`paper.md`) | Lean declaration (`Papers.arxiv_2312_07566`) | Status |
| :--- | :--- | :--- |
| Section 2.1(a)–(g) (`paper.md:38-47`) | `RBTree.IsRedBlackTree`, `RBTree.redChildrenBlack_iff_noConsecutiveRed` | Formalized |
| Section 3.1 Eq. (1)–(6) (`paper.md:78-87`) | `Color.eq1_black_add_black` .. `Color.eq6_red_sub_black`, `Color.blackWeight_addBlack`, `Color.blackWeight_subBlack_of_ne_red` | Formalized |
| Section 3.1 non-transposition (`paper.md:89`) | `Color.subBlack_not_injective`, `Color.eq6_transposition_contradiction`, `Color.add_left_cancel_fails` | Formalized |
| Section 3 & 4.1–4.2 algorithm (`paper.md:67, 99-103, 115, 247-279`) | `RBTree.symbolicTransferLocal`, `RBTree.doubleBlackRemoval`, `RBTree.symbolicDelete`, `RBTree.bstDeleteRaw_spec`, `RBTree.removeDBSteps_le_height` | Formalized |
| Exact soundness boundary (`paper.md:67, 111, 247-279`) | `RBTree.isRedBlackTree_doubleBlackRemoval_iff`, `RBTree.isRedBlackTree_symbolicDelete_iff` | Sharp characterization |
| Unrestricted balancing claim (`paper.md:111, 247-279`) | `RBTree.refuted_symbolicDelete_preserves_isRedBlackTree`, `RBTree.refuted_symbolicDelete_preserves_blackBalanced`, `RBTree.no_redBlackColoring_of_nil_left_deep_right` | Refuted (irreparable without rotations) |
| Section 4.1 Figs. 4–10 & Tables 1–3, 5 (`paper.md:117-243`) | `RBTree.fig4_sound`, `RBTree.fig5_table1_sound`, `RBTree.fig6_table2_sound`, `RBTree.fig7_table3_sound`, `RBTree.fig8_sound`, `RBTree.fig9_sound`, `RBTree.fig10_table5_sound` | Formalized |

## Formalization Notes

1. **Scope of rotation-free symbolic rebalancing (`paper.md:111, 247-279`, `arXiv:2312.07566`)**:
   The paper's symbolic transfer rule `-B(U), -B(S), +B(P)` corresponds precisely to the
   rotation-free black-sibling push-up case of red-black tree deletion. As proved in
   `RBTree.isRedBlackTree_doubleBlackRemoval_iff`, the procedure preserves all red-black tree
   invariants if and only if every sibling encountered before hitting a red ancestor or the root is
   black with two black children (`RotationFreeDB`). Outside this regime,
   `RBTree.refuted_symbolicDelete_preserves_isRedBlackTree` (black sibling with a red child) and
   `RBTree.refuted_symbolicDelete_preserves_blackBalanced` (red sibling via Eq. (6)) show that the
   algorithm breaks Properties 2.1(d)/(f) and 2.1(e), respectively; moreover,
   `RBTree.no_redBlackColoring_of_nil_left_deep_right` proves that no rotation-free recoloring of
   those post-deletion tree shapes can be a valid red-black tree. This aligns with the authors'
   closing remark in Section 5 (`paper.md:328`) noting the extension to node rotations as future
   work.
2. **Equations (5)–(6) and table citation discrepancies (`paper.md:84-85, 185, 224-243`, `arXiv:2312.07566`)**:
   Under the black-weight map (`red ↦ 0`, `black ↦ 1`, `doubleBlack ↦ 2`), Eq. (1)–(4) are
   weight-conserving mutual inverses between `{R, B}` and `{B, DB}`, whereas Eq. (5)
   (`red + double black = black`, `0 + 2 ≠ 1`) and Eq. (6) (`red - black = black`, `0 - 1 ≠ 1`)
   do not conserve black weight (`Color.eq5_not_weight_conserving`,
   `Color.eq6_not_weight_conserving`). In the worked tables, Table 3 Step 2 (`paper.md:185`) prints
   `red(5) + black = black` for operated node `15`; Table 4 Step 4 (`paper.md:228`) writes
   `black(30) - red = red` citing Eq. (6); and Table 5 Step 3 (`paper.md:240`) writes
   `black(30) - black = red` citing Eq. (6) rather than Eq. (3) (the actual transition
   `B(30) - B = R(30)` uses Eq. (3) and is verified in `RBTree.fig10_table5_sound`).
3. **Property 2.1(e) phrasing (`paper.md:44`, `arXiv:2312.07566`)**:
   Item (e) in Section 2.1 writes "the same number of nodes" (omitting "black"), whereas the
   Abstract (`paper.md:10`), Section 1 (`paper.md:21`), Section 2.1 prose (`paper.md:51`), and
   Section 3.2 (`paper.md:107`) all specify equal numbers of *black* nodes along every simple path
   from a node to descendant leaves. We formalize the intended black-height invariant
   (`RBTree.HasBlackHeight` / `RBTree.BlackBalanced`).
4. **Empirical classroom feedback (`paper.md:286-325`)**:
   Section 4.3 (Tables 6–7) reports qualitative student responses to the teaching method rather
   than mathematical statements and is outside formal proof scope.
