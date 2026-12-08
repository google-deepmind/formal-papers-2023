# A Partition Formula from Idempotents (`arXiv:2308.10177v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Charlotte Aten, *A partition formula from idempotents*
(`arXiv:2308.10177v1`).

## Formalization Notes

1. **Section 4, line 183 (`idempotents2023.tex`, `arXiv:2308.10177v1`) — Reversed composition order in the coordinate-shift map $\alpha$**
   - **Compiled source statement**: Following Definition 1 (`The group G_U`, lines 179–181), line
     183 defines $\alpha(h)((a_u)_{u \in U}) \coloneqq (a_{h(u)})_{u \in U}$ for
     $h \in H_U = \Sigma(U)$ and $(a_u)_{u \in U} \in K_U = A_U^U$, and writes
     $$(\alpha(h_1) \circ \alpha(h_2))((a_u)_{u \in U}) = \alpha(h_1)((a_{h_2(u)})_{u \in U})
       = (a_{h_1 h_2(u)})_{u \in U} = \alpha(h_1 h_2)((a_u)_{u \in U}),$$
     stating that $\alpha$ is a group homomorphism.
   - **Note**: Throughout `arXiv:2308.10177v1`, permutations act on the left and
     compose left-to-right as $(\tau \sigma)(x) = \tau(\sigma(x))$ (see Section 2, line 114;
     Section 4, lines 188–189; and Section 4, line 223). Setting $b_u \coloneqq a_{h_2(u)}$,
     evaluating $\alpha(h_1)$ on $(b_u)_{u \in U}$ substitutes $u \mapsto h_1(u)$ to give
     $$(\alpha(h_1) \circ \alpha(h_2))((a_u)_{u \in U}) = (b_{h_1(u)})_{u \in U}
       = (a_{h_2(h_1(u))})_{u \in U} = \alpha(h_2 h_1)((a_u)_{u \in U})$$
     rather than $\alpha(h_1 h_2)((a_u)_{u \in U})$ (note that lines 188–189 perform this exact
     substitution correctly when simplifying $\alpha(\varphi_3)((a_{\varphi_2(u)} b_u)_{u \in U})$
     to $(a_{\varphi_2 \varphi_3(u)} b_{\varphi_3(u)})_{u \in U}$). Whenever $|U| \ge 3$ so that
     $\Sigma(U)$ is non-abelian and $|f^{-1}(x_U) \setminus \{x_U\}| \ge 2$ so that $A_U$ is
     nontrivial, $\alpha(h_1 h_2)$ and $\alpha(h_1) \circ \alpha(h_2)$ need not coincide.
   - **Counterexample on genuine carriers**: `Papers.arxiv_2308_10177.IdempotentEnd.exists_isotropyCoordShift_mul_ne_on_fin_nine`
     in `Papers/arxiv_2308_10177/Isotropy.lean` constructs the idempotent transformation
     `Papers.arxiv_2308_10177.IdempotentEnd.threeByThreeFinNine` on $X = \mathrm{Fin}\,9$ with three fibers $\{0, 1, 2\}$,
     $\{3, 4, 5\}$, and $\{6, 7, 8\}$ of cardinality $3$, its equicardinal image class
     $U = \{0, 3, 6\} \in \mathrm{Im}(\eta)$ (`Papers.arxiv_2308_10177.IdempotentEnd.threeByThreeFinNineEtaClass`), and
     representative $x_U = 0$ with $A_U = \mathrm{Perm}(f^{-1}(0) \setminus \{0\})$, and exhibits
     $h_1, h_2 \in \mathrm{Perm}(U)$ satisfying $\alpha(h_1 h_2) \neq \alpha(h_1) \circ \alpha(h_2)$.
   - **Amended statement and downstream impact**: `Papers.arxiv_2308_10177.IdempotentEnd.isotropyCoordShift_mul` and
     `Papers.arxiv_2308_10177.IdempotentEnd.isotropyCoordShiftOpHom` in `Papers/arxiv_2308_10177/Isotropy.lean` establish
     that $\alpha$ is a group anti-homomorphism $(\mathrm{Perm}(U))^{\mathrm{op}} \to
     \mathrm{Aut}(U \to A_U)$ satisfying $\alpha(h_1 h_2) = \alpha(h_2) \circ \alpha(h_1)$ (and
     $\alpha(h^{-1}) = \mathrm{mulAutArrow}(h)$ via
     `Papers.arxiv_2308_10177.IdempotentEnd.isotropyCoordShift_inv_eq_mulAutArrow`). Because the permutation coordinate acts
     from the right in Definition 1's multiplication law
     $$((a_u)_{u \in U}, \varphi_1)((b_u)_{u \in U}, \varphi_2) \coloneqq
       (\alpha(\varphi_2)((a_u)_{u \in U})(b_u)_{u \in U}, \varphi_1 \varphi_2),$$
     this anti-homomorphism identity is precisely what makes $\mathbf{G}_U$ an associative group, so
     Definition 1, the associativity proof in lines 187–192, Proposition 6
     (`Papers.arxiv_2308_10177.IdempotentEnd.stabilizerMulEquivPi`), and all results of Section 5 hold without modification.

