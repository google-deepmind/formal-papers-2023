# Yang–Baxter Hochschild Cohomology (`arXiv:2305.04173v5`)

> This formalization is of v5 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Masahico Saito and Emanuele Zappala
- **Title**: *Yang-Baxter Hochschild Cohomology*
- **Source version**: `arXiv:2305.04173v5` (`YBHoch_arXiv_v4.tex`)
- **Namespace**: `Papers.arxiv_2305_04173`
- **Entry point**: `Papers/arxiv_2305_04173/`

## Formalization Notes

The notes below document conventions and algebraic repairs relative to Masahico Saito and Emanuele
Zappala, *Yang-Baxter Hochschild Cohomology* (`arXiv:2305.04173v5`, `YBHoch_arXiv_v4.tex`),
including two typographical/labeling discrepancies from `arXiv:2305.04173v5` that were already
resolved in `v4` and one degree-3 differential discrepancy in Section 6.1 that remains in `v4`.
Self-contained Lean 4 counterexamples on genuine mathematical carriers are provided in
`Papers/arxiv_2305_04173/ErrataCounterexamples.lean`, alongside the repaired statements proved in
this formalization.

---

### 1. Coordinate Expansion of the Group-Heap Yang–Baxter Operator (Resolved in `v4`)

- **Source location**: Section 2.1, Example 2.5 (`arXiv:2305.04173v3`; fixed in
  `arXiv:2305.04173v5`).
- **Note**: In Example 2.5, a group $G$ equipped with the heap ternary operation
  $T(x, y, z) = x y^{-1} z$ induces on $X = G \times G$ the rack operation
  $(x, y) * (u, v) = (T(x, u, v),\, T(y, u, v)) = (x u^{-1} v,\, y u^{-1} v)$.
  In `arXiv:2305.04173v5`, the rightmost coordinate expression for the induced Yang–Baxter map on
  $k[X]^{\otimes 2}$ omitted the factor $v$ in the first coordinate, writing
  $R((x, y) \otimes (u, v)) := (u, v) \otimes [(x, y) * (u, v)] = (u, v) \otimes (x u^{-1},\, y u^{-1} v)$.
  This typo was corrected in `arXiv:2305.04173v5` to
  $R((x, y) \otimes (u, v)) := (u, v) \otimes [(x, y) * (u, v)] = (u, v) \otimes (x u^{-1} v,\, y u^{-1} v)$.
- **Counterexample on genuine carriers**: On the infinite cyclic group
  $G = \mathrm{Multiplicative}\,\mathbb{Z}$ over $k = \mathbb{Z}$, the literal `v3` coordinate
  operator `groupHeapYBLiteral ℤ (Multiplicative ℤ)` fails right self-distributivity
  (`not_self_distrib_groupHeapActLiteral`), the Yang–Baxter equation
  (`not_isYangBaxter_groupHeapYBLiteral`), and both braided-algebra compatibility equations
  (`not_isYICond_groupHeapYBLiteral`, `not_isIYCond_groupHeapYBLiteral`).
- **Formalized statement**: Using the corrected rack product $(x u^{-1} v,\, y u^{-1} v)$ (matching
  `v4`) yields a rack `groupHeapRack G` and a braided algebra `groupHeapBraidedAlgebra k G` for
  every group $G$ and commutative ring $k$ (`BraidedExamples.lean`, `groupHeapYB_repaired_laws` in
  `ErrataCounterexamples.lean`).

---

### 2. $\mathrm{YI}$ and $\mathrm{IY}$ Naming Convention Between `v3` and `v4` (Resolved in `v4`)

- **Source location**: Section 2, Definition 2.1 (Equations (1) and (2)), and Section 3.3
  (`arXiv:2305.04173v5` vs. `arXiv:2305.04173v5`).
