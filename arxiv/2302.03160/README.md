# Stretching Maps for Tensors (`arXiv:2302.03160v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Stretching maps for tensors*
- **Author(s)**: Vyacheslav Futorny, Mikhail Neklyudov, Kaiming Zhao
- **Copyright**: Copyright © 2023 Vyacheslav Futorny, Mikhail Neklyudov, Kaiming Zhao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.03160 (`arXiv:2302.03160v1`, 2023-02-06); arXiv math.RT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all definitions, lemmas, propositions, theorems, corollaries, and
worked examples in Sections 2–5 of *Stretching maps for tensors* (`arXiv:2302.03160v1`), proved
in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Section 2 (Stretching maps & permutation operators)**: equivalence relation `\sim_F`,
  dot-product maps `F_{\overline{k}}`, matrix and vector stretching maps `\rho_F` and `\rho_F^0`,
  injectivity for injective `F` (`thm:Injectivity`), and permutation operators `R_\sigma` under
  the fiber-compatibility hypothesis `IsSubPermCompatible` (with a counterexample showing
  non-well-definedness for general `F`; see `## Formalization Notes`).
- **Section 3 (Convolution algebra)**: convolution product `T^1 \ast T^2` (`def:product`) and
  vector action `T \ast x`, algebra/module homomorphism properties `\rho_F(T^1 \ast T^2) =
  \rho_F(T^1)\rho_F(T^2)` and `\rho_F^0(T \ast x) = \rho_F(T)\rho_F^0(x)` (`thm:ProductProp`),
  associativity and action of `\mathrm{Id}`, adjoint operator `\star` (`lem:Adjoint`), finite-set
  restriction `\rho_F^{\mathbb{A}}`, multiplicativity of the hyperdeterminant `\kappa`
  (`cor:Hyperdet`), and finite-fiber / finite-box extensions to potentially infinite index sets.
- **Section 4 (Tensor product map & Jordan canonical form)**: tensor-product stretching maps
  `\rho_{n_1,\ldots,n_l}` and `\rho^0_{n_1,\ldots,n_l}` on `PiTensorProduct`, algebra
  isomorphism onto `\mathrm{Mat}(n_1 \cdots n_l)` (`cor:ProductRule_1`, `cor:RhoProperties`),
  Kronecker-product identification for `l = 2`, transpose and similarity properties
  (`cor:RhoProperties-star`, including the sharp dimension order in part (a)), mode permutation
  operators `R_\sigma` (including the sharp equal-dimension hypothesis in part (a)), direct-sum
  and swap identities (`lem:SumTensor`), explicit block-expansion formula for
  `\rho_{\overline{\mu}_m,\overline{\nu}_n}(C \otimes D)` (`thm:JF`), and the complete four-case
  Jordan canonical form classification of `\rho_{p,q}(J_p(a) \otimes J_q(b))` over `\mathbb{C}`
  (with the eigenvalue `0` in Parts (2) and (3) documented and proved in sharp form; see
  `## Formalization Notes`).
- **Section 5 (Rectangular sets, universal tensor map & averaging)**: similarity of injective
  rectangular stretching maps to `\rho_{\mathrm{TP}}` (`thm:UnitaryEquivalence`), universal
  tensor product map `\rho_{F_{\mathrm{en}}}` on `\mathbb{Z}^l` (`def:UTP`), fiber-normalized
  averaging operator `\widetilde{\Psi}` factoring `\rho_F` through an injective stretching map
  (with counterexamples for the unnormalized `\Psi` of `def:AveragingOperator`; see
  `## Formalization Notes`), and worked examples `ex:ex_a` through `ex:ex_d`.

All declarations live inside `namespace Papers.arxiv_2302_03160` and are stated on canonical
`Mathlib` and `PaperLib` carriers (`Matrix`, `PiTensorProduct`, `Matrix.colMajorEquiv`,
`Matrix.modeKronOp`, `Matrix.upperJordanBlock`, `Matrix.jordanNormalMatrix`, `Matrix.IsSimilar`).

## Module Map

