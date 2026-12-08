# Coagulation, Non-Associative Algebras and Binary Trees (`arXiv:2307.00029v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, procedures, prescriptions, lemmas, main
solution theorem, classical kernel reductions, word-coding and non-planar tree combinatorics,
Fourier/DFT separable decoupling, and exact Bessel $I_1$ gelation analysis from Simon J. A. Malham,
*"Coagulation, non-associative algebras and binary trees"* (`arXiv:2307.00029v2`).

## Formalization Notes

The notes below record five localized formula or statement discrepancies encountered while
formalizing the compiled source `coagtrees.tex` of Simon J. A.
Malham, *"Coagulation, non-associative algebras and binary trees"* (`arXiv:2307.00029v2`). Each item
cites the exact compiled location in `arXiv:2307.00029v2`, explains the mathematical discrepancy
under the paper's own standing definitions, and links to both a compiling Lean 4 counterexample and
the proved amended statement in `namespace Papers.arxiv_2307_00029`.

---

### 1. Sign Factor `-1/2` in the Bernstein Transformed Kernel and Moment Expansion

- **Source location**: `arXiv:2307.00029v2`, `coagtrees.tex`, Section 3 lines 812 and 822, and
  Section 4 line 1327.
- **Description**: Under the general symmetrized kernel modifier
  $$H(s, y, z) \coloneqq \frac{1}{2}\bigl(h(s, y + z) - h(s, y) - h(s, z)\bigr)$$
  defined at `coagtrees.tex:143` (prose after Equation (3), `eq:evol`) and specialized to the
  Bernstein transform kernel $h(s, x) = 1 - \mathrm{e}^{-sx}$ (`coagtrees.tex:808`), algebraic
  expansion gives
  $$(1 - \mathrm{e}^{-s(y+z)}) - (1 - \mathrm{e}^{-sy}) - (1 - \mathrm{e}^{-sz})
    = -(1 - \mathrm{e}^{-sy})(1 - \mathrm{e}^{-sz}),$$
  so $H(s, y, z) = -\frac{1}{2}(1 - \mathrm{e}^{-sy})(1 - \mathrm{e}^{-sz})$. This minus sign is
  used consistently in Example 4 (`coagtrees.tex:834`, $\partial_t \mathfrak{g} = -\frac{1}{2}\mathfrak{g}^2$)
  and Example 5 (`coagtrees.tex:860`, $\partial_t \mathfrak{g} = \mathfrak{g}\,\partial_s \mathfrak{g} - \mathfrak{g}$),
  whereas lines 812, 822, and 1327 omit the leading minus sign when displaying $H(s, y, z)$ and the
  resulting polynomial/separable Bernstein product formulas.
- **Lean counterexample**: `Papers.arxiv_2307_00029.bernstein_sign_counterexample`
  (`BanachCoagulation.lean`), evaluated on the exponential monomer Radon measure
  $\mu(\mathrm{d}x) = \mathrm{e}^{-x}\,\mathrm{d}x$ (`expMeasure`) with constant kernel $K = 1$ at
  $s = 1$, where the true transformed coagulation integral equals $-1/8$ while the unsigned formula
  evaluates to $+1/8$.
- **Amended Lean theorems**: `Papers.arxiv_2307_00029.transformedKernel_bernsteinKernel`,
  `Papers.arxiv_2307_00029.bernstein_separable_moment_expansion` (`BanachCoagulation.lean`), and
  `Papers.arxiv_2307_00029.bernstein_separable_decoupling` (`FourierBessel.lean`).

---

### 2. Intermediate Second-Derivative Expansion in Remark 11 (`rmk:explicit`)

- **Source location**: `arXiv:2307.00029v2`, `coagtrees.tex`, Section 3 Remark 11 (`rmk:explicit`),
  lines 901–902.
