# The Moment Map for the Variety of Leibniz Algebras

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Zhiqi Chen, Saiyu Wang, and Hui Zhang,
*The moment map for the variety of Leibniz algebras* (`arXiv:2301.13203v3`, *Communications in
Contemporary Mathematics*, DOI `10.1142/s0219199723500438`).

## Source & Attribution

- **Title**: *The moment map for the variety of Leibniz algebras*
- **Author(s)**: Zhiqi Chen, Saiyu Wang, Hui Zhang
- **Copyright**: Copyright © 2023 Zhiqi Chen, Saiyu Wang, Hui Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.13203 (`arXiv:2301.13203`); DOI: https://doi.org/10.1142/s0219199723500438; Communications in Contemporary Mathematics
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, lemma, proposition, theorem, corollary, remark, example, and open-problem
statement in the compiled source `main.tex` (`arXiv:2301.13203v3`)
is formalized in `namespace Papers.arxiv_2301_13203` and proved entirely under **standard Lean
axioms** (`propext`, `Classical.choice`, `Quot.sound`), including the cited literature results
used in the paper (Barnes's Levi decomposition, Feldvoss's nilpotency theorem, Towers's
nilradical proposition, Ness's minimization theorem, Lauret's compact-real-form and
degeneration-level-1 theorems, and the Khudoyberdiyev–Omirov level-1 Leibniz classification).