## Source & Attribution

- **Title**: *A partition formula from idempotents*
- **Author**: Charlotte Aten (Department of Mathematics, University of Denver)
- **Copyright**: Copyright © 2023 Charlotte Aten, retained under the Creative Commons Attribution
  4.0 International License.
- **Source**: https://arxiv.org/abs/2308.10177v1 (`arXiv:2308.10177v1`, posted 2023-08-20; compiled
  LaTeX source `idempotents2023.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  https://creativecommons.org/licenses/by/4.0/ (legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original paper is licensed under CC BY 4.0 without warranties
  of any kind, as set forth in Section 5 (*Disclaimer of Warranties and Limitation of Liability*)
  of the CC BY 4.0 legal code (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2308_10177/` and
  `Papers/arxiv_2308_10177/*.lean`, together with `README.md`, are an AI-generated
  formalization adapted from `arXiv:2308.10177v1` by translating and formalizing its mathematical
  definitions, statements, and proofs in Lean 4. No endorsement by or affiliation with the original
  author is implied.

## Scope

Every compiled definition, proposition, displayed formula, and structural remark in Sections 1–5 of
`arXiv:2308.10177v1` (`idempotents2023.tex`) is formalized
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no
additional axioms, external axiomatized pillars, or conditional open-conjecture hypotheses.

## Section-to-Module Mapping

