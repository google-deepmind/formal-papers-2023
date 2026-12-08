# Nijenhuis Operators on Leibniz Algebras (`arXiv:2306.06428v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

> Bibhash Mondal and Ripan Saha, *Nijenhuis operators on Leibniz algebras*, `arXiv:2306.06428v1` (https://arxiv.org/abs/2306.06428), *Journal of Geometry and Physics* (2024), DOI: https://doi.org/10.1016/j.geomphys.2023.105057.

## Scope

Every definition, example, lemma, proposition, and theorem of Sections 2–6 of `arXiv:2306.06428v1` is formalized inside `namespace Papers.arxiv_2306_06428` and proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero extra axioms, zero megatheorems, and zero unproved conjecture hypotheses. Where mathematically valid, results are generalized from vector spaces over a characteristic-zero field $\mathbb{K}$ to modules over an arbitrary commutative ring `R`, while field-specific existence of linear sections in Section 6 is proved over `[Field K]` (and more generally `[Module.Projective R L]`). Verified discrepancies in Sections 2 and 4 of `arXiv:2306.06428v1` are documented with compiling counterexamples on the real Demir left Leibniz algebra `DemirLeibniz ℝ` in `## Formalization Notes`.

## Shared Upstream Carriers

- **Left Leibniz algebras & morphisms**: `LeftLeibnizRing`, `LeftLeibnizAlgebra`, `LeibnizHom`, `LeibnizEquiv`, `LeftLeibnizAlgebra.bracketBil`, `LeftLeibnizAlgebra.leibnizKernel` (`PaperLib.Algebra.NonAssociative.Leibniz.Basic`).
- **Leibniz bimodules & Loday–Pirashvili cohomology**: `LeibnizBimodule`, `LeibnizBimodule.coboundary`, `LeibnizBimodule.cohomology`, `LeibnizBimodule.cochainComplex`, and low-degree differentials `d0`, `d1`, `d2` (`PaperLib.Algebra.NonAssociative.Leibniz.Bimodule`, `PaperLib.Algebra.NonAssociative.Leibniz.Cohomology`, `PaperLib.Topology.LeibnizCohomology.CochainComplex.Cohomology`).
- **Formal power-series modules & abelian algebras**: `FormalSeriesModule R L`, `FormalSeriesModule.formalBracket`, `FormalSeriesModule.seriesLinearMap` (`PaperLib.Algebra.Lie.Frobenius.Deformation`) and `LieAlgebra.AbelianLie V` (`PaperLib.Algebra.Lie.OuterAction`).

## Module Structure

| Module | Paper Section | Highlights |
|:--- |:--- |:--- |
| `Papers/arxiv_2306_06428/Defs.lean` | Section 2 | `IsNijenhuisOp`, `IsRotaBaxterOp`, `IsLiteralPaperRotaBaxterOp`, `IsModifiedRotaBaxterOp`, `NijenhuisLeibnizHom`, `NijenhuisLeibnizEquiv`, `nijenhuisBracket`, `DeformedNijenhuisLeibniz`, `DeformedNijenhuisLeibniz.toOriginalHom`, and `map_lie_ofVal_comp_iff` (Proposition 2.9). |
| `Papers/arxiv_2306_06428/BasicsAndExamples.lean` | Section 2 | 2-dimensional non-Lie Demir left Leibniz algebra `DemirLeibniz R` (Example 2.2), 2x2 matrix Nijenhuis classification `isNijenhuisOp_matOp_iff` / `isNijenhuisOp_matOp_real_iff` (Example 2.10), Section 2 counterexamples, and Rota-Baxter / modified Rota-Baxter equivalences with non-scalar witnesses (Proposition 2.11). |
| `Papers/arxiv_2306_06428/Representations.lean` | Section 3 | `NijenhuisLeibnizBimodule`, `trivial`, `adjoint`, deformed actions `deformedLact` and `deformedRact`, and induced representation `deformed` on `DeformedNijenhuisLeibniz hN` (Proposition 3.3). |
| `Papers/arxiv_2306_06428/OperatorCohomology.lean` | Section 4 (Part 1) | Unadjusted and sharp Nijenhuis operator coboundaries `unadjustedOpCoboundary` and `opCoboundary`, operator Cartan calculus (`opLieDeriv`, `opCartan_magic`), `opCoboundary_comp_opCoboundary`, `opCohomology`, `opCochainComplex`, and `opCohomologyEquivModuleCatHomology`. |
| `Papers/arxiv_2306_06428/Cohomology.lean` | Section 4 (Part 2) | Alternating subset cochain map `cochainPhi` (and literal `paperLiteralPhi`), coboundary intertwining `cochainPhi_comp_coboundary` (Lemma 4.2), mapping-cone complex `NlaCochain` / `nlaCoboundary` / `nlaCohomology` / `nlaCochainComplex` (`nlaCoboundary_comp_nlaCoboundary`, Theorem 4.4), curried low-degree API (`nlaD1`, `nlaD2`, `mkNlaCohomology2`), and Section 4 counterexamples. |
| `Papers/arxiv_2306_06428/Deformation.lean` | Section 5 | Formal one-parameter deformations `IsFormalDeformation` and `R⟦X⟧`-algebra equivalence `isFormalDeformation_iff_formalSeriesModule` (`FormalDeformationAlgebra`), infinitesimal `2`-cocycle class `infinitesimalClass` (Proposition 5.2), formal isomorphisms `IsFormalIsomorphism` and `FormalDeformationEquiv`, cohomology invariance `infinitesimalClass_eq` (Theorem 5.4), and cohomological rigidity `isRigid_of_subsingleton_nlaCohomology_two` (Theorem 5.5). |
| `Papers/arxiv_2306_06428/AbelianExtension.lean` | Section 6 | Short-exact-sequence abelian extensions `AbelianExtension`, extension isomorphisms `AbelianExtension.Iso`, linear sections `AbelianExtension.Section` (`nonempty_section` over `[Field K]`), induced representation `Section.inducedBimodule` and section-independence (Theorem 6.4, Proposition 6.5), associated `2`-cocycle `(cocyclePsi, cocycleChi)` and class invariance (Propositions 6.6–6.7, both section-parametrized over `[CommRing R]` and section-free over `[Field K]`), and split classification `cocycleAbelianExtension_isomorphic_iff`. |
| `Papers/arxiv_2306_06428/` | Umbrella | Re-exports all seven modules of `Papers.arxiv_2306_06428`. |

## Formalization Notes

**Source**: Bibhash Mondal and Ripan Saha, *Nijenhuis operators on Leibniz algebras*, `arXiv:2306.06428v1` (https://arxiv.org/abs/2306.06428), DOI: https://doi.org/10.1016/j.geomphys.2023.105057.

All counterexamples referenced below are proved over the 2-dimensional non-Lie real Demir left Leibniz algebra `Papers.arxiv_2306_06428.DemirLeibniz ℝ` (Section 2, Example 2.2, `main.tex` lines 131–133), satisfying the standing characteristic-zero field assumption of the paper, under standard Lean axioms.

---

### 1. Weighted Rota-Baxter Display in Section 2 (`main.tex` line 144 vs. line 278)

- **Compiled location**: Section 2, Definition 2.5 (`main.tex` lines 143–145) and Proposition 2.11(2) proof (`main.tex` lines 274–280).
- **Source statement**: Line 144 defines a Rota-Baxter operator of weight $\lambda \in \mathbb{K}$ via the display
  $$[Nx, Ny] = N([x, Ny] + [Nx, y] + \lambda N[x, y]),$$
  whereas the proof of Proposition 2.11(2) on line 278 evaluates the weight-$-1$ Rota-Baxter condition as
  $$[N(x), N(y)] = N([N(x), y] + [x, N(y)] - [x, y])$$
  without an inner $N$ on $[x, y]$.
- **Counterexample**: On `DemirLeibniz ℝ` (where $[e_2, e_2] = e_1 \neq 0$), the linear map $N = 2 \cdot \mathrm{id}$ satisfies $N^2 \neq N$, satisfies the standard weight-$-2$ Rota-Baxter identity $[Nx, Ny] = N([x, Ny] + [Nx, y] - 2[x, y])$, and fails weight $-1$; under the literal line-144 formula with $\lambda N[x, y]$, $N = 2 \cdot \mathrm{id}$ instead fails weight $-2$ and satisfies weight $-1$. This separation is formalized in `Papers.arxiv_2306_06428.DemirLeibniz.two_smul_id_rotaBaxter_vs_literalPaper` (`Papers/arxiv_2306_06428/BasicsAndExamples.lean`).
- **Formalization**: Both predicates are recorded in `Papers/arxiv_2306_06428/Defs.lean`: `Papers.arxiv_2306_06428.IsRotaBaxterOp` formalizes the standard weighted Rota-Baxter identity $[Nx, Ny] = N([x, Ny] + [Nx, y] + \lambda [x, y])$ used on line 278, while `Papers.arxiv_2306_06428.IsLiteralPaperRotaBaxterOp` records the literal line-144 display (and `Papers.arxiv_2306_06428.isLiteralPaperRotaBaxterOp_neg_one_iff_of_idem` shows the two coincide at $\lambda = -1$ whenever $N^2 = N$).

---

### 2. Direction of the Nijenhuis Algebra Morphism in Proposition 2.9(3) (`main.tex` lines 163 and 213)

- **Compiled location**: Section 2, Proposition 2.9 item 3 (`main.tex` line 163) and its proof (`main.tex` line 213).
- **Source statement**: For a Nijenhuis Leibniz algebra $(\mathfrak{g}, [\cdot, \cdot], N)$ and deformed bracket $[x, y]_* = [x, N(y)] + [N(x), y] - N([x, y])$, item 3 states that $N : (\mathfrak{g}, [\cdot, \cdot]) \to (\mathfrak{g}, [\cdot, \cdot]_*)$ is a morphism of Nijenhuis Leibniz algebras.
- **Counterexample**: The Nijenhuis identity gives $N([x, y]_*) = [Nx, Ny]$, which is the bracket-preservation law for $N : (\mathfrak{g}, [\cdot, \cdot]_*) \to (\mathfrak{g}, [\cdot, \cdot])$. For the reverse direction $N : (\mathfrak{g}, [\cdot, \cdot]) \to (\mathfrak{g}, [\cdot, \cdot]_*)$, bracket preservation requires $N([x, y]) = [Nx, Ny]_*$. On `DemirLeibniz ℝ` with Nijenhuis operator $N = 2 \cdot \mathrm{id}$ and $x = y = e_2$, one has $N([e_2, e_2]) = 2 e_1$ whereas $[N e_2, N e_2]_* = [2 e_2, 2 e_2]_* = 8 e_1 \neq 2 e_1$. This counterexample (including nonexistence of any `NijenhuisLeibnizHom` with underlying map $N$ in that direction) is formalized in `Papers.arxiv_2306_06428.DemirLeibniz.two_smul_id_not_map_lie_toDeformed` (`Papers/arxiv_2306_06428/BasicsAndExamples.lean`).
- **Formalization**: `Papers.arxiv_2306_06428.DeformedNijenhuisLeibniz.toOriginalHom` (`Papers/arxiv_2306_06428/Defs.lean`) establishes the unconditional Nijenhuis Leibniz algebra morphism $N : (\mathfrak{g}, [\cdot, \cdot]_*, N) \to (\mathfrak{g}, [\cdot, \cdot], N)$, while `Papers.arxiv_2306_06428.DeformedNijenhuisLeibniz.map_lie_ofVal_comp_iff` and `map_lie_ofVal_smul_id_iff` give the exact necessary and sufficient condition $N([x, y]) = [Nx, N^2 y] + [N^2 x, Ny] - N([Nx, Ny])$ (and $c [x, y] = c^3 [x, y]$ for $N = c \cdot \mathrm{id}$) for the reverse map to preserve brackets.

---

### 3. Nijenhuis Operator Coboundary $\partial^n$, Cochain Map $\phi^n$, and Degree Indexing in Section 4 (`main.tex` lines 426–453 and 486)

- **Compiled location**: Section 4, definition of $\partial^n$ (`main.tex` lines 426–436), Definition 4.1 ($\phi^n$, `main.tex` lines 441–450), Lemma 4.2 ($\phi^{n+1} \circ \delta^n = \partial^n \circ \phi^n$, `main.tex` lines 451–453), and Theorem 4.4 (`main.tex` lines 485–496).
- **Source statement**:
  1. Lines 426–436 write $\partial^n$ as the plain Loday–Pirashvili coboundary of $(\mathfrak{g}, [\cdot, \cdot]_*)$ with coefficients in $(V, l'_V, r'_V)$, without subtracting $\delta^n(N_V \circ f)$ (which cancels the $N_V(f(\dots))$ terms in $l'_V$ and $r'_V$ and adds $-N_V(f(\dots, [x_i, x_j], \dots))$ to the internal bracket sum, matching the low-degree formulas used in Sections 5 and 6).
  2. Lines 445–448 write $\phi^n(f)(x_1, \dots, x_n)$ for all $n \ge 1$ as $f(Nx_1, \dots, Nx_n) - \sum_{i=1}^n N_V(f(Nx_1, \dots, x_i, \dots, Nx_n)) + N_V^2(f(x_1, \dots, x_n))$, which for $n = 1$ includes an extra $+N_V^2(f(x_1))$ term (contradicting $\phi^1(\psi)(x) = \psi(Nx) - N_V(\psi(x))$ used in Theorem 5.4 and Proposition 6.6) and for $n \ge 3$ omits the intermediate $k$-fold subset terms $(-1)^k \sum_{\lvert S \rvert = k} N_V^k(f(\dots))$.
  3. Line 486 prints $d^n \circ d^{n+1} = 0$ in the statement of Theorem 4.4, whereas the proof on line 491 computes $d^{n+1} \circ d^n = 0$ for $d^n : C^n_{NLA} \to C^{n+1}_{NLA}$.
- **Counterexamples**: On `DemirLeibniz ℝ` with its adjoint representation (`Papers/arxiv_2306_06428/Cohomology.lean`):
  - `Papers.arxiv_2306_06428.DemirLeibniz.not_paperLiteralPhi_intertwines_unadjustedOpCoboundary`: for $N = \mathrm{id}$ and $f = \mathrm{id}$ in degree $1$, the literal pair $(\partial_{\mathrm{unadj}}, \phi_{\mathrm{lit}})$ gives $\phi_{\mathrm{lit}}^2(\delta^1 f)(e_2, e_2) = 0$ while $\partial_{\mathrm{unadj}}^1(\phi_{\mathrm{lit}}^1 f)(e_2, e_2) = e_1 \neq 0$, giving a counterexample to both Lemma 4.2 and the mapping-cone square-zero law $d^2(d^1(f, 0)) = 0$.
  - `Papers.arxiv_2306_06428.DemirLeibniz.not_cochainPhi_intertwines_unadjustedOpCoboundary`: for $N = 2 \cdot \mathrm{id}$ and $f_0 = e_2$ in degree $0$, even with the repaired $\phi^1$, the unadjusted $\partial_{\mathrm{unadj}}^0$ gives $\phi^1(\delta^0 f_0)(e_2) = 0 \neq -2 e_1 = \partial_{\mathrm{unadj}}^0(\phi^0 f_0)(e_2)$.
  - `Papers.arxiv_2306_06428.DemirLeibniz.not_paperLiteralPhi_intertwines_opCoboundary`: for $N = \mathrm{id}$ and $f_0 = e_2$ in degree $0$, even with the repaired $\partial^0$, the literal $\phi_{\mathrm{lit}}^1$ gives $\phi_{\mathrm{lit}}^1(\delta^0 f_0)(e_2) = -e_1 \neq 0 = \partial^0(\phi_{\mathrm{lit}}^0 f_0)(e_2)$.
- **Formalization**: Both the literal maps (`unadjustedOpCoboundary` and `paperLiteralPhi`) and the sharp maps (`opCoboundary = unadjustedOpCoboundary - δ^n ∘ compOp` and the full alternating subset sum `cochainPhi`) are defined in `Papers/arxiv_2306_06428/OperatorCohomology.lean` and `Papers/arxiv_2306_06428/Cohomology.lean`. Under `(opCoboundary, cochainPhi)`, `opCoboundary_comp_opCoboundary` ($\partial^{n+1} \circ \partial^n = 0$), `cochainPhi_comp_coboundary` ($\phi^{n+1} \circ \delta^n = \partial^n \circ \phi^n$), and `nlaCoboundary_comp_nlaCoboundary` ($d^{n+1} \circ d^n = 0$) hold in all degrees $n \ge 0$ and match the low-degree deformation and abelian-extension formulas of Sections 5 and 6 (`curriedPhi1`, `curriedPhi2`, `curriedOpD0`, `curriedOpD1`, `nlaD1`, `nlaD2`).

## Source & Attribution

- **Title**: *Nijenhuis operators on Leibniz algebras*
- **Author(s)**: Bibhash Mondal, Ripan Saha
- **Copyright**: Copyright © 2024 Bibhash Mondal, Ripan Saha (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.06428 (`arXiv:2306.06428v1`); DOI: https://doi.org/10.1016/j.geomphys.2023.105057; *Journal of Geometry and Physics*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