- **Description**: For $\mathfrak{g}(s, t) = \xi(\mathfrak{h}(s, t))$ solving the inviscid Burgers
  equation $\partial_t \mathfrak{g} = \mathfrak{g}\,\partial_s \mathfrak{g}$ along characteristics
  $\mathfrak{h}(s, t) = s + t\,\xi(\mathfrak{h}(s, t))$, differentiating
  $\partial_t \mathfrak{g} = (\xi \circ \mathfrak{h})(\partial\xi \circ \mathfrak{h}) / (1 - t(\partial\xi \circ \mathfrak{h}))$
  a second time at $t = 0$ yields
  $$\partial_t^2 \mathfrak{g}\big|_{t=0}
    = 2\,\xi(s)(\partial\xi(s))^2 + (\xi(s))^2\,\partial^2\xi(s),$$
  which agrees with the final tree-expansion line $(\xi\partial\xi)\partial\xi + \xi\partial(\xi\partial\xi)$
  at `coagtrees.tex:903`. The intermediate expression on lines 901–902 writes the numerator at
  $t = 0$ as $(\xi \circ \mathfrak{h})(\partial\xi \circ \mathfrak{h})^2 + (\xi \circ \mathfrak{h})^2(\partial^2\xi \circ \mathfrak{h} + (\partial\xi \circ \mathfrak{h})^2)$,
  multiplying the second $(\partial\xi \circ \mathfrak{h})^2$ term by $(\xi \circ \mathfrak{h})^2$
  instead of $(\xi \circ \mathfrak{h})$.
- **Lean counterexamples**:
  - `Papers.arxiv_2307_00029.charSol_secondDeriv_discrepancy` (`ClassicalKernels.lean`), on
    $\xi(s) = 2s$ with $\mathfrak{h}(s, t) = s / (1 - 2t)$ (`|t| < 1/2`) at $s = 1$, where
    $\partial_t^2(\xi \circ \mathfrak{h})|_{t=0} = 16$ while the intermediate formula gives $24$.
  - `Papers.arxiv_2307_00029.expBernstein_secondDeriv_discrepancy` (`ClassicalKernels.lean`), on
    the exponential-monomer Bernstein profile $\xi(s) = s / (1 + s)$ (`expBernsteinInit`) along its
    exact positive-branch characteristic `expBernsteinChar` at $s = 1$, where
    $\partial_t^2(\xi \circ \mathfrak{h})|_{t=0} = 0$ while the intermediate formula gives $-1/64$.
- **Amended Lean theorem**: `Papers.arxiv_2307_00029.charSol_taylor_zero`
  (`ClassicalKernels.lean`).

---

### 3. Pre- vs. Post-Multiplication by Tree Grade in the Matrix Operator `B_m`

- **Source location**: `arXiv:2307.00029v2`, `coagtrees.tex`, Section 4 lines 1201–1203.
- **Description**: In exponential coordinates (`fromExpCoord`), $\hat{B}_{\mathrm{m}}$ represents
  the graded branching operator $\hat{B}_{\vee} = G \circ B_{\vee}$, where $G$ divides each
  positive-grade output tree $\tau$ by $|\tau|$ (`coagtrees.tex:500`, `514`). Recovering the
  ungraded operator $B_{\vee}$ on exponential coordinates for the evolution equation
  $\partial_t \hat{\mathfrak{f}} = B_{\mathrm{m}} \hat{\mathfrak{f}}$ therefore requires
  multiplying row $\tau$ by its output grade $|\tau|$ *after* applying $\hat{B}_{\mathrm{m}}$
  ($B_{\mathrm{m}} = D_{\mathrm{grade}} \hat{B}_{\mathrm{m}}$). Lines 1201–1203 state that
  $B_{\mathrm{m}}$ attaches the grade of the tree *before* applying $\hat{B}_{\mathrm{m}}$
  ($\hat{B}_{\mathrm{m}} D_{\mathrm{grade}}$); because the monomer tree $\bullet$ has grade
  $|\bullet| = 0$, pre-scaling sends column $\bullet$ to zero and prevents generation of the
  grade-$1$ tree $\vee$.