| Paper Section (`arXiv:2308.10177v1`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Sections 2–3: Monoid representations, free idempotent monoid $\mathbf{B}$, idempotent transformations $I(X)$, and $\mathbf{\Sigma}(X)$-equivariant isomorphism (Propositions 1–4) | `Papers/arxiv_2308_10177/MonoidRepresentation.lean` | `Papers.arxiv_2308_10177.Function.End.piecewiseIdUnion`, `Papers.arxiv_2308_10177.Function.End.isIdempotentElem_iff_exists_piecewiseIdUnion`, `Papers.arxiv_2308_10177.Function.End.isIdempotentElem_iff_exists_relGraph_eq_union`, `Papers.arxiv_2308_10177.MonoidRepresentation`, `Papers.arxiv_2308_10177.MonoidRepresentation.conjPermHom`, `Papers.arxiv_2308_10177.IdempotentEnd`, `Papers.arxiv_2308_10177.IdempotentEnd.conjPermHom`, `Papers.arxiv_2308_10177.FreeIdempotentMonoidOne`, `Papers.arxiv_2308_10177.MonoidRepresentation.freeIdempotentMulActionEquiv` |
| Section 4 (Part 1): Conjugation orbits of $I(X)$ and bijections with integer partitions $p(\lvert X \rvert)$ (Proposition 5) | `Papers/arxiv_2308_10177/Orbits.lean` | `Papers.arxiv_2308_10177.IdempotentEnd.fiber`, `Papers.arxiv_2308_10177.IdempotentEnd.sigmaFiberEquiv`, `Papers.arxiv_2308_10177.IdempotentEnd.exists_eq_smul_iff`, `Papers.arxiv_2308_10177.IdempotentEnd.exists_smul_eq_iff_natCard`, `Papers.arxiv_2308_10177.IdempotentEnd.exists_natCard_range_eq`, `Papers.arxiv_2308_10177.IdempotentEnd.quotientKernelSetoidEquivRange`, `Papers.arxiv_2308_10177.IdempotentEnd.toPartition`, `Papers.arxiv_2308_10177.IdempotentEnd.orbitsEquivPartition`, `Papers.arxiv_2308_10177.IdempotentEnd.orbitsWithRangeCardEquivPartitionsWithPartsCard`, `Papers.arxiv_2308_10177.MonoidRepresentation.freeIdempotentOrbitsEquivPartition` |
| Section 4 (Part 2): Equicardinal image classes $\eta$, isotropy factor groups $\mathbf{G}_U$, wreath-product bridge, and stabilizer decomposition (Definition 1, Proposition 6) | `Papers/arxiv_2308_10177/Isotropy.lean` | `Papers.arxiv_2308_10177.IdempotentEnd.eta`, `Papers.arxiv_2308_10177.IdempotentEnd.puncturedFiber`, `Papers.arxiv_2308_10177.IdempotentEnd.isotropyCoordShift`, `Papers.arxiv_2308_10177.IdempotentEnd.isotropyCoordShiftOpHom`, `Papers.arxiv_2308_10177.IdempotentEnd.IsotropyFactorWithRep`, `Papers.arxiv_2308_10177.IdempotentEnd.IsotropyFactorWithRep.mulEquivOfRep`, `Papers.arxiv_2308_10177.IdempotentEnd.IsotropyFactorWithRep.mulEquivWreathProduct`, `Papers.arxiv_2308_10177.IdempotentEnd.IsotropyFactor`, `Papers.arxiv_2308_10177.IdempotentEnd.natCard_isotropyFactor`, `Papers.arxiv_2308_10177.IdempotentEnd.stabilizerMulEquivPi` |
| Section 1 (Equation (1)) & Section 5: Burnside's lemma, multiplicity profile $\varpi$, profile set $V_n$, main partition formula, and partial/full-tuple sums | `Papers/arxiv_2308_10177/BurnsideFormula.lean` | `Papers.arxiv_2308_10177.IdempotentEnd.card_partition_eq_one_div_factorial_mul_finsum_natCard_stabilizer`, `Papers.arxiv_2308_10177.IdempotentEnd.card_partition_eq_one_div_factorial_mul_sum_natCard_stabilizer_Icc`, `Papers.arxiv_2308_10177.IdempotentEnd.fiberSizeCount`, `Papers.arxiv_2308_10177.IdempotentEnd.natCard_stabilizer_eq_prod_fiberSizeCount`, `Papers.arxiv_2308_10177.IdempotentEnd.partitionProfileSet`, `Papers.arxiv_2308_10177.IdempotentEnd.partitionProfileSet_eq_setOf`, `Papers.arxiv_2308_10177.IdempotentEnd.natCard_subtype_fiberSizeCount_eq`, `Papers.arxiv_2308_10177.IdempotentEnd.card_partition_eq_one_div_factorial_mul_sum`, `Papers.arxiv_2308_10177.IdempotentEnd.sum_Icc_factorial_mul_card_partition_eq_sigma_sum`, `Papers.arxiv_2308_10177.IdempotentEnd.sigmaPartitionProfileSetEquivBoundedWeight`, `Papers.arxiv_2308_10177.IdempotentEnd.fullTuplePartitionSum_eq_one_add_sum_Icc_add_filter_gt` |