| Module | Source Section(s) | Main Contents |
| :--- | :--- | :--- |
| `Papers/arxiv_2302_03160/` | Sections 2–5 | Root re-export of all public modules |
| `Papers/arxiv-2302.03160/Defs.lean` | Sections 2–3 | `stretchingRel`, `dotProductMap`, `stretchingMap`, `stretchingMapInf`, `vecStretchingMap`, `vecStretchingMapInf`, `convMul`, `convAction`, `adjointTensor`, `restrictedStretchingMap`, `hyperdet`, `permOp` |
| `Papers/arxiv-2302.03160/TensorProductMap.lean` | Section 4 | `rectSet`, `tensorProductMap`, `vecTensorProductMap`, `tensorConvMul`, `tensorHyperdet`, `tensorAdjoint`, `isSimilar_tensorProductMap_tprod`, `permTensorProductMap` |
| `Papers/arxiv-2302.03160/Rectangular.lean` | Section 5 | `isSimilar_restrictedStretchingMap_tpMap`, `universalTensorMap`, `averagingOp`, `normalizedAveragingOp`, `exA_*`–`exD_*` |
| `Papers/arxiv-2302.03160/JordanClassification.lean` | Section 4 | `isSimilar_tensorProductMap_swap`, `isSimilar_tensorProductMap_blockDiagTwo`, `tensorProductMap_jordanDirectSum_eq`, Jordan canonical forms for `a = 0` or `b = 0` |
| `Papers/arxiv-2302.03160/PolyGrid.lean` | Section 4 (helper) | Internal polynomial-grid model (`finrank_ker_polyGridDeriv_pow`) supporting `JordanForm.lean` |
| `Papers/arxiv-2302.03160/JordanForm.lean` | Section 4 | `isSimilar_tensorProductMap_jordan_mul_ne_zero` (Jordan canonical form for `ab \neq 0`) |
| `Papers/arxiv-2302.03160/JordanCorollaries.lean` | Section 4 | Part (3) zero-eigenvalue counterexample, general non-commutativity (`m \ge 2`), multi-factor Jordan existence, and non-degenerate witnesses |

## Formalization Notes

1. **Well-definedness of `R_\sigma` on `\rho_F(\mathrm{Mat}(\mathbb{A}))` (`main.tex:190-200`, `arXiv:2302.03160v1`, Section 2, Definition 2.3 and Remark)**:
   The source states that `R_\sigma(\rho_F(T)) := \rho_{F \circ \sigma}(T)` is well-defined on
   `\rho_F(\mathrm{Mat}(\mathbb{A}))` for an arbitrary `F : \mathbb{A} \to \mathbb{Z}` and any
   `\sigma \in S_l` with `\sigma(\mathbb{A}) \subset \mathbb{A}`. When `F` is not injective,
   two matrices `T_1, T_2` can satisfy `\rho_F(T_1) = \rho_F(T_2)` while
   `\rho_{F \circ \sigma}(T_1) \neq \rho_{F \circ \sigma}(T_2)`. Well-definedness holds under the
   sharp fiber-compatibility condition `F(\overline{i}) = F(\overline{j}) \implies F(\sigma(\overline{i})) = F(\sigma(\overline{j}))`
   (`Papers.arxiv_2302_03160.IsSubPermCompatible`, automatic when `F` is injective).
   Counterexample: `Papers.arxiv_2302_03160.erratum_permOp_not_wellDefined_witness`; non-injective
   compatible witness: `Papers.arxiv_2302_03160.isSubPermCompatible_witness`; repaired operator and
   laws: `Papers.arxiv_2302_03160.permOp`, `Papers.arxiv_2302_03160.permOp_comp`,
   `Papers.arxiv_2302_03160.permOp_inv`, `Papers.arxiv_2302_03160.permOpLinearEquiv`.

2. **Dimension order in transpose identity and mode permutations (`main.tex:505-510,532-541`, `arXiv:2302.03160v1`, Section 4, Corollary 4.3(a) and Proposition 4.5(a))**:
   - Corollary 4.3(a) prints `(\rho_{n_1,\ldots,n_l}(T))^{\mathrm{t}} = \rho_{n_l,\ldots,n_1}(\star T)`,
     reversing `(n_1,\ldots,n_l)`, whereas transposition swaps `(I, J) \mapsto (J, I)` using the
     same mixed-radix weights `(1, n_1, n_1 n_2, \ldots)`, giving
     `(\rho_{n_1,\ldots,n_l}(T))^{\mathrm{t}} = \rho_{n_1,\ldots,n_l}(\star T)`.
     Counterexample: `Papers.arxiv_2302_03160.erratum_transpose_tensorProductMap_reverse_false`;
     repaired theorem: `Papers.arxiv_2302_03160.transpose_tensorProductMap`.
   - Proposition 4.5(a) invokes Definition 2.3 on `\mathbb{A} = \prod_{s=1}^l \{0,\ldots,n_s-1\}`
     with `R_\sigma(\rho_{n_1,\ldots,n_l}(B_1 \otimes \cdots \otimes B_l)) = \rho_{n_{\sigma(1)},\ldots,n_{\sigma(l)}}(B_{\sigma(1)} \otimes \cdots \otimes B_{\sigma(l)})`.
     As an instance of Definition 2.3 (`\sigma(\mathbb{A}) \subset \mathbb{A}`), this requires
     `n_{\sigma(s)} = n_s`; for distinct dimensions, `F_{\mathrm{TP}} \circ \sigma` does not agree
     with the mixed-radix map for `(n_{\sigma(1)},\ldots,n_{\sigma(l)})`.
     Counterexample: `Papers.arxiv_2302_03160.erratum_permTensorProductMap_unequalDims_false`;
     repaired declarations: `Papers.arxiv_2302_03160.permTensorProductMap_tprod`,
     `Papers.arxiv_2302_03160.isSimilar_permTensorProductMap_of_dim_eq`, and
     `Papers.arxiv_2302_03160.permTensorProductMap_eq_permOp_of_dim_eq`.