- **Lean counterexample**: `Papers.arxiv_2307_00029.deriv_solExpVec_vee_ne_preScaled`
  (`WordCodingNonPlanar.lean`), showing that for the canonical exponential coordinate solution
  $\hat{\mathfrak{f}}_{\tau}(t) = \omega(\tau)\,t^{|\tau|}$ (`solExpVec`),
  $\partial_t \hat{\mathfrak{f}}_{\vee}(t) = 1$ whereas
  $(\hat{B}_{\mathrm{m}} D_{\mathrm{grade}} \hat{\mathfrak{f}}(t))_{\vee} = 0$ for all $t \in \mathbb{R}$.
- **Amended Lean theorems**: `Papers.arxiv_2307_00029.branchMatrixOp`,
  `Papers.arxiv_2307_00029.fromExpCoord_branchMatrixOp`, and
  `Papers.arxiv_2307_00029.hasDerivAt_solExpVec` (`WordCodingNonPlanar.lean`).

---

### 4. Grade-`2` Symmetry Factor $2^{\sigma(12)} = 2$ in Equation (38) (`eq:order3`)

- **Source location**: `arXiv:2307.00029v2`, `coagtrees.tex`, Section 4 Equation (38) (`eq:order3`),
  lines 1407–1410.
- **Description**: Under a commutative product $\star$, Equation (31) (`eq:approxnp`,
  `coagtrees.tex:1286`) expresses the grade-$N$ truncated expansion over non-planar tree
  representatives $\tau \in \mathbb{S}_N^{\mathrm{np}}$ with coefficient
  $\frac{t^{|\tau|}}{|\tau|!}\,\omega(\tau)\,2^{\sigma(\tau)}$. By Table 1,
  the unique grade-$2$ non-planar representative $12 = \bullet \triangle \vee$ has $\omega(12) = 1$
  and $\sigma(12) = 1$ (accounting for the two planar trees $12$ and $21$), so the $(\mathrm{d}t)^2$
  coefficient is $\frac{1}{2!} \cdot 1 \cdot 2^1 = 1$. Equation (38) (`eq:order3`) prints
  $\frac{1}{2!}(\mathrm{d}t)^2\,\xi(12)$, omitting the symmetry factor $2^{\sigma(12)} = 2$ at grade
  $2$ while retaining the corresponding factors $4 = 1 \cdot 2^2$ and $2 = 2 \cdot 2^0$ at grade $3$.
- **Lean counterexample**: `Papers.arxiv_2307_00029.planarTruncatedSol_three_ne_printedOrder3Approx`
  (`WordCodingNonPlanar.lean`), evaluated on the commutative constant-kernel Bernstein product
  $x \star y = -\frac{1}{2}xy$ (`constBernsteinMul`) with exponential-monomer datum $\xi = 1/2$ and
  time step $\mathrm{d}t = 1$, where the true $N = 3$ truncation equals $51/128$ whereas the printed
  Equation (38) expression evaluates to $49/128$.
- **Amended Lean theorems**: `Papers.arxiv_2307_00029.planarTruncatedSol_eq_nonPlanar` and
  `Papers.arxiv_2307_00029.planarTruncatedSol_three_eq` (`WordCodingNonPlanar.lean`).

---

### 5. Zero-Extension vs. Even/Odd Extension to $\mathbb{R}$ in Equation (37) (`eq:discreteprod`)

- **Source location**: `arXiv:2307.00029v2`, `coagtrees.tex`, Section 4 lines 1384–1386 (discussing
  Equation (37) `eq:discreteprod` at lines 1367–1369).
