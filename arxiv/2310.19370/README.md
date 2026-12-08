# Some Properties of Generalized Cayley Graphs (`arXiv:2310.19370v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *"Some properties of generalized Cayley graphs"* by **Qianfen Liao,
Weijun Liu, and Peng-Li Zhang** (`arXiv:2310.19370v2`, 2023).

## Scope & Verification

All definitions, propositions, lemmas, theorems, corollaries, and concrete examples in Sections 1–4
of `arXiv:2310.19370v2` are formalized in `Papers/arxiv-2310.19370/` (`namespace
Papers.arxiv_2310_19370`) and exported via `Papers/arxiv_2310_19370/`, verified under
**standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero external
megatheorems and zero open-conjecture hypotheses.

- **Reusable spectral prerequisite**: The Bussemaker–Cvetković (1976) order theorem for connected
  cubic integral graphs (`SimpleGraph.bussemakerCvetkovicOrders = {4, 6, 8, 10, 12, 20, 24, 30}`),
  fourth-minus-second moment integrality congruence, and canonical integral graph families ($K_4$,
  $K_{3,3}$, $Q_n$) are proved in `PaperLib/Combinatorics/SpectralGraph/CubicIntegral.lean`
  (Lemma 4.2; the illustrative gallery of all 13 cubic integral graphs in Figure 1 is represented by
  the order constraint and the reference carriers `⊤` on `Fin 4`, `completeBipartiteGraph (Fin 3)
  (Fin 3)`, and `hypercubeGraph 3` used in the paper's isomorphism arguments).
- **Source boundary & construction notes**: Three boundary/proof-step discrepancies in Section 4
  (Lemma 4.3 at $\mathbb{Z}_2^3$ and $\mathbb{Z}_4$, Lemma 4.7 at $n = 2$ where $T_8 \cong Q_8$,
  and Case 7 of Theorem 4.10 on $D_{10} \times \mathbb{Z}_3$) are proved as explicit
  counterexample theorems together with sharp repaired theorems, as detailed under
  [Formalization Notes](#formalization-notes) below.

## Formalization Notes

Three compiled-source boundary and proof-step discrepancies were encountered in Section 4 of
`some-properties-of-generalized-cayley-graphs.tex` (`arXiv:2310.19370v2`). Neither headline
classification theorem (Theorem 4.6 or Theorem 4.10) is affected in its conclusion.

1. **Section 4, Lemma 4.3 (`some-properties-of-generalized-cayley-graphs.tex:524-527`, `arXiv:2310.19370v2`)**:
   Citing Amooshahi and Taeri (2016, Theorem 1.2), Lemma 4.3 states that for an abelian group $G$
   admitting a square-free subset, $Cay^+(G, S)$ is connected and integral for every size-$3$
   square-free subset $S \subseteq G$ if and only if $G \cong \mathbb{Z}_2^2$, $\mathbb{Z}_2^3$,
   $\mathbb{Z}_6$, or $\mathbb{Z}_8$.
   - *Disconnected cubic Cayley sum graph on $\mathbb{Z}_2^3$*: In Amooshahi and Taeri (2016),
     connectedness is part of the hypothesis. Taking $S = \{(1, 1, a), (1, a, 1), (1, a, a)\}$
     ($a \neq 1$) in the index-$2$ subgroup $\{1\} \times \mathbb{Z}_2^2 \le \mathbb{Z}_2^3$ gives a
     disconnected cubic Cayley sum graph isomorphic to $2 K_4$
     (`Papers.arxiv_2310_19370.exists_not_connected_cayleySumGraph_card_three_zmod_two_cube`,
     `Papers.arxiv_2310_19370.not_forall_connected_cayleySumGraph_card_three_zmod_two_cube`).
   - *Vacuity on $\mathbb{Z}_4$*: On `Multiplicative (ZMod 4)`, the set of non-squares $\{g, g^3\}$
     is nonempty and square-free, while no square-free subset of size $3$ exists
     (`Papers.arxiv_2310_19370.not_exists_isSquareFreeSet_card_three_zmod_four`), so the size-$3$
     quantification holds vacuously (`Papers.arxiv_2310_19370.exists_nonempty_isSquareFreeSet_and_vacuous_zmod_four`),
     refuting the literal universally quantified biconditional
     (`Papers.arxiv_2310_19370.not_lemma_4_3_literal`).
   - *Sharp repaired statements (`Papers/arxiv-2310.19370/AbelianCayleySum.lean`)*:
     Assuming $G$ admits a connected cubic Cayley sum graph, every connected cubic Cayley sum graph
     of $G$ is integral iff $G \cong \mathbb{Z}_2^2, \mathbb{Z}_2^3, \mathbb{Z}_6,$ or
     $\mathbb{Z}_8$ (`Papers.arxiv_2310_19370.forall_connected_cayleySumGraph_card_three_isIntegral_iff`,
     `Set` form `Papers.arxiv_2310_19370.forall_connected_cayleySumGraph_card_three_set_isIntegral_iff`).
     Assuming $G$ admits a size-$3$ square-free subset, every cubic Cayley sum graph of $G$ is
     connected and integral iff $G \cong \mathbb{Z}_2^2, \mathbb{Z}_6,$ or $\mathbb{Z}_8$
     (`Papers.arxiv_2310_19370.forall_cayleySumGraph_card_three_connected_and_isIntegral_iff`,
     `Set` form `Papers.arxiv_2310_19370.forall_cayleySumGraph_card_three_set_connected_and_isIntegral_iff`).
     Because Theorem 4.6 handles elementary abelian $2$-groups in Case 1 and
     groups without size-$3$ square-free subsets ($\mathbb{Z}_4$) in Case 2, its Case 3 reduction to
     $\mathbb{Z}_6$ and $\mathbb{Z}_8$ and its main conclusion hold unchanged.

2. **Section 4, Lemma 4.7 (`some-properties-of-generalized-cayley-graphs.tex:594-602`, `arXiv:2310.19370v2`)**:
   Lemma 4.7 states that for any integer $n \ge 2$, the dicyclic group $T_{4n}$ admits a
   disconnected cubic generalized Cayley graph, taking $S = \{b, a^2 b, a^4 b\}$ under
   $\alpha : a \mapsto a,\, b \mapsto a^n b$.
   - *Counterexample at $n = 2$*: At $n = 2$ ($T_8 \cong Q_8$, `QuaternionGroup 2`), $a^4 = 1$ gives
     $a^4 b = b$, so $\{b, a^2 b, a^4 b\} = \{b, a^2 b\}$ has cardinality $2$ rather than $3$
     (`Papers.arxiv_2310_19370.quaternionGroupTwo_card_xa_zero_two_four_eq_two`). Moreover, every
     cubic generalized Cayley graph of $Q_8$ is isomorphic to $Q_3$ (`hypercubeGraph 3`) and is
     therefore connected (`Papers.arxiv_2310_19370.not_exists_disconnected_cubic_genCayleyGraph_quaternionGroup_two`,
     matching Case 2 of Theorem 4.10), directly refuting the literal universal statement for all
     $n \ge 2$ (`Papers.arxiv_2310_19370.not_lemma_4_7_literal`).
   - *Sharp repaired statement (`Papers/arxiv-2310.19370/NonAbelianInfiniteFamilies.lean`)*:
     For every integer $n \ge 3$ (covering all orders $T_{12}, T_{20}, T_{24}$ used in Proposition 4.9
     and Theorem 4.10), $\{b, a^2 b, a^4 b\}$ has cardinality $3$ and induces a disconnected cubic
     generalized Cayley graph on `QuaternionGroup n`
     (`Papers.arxiv_2310_19370.exists_disconnected_cubic_genCayleyGraph_quaternionGroup`,
     `Set` form `Papers.arxiv_2310_19370.exists_disconnected_cubic_genCayleyGraph_set_quaternionGroup`).

3. **Section 4, Proof of Theorem 4.10, Case 7 (`some-properties-of-generalized-cayley-graphs.tex:813-814`, `arXiv:2310.19370v2`)**:
   For $D_{10} \times \mathbb{Z}_3$, Case 7 defines the involutory automorphism
   $\alpha_{11} : (e, 1) \mapsto (e, 1),\, (a, 0) \mapsto (a^{-1}, 0),\, (b, 0) \mapsto (a^2 b, 0)$
   and takes $S_{11} = \{(a, 0), (a, 1), (a, 2)\}$.
   - *Counterexample*: Since $a$ has odd order $5$ in $D_{10}$, $g = (a^3, 0)$ gives
     $\alpha_{11}(g^{-1}) g = (a, 0) \in \omega_{\alpha_{11}}(D_{10} \times \mathbb{Z}_3)$, so
     $S_{11}$ is not a generalized Cayley subset under Definition 1.1
     (`Papers.arxiv_2310_19370.not_isGenCayleySet_dihedralGroup_five_prod_zmod_three_rotation_set`).
   - *Repaired construction (`Papers/arxiv-2310.19370/NonAbelianCaseWitnesses.lean`)*:
     Replacing $a$ with the $\alpha_{11}$-fixed reflection $a b = b a^4$ gives the generalized
     Cayley subset $S'_{11} = \{(ab, 0), (ab, 1), (ab, 2)\}$ of size $3$ under the same
     $\alpha_{11}$, generating a proper subgroup of order $6 < 30$ and yielding a disconnected cubic
     generalized Cayley graph on `DihedralGroup 5 × Multiplicative (ZMod 3)`
     (`Papers.arxiv_2310_19370.exists_disconnected_cubic_genCayleyGraph_dihedralGroup_five_prod_zmod_three`).

4. **Omitted EPS figure assets in source bundle**:
   The arXiv source directory `arXiv:2310.19370` contains only the LaTeX manuscript
   and does not include the external EPS image files (`graph_1.eps`, `graph_3.eps`, `graph_4.eps`,
   `graph_5.eps`). All mathematical claims depending on those examples and classifications are
   established directly in Lean without relying on figure files (in particular, the $D_{10}$
   non-integrality witness in Case 3 of Theorem 4.10 is proved directly from the fourth-minus-second
   moment divisibility obstruction $12 \nmid 160$).

## Source & Attribution

- **Title**: *Some properties of generalized Cayley graphs*
- **Author(s)**: Qianfen Liao, Weijun Liu, Peng-Li Zhang
- **Copyright**: Copyright © 2023 Qianfen Liao, Weijun Liu, Peng-Li Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.19370 (`arXiv:2310.19370v2`); arXiv math.CO (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Map

| Module | Source Coverage (`arXiv:2310.19370v2`) | Key Declarations (`namespace Papers.arxiv_2310_19370`) |
| :--- | :--- | :--- |
| `Defs.lean` | Section 1: involutory automorphisms, square-free sets, $\omega_\alpha / \Omega_\alpha / \mho_\alpha$ partition | `IsInvolutory`, `invAut`, `IsSquareFreeSet`, `omegaElem`, `genCayleyOmega`, `genCayleyBigOmega`, `genCayleyMho`, `genCayleyOmega_union_bigOmega_union_mho` |
| `GenCayleyGraph.lean` | Section 1, Definition 1.1, odd-degree parity remark, Cayley sum graphs $Cay^+(G, S)$ | `IsGenCayleySet`, `genCayleyGraph`, `genCayleyGraph_one`, `IsGenCayleySet.inter_genCayleyBigOmega_nonempty_of_odd`, `cayleySumGraph`, `cayleySumGraph_eq_genCayleyGraph_invAut` |
| `BipartiteStab.lean` | Section 2: right-translation stabilizer $G_\alpha(S)$ Proposition and Lemma 2.2 | `genCayleyRightStab`, `mulRight_image_inter_genCayleyGraph_aut_eq`, `genCayleyOmegaSubgroup`, `zpow_mul_zpow_mem_genCayleyOmega` |
| `BipartiteCriterion.lean` | Section 2: Lemma 2.3, inline power fact, Theorem 2.4, Examples 2.5 & 2.6 | `exists_odd_isCycle_of_exists_odd_closedWalk`, `not_isBipartite_genCayleyGraph_iff`, `isBipartite_genCayleyGraph_z14ExampleSet`, `not_isBipartite_genCayleyGraph_z2SqZ6ExampleSet` |
| `ConnectedWalks.lean` | Section 3: Proposition 3.1, even-walk class $\Theta$, Lemmas 3.2–3.4 | `IsGenCayleySet.inv_mul_mem_inv_mul_self_iff_exists_walk_two`, `genCayleyEvenClassOne`, `IsGenCayleySet.genCayleyEvenClassOne_eq_and_natCard_le`, `IsGenCayleySet.map_closure_inv_mul`, `IsGenCayleySet.connectedComponent_one_supp_eq` |
| `ConnectedCriteria.lean` | Section 3: Theorems 3.5, 3.6, 3.7, and Abelian Remark | `IsGenCayleySet.connected_genCayleyGraph_iff_coset`, `IsGenCayleySet.connected_genCayleyGraph_iff`, `IsGenCayleySet.tfae_isBipartite_of_connected`, `IsGenCayleySet.connected_genCayleyGraph_comm_iff` |
| `Bridges.lean` | Section 4: Lemmas 4.1, 4.2 bridge, 4.4, 4.5, `MulEquiv` transport, $Q_3$ recognition | `genCayleyConjIso`, `natCard_mem_bussemakerCvetkovicOrders_of_all_cubic_genCayley`, `connected_of_tensorProd`, `IsGenCayleySet.tensorProd_genCayleyGraph_eq`, `nonempty_iso_hypercube_three_of_bipartite_four` |
| `AbelianCayleySum.lean` | Section 4: Lemma 4.3 counterexamples, literal refutation, and sharp repaired characterizations | `exists_not_connected_cayleySumGraph_card_three_zmod_two_cube`, `exists_nonempty_isSquareFreeSet_and_vacuous_zmod_four`, `not_lemma_4_3_literal`, `forall_connected_cayleySumGraph_card_three_isIntegral_iff`, `forall_cayleySumGraph_card_three_connected_and_isIntegral_iff`, `forall_connected_cayleySumGraph_card_three_set_isIntegral_iff`, `forall_cayleySumGraph_card_three_set_connected_and_isIntegral_iff` |
| `AbelianCubic.lean` | Section 4: Theorem 4.6 (finite abelian cubic classification: $\mathbb{Z}_6, \mathbb{Z}_2^3, \mathbb{Z}_8$) | `forall_cubic_genCayleyGraph_connected_and_isIntegral_comm_finset_iff`, `forall_cubic_genCayleyGraph_connected_and_isIntegral_comm_iff` |
| `SmallGroupModels.lean` | Section 4: semidirect-product models $F_{5,4}$, $U_{24}$, $V_{24}$, $U_{30}$ and presentation lifts | `Frobenius20`, `MetacyclicU24`, `SemidirectV24`, `MetacyclicU30`, `splitMetacyclicMulEquiv`, `semidirectV24MulEquiv` |
| `NonAbelianSmallPositive.lean` | Section 4: positive cubic classifications on $D_6$, $Q_8$, and $D_8$ | `connected_and_isIntegral_of_cubic_genCayleyGraph_dihedralGroup_three`, `connected_and_isIntegral_of_cubic_genCayleyGraph_quaternionGroup_two`, `connected_and_isIntegral_of_cubic_genCayleyGraph_dihedralGroup_four` |
| `NonAbelianInfiniteFamilies.lean` | Section 4: Lemma 4.7 ($n = 2$ counterexample, literal refutation, & $n \ge 3$ repair), Lemma 4.8, Proposition 4.9 | `not_lemma_4_7_literal`, `exists_disconnected_cubic_genCayleyGraph_quaternionGroup`, `exists_disconnected_cubic_genCayleyGraph_set_quaternionGroup`, `exists_disconnected_cubic_genCayleyGraph_set_dihedralGroup_two_mul`, `forall_cubic_genCayleyGraph_dihedralGroup_two_mul_connected_and_isIntegral_iff`, `exists_disconnected_cubic_genCayleyGraph_dihedralGroup_three_prod_zmod_four` |
| `NonAbelianCaseWitnesses.lean` | Section 4: Theorem 4.10 Cases 3–7 non-integral and disconnected witnesses (+ Case 7 repair) | `exists_connected_not_isIntegral_cubic_genCayleyGraph_dihedralGroup_five`, `exists_disconnected_cubic_genCayleyGraph_alternatingGroup_fin_four`, `not_isGenCayleySet_dihedralGroup_five_prod_zmod_three_rotation_set`, `exists_disconnected_cubic_genCayleyGraph_dihedralGroup_five_prod_zmod_three` |
| `SpecialLinearTwoThree.lean` | Section 4: Theorem 4.10 Case 6 non-existence of cubic generalized Cayley graphs on $\mathrm{SL}(2, 3)$ | `genCayleyOmega_sl23Aut7`, `genCayleyOmega_sl23Aut8`, `isConj_sl23Aut7_or_sl23Aut8_of_isInvolutory`, `not_exists_cubic_genCayleyGraph_specialLinearGroup_two_zmod_three` |
| `SmallOrderNonAbelian.lean` | Section 4: non-abelian group isomorphism classifications for orders $4, 6, 8, 10, 12, 20, 30$ | `isMulCommutative_of_natCard_eq_four`, `nonempty_mulEquiv_of_natCard_eq_six`, `nonempty_mulEquiv_of_natCard_eq_eight`, `nonempty_mulEquiv_of_natCard_eq_twelve`, `nonempty_mulEquiv_of_natCard_eq_twenty`, `nonempty_mulEquiv_of_natCard_eq_thirty` |
| `OrderTwentyFourSylowFour.lean` | Section 4: order-$24$ non-abelian classification when $n_3 = 4$ ($S_4$, $A_4 \times \mathbb{Z}_2$, $\mathrm{SL}(2, 3)$) | `nonempty_mulEquiv_of_natCard_eq_twenty_four_sylow_four` |
| `OrderTwentyFourNonAbelian.lean` | Section 4: full $12$-group non-abelian classification for order $24$ | `nonempty_mulEquiv_of_natCard_eq_twenty_four` |
| `NonAbelianClassification.lean` | Section 4: Theorem 4.10 ($D_6, D_8, Q_8$) and unified finite-group classification | `forall_cubic_genCayleyGraph_connected_and_isIntegral_noncomm_finset_iff`, `forall_cubic_genCayleyGraph_connected_and_isIntegral_noncomm_iff`, `forall_cubic_genCayleyGraph_connected_and_isIntegral_finset_iff`, `forall_cubic_genCayleyGraph_connected_and_isIntegral_iff` |
