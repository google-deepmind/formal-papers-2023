# Higher-Order Generalizations of the $A_6^{(1)}$- and $A_4^{(1)}$-Surface Type $q$-Painlevé Equations

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

The notes below record two minor formula discrepancies encountered in the compiled TeX of Nobutaka Nakazono, *Higher-order generalizations of the $A_6^{(1)}$- and $A_4^{(1)}$-surface type $q$-Painlevé equations* (`arXiv:2304.03467v5`, `main.tex`), together with the formal counterexamples and repairs verified in Lean 4 under standard Lean axioms.

### 1. First Subequation of the $N = 1$ $q$-Painlevé V System (`\eqref{eqn:intro_dPV}`)

- **Location**: `main.tex` (`arXiv:2304.03467v5`), Section 1, Equation `\eqref{eqn:intro_dPV}` (first subequation, lines 289–290).
- **Printed statement**: Under the $N = 1$ change of variables
  $$g_1 = \frac{c^3(t + p a_1^2 a_2 c G_2)}{p a_1^2 a_2 G_1}, \qquad g_2 = \frac{a_1 a_2^2 c t + G_1}{c^4 G_2}, \qquad \widetilde{\rule{0em}{0.5em}\hspace{0.4em}\,} = \overline{\overline{\rule{0em}{0.5em}\hspace{0.4em}\,}},$$
  the first subequation of `\eqref{eqn:intro_dPV}` is printed as
  $$(\widetilde{g}_1 g_2 - 1)(g_1 g_2 - 1) = \frac{t^2 (g_2 + p a_1^3 a_2^3 c^{-2})(p a_1^3 a_2^3 c^2 g_1 + 1)}{p a_1^4 a_2 (a_2 g_2 - a_1 c^{-1} t)}.$$
- **Discrepancy and repair**: The second factor in the numerator on the right-hand side is printed with $g_1$ in place of $g_2$. Direct elimination from $q\mathrm{P}^{(2)}(A_4^{(1)})$ (`\eqref{eqn:intro_dP_odd}` with $N = 1$) yields $(p a_1^3 a_2^3 c^2 g_2 + 1)$, matching the half-step shift symmetry $(t, c, g_1, g_2) \mapsto (pt, c^{-1}, g_2, \widetilde{g}_1)$ between the two subequations of `\eqref{eqn:intro_dPV}`.
- **Formalization**:
  - Printed form: `Papers.arxiv_2304_03467.IsQPVPrinted` ([Defs.lean](Papers/arxiv_2304_03467/Defs.lean)).
  - Amended form and derivation: `Papers.arxiv_2304_03467.IsQPV` and `Papers.arxiv_2304_03467.qpV_of_qp2NA4_one` ([Defs.lean](Papers/arxiv_2304_03467/Defs.lean)).
  - Counterexample: `Papers.arxiv_2304_03467.erratum_intro_dPV_printed_false` ([Defs.lean](Papers/arxiv_2304_03467/Defs.lean)) constructs an explicit rational two-step trajectory over $\mathbb{Q}$ at $(p, a_1, a_2, c, t) = (2, 1, 2, 2, 1)$ with $(G_1, G_2)$ evolving $(1, 1) \to (2/3, 5) \to (411/224, 97/80)$, verifying all non-vanishing conditions, both $q\mathrm{P}^{(2)}(A_4^{(1)})$ step equations, both repaired $q\mathrm{P}_{\mathrm{V}}$ equations, and `¬ IsQPVPrinted 2 1 2 2 g₁ g₂`.

### 2. Reduced-Generator Relation at $n = 2$ in the Proof of Lemma `\ref{lemma:lattice_Weyl}` (`\eqref{eqn:rels_s_pi_io_n=2}`)

- **Location**: `main.tex` (`arXiv:2304.03467v5`), Section 2.1, proof of Lemma `\ref{lemma:lattice_Weyl}`, Equation `\eqref{eqn:rels_s_pi_io_n=2}` (lines 795–798).
- **Printed statement**: In the case $n = 2$, the relations among the reduced generators $\{s_1, w_1, \pi\}$ are listed as
  $$s_1^2 = w_1^2 = \pi^\infty = 1, \quad (w_1 s_1)^2 = (\pi s_1)^\infty = (\pi w_1)^2 = 1, \quad (\pi^2 s_1)^2 = 1.$$