- **Description**: With the full-line Fourier transform
  $\mathcal{F}(u)(s) = \int_{\mathbb{R}} \mathrm{e}^{2\pi\mathrm{i}sx} u(x)\,\mathrm{d}x$
  (`coagtrees.tex:1353`) and modified linear kernel $h(s, x) = x\,\mathrm{e}^{2\pi\mathrm{i}sx}$, the
  transformed coagulation double integral is taken over $(0, \infty)^2$. Extending functions defined
  on $[0, \infty)$ by zero on $(-\infty, 0)$ identifies $\mathcal{F}(u)(s)$ with the half-line
  integral $\int_0^{\infty} \mathrm{e}^{2\pi\mathrm{i}sx} u(x)\,\mathrm{d}x$, so Equation (37) holds
  identically. By contrast, lines 1384–1386 remark that functions defined on $[0, \infty)$ may be
  extended to $\mathbb{R}$ as even or odd functions to apply the Fourier transform in Equation (37).
- **Lean counterexample**: `Papers.arxiv_2307_00029.complexFourier_extension_counterexample`
  (`FourierBessel.lean`), evaluated on the exponential monomer profile
  $g_0(x) = \mathbf{1}_{[0, \infty)}(x)\,\mathrm{e}^{-x}$ with $k = 1$ at wavenumber $s = 1/4$,
  verifying that the coagulation double integral $J$ satisfies Equation (37) under zero-extension
  with $\operatorname{Re} J \neq 0$ and $\operatorname{Im} J \neq 0$, whereas even, odd, and
  mixed-parity extensions of $k g_0$ and $\ell k g_0$ to $\mathbb{R}$ each disagree with $J$.
- **Amended Lean theorem**: `Papers.arxiv_2307_00029.complexFourier_separable_decoupling`
  (`FourierBessel.lean`).

## Source & Attribution