- **Note**: In `arXiv:2305.04173v5`, Definition 2.1 labeled
  $(\mu \otimes \mathbb{1})(\mathbb{1} \otimes R)(R \otimes \mathbb{1}) = R(\mathbb{1} \otimes \mu)$
  as $\mathrm{YI}$ and
  $(\mathbb{1} \otimes \mu)(R \otimes \mathbb{1})(\mathbb{1} \otimes R) = R(\mu \otimes \mathbb{1})$
  as $\mathrm{IY}$, whereas the Section 3.3 display formulas for $\delta^2_{\mathrm{YI}}$ and
  $\delta^2_{\mathrm{IY}}$ interchanged those two laws. In `arXiv:2305.04173v5`, this discrepancy
  was resolved by swapping Equations (1) and (2) in Definition 2.1 so that
  $$(\mathbb{1} \otimes \mu)(R \otimes \mathbb{1})(\mathbb{1} \otimes R) = R(\mu \otimes \mathbb{1})
  \quad (\text{Equation (1), }\mathrm{YI}), \qquad
  (\mu \otimes \mathbb{1})(\mathbb{1} \otimes R)(R \otimes \mathbb{1}) = R(\mathbb{1} \otimes \mu)
  \quad (\text{Equation (2), }\mathrm{IY}),$$
  matching the formulas for $\delta^2_{\mathrm{YI}}$ and $\delta^2_{\mathrm{IY}}$ in Section 3.3.
- **Counterexample on genuine carriers**: Let $V = \mathbb{Z} \times \mathbb{Z}$ over $k = \mathbb{Z}$
  with involutory sign-flip $f(a, b) = (a, -b)$, Yang–Baxter operator
  $R(x \otimes y) = f(y) \otimes x$, and associative product
  $\psi((a_1, b_1) \otimes (a_2, b_2)) = (a_1 a_2, 0)$. The module `ErrataCounterexamples.lean`
  verifies that mismatching the two conventions breaks the one-sided cochain complex and
  deformation correspondence:
  1. On the braided algebra `errataItem2BraidedAlgebra ℤ` ($\mu = 0$, braiding $R$), the first-order
     deformation $(\hbar\psi, R)$ satisfies `IsYICond` (`isYICond_errata2AssocMul` and `d2YI = 0`),
     whereas the swapped differential `d2YIPrinted` is nonzero
     (`d2YI_zero_and_d2YIPrinted_ne_zero_errataItem2`).
  2. On the one-sided algebra `errataItem2YIAlgebra ℤ` ($\mu = \psi$, braiding $R$) and the
     coordinate-swap $1$-cochain $g(a, b) = (b, a)$, `d2YI` vanishes on $\delta^1_{\mathrm{YBH}}(g)$,
     whereas `d2YIPrinted` is nonzero (`d2YIPrinted_comp_d1YBH_ne_zero_errataItem2YIAlgebra`).
- **Formalized statement**: The Lean formalization (`BraidedAlgebra.lean`, `Cohomology2.lean`)
  retains the `v3` Definition 2.1 naming (`IsYICond` and `d2YI` correspond to `v4` Equation (2) /
  $\mathrm{IY}$, while `IsIYCond` and `d2IY` correspond to `v4` Equation (1) / $\mathrm{YI}$). For
  braided algebras, the full direct-sum differential `d2YBH` is unaffected up to permuting its two
  isomorphic middle summands, and both one-sided complexes satisfy
  $\delta^2_{\mathrm{YI}} \circ \delta^1_{\mathrm{YBH}} = 0$ (`d2YI_comp_d1YBH`),
  $\delta^2_{\mathrm{IY}} \circ \delta^1_{\mathrm{YBH}} = 0$ (`d2IY_comp_d1YBH`), and the
  componentwise infinitesimal deformation characterizations of Proposition 3.3, Lemma 3.7, and
  Remark 3.8 (`isYICond_infDeform_iff`, `isIYCond_infDeform_iff`,
  `isYICocycle_iff_yiInfDeformation`, `isIYCocycle_iff_iyInfDeformation`).

