# Spectrum of the Zero-Divisor Graph of $M_2(F)$ (`arXiv:2312.09934v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Krishnat Masalkar, Anil Khairnar, Anita
Lande, and Lata Kadam, *"On spectrum of the zero-divisor graph of matrix ring"*
(`arXiv:2312.09934v1`), verified **under standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`) with zero custom axioms, zero `megatheorem`s, and zero open-conjecture hypotheses.

## Source & Attribution

- **Title**: *On spectrum of the zero-divisor graph of matrix ring*
- **Author(s)**: Krishnat Masalkar, Anil Khairnar, Anita Lande, Lata Kadam
- **Copyright**: Copyright © 2023 Krishnat Masalkar, Anil Khairnar, Anita Lande, Lata Kadam
  (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.09934 (`arXiv:2312.09934v1`); arXiv math.SP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY
  4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`
  are an AI-generated mathematical formalization adapted from the source preprint. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Target source**: `Spectra_paper_cco.tex` (`arXiv:2312.09934v1`;
  the uncompiled file `ref.tex` is ignored).
- **Coverage**: Formalizes all sound definitions, normal-form classifications, two-way zero-divisor
  counts, vertex degrees, subgraph spectra ($H_1, H_2, H_3, H_4$), full reduced graph spectrum
  ($A(H)$), Example 2.13 ($M_2(\mathbb{Z}_2)$), generalized-join decomposition ($\Gamma(M_2(F))$),
  Cardoso's Theorem 5 (adjacency and Laplacian spectra), Weyl's inequality (Proposition 3.5), and
  eigenvalue bounds for both $T + A(H)$ and the true Cardoso quotient
  $(n - 1) D_{\mathrm{nilp}} + n A(H)$, together with concrete genuine-carrier counterexamples and
  exact repaired theorems for every false or misstated claim in the source (detailed in
  `## Formalization Notes` below).

## Formalization Notes

Several claims in `Spectra_paper_cco.tex` (`arXiv:2312.09934v1`) do not hold literally under the
paper's standing assumptions. In each case, we formalize both a concrete genuine-carrier
counterexample and the exact repaired theorem in `Papers.arxiv_2312_09934`:

1. **Nilpotent representative sign in $S_j$ and proof notation typos (`Spectra_paper_cco.tex:193`, `Spectra_paper_cco.tex:207`, `Spectra_paper_cco.tex:230`, `Spectra_paper_cco.tex:516`)**:
   - **Source statement**: Multiplication identities (lines 193–202), neighborhood displays (lines 217–224), and fiber definitions (lines 230, 516) place $N_{a_j}$ in $S_j$ alongside $E_{-1/a_j}$, $E^{-a_j}$, $F^{a_j}$, and $F_{1/a_j}$, claiming $E_{a_j} N_{a_k} = 0 \iff a_k = 1/a_j$ (line 193) and $E_{-1/a_j} N_{a_j} = 0$ (line 217). (Proofs at lines 117, 119, 121 also temporarily swap $N$ and $M$, and line 169 misprints the $(2,2)$-entry of $a E_{jk}$ as $1 - a/k$.)
   - **Counterexample**: For $F = \mathbb{Z}_3$ and $a_j = 1$, $E_{-1} N_1 \neq 0$ and $N_1 E_{-1} \neq 0$, proved in `Papers.arxiv_2312_09934.matE_neg_one_mul_matNk_one_ne_zero`.
   - **Repair**: The nilpotent matrix orthogonal to $E_{-1/a_j}, E^{-a_j}, F^{a_j}, F_{1/a_j}$ is $N_{-a_j}$, verified at $a_j = 1$ in `Papers.arxiv_2312_09934.matE_neg_one_mul_matNk_neg_one_eq_zero` and used in `Papers.arxiv_2312_09934.isSjVertex`, `Papers.arxiv_2312_09934.rankOneMat_of_isSjVertex`, `Papers.arxiv_2312_09934.isH1Vertex_iff_exists_isSjVertex`, `Papers.arxiv_2312_09934.isH3Vertex_iff_isS0_or_isSj`, and `Papers.arxiv_2312_09934.rankOneMat_some_self_of_ne_zero`.
