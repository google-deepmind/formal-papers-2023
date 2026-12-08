# Bessel Sequences in Hilbert $C^{\ast}$-Modules (`arXiv:2312.17618v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Abdelilah Karara and Khadija Mabrouk, *"Bessel sequences in Hilbert $C^{\ast}$-modules"*, `arXiv:2312.17618v1`.

## Formalization Notes

The notes below record two mathematical discrepancies encountered while formalizing Abdelilah Karara and Khadija Mabrouk, *"Bessel sequences in Hilbert $C^{\ast}$-modules"*, `arXiv:2312.17618v1` (`main.tex`), together with compiling counterexamples on canonical Hilbert $C^{\ast}$-module carriers satisfying the paper's standing assumptions and the amended statements proved in Lean 4.

---

### 1. Section 2, Equation (2.1) and Line 200 of the Proof of Theorem 2.2(2)

- **Compiled source location (`arXiv:2312.17618v1`)**: `main.tex`, Section 2, lines 154–159 (Equation (2.1)) and lines 194–201 (specifically line 200 in the proof of Theorem 2.2(2), using Equation (2.2) from lines 168–171).
- **Source statement and proof step**:
  Equation (2.1) states that for $f, g \in \mathcal{H}$, $\alpha \in \mathbb{R}$, and $\eta \geq 0$,
  $$\|f\|\|g\| \leq \sqrt{1+\eta^2}\,\|\langle f, g\rangle\| \Longleftrightarrow \|\alpha f - g\| \leq \sqrt{\frac{\eta^2}{1+\eta^2}}\,\|g\|.$$
  In Theorem 2.2(2), assuming $\|\alpha f - \mathcal{T} f\| \leq \sqrt{\eta^2/(1+\eta^2)}\,\|\mathcal{T} f\|$ for all $f \in \mathcal{H}$ (Equation (2.2)), line 200 applies Equation (2.1) to $g = \mathcal{T} f$ to conclude
  $$\|\langle f, \mathcal{T} f\rangle\| \geq \frac{1}{\sqrt{1+\eta^2}}\,\|\mathcal{T} f\|\|f\|.$$
- **Note**:
  1. *Forward implication (`⟹`) over $\mathbb{C}$ with real scalars $\alpha \in \mathbb{R}$*: In a complex Hilbert space ($\mathcal{A} = \mathbb{C}$), Dragomir's reverse Cauchy–Schwarz characterization holds in the reverse direction (`⟸`) for real scalars, whereas the forward direction (`⟹`) requires complex scalars $\alpha \in \mathbb{C}$. When $g = i f \neq 0$ and $\eta = 1$, $\|f\|\|g\| = \|\langle f, g\rangle\| \leq \sqrt{2}\,\|\langle f, g\rangle\|$, yet $\|\alpha f - i f\| = \sqrt{\alpha^2 + 1}\,\|g\| \geq \|g\| > \frac{1}{\sqrt{2}}\,\|g\|$ for every $\alpha \in \mathbb{R}$.
  2. *Reverse implication (`⟸`) and line 200 over non-commutative $C^{\ast}$-algebras*: Over $\mathcal{A} = M_2(\mathbb{C})$ on the countably generated standard Hilbert $\mathcal{A}$-module $\mathcal{H} = \ell^2(\mathbb{N}, M_2(\mathbb{C}))$, the $C^{\ast}$-norm of a block-diagonal element $r_0 P_{00} + r_1 P_{11}$ ($r_0, r_1 \geq 0$) is $\max(r_0, r_1)$ rather than an $\ell^2$-sum. Taking $\mathcal{T} = I + \theta_{e_0, e_0} \in \mathrm{End}_{\mathcal{A}}^{\ast}(\mathcal{H})$ (which is positive, self-adjoint, and bounded below by $\rho = 1$), $\alpha = 4/3$, $\eta = \frac{1}{2\sqrt{2}}$ (so $\sqrt{\eta^2/(1+\eta^2)} = 1/3$), and $\xi = 1/4$, one has $\langle \frac{4}{3} y - \mathcal{T} y, \frac{4}{3} y - \mathcal{T} y\rangle_{\mathcal{A}} = \frac{1}{9}\langle \mathcal{T} y, \mathcal{T} y\rangle_{\mathcal{A}}$, so Equation (2.2) holds with equality $\|\frac{4}{3} y - \mathcal{T} y\| = \frac{1}{3}\|\mathcal{T} y\|$ for **every** $y \in \mathcal{H}$. However, for $x = (2 P_{11}, 3 P_{00}, 0, \dots) \in \mathcal{H}$, one has $\|x\| = 3$, $\|\mathcal{T} x\| = 4$, and $\|\langle x, \mathcal{T} x\rangle_{\mathcal{A}}\| = \|9 P_{00} + 8 P_{11}\| = 9$, whereas $\frac{1}{\sqrt{1+\eta^2}}\|\mathcal{T} x\|\|x\| = \frac{12}{\sqrt{9/8}} = 8\sqrt{2} > 9$.