3. **Eigenvalue in Parts (2) and (3) of the Jordan classification theorem (`main.tex:622-637`, `arXiv:2302.03160v1`, Section 4)**:
   In Parts (2) and (3), the source prints `\bigoplus_{k=1}^p J_q(a)` (for `a \neq 0`, `b = 0`) and
   `\bigoplus_{k=1}^q J_p(b)` (for `a = 0`, `b \neq 0`). Since `J_q(0)^q = 0` and `\rho_{p,q}` is an
   algebra homomorphism sending `A \otimes B` to `B \otimes_K A`, `\rho_{p,q}(J_p(a) \otimes J_q(0))`
   and `\rho_{p,q}(J_p(0) \otimes J_q(b))` are nilpotent, so their Jordan blocks have eigenvalue `0`
   rather than `a` or `b`.
   Counterexamples: `Papers.arxiv_2302_03160.erratum_jordan_right_zero_eig_false`,
   `Papers.arxiv_2302_03160.erratum_jordan_left_zero_eig_false`; repaired theorems:
   `Papers.arxiv_2302_03160.isSimilar_tensorProductMap_jordan_right_zero`,
   `Papers.arxiv_2302_03160.isSimilar_tensorProductMap_jordan_left_zero`.

4. **Fiber normalization in the averaging operator `\Psi` (`main.tex:700-717`, `arXiv:2302.03160v1`, Section 5, Definition 5.4 and Theorem)**:
   For `\Psi(T) := \mathrm{Id} \ast (T \ast \mathrm{Id})`, we have
   `\rho_F(\Psi(T))_{a,b} = |F^{-1}(a)| \cdot |F^{-1}(b)| \cdot \rho_F(T)_{a,b}`, so
   `\rho_F(\Psi(T)) \neq \rho_F(T)` when fibers have size `> 1`, and for non-injective `F` on a
   finite rectangular set `|F(\mathbb{A})| < |\mathbb{A}|`, so `\rho_F^{\mathbb{A}}` on
   `\mathrm{range}(\Psi)` maps into smaller matrices than `\rho_{\mathrm{TP}}^f`. Over a
   characteristic-zero field, dividing by `|F^{-1}(F(\overline{i}))| \cdot |F^{-1}(F(\overline{j}))|`
   yields `\widetilde{\Psi}` (`normalizedAveragingOp` and `normalizedAveragingOpInf`) satisfying
   `\rho_F(\widetilde{\Psi}(T)) = \rho_F(T)` with `\rho_F` injective on `\mathrm{range}(\widetilde{\Psi})`.
   Counterexamples: `Papers.arxiv_2302_03160.erratum_averagingOp_stretchingMap_ne_witness`,
   `Papers.arxiv_2302_03160.erratum_averagingOp_range_card_lt_witness`; repaired declarations:
   `Papers.arxiv_2302_03160.stretchingMap_averagingOp`,
   `Papers.arxiv_2302_03160.normalizedAveragingOp`,
   `Papers.arxiv_2302_03160.stretchingMap_normalizedAveragingOp`,
   `Papers.arxiv_2302_03160.stretchingMap_injOn_range_normalizedAveragingOp`,
   `Papers.arxiv_2302_03160.normalizedAveragingOpInf`,
   `Papers.arxiv_2302_03160.stretchingMapInf_normalizedAveragingOpInf`,
   `Papers.arxiv_2302_03160.stretchingMapInf_injOn_range_normalizedAveragingOpInf`,
   `Papers.arxiv_2302_03160.stretchingMapInf_eq_universalTensorMap`.