- **Discrepancy and repair**: On $\mathbb{Z}^3$, $\pi(l_1, l_2, l_0) = (l_2 + 1, l_1, l_0)$ and $s_1(l_1, l_2, l_0) = (l_2, l_1, l_0)$, so $\pi^2(l_1, l_2, l_0) = (l_1 + 1, l_2 + 1, l_0)$ commutes with $s_1$. Consequently $(\pi^2 s_1)^2 = \pi^4 s_1^2 = \pi^4$, which sends $(0, 0, 0) \mapsto (2, 2, 0) \neq (0, 0, 0)$ and has infinite order (contradicting $\pi^\infty = 1$ in the same display). The actual relations satisfied by the generators—and used to deduce $(w_0 s_1)^2 = 1$ with $w_0 = \pi^2 w_1$—are the commutativity relation $\pi^2 s_1 = s_1 \pi^2$ together with the involution $(\pi^2 w_1 s_1)^2 = 1$. Lemma `\ref{lemma:lattice_Weyl}` itself and `\eqref{eqns:fundamental_A1A1}` are unaffected.
- **Formalization**:
  - Abstract counterexample and repairs in $\widetilde{W}((A_1 \rtimes A_1)^{(1)})$: `Papers.arxiv_2304_03467.erratum_rels_s_pi_io_n2_false`, `Papers.arxiv_2304_03467.commute_piGen_sq_sGen_one`, and `Papers.arxiv_2304_03467.piGen_sq_mul_wGen_one_mul_sGen_one_sq` ([AffineWeylGroup.lean](Papers/arxiv_2304_03467/AffineWeylGroup.lean)).
  - Concrete lattice counterexample on $\mathbb{Z}^3$ and repair: `Papers.arxiv_2304_03467.erratum_rels_s_pi_n2_printed_false` and `Papers.arxiv_2304_03467.rels_s_pi_n2_commute` ([LatticeSymmetry.lean](Papers/arxiv_2304_03467/LatticeSymmetry.lean)).

## Source & Attribution