- **Compiling Lean counterexamples**:
  - `Papers.arxiv_2312_17618.exists_complex_reverse_schwarz_forward_counterexample` (`Papers/arxiv_2312_17618/BesselToFrames.lean`) on `StandardModule ℂ ℕ`.
  - `Papers.arxiv_2312_17618.exists_noncomm_counterexample_reverse_schwarz_and_line200` (`Papers/arxiv_2312_17618/BesselToFrames.lean`) on `StandardModule (Matrix (Fin 2) (Fin 2) ℂ) ℕ`.
- **Amended statements**:
  - Over $\mathcal{A} = \mathbb{C}$, the reverse implication (`⟸`) of Equation (2.1) is proved in `Papers.arxiv_2312_17618.norm_mul_norm_le_of_norm_smul_sub_le_complex` and `Papers.arxiv_2312_17618.norm_mul_norm_apply_le_of_norm_smul_sub_le_complex`.
  - Over arbitrary complete Hilbert $C^{\ast}$-modules, Equation (2.2) implies the spectral bound $|\alpha - \mu| \leq \sqrt{\eta^2/(1+\eta^2)}\,|\mu|$ for all $\mu \in \sigma_{\mathbb{R}}(\mathcal{T})$ (`Papers.arxiv_2312_17618.abs_sub_le_of_mem_spectrum_of_norm_smul_sub_le`), and Theorem 2.2(2)–(3) hold unconditionally on **every** complete Hilbert $C^{\ast}$-module without needing Equation (2.1) or Equation (2.2), by applying the continuous functional calculus to the spectral gap $|\lambda| \geq \rho \geq \rho / \sqrt{1+\eta^2}$ of the self-adjoint operator $\mathcal{T}$ (`Papers.arxiv_2312_17618.isFrame_of_hasSum_eq_add_of_isBoundedBelowBy`, `Papers.arxiv_2312_17618.isFrameWithBounds_of_hasSum_eq_add_of_isBoundedBelowBy`, and `Papers.arxiv_2312_17618.isFrameWithBounds_of_isMuPerturbation_of_hasSum_eq_add` in `Papers/arxiv_2312_17618/BesselToFrames.lean`).

---

### 2. Section 3, Proposition 3.3: Uniqueness of Compact-Tight Decompositions

- **Compiled source location (`arXiv:2312.17618v1`)**: `main.tex`, Section 3, lines 275–286 (Proposition 3.3, Equation (3.3)).
- **Source statement and argument**:
  Proposition 3.3 states that if $\{f_k\}_{k=1}^{\infty}$ is a compact-tight frame, then the representation of its frame operator as $S = \mathcal{K} + \xi I$ (Equation (3.2)) with $\mathcal{K}$ compact is unique (and line 285 notes the corresponding statement for finite-rank-tight frames), arguing from $\mathcal{K}_2 - \mathcal{K}_1 = (\xi_1 - \xi_2) I$ (Equation (3.3)) that $(\xi_1 - \xi_2) I$ cannot be compact unless $\xi_1 - \xi_2 = 0$.