2. **Vertex set and cardinality of $H$ (`Spectra_paper_cco.tex:188`, `Spectra_paper_cco.tex:229`, `Spectra_paper_cco.tex:416`, `Spectra_paper_cco.tex:520`)**:
   - **Source statement**: Line 188 defines $H$ as the induced subgraph on all nonzero idempotents and nonzero nilpotents of $Z(M_2(F))$, while Sections 2–3 take $H$ to have $(n + 2)^2$ vertices indexed by $\sim$-classes (lines 185, 445, 568, 601).
   - **Counterexample**: Each nonzero idempotent is the unique idempotent in its $\sim$-class, whereas each of the $n + 2$ nilpotent $\sim$-classes contains $n = |F| - 1$ nilpotent matrices. Hence the induced subgraph `Papers.arxiv_2312_09934.idemNilpGraph` has $(n + 2)(n + 1) + (n + 2)n = (n + 2)(2n + 1)$ vertices, matching $(n + 2)^2$ iff $|F| = 2$ (`Papers.arxiv_2312_09934.projLineGraphIsoIdemNilpInducedOfCardTwo`). Over $F = \mathbb{Z}_3$ ($n = 2$), `idemNilpGraph (ZMod 3)` has $20$ vertices whereas `projLineGraph (ZMod 3)` has $16$ (`Papers.arxiv_2312_09934.card_idemNilpSubgraph_zmod_three_ne`).
   - **Repair**: Sections 2–3 hold on the modular quotient `Papers.arxiv_2312_09934.classQuotientGraph`, canonically isomorphic to `Papers.arxiv_2312_09934.projLineGraph` on $\mathbb{P}^1(F) \times \mathbb{P}^1(F)$ (`Papers.arxiv_2312_09934.projLineGraphIsoModularQuotient`, `Papers.arxiv_2312_09934.unitClassQuotientGraphIsoProjLineGraph`) of order $(n + 2)^2$.
3. **Degree of nilpotent vertices in $H$ (Lemma 2.5, `Spectra_paper_cco.tex:207`)**:
   - **Source statement**: Lemma 2.5 (lines 207–226) states that $H$ is $(2n + 3)$-regular, placing $M \in \mathcal{N}(M)$, $N \in \mathcal{N}(N)$, and $N_{a_j} \in \mathcal{N}(N_{a_j})$.
   - **Discrepancy & repair**: Because simple zero-divisor graphs are loopless, idempotent vertices in `projLineGraph F` and `classQuotientGraph F` have degree $2n + 3$ (`Papers.arxiv_2312_09934.degree_projLineGraph_of_ne`, `Papers.arxiv_2312_09934.degree_modularQuotient_of_not_sq_zero`), whereas nilpotent vertices have degree $2n + 2$ (`Papers.arxiv_2312_09934.degree_projLineGraph_of_eq`, `Papers.arxiv_2312_09934.degree_modularQuotient_of_sq_zero`). Counting self-annihilation $x^2 = 0$ yields $(2n + 2) + 1 = 2n + 3$, adding `diagNilp F` to `(projLineGraph F).adjMatrix ℝ`.
4. **Sign error and eigenvalue count in $H_1$ (Lemma 2.7, `Spectra_paper_cco.tex:268`)**:
   - **Source statement**: Line 275 writes $\det(xI - D + (n - 1)C)$ instead of $\det(xI - D - (n - 1)C)$, and Lemma 2.7 (lines 269, 278) lists $4n + 4$ eigenvalues for the $4n$-vertex graph $H_1$: $\{(n - 1)^{(1)}, (n - 3)^{(1)}, (1)^{(2n)}, (-1)^{(2n)}, (-n + 3)^{(1)}, (-n + 1)^{(1)}\}$.
   - **Counterexample & repair**: Over $F = \mathbb{Z}_2$ ($n = 1$), `subgraphH1 (ZMod 2)` has $4$ vertices and characteristic polynomial $(X - 2)(X + 2)X^2$ (`Papers.arxiv_2312_09934.card_roots_charpoly_adjMatrix_subgraphH1_zmod_two_ne`, $4 \neq 8$). Repaired exact formulas are proved in `Papers.arxiv_2312_09934.charpoly_adjMatrix_subgraphH1` and `Papers.arxiv_2312_09934.roots_charpoly_adjMatrix_subgraphH1`: $\det(XI - A(H_1)) = (X - (n + 1))(X + (n + 1))(X - (n - 1))(X + (n - 1))(X - 1)^{2n - 2}(X + 1)^{2n - 2}$, and bipartite $2$-colorability (Corollary 2.8) holds unconditionally (`Papers.arxiv_2312_09934.colorable_subgraphH1`).