- **Title**: *Higher-order generalizations of the $A_6^{(1)}$- and $A_4^{(1)}$-surface type $q$-Painlev\'e equations*
- **Author(s)**: Nobutaka Nakazono
- **Copyright**: Copyright © 2023 Nobutaka Nakazono (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.03467 (`arXiv:2304.03467v5`); arXiv nlin.SI (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, lemmas, remarks, and all four main theorems of `arXiv:2304.03467v5` over an arbitrary field `K` (specializing immediately to $\mathbb{C}$), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero additional axioms:

- **Section 1 (Introduction & $N = 1$ reductions)**: the $2N$-order $q$-difference systems $q\mathrm{P}^{(2N)}(A_6^{(1)})$ and $q\mathrm{P}^{(2N)}(A_4^{(1)})$, the $N = 1$ equivalence with the $A_6^{(1)}$-surface $q\mathrm{P}_{\mathrm{II}}$ equation (both globally with $F_1(0)^2 + 1 = 0$ and on the punctured domain $t \neq 0$, with rational and algebraically closed non-vacuity witnesses), and the $N = 1$ reduction to the $A_4^{(1)}$-surface $q\mathrm{P}_{\mathrm{V}}$ system (with an algebraically closed characteristic-zero non-vacuity witness and using the repaired first equation documented in `## Formalization Notes`).
- **Section 2 (CAC partial difference system, symmetry, and Lax representation)**: the $(n + 1)$-dimensional partial difference system `\eqref{eqns:ABS_U}`, gauge equivalence with the $H3$/$D4$-type system `\eqref{eqns:ABS_u}`, 3D consistency (CAC property, with explicit non-zero denominator hypotheses and rational non-vacuity witnesses), the lattice automorphisms on $\mathbb{Z}^{n+1}$, full Coxeter and extended affine Weyl group isomorphisms onto the lattice transformation groups, lifted invariance of `\eqref{eqns:ABS_U}`, shift operators $T_0, \dots, T_n$, the Lax pair `\eqref{eqns:Weyl_phi}`, its compatibility equivalence with `\eqref{eqns:ABS_U}`, its extended affine Weyl invariance, and shift realizations.
- **Section 3 (Periodic reductions & Theorems 1–2)**: birational representations of $\widetilde{W}((A_1 \times A_1)^{(1)})$ ($N = 1$) and $\widetilde{W}((A_{2N-1} \rtimes A_1)^{(1)})$ ($N \ge 1$) on the rational function field $K(a_0, \dots, a_{2N-1}, b, f_1, \dots, f_{2N})$, birational representations of $\widetilde{W}((A_{2N} \rtimes A_1)^{(1)})$ ($N \ge 1$) on $K(a_0, \dots, a_{2N}, b, c, f_1, \dots, f_{2N})$, the JNS2015 and JNS2016 correspondences at $N = 1$, explicit $\omega \to f$ derivations, translation actions $T_i$ and $\hat{T}_0$, and full proofs of **Theorem 1** and **Theorem 2**.
- **Section 4 (Lax pairs & Theorems 3–4)**: direct algebraic Lax compatibility for all $N \ge 1$ over arbitrary fields `K` (plus $N = 1$ converse recovery, global solution compatibility, and birational field realization), full periodic-reduction derivations of both Lax pairs from the $(n + 1)$-dimensional CAC Lax system `\eqref{eqns:Weyl_phi}` (including the spectral shift identity $T_x = \hat{T}_0^{-1} T_0$ in Section 4.1 and the modified Jacobi theta sign gauge transformation in Section 4.3), proving **Theorem 3** and **Theorem 4**.

Two minor formula discrepancies in `arXiv:2304.03467v5` are documented with explicit Lean counterexamples and repairs in `## Formalization Notes`.

## Module Map

All declarations live strictly inside `namespace Papers.arxiv_2304_03467` under [Papers/arxiv_2304_03467/](Papers/arxiv_2304_03467/).

| Module | Main content | Key declarations |
|:--- |:--- |:--- |
| [Defs.lean](Papers/arxiv_2304_03467/Defs.lean) | Rational function field automorphisms, $q\mathrm{P}^{(2N)}(A_6^{(1)})$, $q\mathrm{P}^{(2N)}(A_4^{(1)})$, $N = 1$ reductions to $q\mathrm{P}_{\mathrm{II}}$ and $q\mathrm{P}_{\mathrm{V}}$ | `RatFun`, `algEquivOfRatInv`, `IsQP2NA6Step`, `IsQPII`, `qp2NA6_one_iff_qpII`, `qp2NA6_one_iff_qpII_ne_zero`, `qp2NA6_one_nonvacuous_isAlgClosed`, `IsQP2NA4Step`, `IsQPV`, `qpV_of_qp2NA4_one`, `qp2NA4_one_nonvacuous_isAlgClosed`, `erratum_intro_dPV_printed_false` |
| [AffineWeylGroup.lean](Papers/arxiv_2304_03467/AffineWeylGroup.lean) | Abstract affine Coxeter groups $W(A_{n-1}^{(1)})$, $W(A_1^{(1)})$, and extended affine Weyl groups | `AffineAWeylGroup`, `AffineA1WeylGroup`, `ExtendedAffineA1ProdA1Group`, `ExtendedAffineAnSemidirectA1Group`, `sGen`, `wGen`, `rGen`, `piGen`, `tGen`, `tHat0Gen`, `erratum_rels_s_pi_io_n2_false` |
| [AffineWeylLifts.lean](Papers/arxiv_2304_03467/AffineWeylLifts.lean) | Subgroup decompositions and universal mapping properties from full and reduced generating sets | `sSubgroup`, `wSubgroup`, `weylSubgroup_decomp`, `liftExtendedAffineAn`, `liftFromReducedGens` |
| [LatticeSymmetry.lean](Papers/arxiv_2304_03467/LatticeSymmetry.lean) | Lattice automorphisms on $\mathbb{Z}^{n+1}$, fundamental relations, and full Coxeter/Weyl group isomorphisms (Section 2.1) | `LatticeCoord`, `latticeS`, `latticePi`, `latticeW1`, `latticeT`, `latticeExtHom`, `latticeSubgroupAMulEquiv`, `latticeSubgroupA1MulEquiv`, `latticeSubgroupExtMulEquiv`, `erratum_rels_s_pi_n2_printed_false` |
| [CACSystem.lean](Papers/arxiv_2304_03467/CACSystem.lean) | $(n+1)$-dimensional CAC system `\eqref{eqns:ABS_U}`, $H3$/$D4$ gauge equivalence, 3D consistency, lifted Weyl invariance, shifts, periodic bridge (Section 2.0–2.1) | `ABSState`, `IsABSSolution`, `IsH3D4Solution`, `isH3D4Solution_iff_isABSSolution`, `cac_h3_cube`, `cac_h3_d4_cube`, `cac_h3_cube_nonvacuous`, `cac_h3_d4_cube_nonvacuous`, `stateExtHom`, `isABSSolution_stateAct_iff`, `stateAct_tGen_eq_stateShiftT`, `stateShiftT_zero_not_in_range` |
| [CACLax.lean](Papers/arxiv_2304_03467/CACLax.lean) | CAC Lax pair `\eqref{eqns:Weyl_phi}`, compatibility equivalence, $A_i(l)$ gauge factor, bundled Weyl invariance, shift realizations (Section 2.2) | `absLaxMatSpatial`, `absLaxMatZero`, `isABSSolution_iff_absLaxMat_comm`, `IsABSLaxSolution`, `IsLaxFactorA`, `laxExtHom`, `isABSLaxSolution_laxAct_iff`, `laxAct_tGen_phi` |
| [EvenBirational.lean](Papers/arxiv_2304_03467/EvenBirational.lean) | Birational coordinate field $K(a_0,\dots,a_{2N-1},b,f_1,\dots,f_{2N})$ and generators $s_i, w_1, r, \pi$ | `EvenVar`, `evenA`, `evenB`, `evenF`, `evenQ`, `evenBiratS`, `evenBiratW1`, `evenBiratR`, `evenBiratPi` |
| [EvenReduction.lean](Papers/arxiv_2304_03467/EvenReduction.lean) | Even birational representations, JNS2015 correspondence, translations, Lemma `\label{eqn:dP_even}`, **Theorem 1** (Sections 3.1–3.2) | `evenBiratRep`, `evenBiratRepN1`, `omega_ratio_derivation`, `evenBiratRep_tHat0_evenF`, `theorem_symmetry_n_even`, `theorem_symmetry_n_even_N1` |
| [OddBirational.lean](Papers/arxiv_2304_03467/OddBirational.lean) | Birational coordinate field $K(a_0,\dots,a_{2N},b,c,f_1,\dots,f_{2N})$, generators $s_i, w_1, r, \pi$, and type-$A_{2N}$ Coxeter relations | `OddVar`, `oddA`, `oddB`, `oddC`, `oddF`, `oddQ`, `oddBiratS`, `oddBiratW1`, `oddBiratR`, `oddBiratPi`, `oddBiratS_isLiftable` |
| [OddReduction.lean](Papers/arxiv_2304_03467/OddReduction.lean) | Odd birational representation, JNS2016 correspondence, translations, Lemma `\label{eqn:dP_odd}`, **Theorem 2** (Section 3.3) | `odd_f_action_from_omega`, `oddBiratRep`, `oddBiratRep_tHat0_eq`, `theorem_symmetry_n_odd` |
| [EvenLaxPair.lean](Papers/arxiv_2304_03467/EvenLaxPair.lean) | **Theorem 3** and Sections 4.1–4.2: even Lax matrices, direct compatibility for all $N \ge 1$, $N = 1$ converse, birational & periodic-reduction derivations | `evenLaxL`, `evenLaxA`, `evenLaxB`, `theorem_lax_n_even`, `theorem_lax_n_even_N1_iff`, `theorem_lax_n_even_birational`, `evenPhi_evenShiftTx`, `evenShiftTxState_eq_stateAct_inv_tHat0Gen_comp_zero` |
| [OddLaxPair.lean](Papers/arxiv_2304_03467/OddLaxPair.lean) | **Theorem 4** and Section 4.3: odd Lax matrices, direct compatibility for all $N \ge 1$, $N = 1$ equivalence, birational & periodic-reduction derivations, theta sign gauge | `oddLaxM`, `oddLaxK`, `oddLaxA`, `oddLaxB`, `theorem_lax_n_odd`, `theorem_lax_n_odd_N1_iff`, `theorem_lax_n_odd_birational`, `oddPsi_shiftTx_eq`, `oddPsi_shiftZero_laxB_eq`, `odd_modified_theta_gauge` |