- **Note**:
  On a general countably (even singly) generated Hilbert $\mathcal{A}$-module $\mathcal{H}$ over a unital $C^{\ast}$-algebra $\mathcal{A}$, infinite-dimensionality over $\mathbb{C}$ does not prevent the identity operator $I \in \mathrm{End}_{\mathcal{A}}^{\ast}(\mathcal{H})$ from belonging to the $\mathcal{A}$-finite-rank (hence $\mathcal{A}$-compact) ideal. On any unital self-module $\mathcal{H} = \mathcal{A}$ — for instance $\mathcal{A} = C([0, 1], \mathbb{C})$, which is infinite-dimensional over $\mathbb{C}$ and singly generated over $\mathcal{A}$ — the identity endomorphism equals the single rank-one operator $\theta_{1, 1}(x) = \langle x, 1\rangle_{\mathcal{A}} \cdot 1 = x$. Consequently, the single-generator Parseval frame $f = (1, 0, 0, \dots)$ has frame operator $S = I$ admitting infinitely many distinct finite-rank-tight and compact-tight decompositions, such as $S = 0 + 1 \cdot I = (-I) + 2 \cdot I$.
- **Compiling Lean counterexample**:
  - `Papers.arxiv_2312_17618.exists_infiniteDim_selfModule_compactTight_nonunique` (`Papers/arxiv_2312_17618/CompactTight.lean`), proving `¬ FiniteDimensional ℂ C(Set.Icc (0 : ℝ) 1, ℂ)` together with `IsParsevalFrame` and distinct `(1, 0)` and `(2, -1)` finite-rank-tight and compact-tight decompositions for `Papers.arxiv_2312_17618.unitIntervalSelfFrame`.
- **Amended statements**:
  - `Papers.arxiv_2312_17618.compactTight_decomp_unique_iff_one_notMem_compactIdeal` and `Papers.arxiv_2312_17618.finiteRankTight_decomp_unique_iff_one_notMem_finiteRankIdeal` (`Papers/arxiv_2312_17618/CompactTight.lean`) prove that uniqueness of the $(\xi, \mathcal{K})$ representation holds if and only if $(1 : \mathrm{AdjointableEnd}\ A\ H) \notin \mathrm{compactIdeal}\ A\ H$ (respectively $(1 : \mathrm{AdjointableEnd}\ A\ H) \notin \mathrm{finiteRankIdeal}\ A\ H$).
  - `Papers.arxiv_2312_17618.compactTight_decomp_unique_of_orthonormalBasis_nat` (`Papers/arxiv_2312_17618/CompactTight.lean`) proves that whenever `[Nontrivial A]` holds and $\mathcal{H}$ admits a $\mathbb{N}$-indexed module orthonormal basis (the setting of Section 3), $1 \notin \mathrm{compactIdeal}\ A\ H$ holds automatically via `Papers.arxiv_2312_17618.tendsto_norm_apply_of_mem_compactIdeal`, so the $(\xi, \mathcal{K})$ compact-tight representation is unique.

## Source & Attribution