Two local source discrepancies in `arXiv:2301.13203v3` — Theorem 4.10(iv) in the abelian
nilradical case, and four right-Leibniz entries ($\mathrm{S}_4, \mathrm{S}_5(\alpha),
\mathrm{S}_7(\alpha), \mathrm{S}_8$) listed as symmetric Leibniz in Section 5.2 Table I — are
documented with formal counterexamples/disproofs and sharp repairs in
[Formalization Notes](#formalization-notes).

## Module Map

Exported via `Papers/arxiv_2301_13203/`:

| Module | Paper Section | Key Contents |
|---|---|---|
| `LeibnizStructure.lean` | §2 (lines 142–189) | Left/right/symmetric Leibniz algebras, opposite duality, two-sided ideals, solvable radical `leibnizRadical`, derivation invariance |
| `LeibnizLeviNilradical.lean` | §2 (lines 190–225) | Barnes's Levi decomposition (Theorem 2.5), nilpotency (Definition 2.6), Feldvoss's theorem (Theorem 2.7), nilradical `leibnizNilradical`, Towers's proposition (Proposition 2.8) |
| `MetricAlgebra.lean` | §3 (lines 232–268) | `Cn`, `AlgSpace`, `HermitianInnerProduct`, Definition 3.1, `GL(n)` and `gl(n)` actions, `derivationSubalgebra` |
| `MetricOrbit.lean` | §3 (lines 263–280) | `UnitarySubgroup`, `scaleGL`, transitivity of `GL(n)` on Hermitian metrics, Lemma 3.3 |
| `InnerProducts.lean` | §3 (lines 281–290) | `U(n)`-invariant Hermitian inner products on `AlgSpace n` (Eq. (3.3)) and `End ℂ (Cn n)` (Eq. (3.4)), `HermitianEnd` |
| `MomentMap.lean` | §3 (lines 290–327) | Operator `momentOp` (Eqs. (3.6)–(3.7)), `momentMap` (Eq. (3.5)), `momentNormSq`, Lemma 3.4, Corollary 3.5 |
| `CriticalPoints.lean` | §3 (lines 328–353) | First variation of `F_n`, Theorem 3.6, Remark 3.7 |
| `UnitaryConvexity.lean` | §3 (lines 354–361) | Lower-triangular Iwasawa decomposition `GL(n) = U(n) · B`, `exp(t H)` log-norm convexity, Hermitian polar logarithm, compactness of `U(n)` |
| `NessMinimization.lean` | §3 (lines 354–361) | Theorem 3.8 (Ness 1984) and constant-orbit equality (Eq. (4.4)) |
| `LeibnizVarieties.lean` | §4 (lines 366–370) | Projective algebraic varieties `L_n` and `S_n`, Zariski closedness, `BracketAlg` bridge to §2 |
| `EigenvaluePositivity.lean` | §4.1–§4.2 (lines 370–461) | Theorem 4.1, Theorem 4.2, Remark 4.3, Definition 4.4 (`HasCriticalType`), Lemma 4.5, Lemma 4.6 |
| `SemisimpleCritical.lean` | §4.2 (line 469) | Compact real form bases for complex semisimple Lie algebras and existence of minimal critical points (`F_n = 4/n`, Lauret 2003 Theorem 4.3) |
| `LevelOneLeibniz.lean` | §4.2 (lines 525–542) | Orbit-compactness criterion (Lauret 2003 Theorem 5.1), model level-1 algebras `muHyperbolic`, `muHeisenberg`, `muSymNonLie`, and level-1 Leibniz classification (`[KO2013]`) |
| `Extrema.lean` | §4.2 (lines 464–542) | Theorem 4.7, Remark 4.8, Theorem 4.9 |
| `SubspaceMomentSplit.lean` | §4.3 (lines 629–649) | Orthogonal subspace splitting of `momentOp` (Eq. (4.6)) and trace-vanishing helper |
| `SymmetricStructure.lean` | §4.3 (lines 544–655) | Theorem 4.10 (Eq. (4.5)) with sharp repaired dichotomy `restrict_posEigenspace_dichotomy`, Erratum 1 counterexample `erratum_structure_iv_abelian_nilradical_counterexample`, Remark 4.11 |
| `Extensions.lean` | §4.4 (lines 656–704, 762–764) | Semidirect extensions `extAlg`, Theorem 4.12, Remark 4.14 for solvable extensions, abelian-nilradical companion |
| `GeneralExtensions.lean` | §4.4 (lines 710–765) | Theorem 4.13, Remark 4.14 for general extensions, and 5D `sl_2(ℂ) ⊕ μ_{sy,2}` witness `general_extension_sl2_witness` |
| `TwoAndThreeDimClassification.lean` | §5.1, §5.2, §6 (lines 771–878) | 2D symmetric Leibniz classification & critical types, Section 6 open Questions 6.1–6.2 & 2D non-symmetric critical point, Table I algebra definitions `algL1`–`algL5` and `algS1`–`algS8`, Erratum 2 disproofs (`erratum_algS4_not_isLeibnizAlg`–`erratum_algS8_not_isLeibnizAlg`) |
| `ThreeDimClassification.lean` | §5.2 (lines 778–845) | Complete isomorphism classification of nonzero 3D complex Lie and symmetric Leibniz algebras (`classification_threeDim_lie`, `classification_threeDim_nonLie_symLeibniz`, `classification_threeDim_symLeibniz`) |
| `ThreeDimCriticalTable.lean` | §5.2 (lines 778–855) | Table I critical types, critical values, and orbit non-criticality proofs (`algL1`–`algL5`, `algS1`, `algS2`, `algS3`, `algS6`), plus ambient `ℙV_3` criticality of `algS4`, `algS5`, `algS7` and orbit non-criticality of `algS8` |

## Formalization Notes

This document records two mathematical discrepancies identified in the compiled LaTeX source
`main.tex` (`arXiv:2301.13203v3`) during formalization in Lean 4.
Both are formalized under standard Lean axioms with explicit counterexamples/disproofs and sharp
repairs.

---

### Erratum 1: Theorem 4.10(iv) when the nilradical $\mathfrak{l}_+$ is abelian

- **Location**: `main.tex`, line 556 (Theorem 4.10(iv)), `arXiv:2301.13203v3`.
- **Compiled statement**: For a critical point $[\mu] \in S_n$ of type
  $(0 < k_2 < \dots < k_r; d_1, d_2, \dots, d_r)$ with $\mathfrak{l} = \mathfrak{l}_0 \oplus
  \mathfrak{l}_+$, item (iv) asserts unconditionally that $\mathfrak{l}_+$ is the nilradical of
  $\mu$ and "corresponds to a critical point of type $(k_2 < \dots < k_r; d_2, \dots, d_r)$ for
  the functional $F_m : S_m \to \mathbb{R}$, where $m = \dim \mathfrak{l}_+$."
- **Discrepancy**: When $\mathfrak{l}_+$ is an **abelian** nilradical (for instance, in the
  two-dimensional non-abelian Lie algebra $[e_1, e_2] = e_2$ from Section 5.1, `main.tex:773`,
  which has critical type $(0 < 1; 1, 1)$), the restricted algebra $\mu_{\mathfrak{n}} \in V_m$
  is identically zero and therefore does **not** define a point of the projective variety
  $S_m \subseteq \mathbb{P}V_m$ (nor does $\mathrm{M}_{\mu_{\mathfrak{n}}} = 0$ have a nonzero
  critical scalar or well-defined critical type). In fact, when $\mu_{\mathfrak{n}} = 0$, the
  restricted moment operator identity $\mathrm{M}_\mu|_{\mathfrak{n}} = \mathrm{M}_{\mu_{\mathfrak{n}}}$
  gives $c_\mu I_{\mathfrak{n}} + D_\mu|_{\mathfrak{n}} = 0$, forcing $D_\mu|_{\mathfrak{n}} =
  -c_\mu I_{\mathfrak{n}}$ (a single positive eigenvalue $k_2 = 1$, i.e. critical type
  $(0 < 1; d_1, m)$).
- **Formalized counterexample**:
  `Papers.arxiv_2301_13203.erratum_structure_iv_abelian_nilradical_counterexample`
  in `Papers/arxiv_2301_13203/SymmetricStructure.lean`, constructed on the 2-dimensional
  non-abelian Lie algebra `twoDimNonAbelianLie` (`[e_0, e_1] = e_1`), proving that it satisfies
  every hypothesis of Theorem 4.10 with type $(0 < 1; 1, 1)$ while the restricted multiplication
  on $\mathfrak{l}_+ = \mathbb{C} e_1$ vanishes identically.
- **Sharp repair**:
  `Papers.arxiv_2301_13203.restrict_posEigenspace_dichotomy` in
  `Papers/arxiv_2301_13203/SymmetricStructure.lean` proves the exact dichotomy for every
  critical point $[\mu] \in S_n$ of type $(0 < k_2 < \dots < k_r; d_1, d_2, \dots, d_r)$:
  1. if $\mu|_{\mathfrak{l}_+} \neq 0$ (non-abelian nilradical), then $[\mu|_{\mathfrak{l}_+}] \in
     S_m$ is indeed a critical point of $F_m : S_m \to \mathbb{R}$ of type
     $(k_2 < \dots < k_r; d_2, \dots, d_r)$ with $c_{\mu|_{\mathfrak{l}_+}} = c_\mu$;
  2. if $\mu|_{\mathfrak{l}_+} = 0$ (abelian nilradical), then $r = 2$, $k_2 = 1$, $d_2 = m$,
     and $D_\mu|_{\mathfrak{l}_+} = (-c_\mu) I_{\mathfrak{l}_+}$.
  The abelian-nilradical extension companion used for Table I (`L_2`, `L_3(\alpha)`) is
  formalized in `Papers.arxiv_2301_13203.solvable_extension_abelian_nilradical`
  (`Papers/arxiv_2301_13203/Extensions.lean`).

---

### Erratum 2: Section 5.2 Table I entries $\mathrm{S}_4, \mathrm{S}_5(\alpha), \mathrm{S}_7(\alpha), \mathrm{S}_8$ are not symmetric (or left) Leibniz algebras

- **Location**: `main.tex`, lines 778–845 (Section 5.2, Table I:
  $\mathrm{S}_4$ at lines 822–826, $\mathrm{S}_5(\alpha)$ for $\alpha \neq 0$ at lines 827–831,
  $\mathrm{S}_7(\alpha)$ for $\alpha \neq 0$ at lines 836–839, and $\mathrm{S}_8$ at lines
  840–843), `arXiv:2301.13203v3`.
- **Compiled statement**: Table I lists $\mathrm{L}_1, \dots, \mathrm{L}_5$ and
  $\mathrm{S}_1, \dots, \mathrm{S}_8$ as the non-zero 3-dimensional complex **symmetric
  Leibniz algebras** (classified via `[AO1998, CIL2012]`), and classifies critical points of
  $F_3 : S_3 \to \mathbb{R}$ across those rows.
- **Discrepancy**: The four multiplication tables $\mathrm{S}_4$ ($[e_1, e_3] = e_1$),
  $\mathrm{S}_5(\alpha)$ ($[e_1, e_3] = \alpha e_1, [e_2, e_3] = e_2, [e_3, e_2] = -e_2$ with
  $\alpha \neq 0$), $\mathrm{S}_7(\alpha)$ ($[e_1, e_3] = \alpha e_1, [e_2, e_3] = e_2$), and
  $\mathrm{S}_8$ ($[e_1, e_3] = e_1 + e_2, [e_3, e_3] = e_1$) satisfy the **right** Leibniz
  identity $(xy)z = (xz)y + x(yz)$, but **fail the left Leibniz identity**
  $x(yz) = (xy)z + y(xz)$:
  - for $\mathrm{S}_4$: $e_1(e_3 e_3) = 0 \neq e_1 = (e_1 e_3) e_3 + e_3(e_1 e_3)$;
  - for $\mathrm{S}_5(\alpha)$ ($\alpha \neq 0$): $e_1(e_3 e_3) = 0 \neq \alpha^2 e_1 =
    (e_1 e_3) e_3 + e_3(e_1 e_3)$;
  - for $\mathrm{S}_7(\alpha)$: $e_2(e_3 e_3) = 0 \neq e_2 = (e_2 e_3) e_3 + e_3(e_2 e_3)$;
  - for $\mathrm{S}_8$: $e_1(e_3 e_3) = 0 \neq e_1 + e_2 = (e_1 e_3) e_3 + e_3(e_1 e_3)$.
  Thus none of these four families lies in the variety $L_3$ of left Leibniz algebras or the
  variety $S_3$ of symmetric Leibniz algebras. (They arise from the classification of 3-dimensional
  complex *right* Leibniz algebras in `[CIL2012]`.)
- **Formalized disproofs & sharp classification**:
  - `Papers.arxiv_2301_13203.erratum_algS4_not_isLeibnizAlg`,
    `Papers.arxiv_2301_13203.erratum_algS5_not_isLeibnizAlg`,
    `Papers.arxiv_2301_13203.erratum_algS7_not_isLeibnizAlg`,
    `Papers.arxiv_2301_13203.erratum_algS8_not_isLeibnizAlg`
    (together with their right-Leibniz verifications `rightLeibniz_algS4`, `rightLeibniz_algS5`,
    `rightLeibniz_algS7`, `rightLeibniz_algS8`) in
    `Papers/arxiv_2301_13203/TwoAndThreeDimClassification.lean`.
  - Complete classification of all nonzero 3-dimensional complex symmetric Leibniz algebras:
    `Papers.arxiv_2301_13203.classification_threeDim_symLeibniz` in
    `Papers/arxiv_2301_13203/ThreeDimClassification.lean` proves that every nonzero 3D complex
    symmetric Leibniz algebra is isomorphic to one of the nine genuine families
    $\mathrm{L}_1, \mathrm{L}_2, \mathrm{L}_3(\alpha)\ (\alpha \neq 0), \mathrm{L}_4,
    \mathrm{L}_5$ (Lie) and $\mathrm{S}_1, \mathrm{S}_2, \mathrm{S}_3(\beta)\ (\beta \in
    \mathbb{C}), \mathrm{S}_6$ (non-Lie symmetric Leibniz).
  - Every genuine Table I row's critical type, critical value, or orbit non-criticality is
    proved in `Papers/arxiv_2301_13203/ThreeDimCriticalTable.lean`, which also verifies the
    ambient $\mathbb{P}V_3$ critical type $(0 < 1; 1, 2)$ and value $4$ for the right-Leibniz
    algebras $\mathrm{S}_4, \mathrm{S}_5(\alpha), \mathrm{S}_7(\alpha)$ and orbit non-criticality
    of $\mathrm{S}_8$ (`no_criticalPoint_in_orbit_algS8`).