5. **Spectrum of $H_2$ (Lemma 2.9, `Spectra_paper_cco.tex:295`)**:
   - **Source statement**: Lemma 2.9 states $4n - 1$ eigenvalues for the $(4n + 4)$-vertex graph $H_2$ and factors $\det(xI - A(H_2))$ with degree $4n + 2$.
   - **Counterexample & repair**: Over $F = \mathbb{Z}_2$ ($n = 1$), `Papers.arxiv_2312_09934.natDegree_charpoly_adjMatrix_subgraphH2_zmod_two` proves degree $8 \neq 3$, and `Papers.arxiv_2312_09934.eval_charpoly_adjMatrix_subgraphH2_zmod_two_neg_one` proves evaluating at $-n = -1$ yields $8 \neq 0$. `Papers.arxiv_2312_09934.charpoly_adjMatrix_subgraphH2` establishes the exact degree-$(4n + 4)$ factorization $(X - 1)^{2n - 1}(X + 1)^{2n - 2}(X + n + 1)^2(X^2 - (n - 1)X - 2n)(X^3 - (n + 2)X^2 - (3n + 3)X - (2n - 4))$.
6. **Self-loop in block $M$ and spectrum of $H_3$ (Lemma 2.10, `Spectra_paper_cco.tex:331`, `Spectra_paper_cco.tex:339`)**:
   - **Source statement**: Line 331 places `1` in the $(5, 5)$ entry of $M$, and Lemma 2.10 states eigenvalues summing to $4$ (for $n = 1$) or $n$ (for $n \ge 2$) instead of $0 = \operatorname{tr}(A(H_3))$.
   - **Counterexample & repair**: `Papers.arxiv_2312_09934.trace_adjMatrix_subgraphH3_zmod_two` proves $\operatorname{tr}(A(H_3(\mathbb{Z}_2))) = 0 \neq 4$, and `Papers.arxiv_2312_09934.charpoly_adjMatrix_subgraphH3` proves the exact characteristic polynomial $(X - 1)^n(X + 1)^{2n - 2}(X^2 - X - 4)^{n - 1}(X + n + 1)^2(X^2 - (n - 1)X - 2n)(X^4 - (n + 2)X^3 - (3n + 7)X^2 - (2n - 8)X + 16)$.
7. **$H_4$ block typo, missing $n \ge 3$ hypothesis, and Example 2.13 (Lemma 2.11, Lemma 2.12, Example 2.13, `Spectra_paper_cco.tex:368`, `Spectra_paper_cco.tex:377`, `Spectra_paper_cco.tex:438`, `Spectra_paper_cco.tex:483`)**:
   - **Source statement**: Line 368 prints $V_{2, n - 1}$ instead of $V_{3, n - 1}$ in row 3 of $L$; Lemma 2.11 (lines 377–379) omits $n \ge 3$ (yielding negative multiplicity $\frac{n(n - 3)}{2}$ for $n = 1, 2$); and Lemma 2.12 (lines 438–481) treats the self-looped matrix $A(H) + D_{\mathrm{nilp}}$ (`(projLineGraph F).adjMatrix ℝ + diagNilp F`, trace $n + 2$) whereas Example 2.13 (lines 483–501) writes the loopless matrix `exampleMatZMod2` (trace $0$).
   - **Counterexamples & repairs**: Boundary cases $n = 1$ ($H_4$ empty) and $n = 2$ ($H_4 \cong K_2$) are proved in `Papers.arxiv_2312_09934.isEmpty_subgraphH4_zmod_two`, `Papers.arxiv_2312_09934.charpoly_adjMatrix_subgraphH4_zmod_three`, and `Papers.arxiv_2312_09934.roots_charpoly_adjMatrix_subgraphH4_zmod_three`, while `Papers.arxiv_2312_09934.charpoly_adjMatrix_subgraphH4` and `Papers.arxiv_2312_09934.roots_charpoly_adjMatrix_subgraphH4` prove the exact $H_4$ spectrum for all $n \ge 3$. For Example 2.13, `Papers.arxiv_2312_09934.reindex_exampleMatZMod2` and `Papers.arxiv_2312_09934.charpoly_adjMatrix_projLineGraph_zmod_two` identify `exampleMatZMod2` with the loopless `(projLineGraph (ZMod 2)).adjMatrix ℝ`, and `Papers.arxiv_2312_09934.charpoly_adjMatrix_add_diagNilp_zmod_two_ne` separates it from `A(H) + diagNilp` (`Papers.arxiv_2312_09934.charpoly_adjMatrix_add_diagNilp`, specializing on $\mathbb{Z}_2$ to `Papers.arxiv_2312_09934.charpoly_adjMatrix_add_diagNilp_zmod_two`).