---

### 3. Mixed Degree-3 Differential Formulas in Section 6.1

- **Source location**: `arXiv:2305.04173v5` (`YBHoch_arXiv_v4.tex`), Section 6.1 (used in
  Proposition 6.1, Lemma 6.6, and Theorem 6.8).
- **Note**: In the algebraic display formulas for the mixed third differentials in Section 6.1
  (present in both `v3` and `v4`):
  1. In $\delta^{3,1}_{\mathrm{YI}}(\beta \oplus \alpha)$, the sixth summand writes
     $-(\mathbb{1} \otimes R)(R \otimes \mathbb{1})(\alpha \otimes \mathbb{1})$ in place of
     $-(R \otimes \mathbb{1})(\mathbb{1} \otimes R)(\alpha \otimes \mathbb{1})$
     (`d3YI1Printed_sub_d3IY1`).
  2. In $\delta^{3,2}_{\mathrm{YI}}(\alpha \oplus \alpha')$ and
     $\delta^{3,3}_{\mathrm{YI}}(\alpha \oplus \gamma)$, several identity tensor legs on cochains
     are suppressed and composition factors are written in top-to-bottom diagram order rather than
     right-to-left operator composition order.
- **Counterexample on genuine carriers**: On the commutative braided algebra
  `errataItem3BraidedAlgebra = flipBraidedAlgebra ℤ (ℤ × ℤ)` and the explicit $2$-cochain
  `errataItem3Cochain = ⟨id, 0⟩`, the literal 7-term operator `d3YI1Printed` is nonzero on
  $\delta^2_{\mathrm{YBH}}(\mathrm{id}, 0)$ both when paired with the `.yi` component
  (`d3YI1Printed_d2YBH_yi_ne_zero`) and when paired with the `.iy` component
  (`d3YI1Printed_d2YBH_iy_ne_zero`).
- **Formalized statement**: With explicit 4-tensor leg embeddings and algebraic composition order in
  `d3YI1`, `d3IY1`, `d3YI2`, `d3IY2`, `d3YI3`, and `d3IY3` (`ThirdCohomologyDefs.lean`), all eight
  universal 4-tensor defect identities hold unconditionally (`d3YB_ybDefect`, `d3YI1_defect`,
  `d3IY1_defect`, `d3YI2_defect`, `d3IY2_defect`, `d3YI3_defect`, `d3IY3_defect`,
  `d3H_assocDefect`), giving Proposition 6.1 (`d3YI_comp_d2YBH`, `d3IY_comp_d2YBH`,
  `d3YBH_comp_d2YBH` in `ThirdCohomology.lean`), Lemma 6.6 (`d3YBH_ybhObstruction_one`), and
  Theorem 6.8 (`d3YBH_ybhObstruction` in `HigherDeformations.lean`).

## Source & Attribution

Adapted (AI-generated Lean 4 formalization) from Masahico Saito and Emanuele Zappala,
*"Yang-Baxter Hochschild Cohomology"*, `arXiv:2305.04173v5`
(https://arxiv.org/abs/2305.04173v5). Original paper copyright (c) 2025 the author(s), licensed
under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), provided without warranties
(see https://creativecommons.org/licenses/by/4.0/legalcode). Modifications: mathematical statements
and proofs translated and formalized in Lean 4; no endorsement by the original authors is implied.

## Scope

Every definition, construction, example, lemma, proposition, theorem, and corollary in Sections 2–6
and Appendices A–B of `arXiv:2305.04173v5` is formalized in Lean 4 under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorem axioms or unproved
conjecture hypotheses. Where the paper presents diagrammatic isotopy proofs in Appendices A–B and
Sections 3–6, this formalization proves the corresponding algebraic tensor identities over an
arbitrary commutative base ring $k$.

Shared upstream carriers from Mathlib and TauCeti are used throughout:
- `HopfAlgebra k H`, `Bialgebra k H`, `Coalgebra k H`, `Coalgebra.IsCocomm k H`, `Coalgebra.Repr`
- `TauCeti.leftIntegral`, `TauCeti.rightIntegral`, `TauCeti.IsLeftCointegral`, `TauCeti.IsRightCointegral`
- `Quandle`, `Rack`
- `MonoidAlgebra k G`, `Finsupp`
- `PowerSeries k`, `DualNumber k`, `Ideal.Quotient`
- `TensorProduct`, `Submodule.Quotient`

## Section-to-Module Mapping

| Paper Section | Submodule | Key Formalized Declarations |
|---|---|---|
| Sec. 2 (Defs. 2.1–2.2) & Sec. 4 ($V_R$, $V_{R^n}$) | `BraidedAlgebra.lean` | `YIAlgebra`, `IYAlgebra`, `BraidedAlgebra`, `BraidedAlgHom`, `BraidedAlgEquiv`, `BraidedAlgebra.braidedMul`, `BraidedAlgebra.iteratedBraidedMul`, `flipBraidedAlgebra` |
| Coalgebra & `Finsupp` Sweedler helpers | `CoalgebraHelpers.lean` | `finsuppTensorLift`, `mkTrilinear`, `mkQuadrilinear`, `comulLift`, `comul3Lift`, `sum_trilinear_coassoc`, `sum_contract_23`, `sum_contract_12`, `sum_contract_middle_pair` |
| Sec. 2.1 (Def. 2.3, Examples 2.4–2.5) | `BraidedExamples.lean` | `MultipleConjugationQuandle`, `mcqBraidedAlgebra`, `s3TwoCopyBraidedAlgebra`, `groupHeapRack`, `groupHeapBraidedAlgebra` |
| Secs. 2.2–2.3 (Lemma 2.6) | `HopfBraidedAlgebra.lean` | `leftIntegral_eq_rightIntegral_of_comm`, `hopfAdjointYB`, `isYangBaxter_hopfAdjointYB`, `isYICond_hopfAdjointYB`, `isIYCond_hopfAdjointYB`, `hopfBraidedAlgebra`, `hopfBraidedAlgebraOfComm`, `hopfBraidedAlgebraOfCocomm`, `groupAlgebraBraidedAlgebra` |
| Sec. 2.4 (Braided Frobenius / Hopf heaps) | `BraidedFrobenius.lean` | `hopfHeapTernary`, `hopfHeapYB`, `hopfHeapCup`, `hopfHeapMul`, `isAssociativeMul_hopfHeapMul`, `isYICond_hopfHeap`, `isIYCond_hopfHeap`, `hopfHeapBraidedAlgebra`, `exists_nontrivial_hopfHeapBraidedAlgebra` |
| Secs. 3 & 6 ($k[\![\hbar]\!]/(\hbar^{n+1})$) | `TruncatedSeries.lean` | `TruncSeries`, `hbar`, `coeffEquiv`, `truncProj`, `DeformMod`, `deformBilinearEquiv`, `deformTensorEndEquiv`, `deformTensorAutOfEquiv`, `deformAutOfEquiv` |
| Secs. 3.1–3.3 (Lemma 3.1, Prop. 3.3) | `Cohomology2.lean` | `d0H`–`d2H`, `HochschildH2`, `d0YB`–`d2YB`, `d2YB_comp_d1YB`, `YBH2`, `YBHTwoCochain`, `YBHThreeCochain`, `d1YBH`, `d2YI`, `d2IY`, `d2YBH`, `d2YBH_comp_d1YBH`, `H2YBH` |
| Secs. 3.1 & 3.4 (Def. 3.5, Lemma 3.7, Thm. 3.9) | `InfinitesimalDeformations.lean` | `isAssociativeMul_infDeform_iff`, `isYangBaxter_infDeform_iff`, `InfDeformation`, `YIInfDeformation`, `IYInfDeformation`, `isYBHTwoCocycle_iff_infDeformation`, `InfDeformationClass`, `infDeformationClassEquivH2YBH` |
| Sec. 4 (Thm. 4.1, Cor. 4.2) | `BraidedMulCohomology.lean` | `iotaRCochain`, `isYBHTwoCocycle_iotaRCochain`, `iotaR`, `iotaR_injective`, `iteratedIotaR`, `iteratedIotaR_injective`, `nontrivial_H2YBH_iteratedBraidedMul` |
| Sec. 5 (Hopf 2-cocycles & hexagon eq.) | `HopfCohomologyDefs.lean` | `HopfTwoCochain`, `IsHopfTwoCocycle`, `IsNormalizedHopfTwoCocycle`, `antipodeDeformDeriv`, `eq_antipodeDeformDeriv_of_right`, `hopfCoboundary1`, `antipodeDeformDeriv_hopfCoboundary1`, `NormalizedHopfH2` |
| Sec. 5 (Thm. 5.1) | `HopfToBraidedCohomology.lean` | `HopfInfDeform`, `psiHopf`, `hopfAdjointYB_hopfInfDeform`, `isYBHTwoCocycle_psiHopf`, `psiHopf_hopfCoboundary1`, `hopfToYBHH2`, `hopfToYBHH2_ne_zero_of_hochschild_ne_zero` |
| Sec. 5 (Examples 5.2–5.3 & Cor. 4.2 witnesses) | `HopfToBraidedExamples.lean` | `hochschildToYBHCommH2_injective`, `nontrivial_H2YBH_groupAlgebra_zmod2`, `AlphaTwoCoordRing`, `alphaTwoHopfCocycle`, `hopfToYBHH2_alphaTwo_ne_zero`, `nontrivial_H2YBH_iterated_alphaTwo` |
| Sec. 6.1 (4-tensor defects & $\delta^3$ pieces) | `ThirdCohomologyDefs.lean` | `ybDefect`, `yiDefect`, `iyDefect`, `assocDefect`, `d3YB`, `d3YI1`–`d3IY3`, `d3H`, `d3YB_ybDefect`, `d3YI1_defect`–`d3IY3_defect`, `d3H_assocDefect` |
| Secs. 6.1–6.2 & App. A (Prop. 6.1, Lemmas 6.2–6.3) | `ThirdCohomology.lean` | `YIFourCochain`, `IYFourCochain`, `YBHFourCochain`, `d3YI`, `d3IY`, `d3YBH`, `d3YBH_comp_d2YBH`, `H3YBH`, `theta2H`, `isAssociativeMul_quadDeform_iff`, `d3H_theta2H`, `thetaH`, `d3H_thetaH` |
| Sec. 6.3 & App. B (Def. 6.4, Thm. 6.5, Lemma 6.6, Cor. 6.7, Thm. 6.8, Cor. 6.9) | `HigherDeformations.lean` | `HigherDeformation`, `ExtendsDeformation`, `extendsDeformation_iff_truncProj`, `ybhObstruction`, `isHigherDeformation_succ_iff`, `d3YBH_ybhObstruction`, `exists_quadratic_extension_of_subsingleton_H3YBH`, `exists_tower_of_subsingleton_H3YBH`, `subsingleton_H3YBH_flipBraidedAlgebra_self` |
| Source discrepancy counterexamples | `ErrataCounterexamples.lean` | `not_isYangBaxter_groupHeapYBLiteral`, `d2YI_zero_and_d2YIPrinted_ne_zero_errataItem2`, `d2YIPrinted_comp_d1YBH_ne_zero_errataItem2YIAlgebra`, `d3YI1Printed_d2YBH_yi_ne_zero`, `d3YI1Printed_d2YBH_iy_ne_zero` |
