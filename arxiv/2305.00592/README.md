# Automorphism Groups of Some 3-Dimensional Leibniz Algebras

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2305.00592v1`, verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) and no external megatheorem axioms or open-conjecture
hypotheses.

## Formalization Notes

All notes below refer to the compiled LaTeX source `main.tex` of
L. A. Kurdachenko, O. O. Pypka, and M. M. Semko, *Automorphism groups of some 3-dimensional
Leibniz algebras*, `arXiv:2305.00592v1`.

### 1. Right center of $L_3 = \mathrm{Lei}_3(3, F)$ (Section 2, `main.tex`, line 117)

- **Source statement (`arXiv:2305.00592v1`, Section 2, line 117)**: After defining
  $L_3 = \mathrm{Lei}_3(3, F) = F a_1 \oplus F a_2 \oplus F a_3$ with $[a_1, a_1] = [a_1, a_2] =
  a_3$ and all other basis brackets zero (lines 114–115), line 117 writes
  $$\mathrm{Leib}(L_3) = [L_3, L_3] = \zeta^{\mathrm{right}}(L_3) = \zeta(L_3) = F a_3, \qquad
  \zeta^{\mathrm{left}}(L_3) = F a_2 \oplus F a_3.$$
- **Mathematical note**: For arbitrary $x = x_1 a_1 + x_2 a_2 + x_3 a_3$ and
  $y = y_1 a_1 + y_2 a_2 + y_3 a_3$ in $L_3$, the bracket is $[x, y] = x_1 (y_1 + y_2) a_3$.
  Consequently, $y \in \zeta^{\mathrm{right}}(L_3)$ holds if and only if $y_1 + y_2 = 0$. Over
  every field $F$, the element $a_1 - a_2$ lies in $\zeta^{\mathrm{right}}(L_3)$ and does not lie
  in $F a_3$, so $\zeta^{\mathrm{right}}(L_3) = F(a_1 - a_2) \oplus F a_3$ has dimension $2$. The
  remaining identities $\mathrm{Leib}(L_3) = [L_3, L_3] = \zeta(L_3) = F a_3$ and
  $\zeta^{\mathrm{left}}(L_3) = F a_2 \oplus F a_3$ hold as stated, so the application of
  Lemma 2.1 in the proof of Theorem 3.1 (line 188) is unaffected.
- **Lean counterexample and sharp statement (`Papers/arxiv_2305_00592/Defs.lean`)**:
  - Counterexample over any field `F`: `Lei3.a1_sub_a2_mem_rightCenter`,
    `Lei3.a1_sub_a2_notMem_span_a3`, and `Lei3.rightCenter_ne_span_a3`.
  - Amended statement: `Lei3.rightCenter_eq` (`LeftLeibnizAlgebra.rightCenter F (Lei3 F) =
    (F ∙ (a₁ - a₂)) ⊔ (F ∙ a₃)`) and `Lei3.finrank_rightCenter` (`= 2`).

### 2. Invertibility conditions on $S_3(L, F)$, $D_3(L, F)$, $J_3(L, F)$ and endomorphism centralizer $S$ (Section 3, `main.tex`, Theorem 3.1 lines 155–185 and proof lines 212–234, 275)

- **Source statements (`arXiv:2305.00592v1`, Section 3)**:
  1. In Theorem 3.1 (, lines 155–185), after stating $\alpha_1 \ne 0$ and
     $\alpha_1 + \alpha_2 \ne 0$ for the full automorphism matrix group (line 154), the displayed
     descriptions of the subgroups $S_3(L, F)$, $D_3(L, F)$, and $J_3(L, F)$ of $\mathrm{GL}_3(F)$
     omit the corresponding nonvanishing conditions $1 + \alpha_2 \ne 0$, $\sigma \ne 0$, and
     $1 + \lambda \ne 0$.
  2. In the proof of Theorem 3.1, line 212 sets
     $$S = \{f \mid f \in \mathrm{End}(L),\ f(a_1) \in a_1 + \zeta^{\mathrm{left}}(L)\} =
     C_{\mathrm{End}(L)}(L / \zeta^{\mathrm{left}}(L)),$$
     lines 220–234 check that $v_{\lambda,\mu,\nu}$ is a Leibniz endomorphism for arbitrary
     $\lambda, \mu, \nu \in F$ and conclude $S \le \mathrm{Aut}_{[,]}(L)$ (line 234), and line 275
     defines $J \subseteq S$ with unrestricted $\lambda \in F$.
- **Mathematical note**: Over every field $F$:
  1. On all Leibniz endomorphisms $\mathrm{End}_{[,]}(L_3)$, the map
     $f(x) = (x_1 + x_2)(a_1 - a_2)$ is a Leibniz endomorphism satisfying
     $f(a_1) = a_1 - a_2 \in a_1 + \zeta^{\mathrm{left}}(L_3)$ while
     $f(a_2) - a_2 = a_1 - 2 a_2 \notin \zeta^{\mathrm{left}}(L_3)$, so
     $\{f \in \mathrm{End}_{[,]}(L_3) \mid f(a_1) - a_1 \in \zeta^{\mathrm{left}}(L_3)\} \ne
     C_{\mathrm{End}_{[,]}(L_3)}(L_3 / \zeta^{\mathrm{left}}(L_3))$.
  2. Moreover, for $\lambda = -1$ and $\mu = \nu = 0$, the endomorphism
     $v_{-1,0,0}(x) = x_1(a_1 - a_2)$ belongs to
     $C_{\mathrm{End}_{[,]}(L_3)}(L_3 / \zeta^{\mathrm{left}}(L_3))$ (and to the unrestricted set
     in line 275), but has kernel $F a_2 \oplus F a_3$ and matrix determinant
     $(1 + (-1))^2 = 0$, so $C_{\mathrm{End}_{[,]}(L_3)}(L_3 / \zeta^{\mathrm{left}}(L_3))
     \not\subseteq \mathrm{Aut}_{[,]}(L_3)$. (By contrast, for $T =
     C_{\mathrm{End}_{[,]}(L_3)}(L_3 / [L_3, L_3])$ on lines 245–264, every element $z_{\lambda,\mu}$
     has determinant $1$ and genuinely lies in $\mathrm{Aut}_{[,]}(L_3)$ for all
     $\lambda, \mu \in F$.)
  3. Restricting to automorphisms ($S_{\mathrm{Aut}} = C_{\mathrm{Aut}_{[,]}(L_3)}(L_3 /
     \zeta^{\mathrm{left}}(L_3))$, equivalently imposing $1 + \alpha_2 \ne 0$ in $S_3(L, F)$,
     $\sigma \ne 0$ in $D_3(L, F)$, and $1 + \lambda \ne 0$ in $J_3(L, F)$) restores both the
     characterization $\{f \in \mathrm{Aut}_{[,]}(L_3) \mid f(a_1) - a_1 \in
     \zeta^{\mathrm{left}}(L_3)\} = C_{\mathrm{Aut}_{[,]}(L_3)}(L_3 / \zeta^{\mathrm{left}}(L_3))$
     and all subgroup, normality, semidirect-product, and factor-group assertions of Theorem 3.1
     over every field $F$.
- **Lean counterexamples and sharp statements (`Papers/arxiv_2305_00592/MatrixSubgroups.lean`, `Papers/arxiv_2305_00592/MainResult.lean`)**:
  - Counterexamples over any field `F` (`MatrixSubgroups.lean`): `Lei3.endCentralizerLeftCenter_ne_setOf_a1`,
    `Lei3.vEnd_neg_one_mem_endCentralizerLeftCenter`, `Lei3.det_xiHom_vEnd_neg_one`,
    `Lei3.not_bijective_vEnd_neg_one`, and `Lei3.exists_mem_endCentralizerLeftCenter_not_bijective`.
  - Amended statements (`MatrixSubgroups.lean` and `MainResult.lean`): `Lei3.bijective_vEnd_iff` (`Function.Bijective (vEnd lam μ ν) ↔
    1 + lam ≠ 0`), `Lei3.mem_autSubgroupS_iff_a1`, `Lei3.matrixSubgroupS3`,
    `Lei3.matrixSubgroupD3`, `Lei3.matrixSubgroupJ3`, and `Lei3.autLei3_structure` (together with
    `Lei3.bijective_zEnd` and `Lei3.bijective_of_mem_endCentralizerDerived` confirming unconditional
    invertibility for $T$).

## Source & Attribution

- **Title**: Automorphism groups of some 3-dimensional Leibniz algebras
- **Authors**: L. A. Kurdachenko, O. O. Pypka, M. M. Semko
- **Copyright**: Copyright © 2023 L. A. Kurdachenko, O. O. Pypka, M. M. Semko (retained under
  CC BY 4.0)
- **Source**: https://arxiv.org/abs/2305.00592 (`arXiv:2305.00592v1`, submitted 2023-04-30)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`),
  https://creativecommons.org/licenses/by/4.0/ (legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original paper is provided without warranties of any kind, as
  set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv_2305_00592/` and
  `Papers/arxiv_2305_00592/*.lean`, together with `README.md`, are an AI-generated
  formalization adapted from `arXiv:2305.00592v1`, translating and formalizing its definitions,
  lemmas, structural classifications, and main automorphism-group theorem in Lean 4. No
  endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every formalizable definition, preliminary lemma (Lemmas 2.1–2.4, across all ordinals $\alpha$ and
transfinite terminals $\zeta_\infty(L)$ and $\gamma_\infty(L)$), three-dimensional nilpotent
isomorphism classification (for $L_1 = \mathrm{Lei}_1(3, F)$, $L_2 = \mathrm{Lei}_2(3, F)$, and
$L_3 = \mathrm{Lei}_3(3, F)$), and main automorphism-group structure theorem (Theorem 3.1) in
`arXiv:2305.00592v1` is formalized over an arbitrary field $F$ under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`). Two minor statement discrepancies in
`arXiv:2305.00592v1` (the dimension-$2$ right center of $L_3$, and explicit invertibility
conditions on the endomorphism/matrix subgroups in Section 3) are documented with formal
counterexamples and sharp amended statements in `## Formalization Notes`.

## Section-to-Module Mapping

| Source section (`arXiv:2305.00592v1`) | Lean module(s) | Key formalized results |
|:--- |:--- |:--- |
| General left Leibniz algebra foundations (Sections 1–2) | `PaperLib.Algebra.NonAssociative.Leibniz.Automorphism`, `PaperLib.Algebra.NonAssociative.Leibniz.Cohomology` | Submodule brackets, bundled subalgebras (`LeftLeibnizSubalgebra`), ideals and quotients, left/right/two-sided centers, upper and lower central series, automorphism groups, matrix representations, and cyclic Leibniz algebras |
| Concrete algebras $L_1, L_2, L_3$ and invariants of $L_3$ (Section 2, lines 96–119) | `Papers.arxiv_2305_00592.Defs` (`Papers/arxiv_2305_00592/Defs.lean`) | `Lei1 F`, `Lei2 F`, `Lei3 F`, canonical `Fin 3` bases `{a₁, a₂, a₃}`, `Lei3.leibnizKernel_eq`, `Lei3.derived_eq`, `Lei3.center_eq`, `Lei3.leftCenter_eq`, `Lei3.rightCenter_eq`, `Lei3.rightCenter_ne_span_a3`, `Lei3.finrank_rightCenter` |
| Preliminary lemmas and series invariants (Sections 1–2, lines 42–112, –) | `Papers.arxiv_2305_00592.Preliminaries` (`Papers/arxiv_2305_00592/Preliminaries.lean`) | Transfinite terminals, nilpotency class, one-sided and two-sided annihilators, `LeftLeibnizAlgebra.aut_map_centers_and_derived` (`L1`), `LeftLeibnizAlgebra.aut_map_transfinite_central_series` (`L2`), `LeftLeibnizAlgebra.end_map_gammaSeries_and_hypocenter_le` (`L3`), `LeftLeibnizAlgebra.normal_centralizers_of_autInvariant` (`L4`), non-additivity on `Lei3 F`, and invariants of `Lei1 F` and `Lei2 F` |
| 3D nilpotent classifications and semidirect decomposition (Section 2, lines 101–143) | `Papers.arxiv_2305_00592.Classification` (`Papers/arxiv_2305_00592/Classification.lean`) | Isomorphism classification theorems for `Lei1 F`, `Lei2 F`, and `Lei3 F` over an arbitrary field `F`, semidirect decomposition `Lei3 F = A ⊕ B`, and joint satisfiability check |
| Explicit matrix subgroups and endomorphism bijectivity (Section 3, lines 150–264) | `Papers.arxiv_2305_00592.MatrixSubgroups` (`Papers/arxiv_2305_00592/MatrixSubgroups.lean`) | Matrix subgroups `G`, `S₃(L, F)`, `D₃(L, F)`, `T₃(L, F)`, `J₃(L, F)`, and `UT₃(F)` of `GL₃(F)`, faithful representations `Lei3.xiHom` and `Lei3.xiAutHom` (`Lei3.autMulEquivMatrixG`), endomorphisms `Lei3.vEnd` and `Lei3.zEnd`, and bijectivity criteria with counterexamples |
| Structure of $\mathrm{Aut}_{[,]}(L_3)$ (Section 3, lines 145–376, ) | `Papers.arxiv_2305_00592.MainResult` (`Papers/arxiv_2305_00592/MainResult.lean`) | Automorphism subgroups $S, D, T, J$, normality of $S$ and $T$, semidirect products $G \cong S \rtimes D$ (`Lei3.autSemidirectEquivSD`, `Lei3.matrixGSemidirectEquivS3D3`) and $S \cong T \rtimes J$ (`Lei3.autSSemidirectEquivTJ`, `Lei3.matrixS3SemidirectEquivT3J3`), factor isomorphisms $D \cong F^\times$, $T \cong F_+ \times F_+$, $J \cong F^\times$, combined theorem `Lei3.autLei3_structure`, and non-abelian witnesses over $\mathbb{Q}$ |
| Paper umbrella | `Papers.arxiv_2305_00592` (`Papers/arxiv_2305_00592/`) | Re-exports all paper modules |