8. **Sign error in Cardoso's Laplacian generalized-join quotient (Proposition 3.3, `Spectra_paper_cco.tex:550`)**:
   - **Source statement**: Proposition 3.3 (line 550) prints $Q + \sqrt{R} A(H) \sqrt{R}$ instead of $Q - \sqrt{R} A(H) \sqrt{R}$.
   - **Counterexample & repair**: `Papers.arxiv_2312_09934.cardoso_laplacian_plus_sign_counterexample` proves on $K_3$ with $1$-vertex fibers that $\det(\operatorname{diag}(N) + \sqrt{R} A(K_3) \sqrt{R}) = 4 \neq 0$ (missing $0 \in \sigma_L(K_3)$), while `Papers.arxiv_2312_09934.cardoso_generalizedJoin_lapSpectrum` proves the theorem with `Q.cardosoLapQuotient` ($\operatorname{diag}(N) - \sqrt{R} A(Q) \sqrt{R}$).
9. **Corollary 3.4 ($\sigma_A(\Gamma(M_2(F)))$), Proposition 3.5 (Weyl's inequality), and Proposition 3.6 bounds (`Spectra_paper_cco.tex:555`, `Spectra_paper_cco.tex:595`, `Spectra_paper_cco.tex:600`)**:
   - **Corollary 3.4**: Lines 558–560 omit the fiber-size scaling $n$ and the nilpotent diagonal entries $n - 1$ on $M, N$, writing $T + A(H)$ instead of $(n - 1) D_{\mathrm{nilp}} + n A(H)$ (and line 568 writes $0$ on $M, N$). `Papers.arxiv_2312_09934.counterexample_unscaled_quotient_zmod_two` ($\operatorname{tr}(T + A(H)) = 1 \neq 0$) and `Papers.arxiv_2312_09934.counterexample_unscaled_quotient_zmod_three` ($\lambda_{\max}(T + A(H)) \le 8 < 55/4$) negate the literal unscaled formula, and `Papers.arxiv_2312_09934.charpoly_adjMatrix_noncommZeroDivisorGraph` and `Papers.arxiv_2312_09934.roots_charpoly_adjMatrix_noncommZeroDivisorGraph` prove the exact formula with $(n - 1) D_{\mathrm{nilp}} + n A(H)$, matching Example 2.13 on $\mathbb{Z}_2$ (`Papers.arxiv_2312_09934.charpoly_adjMatrix_noncommZeroDivisorGraph_zmod_two_eq_example`).
   - **Proposition 3.5 (Weyl's inequality)**: Line 595 misprints the lower index bound as $i \le l + h - n - 1$ (which strengthens the hypothesis rather than refuting the claim); `Papers.arxiv_2312_09934.weyl_eigenvalue_inequality` proves the sharp general form with $i + N \le l + h$.
   - **Proposition 3.6 (Bounds (1)–(10))**: For the loopless adjacency matrix $A(H) = \text{(projLineGraph } F\text{).adjMatrix }\mathbb{R}$ (lines 600–615), bounds `(1)`, `(3)`, `(4)`, `(5)`, `(6)`, `(9)`, `(10)` hold for all finite fields (`section3_mainProp_bound1`, `bound3`, `bound4`, `bound5`, `bound6`, `bound9`, `bound10`), whereas bound `(2)` fails on $\mathbb{Z}_2$ (`Papers.arxiv_2312_09934.counterexample_bound2_zmod_two`, $\alpha_2 < 2$), bound `(7)` fails on $\mathbb{Z}_2$ (`Papers.arxiv_2312_09934.counterexample_bound7_zmod_two`, $\alpha_6 = -\sqrt{2} < -1$), and bound `(8)` fails for every finite field $F$ ($n \ge 1$, proved at $n = 1$ in `Papers.arxiv_2312_09934.counterexample_bound8_zmod_two` and for all $n \ge 2$ in `Papers.arxiv_2312_09934.counterexample_bound8_of_two_le`). Sharp repaired bounds for $T + A(H)$ are proved in `Papers.arxiv_2312_09934.repaired_bound2_diagT_add_adj` ($n \le \alpha_i \le n + 2$), `Papers.arxiv_2312_09934.repaired_bound7_diagT_add_adj` ($-2 \le \alpha_i \le 1$ on $n + 3 + \frac{n(n+1)}{2} \le i \le 2n + 2 + \frac{n(n+1)}{2}$), and `Papers.arxiv_2312_09934.repaired_bound8_diagT_add_adj` ($-2 \le \alpha_i \le -1$ on $2n + 3 + \frac{n(n+1)}{2} \le i \le (n + 2)^2 - n - 1$), and full Weyl bounds for the true Cardoso quotient $(n - 1) D_{\mathrm{nilp}} + n A(H_{\mathrm{loopless}})$ are proved in `Papers.arxiv_2312_09934.cardosoQuotient_weyl_bounds` for all $n \ge 2$. (If $A(H)$ were instead read as the self-looped matrix $A(H) + D_{\mathrm{nilp}}$ of Lemma 2.12, bounds `(1)`–`(10)` would hold, though $T + (A(H) + D_{\mathrm{nilp}})$ still does not match the Cardoso quotient of $\Gamma(M_2(F))$.)

Downstream results not formalized: None — every compiled definition, lemma, proposition,
theorem, corollary, and example in `Spectra_paper_cco.tex` (`arXiv:2312.09934v1`) has a verified
Lean 4 counterexample and/or exact repaired theorem in `Papers.arxiv_2312_09934`.

## Correspondence Table

| Paper Item (`Spectra_paper_cco.tex`) | Description | Lean Declaration(s) | Module |
| --- | --- | --- | --- |
| Notation (L57–65, L188, L230) | $E_0, E^0, E_a, E^a, F^a, F_a, E_{ij}, N, M, N_k$, $\mathbb{P}^1(F) \times \mathbb{P}^1(F)$, $S_j, T_j$ | `matE0`..`matNk`, `rankOneMat`, `projLineGraph`, `idemNilpGraph`, `classQuotientGraph`, `isSjVertex`, `isTjVertex` | `Defs.lean` |
| Lemma 2.1 (L68–86) | Idempotent classification in $Z(M_2(F))$ | `IsStandardIdempotent`, `mem_twoSidedNonZeroZeroDivisors_and_sq_eq_self_iff` | `IdempotentsNilpotents.lean` |
| Lemma 2.2 (L89–99) | Nilpotent classification in $Z(M_2(F))$ | `IsStandardNilpotent`, `mem_twoSidedNonZeroZeroDivisors_and_sq_eq_zero_iff` | `IdempotentsNilpotents.lean` |
| Lemma 2.3 (L103–136) | Equivalence classes of $\sim$ on $Z(M_2(F))$ | `existsUnique_rankOneMat_twoSidedUnitRel`, `twoSidedUnitRel_class_representatives` | `IdempotentsNilpotents.lean` |
| Lemma 2.4 (L138–180) | Fiber description & cardinality $n = \|F\| - 1$ | `twoSidedUnitRel_fiber_eq_smul_set`, `card_twoSidedUnitRel_fiber` | `IdempotentsNilpotents.lean` |
| Two-way count (L181–186) | $\|Z(M_2(F))\| = n(n + 2)^2$ | `card_twoSidedNonZeroZeroDivisors_eq`, `card_twoSidedNonZeroZeroDivisors_eq_ambient_sub`, `card_generalLinearGroup_fin_two` | `IdempotentsNilpotents.lean` |
| Lemma 2.5 (L207–226) | Regularity / degrees of $H$ | `projLineGraphIsoModularQuotient`, `projLineGraphIsoIdemNilpInducedOfCardTwo`, `degree_projLineGraph_of_ne`, `degree_projLineGraph_of_eq`, `card_idemNilpSubgraph_zmod_three_ne` | `IdempotentsNilpotents.lean` |
| Lemma 2.6 (L241–264) | Block determinant $\det(A)$ | `det_blockConstDiag`, `det_fromBlocks_blockConstDiag`, `det_fromBlocks_mul_pow_eq_schur` | `SubgraphSpectra.lean` |
| Lemma 2.7 (L268–279) | Spectrum of $H_1$ (repaired + counterexample) | `charpoly_adjMatrix_subgraphH1`, `roots_charpoly_adjMatrix_subgraphH1`, `card_roots_charpoly_adjMatrix_subgraphH1_zmod_two_ne` | `SubgraphSpectra.lean` |
| Corollary 2.8 (L281–286) | $H_1$ is bipartite | `nonempty_coloring_subgraphH1`, `colorable_subgraphH1` | `SubgraphSpectra.lean` |
| Lemma 2.9 (L295–328) | Spectrum of $H_2$ (repaired + counterexample) | `charpoly_adjMatrix_subgraphH2`, `natDegree_charpoly_adjMatrix_subgraphH2_zmod_two`, `eval_charpoly_adjMatrix_subgraphH2_zmod_two_neg_one` | `SubgraphSpectra.lean` |
| Lemma 2.10 (L339–354) | Spectrum of $H_3$ (repaired + counterexample) | `charpoly_adjMatrix_subgraphH3`, `charpoly_adjMatrix_subgraphH3_zmod_two`, `trace_adjMatrix_subgraphH3_zmod_two` | `SubgraphH3Spectrum.lean` |
| Lemma 2.11 (L377–400) | Spectrum of $H_4$ ($n \ge 3$ + boundaries $n = 1, 2$) | `h4ReducedGraphIsoSubgraphH4`, `charpoly_adjMatrix_subgraphH4`, `roots_charpoly_adjMatrix_subgraphH4`, `isEmpty_subgraphH4_zmod_two`, `charpoly_adjMatrix_subgraphH4_zmod_three` | `H4Spectrum.lean` |
| Lemma 2.12 (L438–481) | Full spectrum of $A(H_{\mathrm{loopless}}) + D_{\mathrm{nilp}}$ | `charpoly_adjMatrix_add_diagNilp`, `roots_charpoly_adjMatrix_add_diagNilp` | `FullGraphSpectrum.lean` |
| Example 2.13 (L483–501) | $9 \times 9$ matrix for $R = M_2(\mathbb{Z}_2)$ & `charpoly` | `exampleMatZMod2`, `exampleMatZMod2Equiv`, `reindex_exampleMatZMod2`, `charpoly_adjMatrix_projLineGraph_zmod_two`, `charpoly_exampleMatZMod2`, `charpoly_adjMatrix_add_diagNilp_zmod_two` | `FullGraphSpectrum.lean` |
| Definition 3.1 & Proposition 3.2 (L508–535) | Generalized join decomposition of $\Gamma(M_2(F))$ | `noncommZeroDivisorGraphProjLineSubstIso`, `twoSidedUnitClassFiber_induce_nilpotent`, `twoSidedUnitClassFiber_induce_idempotent`, `unitClassQuotientGraphIsoProjLineGraph` | `ZeroDivisorSpectrum.lean` |
| Proposition 3.3 (L537–552) | Cardoso Theorem 5 (adjacency & repaired Laplacian) | `cardoso_generalizedJoin_adjSpectrum`, `cardoso_generalizedJoin_lapSpectrum`, `cardoso_laplacian_plus_sign_counterexample` | `ZeroDivisorSpectrum.lean` |
| Corollary 3.4 (L555–591) | Exact spectrum of $\Gamma(M_2(F))$ (repaired + counterexamples) | `charpoly_adjMatrix_noncommZeroDivisorGraph`, `roots_charpoly_adjMatrix_noncommZeroDivisorGraph`, `charpoly_adjMatrix_noncommZeroDivisorGraph_zmod_two_eq_example`, `counterexample_unscaled_quotient_zmod_two`, `counterexample_unscaled_quotient_zmod_three` | `ZeroDivisorSpectrum.lean` |
| Proposition 3.5 (L594–598) | Weyl's eigenvalue inequality | `hermEigOneBased`, `weyl_eigenvalue_inequality` | `EigenvalueBounds.lean` |
| Proposition 3.6 (L600–647) | Exact `A(H)` spectrum, bounds (1)–(10), counterexamples, repairs & Cardoso bounds | `charpoly_adjMatrix_projLineGraph`, `hermEigOneBased_projLineGraph_*`, `section3_mainProp_bound*`, `counterexample_bound*`, `repaired_bound*`, `cardosoQuotient_weyl_bounds` | `EigenvalueBounds.lean`, `ProjLineEigenvalues.lean`, `QuotientEigenvalueBounds.lean` |

## Module Map

- `Papers/arxiv_2312_09934/`: root export module importing all 11 paper submodules.
- `Papers/arxiv_2312_09934/Defs.lean`: matrix normal forms, projective coordinates on $\mathbb{P}^1(F)$,
  rank-one matrices, `projLineGraph`, `idemNilpGraph`, `classQuotientGraph`, $S_0, S_j, T_j$,
  $H_1 \dots H_4$, `diagT`, and `diagNilp`.
- `Papers/arxiv_2312_09934/IdempotentsNilpotents.lean`: Lemmas 2.1, 2.2, 2.3, 2.4, two-way
  counting, modular-quotient isomorphism, degree theorems (Lemma 2.5), and errata witnesses.
- `Papers/arxiv_2312_09934/SubgraphSpectra.lean`: block determinant lemma (Lemma 2.6), $H_1$
  spectrum (Lemma 2.7) and $2$-colorability (Corollary 2.8), and $H_2$ (Lemma 2.9) spectrum and
  counterexamples.
- `Papers/arxiv_2312_09934/SubgraphH3Spectrum.lean`: $H_3$ (Lemma 2.10) spectrum and
  $\mathbb{Z}_2$ trace counterexample.
- `Papers/arxiv_2312_09934/SubspaceCharpoly.lean`: shared invariant-subspace dimension and
  characteristic-polynomial factorization lemmas for $H_4$ and $A(H)$.
- `Papers/arxiv_2312_09934/H4Spectrum.lean`: graph isomorphism `h4ReducedGraphIsoSubgraphH4`, $H_4$
  (`subgraphH4`) spectrum for $n \ge 3$ (Lemma 2.11), and $n = 1, 2$ boundary cases.
- `Papers/arxiv_2312_09934/FullGraphSpectrum.lean`: spectrum of `A(H) + diagNilp` (Lemma 2.12) and
  Example 2.13 ($M_2(\mathbb{Z}_2)$) identified with `projLineGraph (ZMod 2)` via
  `exampleMatZMod2Equiv`.
- `Papers/arxiv_2312_09934/ZeroDivisorSpectrum.lean`: generalized-join isomorphism (Proposition 3.2),
  Cardoso's Theorem 5 (Proposition 3.3), exact `charpoly` of $\Gamma(M_2(F))$ (Corollary 3.4),
  `M_2(ℤ_2)` example spectrum, and $\mathbb{Z}_2, \mathbb{Z}_3$ counterexamples.
- `Papers/arxiv_2312_09934/EigenvalueBounds.lean`: 1-based Hermitian eigenvalues, Weyl's inequality
  (Proposition 3.5), and closed-form characteristic polynomial of `(projLineGraph F).adjMatrix ℝ`.
- `Papers/arxiv_2312_09934/ProjLineEigenvalues.lean`: ordered eigenvalue loci for `projLineGraph`,
  `diagT`, and `diagNilp`.
- `Papers/arxiv_2312_09934/QuotientEigenvalueBounds.lean`: Proposition 3.6 valid bounds
  `(1),(3),(4),(5),(6),(9),(10)`, counterexamples for `(2),(7),(8)`, repaired Weyl bounds for
  `T + A(H)`, and Weyl bounds for the true Cardoso quotient `(n - 1) D_nilp + n A(H)`.

### Supporting `PaperLib` Foundations

- `PaperLib.RingTheory.ZeroDivisorGraph.UnitModular` (extending
  `PaperLib.RingTheory.ZeroDivisorGraph.Basic`): `Matrix.mem_twoSidedZeroDivisors_iff`,
  `Ring.twoSidedUnitRel`, `Ring.twoSidedZeroDivisorSetoid`, `SimpleGraph.twoSidedZeroDivisorFiber`,
  and `SimpleGraph.twoSidedZeroDivisorGraphSubstIso`.
- `PaperLib.Combinatorics.SpectralGraph.GeneralizedJoinSpectrum`: `SimpleGraph.subst` and
  Cardoso's adjacency and Laplacian characteristic-polynomial and root theorems.