- **Title**: *Coagulation, non-associative algebras and binary trees*
- **Author(s)**: Simon J. A. Malham
- **Copyright**: Copyright © 2023 Simon J. A. Malham (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.00029 (`arXiv:2307.00029v2`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: All declarations live inside `namespace Papers.arxiv_2307_00029` and are
  re-exported by `Papers/arxiv_2307_00029/`.
- **Canonical carriers**: Planar binary trees, Catalan enumeration, free non-associative algebras,
  Bochner integration, bounded continuous function spaces, continuous/discrete Fourier transforms,
  and modified Bessel functions are stated directly on shared `Mathlib` and `TauCeti` carriers
  (`BinaryTree Unit`, `catalan`, `FreeMagma`, `FreeNonUnitalNonAssocAlgebra`, `MonoidAlgebra`,
  `MeasureTheory.Measure`, `BoundedContinuousFunction`, `Real.fourierInv`, `ZMod.dft`/`ZMod.invDFT`,
  and `Real.besselI`).
- **Boundary of formalization**:
  - Sections 1–3, the analytical and combinatorial parts of Section 4, and the concrete mathematical
    constructions in Section 5(i) (Grassmannian coordinate-patch normalization
    $\mathcal{G} = \mathcal{P}\mathcal{Q}^{-1}$), Section 5(ii) (pre-gelation mass conservation vs.
    post-gelation mass decay $M_t = 1/t < 1$ for the multiplicative Bessel $I_1$ solution), and
    Section 5(v) (leaf-decorated binary tree left-budding) are formalized.
  - Empirical floating-point numerical experiments and error plots in Section 4 (`Figures 1–2`,
    `coagtrees.tex:1427-1488`, reporting $L^2$ error curves for $n = 2^{20}$ FFT modes on $[0, 100]$)
    and qualitative literature survey remarks in Section 5(iii)–(iv), (vi)–(x) contain no theorem
    statements and are not formalized as theorems.
  - Five localized formula/statement discrepancies in `arXiv:2307.00029v2` are documented with
    compiling counterexamples and proved amended statements in `## Formalization Notes`.

## Module Overview

| Module | Source sections (`coagtrees.tex`) | Key formalized content |
|:--- |:--- |:--- |
| `TreeAlgebra.lean` | Section 2 (`L261–L423`) | Rooted planar binary trees (`BinaryTree Unit`), internal-vertex grade, Catalan counts, equivalence with `FreeMagma Unit`, `TreeSeries R` root-grafting algebra, embedding of `FreeNonUnitalNonAssocAlgebra R Unit`, recursive Leibniz weight character `weightChar`, and exponential tree series. |
| `BranchingOperators.lean` | Sections 2, 4, 5(v) (`L365–L540`, `L1004–L1025`, `L1574–L1588`) | Leaf-grafting `graftAtLeaf`, extended branching `treeAttachOp` / `extendedBranchOp`, branching `branchOp` and its root-grafting derivation law, bilinear budding `buddingOp`, grade operator `gradeOp`, graded branching `gradedBranchOp`, and leaf-decorated left-budding `decoratedLeftBudOp` on `FreeMagma α`. |
| `TreeEvolution.lean` | Section 2 (`L548–L746`) | Grafting identity (`grafting_identity`, Lemma 1), branching-power theorem (`branchOp_iterate_bullet`, Lemma 2), formal Smoluchowski tree Cauchy problem (`Theorem 3`), exponential `exp(t B̂_∨)(•)` and resolvent `(id - t B̂_∨)⁻¹(•)` forms, equilibrium `B_∨ 𝔤 = 𝔤²`, uniqueness, and linearised flow Prescription 1. |
| `BanachCoagulation.lean` | Sections 1, 3, 4 (`L118–L260`, `L754–L829`, `L1210–L1245`) | Smoluchowski gain/loss operators, symmetric double-integral transform identity (`generalTransform_smoluchowskiRHS`), Banach-space tree evaluation, local convergence on `(-1, 1)`, strong `HasDerivAt` Cauchy solution, `O(\|dt\|^{N+1})` truncation bound, Radon-measure Bernstein transform, repaired separable polynomial moment expansion, and concrete `BoundedContinuousFunction (Set.Ici 0) ℝ` model. |
| `ClassicalKernels.lean` | Sections 1, 3 (`L157–L159`, `L831–L906`, `L986–L989`) | Constant (`K = 1`), additive (`K = y + z`), and multiplicative (`K = y z`) kernels under Bernstein and modified Bernstein (`x(1 - e^{-sx})`) transforms, non-associativity of Burgers product `f ∂_s g`, time-rescaling `κ = 1 - e^{-t}`, method of characteristics, explicit positive-branch root for `ξ(s) = s / (1 + s)`, and low-order Taylor matching at `t = 0`. |
| `WordCodingNonPlanar.lean` | Sections 3, 4, 5(i) (`L917–L959`, `L1057–L1309`, `L1405–L1410`, `L1518–L1542`) | Injectivity of in-order `levelWord`, lexicographic `TreeLt` / `OrderedTree`, `WordCode` magma and algebra isomorphisms, infinite-matrix linearised flow (`SatisfiesMatrixLinearisedFlow`, Prescription 2), Grassmannian patch `grassmannSubspace_normalize`, `NonPlanarEquiv` / `NonPlanarTree`, orbit cardinality `2^{σ(τ)}`, Table 3 representatives, and commutative non-planar truncated sums. |
| `FourierBessel.lean` | Sections 3, 4, 5(ii) (`L961–L963`, `L1320–L1401`, `L1435–L1441`, `L1501–L1505`, `L1544–L1550`) | Separable Bernstein and modified cosine (`2 x cos(2π s x)`) decoupling, complex Fourier decoupling (`paperFourier = 𝓕⁻`) under zero-extension plus finite bilinear and additive kernel decompositions, scaled `ZMod n → ℂ` DFT inversion, and exact Bessel `I₁` solution (`besselCoagSol`) with positivity, `t → 0⁺` limit, mass `1` on `(0, 1]` vs. `1 / t < 1` on `(1, ∞)`, and Smoluchowski PDE satisfaction. |