- **Title**: *Bessel sequences in Hilbert $C^{\ast}$-modules*
- **Authors**: Abdelilah Karara and Khadija Mabrouk (Department of Mathematics, Faculty of Sciences, University of Ibn Tofail, Kenitra, Morocco)
- **Copyright**: Copyright © 2023 Abdelilah Karara and Khadija Mabrouk (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2312.17618 — formalized from `arXiv:2312.17618v1` (`main.tex`, submitted 29 December 2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), https://creativecommons.org/licenses/by/4.0/ (full legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The original work is licensed as-is and provided without warranties of any kind, as set forth in Section 5 (*Disclaimer of Warranties and Limitation of Liability*) of `CC BY 4.0` (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: This directory (`Papers/arxiv_2312_17618/`, `Papers/arxiv_2312_17618/*.lean`, and `README.md`) is an AI-generated Lean 4 formalization adapted from `arXiv:2312.17618v1`. Mathematical definitions, statements, proofs, and statement-discrepancy repairs have been translated into Lean 4. No endorsement by, sponsorship by, or affiliation with the original authors or copyright holders is implied.

## Scope

All compiled definitions, lemmas, propositions, theorems, and examples across Sections 1–3 (`main.tex`, lines 59–408) are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiomatic pillars. Two mathematical statement/proof discrepancies in `arXiv:2312.17618v1` (Equation (2.1) / line 200 of Theorem 2.2(2), and Proposition 3.3 on general Hilbert $C^{\ast}$-modules where the identity operator may be compact) are accompanied by compiling counterexamples and sharp amended theorems; see `## Formalization Notes`.

## Mathematical Overview

Let $\mathcal{A}$ be a unital (not necessarily commutative) $C^{\ast}$-algebra (`CStarAlgebra A` with `[PartialOrder A] [StarOrderedRing A]`) and $\mathcal{H}$ be a complete Hilbert $\mathcal{A}$-module (`CStarModule A H`). In Mathlib's `CStarModule A H`, the $\mathcal{A}$-valued inner product `⟪y, x⟫_A` is $\mathcal{A}$-linear in its second argument (`⟪y, a • x⟫_A = a * ⟪y, x⟫_A`), matching the paper's left-$\mathcal{A}$-linear inner product $\langle x, y \rangle_{\mathcal{A}}$.

1. **Standard Hilbert $C^{\ast}$-Modules & Operator Order (`StandardModule.lean`)**:
   - Proves the general Paschke operator inequality $\langle T x, T x \rangle_{\mathcal{A}} \leq \|T\|^2 \langle x, x \rangle_{\mathcal{A}}$ for adjointable maps $T \in \mathrm{End}_{\mathcal{A}}^{\ast}(\mathcal{H}, \mathcal{K})$.
   - Equips `AdjointableEnd A H` with inner-product positivity (`IsPositive`), proves its equivalence with $C^{\ast}$-algebraic spectral positivity `0 ≤ T` (`isPositive_iff_nonneg`), and establishes spectral gap and invertibility bounds for self-adjoint operators bounded below by $\rho > 0$.
   - Constructs the complete standard Hilbert $\mathcal{A}$-module `StandardModule A ι` ($\ell^2(\iota, \mathcal{A})$), its standard orthonormal basis `stdBasis`, coordinate expansion `hasSum_stdBasis`, and the unilateral shift endomorphism `shift` on $\ell^2(\mathbb{N}, \mathcal{A})$.
2. **Bessel Sequences, Frame Operators, Canonical Duals & Weaving (`Defs.lean`)**:
   - Defines Bessel sequences (`IsBesselWithBound`, `IsBesselSequence`), frames (`IsFrameWithBounds`, `IsFrame`), $\alpha$-tight and Parseval frames, bundled adjointable analysis, synthesis, and frame operators (`analysisOp`, `synthesisOp`, `frameOp`), invertibility of `frameOp` (`isUnit_frameOp`), the canonical dual frame (`canonicalDual`) with dual bounds $(B_0^{-1}, A_0^{-1})$ and inverse frame operator $S^{-1}$ (`frameOp_canonicalDual`), $\mu$-perturbations (`IsMuPerturbation`), $m$-family frame weaving (`IsWovenWithBounds`, `IsWoven`, `AreTwoWoven`), module orthonormal bases (`IsModuleOrthonormalBasis`), and $(\xi, \mathcal{K})$-compact-tight and finite-rank-tight frames over `AdjointableEnd.compactIdeal A H` and `AdjointableEnd.finiteRankIdeal A H`.
3. **From Bessel Sequences to Frames (`BesselToFrames.lean`)**:
   - Formalizes Proposition 2.1 both for bundled `T : AdjointableEnd A H` and for unbundled $\mathbb{C}$-linear maps `T : H →ₗ[ℂ] H` (`exists_adjointableEnd_of_frameOp_eq_linear_add`), showing automatic boundedness, $\mathcal{A}$-linearity, self-adjointness, and positivity when $\xi \leq A_0$.
   - Analyzes Dragomir's reverse Cauchy–Schwarz condition (Equation (2.1)): proves the reverse implication over $\mathcal{A} = \mathbb{C}$, spectral localization $|\alpha - \mu| \leq \sqrt{\eta^2/(1+\eta^2)}\,|\mu|$ over arbitrary unital $C^{\ast}$-algebras, and counterexamples on $\ell^2(\mathbb{N}, \mathbb{C})$ and $\ell^2(\mathbb{N}, M_2(\mathbb{C}))$.
   - Proves Theorem 2.2(1)–(3) unconditionally on all complete Hilbert $C^{\ast}$-modules via the continuous functional calculus, together with a joint non-commutative witness over $M_2(\mathbb{C})$.
4. **Compact-Tight & Finite-Rank-Tight Frames (`CompactTight.lean`)**:
   - Constructs operator-norm convergent diagonal compact operators `diagonalCompactOp` along module orthonormal bases and proves Theorem 3.1 (`isFrameWithBounds_of_diagonal_frameOp`, `isCompactTightFrame_of_diagonal_frameOp`).
   - Characterizes uniqueness of $S = \mathcal{K} + \xi I$ via $1 \notin \mathcal{K}_{\mathcal{A}}(\mathcal{H})$ (`compactTight_decomp_unique_iff_one_notMem_compactIdeal`), proves uniqueness whenever $\mathcal{H}$ has a $\mathbb{N}$-indexed orthonormal basis over `[Nontrivial A]` (`compactTight_decomp_unique_of_orthonormalBasis_nat`), and exhibits non-uniqueness on the infinite-dimensional self-module $C([0, 1], \mathbb{C})$.
   - Formalizes rescaled-basis compact-tight frames (Theorem 3.4), the Gaussian perturbation example $l_k = 1 + \exp(-k^2/2)$ (Example 3.5, in both $0$- and $1$-indexed conventions), basis-repetition finite-rank-tight frames (Proposition 3.6), and compact-tightness / finite-rank-tightness of the canonical dual frame (Theorem 3.7).
5. **Frame Weaving & Non-Weaving of Compact-Tight Frames (`Weaving.lean`)**:
   - Proves Theorem 3.8: two $(1, \mathcal{K}_1)$- and $(1, \mathcal{K}_2)$-compact-tight frames over `[Nontrivial A]` admitting module-orthonormal-basis subfamilies on an infinite subset $\sigma \subseteq \mathbb{N}$ and its complement $\sigma^c$ have compact woven frame operator $S_{\mathfrak{F}+\mathfrak{G}} = \mathcal{K}_1 + \mathcal{K}_2$ on the partition $\{\sigma^c, \sigma\}$ and therefore cannot be woven (`not_areTwoWoven_of_compactTight_orthonormalBasis`).

## Module & Source Traceability

| Source location (`main.tex`) | Mathematical content | Module | Key Lean declarations |
|:--- |:--- |:--- |:--- |
| Sec. 1, lines 66–68 | Standard Hilbert $\mathcal{A}$-module $\ell^2$ and shift | `StandardModule.lean` | `Papers.arxiv_2312_17618.StandardModule`, `StandardModule.stdBasis`, `StandardModule.shift` |
| Sec. 1, Def. 1.1 (lines 72–82) | Pre-Hilbert and Hilbert $C^{\ast}$-modules | `StandardModule.lean` | `CStarModule`, `Papers.arxiv_2312_17618.one_op_smul` |
| Sec. 1, Lem. 1.2 (lines 84–86) | Paschke inequality $\langle Tx, Tx \rangle \leq \|T\|^2 \langle x, x \rangle$ | `StandardModule.lean` | `Papers.arxiv_2312_17618.inner_map_self_le_general` |
| Sec. 1, Def. 1.3 (Eq. (1.1), lines 87–92) | Bessel sequences, frames, $\alpha$-tight and Parseval frames | `Defs.lean` | `IsBesselWithBound`, `IsFrameWithBounds`, `IsTightFrameWithBound`, `IsParsevalFrame` |
| Sec. 1, Eq. (1.2) (lines 93–106) | Synthesis, analysis, frame operators & canonical dual | `Defs.lean` | `synthesisOp`, `analysisOp`, `frameOp`, `isUnit_frameOp`, `canonicalDual` |
| Sec. 1, Defs. 1.4–1.5 (lines 108–118) | $\mu$-perturbations and frame weaving | `Defs.lean` | `IsMuPerturbation`, `IsIndexedPartition`, `weaving`, `IsWovenWithBounds`, `AreTwoWoven` |
| Sec. 2, Prop. 2.1 (lines 121–152) | Frame, boundedness, self-adjointness & positivity for $S = T + \xi I$ | `BesselToFrames.lean` | `isFrameWithBounds_of_frameOp_eq_add_pos`, `isSelfAdjoint_and_norm_le_of_frameOp_eq_add`, `isPositive_of_frameOp_eq_add_of_le_lower`, `exists_adjointableEnd_of_frameOp_eq_linear_add` |
| Sec. 2, Eqs. (2.1)–(2.2) (lines 154–159, 168–171, 200) | Reverse Cauchy–Schwarz condition, spectral bound & counterexamples | `BesselToFrames.lean` | `norm_mul_norm_le_of_norm_smul_sub_le_complex`, `abs_sub_le_of_mem_spectrum_of_norm_smul_sub_le`, `exists_complex_reverse_schwarz_forward_counterexample`, `exists_noncomm_counterexample_reverse_schwarz_and_line200` |
| Sec. 2, Thm. 2.2(1)–(3) (lines 160–227) | Bessel, frame, and $\mu$-perturbation bounds from $S f = T f + \xi f$ | `BesselToFrames.lean` | `isBesselSequence_of_hasSum_eq_add`, `isFrame_of_hasSum_eq_add_of_isBoundedBelowBy`, `isFrameWithBounds_of_isMuPerturbation_of_hasSum_eq_add` |
| Sec. 3, Eq. (3.1) & Thm. 3.1 (lines 230–265) | Diagonal compact self-adjoint operators & frame criterion | `CompactTight.lean` | `diagonalCompactOp`, `isFrame_of_diagonal_frameOp`, `isCompactTightFrame_of_diagonal_frameOp` |
| Sec. 3, Def. 3.2 (Eq. (3.2), lines 266–274, 287) | Compact-tight and finite-rank-tight frames | `Defs.lean` | `IsCompactTightFrameWith`, `IsCompactTightFrame`, `IsFiniteRankTightFrameWith`, `IsFiniteRankTightFrame` |
| Sec. 3, Prop. 3.3 (lines 275–286) | Uniqueness characterization & self-module counterexample | `CompactTight.lean` | `compactTight_decomp_unique_iff_one_notMem_compactIdeal`, `compactTight_decomp_unique_of_orthonormalBasis_nat`, `exists_infiniteDim_selfModule_compactTight_nonunique` |
| Sec. 3, Thm. 3.4 (lines 289–318) | Rescaled orthonormal basis $\{l_k^{1/2} e_k\}$ compact-tight frames | `CompactTight.lean` | `isCompactTightFrame_sqrt_smul_orthonormalBasis` |
| Sec. 3, Ex. 3.5 (lines 319–334) | Gaussian perturbation $l_k = 1 + \exp(-k^2/2)$ with bounds $(1, 2)$ | `CompactTight.lean` | `gaussianPerturbSeq`, `isCompactTightFrame_gaussianPerturbSeq`, `gaussianPerturbSeqSucc`, `isCompactTightFrame_gaussianPerturbSeqSucc` |
| Sec. 3, Prop. 3.6 (lines 336–353) | Repeated orthonormal basis elements give finite-rank-tight frames | `CompactTight.lean` | `isFiniteRankTightFrame_of_repeated_orthonormalBasis`, `isFiniteRankTightFrame_repeatBasisFirstN` |
| Sec. 3, Thm. 3.7 (lines 355–377) | Canonical dual of a compact-tight (or finite-rank-tight) frame | `CompactTight.lean` | `isCompactTightFrame_canonicalDual`, `isFiniteRankTightFrame_canonicalDual` |
| Sec. 3, Thm. 3.8 (lines 378–408) | Non-weaving of $(1, \mathcal{K}_i)$-compact-tight frames with complementary basis parts | `Weaving.lean` | `not_areTwoWoven_of_compactTight_orthonormalBasis`, `not_areTwoWoven_of_finiteRankTight_orthonormalBasis` |

## Verification Commands

```bash
lake build
lake exe runLinter --no-build
lake exe axioms --module Papers.arxiv_2312_17618
```
