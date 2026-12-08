# Elementary Catastrophes Underlying Bifurcations of Vector Fields and PDEs (`arXiv:2310.14818v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Mike R. Jeffrey, *Elementary catastrophes underlying bifurcations of
vector fields and PDEs* (`arXiv:2310.14818v2`), verified under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) with zero external axioms or unproved hypotheses.

## Source & Attribution

- **Title**: *Elementary catastrophes underlying bifurcations of vector fields and PDEs*
- **Author(s)**: Mike R Jeffrey
- **Copyright**: Copyright © 2024 Mike R Jeffrey (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.14818 (`arXiv:2310.14818v2`); DOI: https://doi.org/10.1088/1361-6544/ad5637; *Nonlinearity* 37 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All mathematical definitions, lemmas, corollaries, main theorems, algebraic derivations, primary
catastrophe formulas, reaction-diffusion steady-state and butterfly classifications, and Appendix A
minor-counting formulas in `BG-TB-unifiedR.tex` (`arXiv:2310.14818v2`)
are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with no
imported `megatheorem`s and no conditional conjecture hypotheses:

- **Core $\mathcal{B}$-$\mathcal{G}$ definitions and subrank (Sections 1 & 3)**: Fréchet coordinate
  Jacobians `jacobianMap`, iterative row-replacement determinants $\mathcal{B}_{i, K(i-1)}$
  (`bDetSeq`) and $\mathcal{B}_i$ (`bDet`), augmented unfolding maps `augSystem`, extended
  determinants $\mathcal{G}_{r, K(r-1)}$ (`gDetSeq`) and $\mathcal{G}_r$ (`gDet`), minimum
  row-deletion rank `subrank` (`Matrix.minRowDeletionRank`), and the predicates `HasFullSubrankAt`,
  `IsUnderlyingCatastropheAt`, and
  `IsFullUnderlyingCatastropheAt`.
- **Two-species reaction-diffusion catastrophe cascade (Section 2)**: the nonlinear Turing-mode
  system `rdPreShiftField`, coordinate shift to `rdField`,
  zero-diffusion divergence-free curl representation and nine-equilibrium / centre-saddle stability
  analysis (corresponding to the analytical regimes of Figures 2 and 3), closed-form expressions
  for $\mathcal{B}_1, \dots, \mathcal{B}_4$, explicit parameterizations of the steady-state, fold,
  cusp, swallowtail, and butterfly loci (`\label{ss}`–`\label{b4}`), complete classification of
  both real butterfly branches (`isUnderlyingCatastropheAt_rdParamField_iff`), the exact formula
  $\mathcal{G}_{4,ijk} = 103680 (-1)^{i+k} (k_1 k_2)^4 (k_1/k_2)^{\frac{3}{4}(k+2j+3i-9)}$
  (`gDetSeq_rdParamField_butterfly`), full catastrophe verification for $k_1, k_2 > 0$ (with
  counterexamples outside the positive quadrant), and vanishing of lower-codimension and
  zero-diffusion $\mathcal{G}$-determinants. Numerical phase portraits and stability-region plots
  in Figures 2–5 are illustrative graphics; their analytical steady-state, Jacobian
  trace/determinant, and fold/butterfly equations are proved in Lean.
- **Thom-Boardman singularities and Morin symbol equivalence (Section 4)**: matrix corank
  `matCorank`, the iterated minor systems $\Delta^{i_j}\cdots\Delta^{i_1}\mathbf{F}$ (`tbSystem`),
  Boardman prefixes (`IsBoardmanPrefixAt`) and terminating Boardman symbols (`HasBoardmanSymbolAt`), prefix monotonicity (`boardmanPrefix_antitone`), Lemma 4.7, Lemma 4.8, repaired Lemma 4.1,
  Corollary 4.2, Lemma 4.3, Corollary 4.4, Lemma 4.5, repaired Theorem 4.6
  (`\label{thm:TBB}`: `isBoardmanPrefixAt_replicate_one_iff` and
  `hasBoardmanSymbolAt_replicate_one_iff`), local root isolation via the inverse function theorem
  (`exists_nhds_unique_root_augSystem`), and automatic Boardman termination for full underlying
  catastrophes (`hasBoardmanSymbolAt_of_isFullUnderlyingCatastropheAt`).
- **Primary catastrophe forms & minor counting (Sections 1, 3, 4.4 & Appendix A)**: exact
  arbitrary-dimension, arbitrary-codimension formulas for $\mathcal{B}_{r,K}$, $\mathcal{B}_r$,
  $\mathcal{G}_{r,K}$, and $\mathcal{G}_r$ on `\label{primary}` (`PrimaryForm.lean`), subrank and
  dimension-reduction theorems, geometric condition sums $\sum_{m=0}^{r-1} n^m$, exact evaluation
  of both subtables of Table 1, and superfactorial growth $(r+1)! \le
  \mathrm{tbTotalCount}$ for $n \ge 2, r \ge 4$ (`MinorCounting.lean`).

Statement discrepancies in `arXiv:2310.14818v2`, together with compiling counterexamples and
repaired statements, are documented in [Formalization Notes](#formalization-notes).

## Module Map

| Module | Contents |
| :--- | :--- |
| `PaperLib/LinearAlgebra/Determinant/RowReplacement.lean` | Reusable row-replacement determinant and adjugate-exchange identities over commutative rings, `Matrix.minRowDeletionRank`, and codimension-one hyperplane invariance over fields |
| `Papers/arxiv_2310_14818/` | Top-level umbrella exporting all formalization modules in `namespace Papers.arxiv_2310_14818` |
| `Papers/arxiv_2310_14818/Definitions.lean` | `jacobianMap`, `bDetSeq`, `bDet`, `augSystem`, `gDetSeq`, `gDet`, `subrank`, `HasFullSubrankAt`, `IsUnderlyingCatastropheAt`, `IsFullUnderlyingCatastropheAt` |
| `Papers/arxiv_2310_14818/DefinitionWitnesses.lean` | Non-vacuity witnesses and the Section 5 family `secConcField` separating `HasFullSubrankAt` from `IsUnderlyingCatastropheAt` and $\mathcal{G}$-nondegeneracy |
| `Papers/arxiv_2310_14818/ReactionDiffusion.lean` | Section 2 vector fields `rdPreShiftField`, `rdField`, `rdParamField`, shift identity, zero-diffusion stream function and steady-state stability, and $\mathcal{B}_1$–$\mathcal{B}_4$ formulas |
| `Papers/arxiv_2310_14818/ReactionDiffusionButterfly.lean` | Section 2 cascade `\label{ss}`–`\label{b4}`, complete butterfly classification, exact $\mathcal{G}_{4,ijk}$ formula, fullness for $k_1, k_2 > 0$, and cusp/swallowtail/zero-diffusion $\mathcal{G}$-degeneracies |
| `Papers/arxiv_2310_14818/ThomBoardman.lean` | `matCorank`, `tbSystem`, `IsBoardmanPrefixAt`, `HasBoardmanSymbolAt`, repaired `\label{thm:Br}`, adjugate directional derivations, and `\label{thm:Brall}` |
| `Papers/arxiv_2310_14818/MorinEquivalence.lean` | `\label{thm:minors}`, Morin symbol equivalences (repaired `\label{thm:TBB}`), inverse-function-theorem root isolation, and full-catastrophe consequences |
| `Papers/arxiv_2310_14818/PrimaryForm.lean` | Primary forms `primaryScalar`, `primaryField`, `primaryParamField`, subrank and dimension reduction, and exact $\mathcal{B}/\mathcal{G}$ formulas |
| `Papers/arxiv_2310_14818/MinorCounting.lean` | Appendix A minor-counting recurrences, Table 1 verification, and superfactorial bounds |

## Formalization Notes

This document records mathematical statement discrepancies identified in the compiled LaTeX source
`BG-TB-unifiedR.tex` of Mike R. Jeffrey, *Elementary catastrophes
underlying bifurcations of vector fields and PDEs* (`arXiv:2310.14818v2`), together with compiling
counterexamples on the paper's canonical carriers and the corresponding repaired Lean 4 theorems
proved under standard Lean axioms.

---

### 1. Coordinate-Shift Constants in Section 2 (`\label{sec:pde}`, line 287)

- **Compiled source location**: `BG-TB-unifiedR.tex`, Section 2, line 287,
  transforming `\label{pde00}` (lines 281–284) into `\label{pde2}` (lines 288–291).
- **Discrepancy**: Setting $(u, v) = (A + \frac{\gamma_1}{3\gamma_2}, B + \frac{\alpha_1}{3\alpha_2})$
  with $\mu_i = \nu_i = 0$, $\alpha_2 = \gamma_2 = -1$, and $k_i = k^2 d_i$, line 287 states
  $\alpha = \frac{1}{3}\alpha_1^2$, $\gamma = \frac{1}{3}\gamma_1^2$,
  $\beta = \frac{1}{3}\gamma_1 d_1 - \frac{2}{27}\alpha_1^3$, and
  $\delta = \frac{1}{3}\alpha_1 d_2 - \frac{2}{27}\gamma_1^3$. Expanding
  $-k^2 d_1 (u + \gamma_1/3) + \alpha_1 (v + \alpha_1/3)^2 - (v + \alpha_1/3)^3$ gives linear
  coefficient $+\frac{1}{3}\alpha_1^2 v$ (so $-\alpha v$ requires $\alpha = -\frac{1}{3}\alpha_1^2$,
  and likewise $\gamma = -\frac{1}{3}\gamma_1^2$) and constant term
  $-(\frac{1}{3} k^2 d_1 \gamma_1 - \frac{2}{27}\alpha_1^3)$ (retaining the factor $k^2$ in
  $k_1 = k^2 d_1$ and $k_2 = k^2 d_2$).
- **Counterexample**: `Papers.arxiv_2310_14818.rdPreShiftField_shift_line287_counterexample`
  (`ReactionDiffusionButterfly.lean`) evaluates `rdPreShiftField` at
  $k = 2, d_1 = d_2 = 1, \alpha_1 = \gamma_1 = 3, (u, v) = (0, 1)$ and verifies that it differs
  from `rdField` evaluated with the literal line 287 parameter expressions.
- **Repaired theorem**: `Papers.arxiv_2310_14818.rdPreShiftField_shift_eq`
  (`ReactionDiffusion.lean`) proves the exact identity for all real parameters with
  $\alpha = -\frac{1}{3}\alpha_1^2$, $\gamma = -\frac{1}{3}\gamma_1^2$,
  $\beta = \frac{1}{3} k^2 d_1 \gamma_1 - \frac{2}{27}\alpha_1^3$, and
  $\delta = \frac{1}{3} k^2 d_2 \alpha_1 - \frac{2}{27}\gamma_1^3$.

---

### 2. Zero-Diffusion Stream-Function Curl Sign (`\label{sec:pde}`, line 298)

- **Compiled source location**: `BG-TB-unifiedR.tex`, Section 2, line 298.
- **Discrepancy**: For $k_1 = k_2 = 0$, line 298 writes that the right-hand side
  $\mathbf{F}(u, v) = (-(\beta + \alpha v + v^3), -(\delta + \gamma u + u^3))$ is divergence-free
  and equal to $-\nabla \times \phi$ with
  $\phi(u, v) = \delta u + \beta v + \frac{1}{2}(\gamma u^2 + \alpha v^2) + \frac{1}{4}(u^4 + v^4)$.
  While $\nabla \cdot \mathbf{F} = 0$ holds identically, the 2D curl of $\phi\,\hat{\mathbf{z}}$ is
  $\nabla \times (\phi\,\hat{\mathbf{z}}) = (\partial_v \phi, -\partial_u \phi)$, so
  $-\nabla \times \phi = (-\partial_v \phi, +\partial_u \phi)$ has second component
  $+(\delta + \gamma u + u^3)$ rather than $-(\delta + \gamma u + u^3)$ (and under the negated
  convention $+\nabla \times \phi = (+\partial_v \phi, -\partial_u \phi)$ the first component
  has the opposite sign).
- **Counterexamples**: `Papers.arxiv_2310_14818.rdStream_neg_curl_counterexample` and
  `Papers.arxiv_2310_14818.rdStream_pos_curl_counterexample` (`ReactionDiffusion.lean`) verify
  at $\alpha = \beta = \gamma = \delta = 0$ that `rdField 0 0 0 0 0 0 ![1, 0] 1 = -1 ≠ 1` and
  `rdField 0 0 0 0 0 0 ![0, 1] 0 = -1 ≠ 1`, refuting both 2D curl sign conventions for `rdStream`.
- **Repaired theorems**: `Papers.arxiv_2310_14818.rdCurlStream` and
  `Papers.arxiv_2310_14818.rdField_zero_diffusion_eq_neg_curl` (`ReactionDiffusion.lean`) define
  $\psi(u, v) = (\beta v + \frac{1}{2}\alpha v^2 + \frac{1}{4}v^4) -
  (\delta u + \frac{1}{2}\gamma u^2 + \frac{1}{4}u^4)$ and prove
  $\mathbf{F}\rvert_{k_1=k_2=0} = (-\partial_v \psi, +\partial_u \psi) = -\nabla \times (\psi\,\hat{\mathbf{z}})$
  (while `rdField_zero_diffusion_eq_neg_swapGrad` records the literal identity
  $\mathbf{F}\rvert_{k_1=k_2=0} = (-\partial_v \phi, -\partial_u \phi)$).

---

### 3. Parameter Signs for the Nine Homogeneous Steady States (`\label{sec:pde}`, line 309)

- **Compiled source location**: `BG-TB-unifiedR.tex`, Section 2, line 309.
- **Discrepancy**: Line 309 states that for $k_1 = k_2 = 0$ and $\beta = \delta = 0$ with
  $\alpha > 0$ and $\gamma > 0$, the homogeneous steady states are the nine points
  $(u_{ij}, v_{ij}) = (i\sqrt{-\gamma}, j\sqrt{-\alpha})$ for $i, j \in \{-1, 0, +1\}$. Over
  $\mathbb{R}$, when $\alpha > 0$ and $\gamma > 0$, $u(\gamma + u^2) = 0$ and
  $v(\alpha + v^2) = 0$ admit only $(u, v) = (0, 0)$; the nine real steady states (including the
  four axial centres) occur when $\alpha < 0$ and $\gamma < 0$.
- **Counterexample**: `Papers.arxiv_2310_14818.rdField_zero_diffusion_pos_params_unique`
  (`ReactionDiffusion.lean`) proves that for every $\alpha > 0$ and $\gamma > 0$,
  `rdField 0 0 α 0 γ 0 x = 0 ↔ x = 0`.
- **Repaired theorems**: `Papers.arxiv_2310_14818.rdField_zero_diffusion_steady_states_iff` and
  `Papers.arxiv_2310_14818.jacobianMap_rdField_axial_centers` (`ReactionDiffusion.lean`) prove
  the nine-point steady-state characterization and axial-centre stability properties under
  $\alpha < 0$ and $\gamma < 0$.

---

### 4. Diffusion-Sign Domain in Butterfly Formulas (`\label{sec:pde}`, lines 394–402, 437–442)

- **Compiled source location**: `BG-TB-unifiedR.tex`, Section 2, lines
  394–402 and lines 437–442.
- **Discrepancy**: Lines 394–402 write the real butterfly coordinates
  $u = \pm \frac{1}{3}(k_1 k_2^3)^{1/8}$, $v = \pm \frac{1}{3}(k_1^3 k_2)^{1/8}$,
  $\alpha = \frac{2}{3}(k_1^3 k_2)^{1/4}$, $\beta = \mp \frac{16}{27}(k_1^3 k_2)^{3/8}$,
  $\gamma = \frac{2}{3}(k_1 k_2^3)^{1/4}$, $\delta = \mp \frac{16}{27}(k_1 k_2^3)^{3/8}$ without
  explicit sign hypotheses on $k_1, k_2$, and lines 437–442 assert that
  $\mathcal{G}_{4,ijk} = 103680(-1)^{i+k}(k_1 k_2)^4(k_1/k_2)^{\frac{3}{4}(k+2j+3i-9)}$ holds and
  is nonvanishing "for nonzero $k_1, k_2$" / "if and only if $k_1, k_2 \neq 0$". Because
  $k_i = k^2 d_i > 0$ (lines 287, 300) and the $(p, q)$ substitution on line 370 uses real
  square roots, the real butterfly formulas and fractional-power $\mathcal{G}_{4,ijk}$ expression
  require $k_1 > 0$ and $k_2 > 0$. Over $\mathbb{R}$, when $k_1 = k_2 = -1$ the literal formula
  fails $\mathbf{F} = 0$, while the true butterfly $(1/3, -1/3), (2/3, 16/27, 2/3, -16/27)$ has
  $\mathcal{G}_{4,ijk} = -103680$ for all $i, j, k$ (disagreeing with $+103680$ at $i = j = k = 1$);
  when $k_1 = 1, k_2 = -1$, $(0, 0), (1, 0, -1, 0)$ is a full butterfly with
  $\mathcal{G}_{4,211} = 51840 \neq -103680$ and negative-base fractional powers in lines 394–402.
- **Counterexamples**: `Papers.arxiv_2310_14818.rdParamField_butterfly_neg_diffusion_counterexample`
  and `Papers.arxiv_2310_14818.rdParamField_butterfly_mixed_sign_diffusion_counterexample`
  (`ReactionDiffusionButterfly.lean`).
- **Repaired theorems**: `Papers.arxiv_2310_14818.isUnderlyingCatastropheAt_rdParamField_iff`,
  `Papers.arxiv_2310_14818.gDetSeq_rdParamField_butterfly`, and
  `Papers.arxiv_2310_14818.isFullUnderlyingCatastropheAt_rdParamField_butterfly`
  (`ReactionDiffusionButterfly.lean`) establish the exact classification, $\mathcal{G}_{4,ijk}$
  formula, and fullness under $k_1 > 0$ and $k_2 > 0$, complemented by
  `gDet_rdParamField_zero_k2` and `gDetSeq_rdParamField_zero_k1_of_catastrophe` when $k_1 = 0$ or
  $k_2 = 0$.

---

### 5. Primary-Form Subrank Conditions and Dimension Reduction (`\label{sec:bg}`, lines 547–548)

- **Compiled source location**: `BG-TB-unifiedR.tex`, Section 3, lines 547–548.
- **Discrepancy**: Writing $k_i$ in place of $\tau_i$ for `\label{primary}`, line 547 states that
  the primary form has subrank $n - 1$ at a singularity $f'(x_1) = 0$ provided $\tau_i \neq 0$ for
  $i = 2, \dots, n$ (leaving $\lambda_i \neq 0$ from line 210 implicit), and line 548 states that
  if $\tau_i = 0$ for all $i > 2$, then $\mathrm{subrank}\,\mathbf{F}(0) = 1$. When $\lambda_i \neq 0$
  for all $i \ge 2$, $\tau_2 \neq 0$, and $\tau_i = 0$ for $i > 2$ at $f'(0) = 0$, deleting row
  $j > 2$ leaves row 1 and row 2 parallel to $e_2$ while the remaining $n - 3$ rows span
  $\mathrm{span}\{e_k : k \notin \{1, 2, j\}\}$, so the minimum row-deletion rank is $n - 2$
  (which equals $1$ for $n = 3$, and satisfies $n - 2 \ge 2$ for every $n \ge 4$).
- **Counterexamples**:
  - `Papers.arxiv_2310_14818.primaryField_line547_lam_zero_counterexample` (`PrimaryForm.lean`):
    planar primary field with $\tau_2 = 1 \neq 0$, $\lambda_2 = 0$, and $f(x_1) = x_1^2$ at $0$,
    where `HasFullSubrankAt` fails.
  - `Papers.arxiv_2310_14818.primaryField_line548_dim_four_counterexample` (`PrimaryForm.lean`):
    four-dimensional primary field with $\tau = (0, 1, 0, 0)$, $\lambda = (0, 1, 1, 1)$ (all
    $\lambda_i \neq 0$ for $i \ge 2$ and $\tau_2 \neq 0$, $\tau_3 = \tau_4 = 0$), and
    $f(x_1) = x_1^2$ at $0$, where `subrank = 2 ≠ 1`.
- **Repaired theorems**: `Papers.arxiv_2310_14818.hasFullSubrankAt_primaryField_iff` and
  `Papers.arxiv_2310_14818.subrank_primaryField_eq_sub_two` (`PrimaryForm.lean`) prove that
  full subrank $n - 1$ at $f'(x_1) = 0$ holds if and only if $\tau_i \neq 0 \wedge \lambda_i \neq 0$
  for all $i \ge 2$, and that when $\tau_i = 0$ for $i > 2$ and $\lambda_i \neq 0$ for $i \ge 2$
  ($n \ge 3$), the exact subrank is $n - 2$.

---

### 6. Value vs. Gradient Vanishing in Lemma 4.1 (`\label{thm:Br}`, lines 662–664 and 723)

- **Compiled source location**: `BG-TB-unifiedR.tex`, Section 4.2,
  Lemma 4.1 (`\label{thm:Br}`, lines 662–664) and proof conclusion (Section 4.3, line 723).
- **Discrepancy**: Under standing assumption `\label{0span}` ($\mathbf{F}(0;0) = 0$ and
  $\mathrm{subrank}\,\mathbf{F}(0;0) = n - 1$), Lemma 4.1 writes that if $\mathcal{B}_1(0;0) = 0$
  and $\mathcal{B}_{2,j}(0;0) = 0$ for some $j$, then $\nabla\mathcal{B}_{2,k}(0;0) = 0$ for all
  $k = 1, \dots, n$. The intended conclusion (used immediately in Corollary 4.2)
  is scalar vanishing $\mathcal{B}_{2,k}(0;0) = 0$, whereas the gradient
  $\nabla\mathcal{B}_{2,k}(0;0)$ is nonzero at any full cusp.
- **Counterexample**: `Papers.arxiv_2310_14818.exists_cusp_fderiv_bDetSeq_ne_zero`
  (`MorinEquivalence.lean`) exhibits the smooth planar cusp
  $\mathbf{F}((x_1, x_2), (\alpha_1, \alpha_2)) = (x_1^3 + \alpha_2 x_1 + \alpha_1 + x_2, x_2)$
  at $(0, 0)$, which satisfies $\mathbf{F}(0;0) = 0$, $\mathrm{subrank}\,\mathbf{F}(0;0) = 1$,
  $\mathcal{B}_1(0;0) = 0$, and $\mathcal{B}_{2,1}(0;0) = \mathcal{B}_{2,2}(0;0) = 0$, while
  $\nabla\mathcal{B}_{2,1}(0;0) \neq 0$.
- **Repaired theorem**: `Papers.arxiv_2310_14818.bDetSeq_one_eq_zero_forall_of_exists`
  (`ThomBoardman.lean`) proves $\mathcal{B}_{2,k}(x_0) = 0$ for all $k$.

---

### 7. Terminating Condition in Theorem 4.6 (`\label{thm:TBB}`, lines 686–688 and 817)

- **Compiled source location**: `BG-TB-unifiedR.tex`, Section 4.2,
  Theorem 4.6 (`\label{thm:TBB}`, lines 686–688) and Section 4.3 (`\label{sec:TBBproof}`, line 817).
- **Discrepancy**: Definition 4.1 (`\label{def:TBsymbol}`, lines 620–622) defines the Boardman
  symbol $\tau = (\tau_1, \dots, \tau_r)$ at $0$ as terminating at length $r$ via
  $\tau_{r+1} = 0$. Theorem 4.6 states that an underlying catastrophe of codimension $r$
  ($\mathbf{F}(0;0) = 0$ and $\mathcal{B}_1(0;0) = \dots = \mathcal{B}_r(0;0) = 0$, under full
  subrank `\label{0span}`) is equivalent to having Boardman symbol $\tau = (1, \dots, 1)$ of
  length $r$ (and line 817 contains a typographical $\tau_1 = \dots = \tau_r = 0$ for
  $\tau_1 = \dots = \tau_r = 1$). Without fullness ($\mathcal{G}_{r,K}(0;0) \neq 0$) or the
  explicit termination condition $\mathcal{B}_{r+1}(0;0) \neq 0$, vanishing of
  $\mathcal{B}_1, \dots, \mathcal{B}_r$ characterizes the Boardman *prefix*
  $\tau_1 = \dots = \tau_r = 1$, while a higher-order singularity with $\mathcal{B}_{r+1}(0;0) = 0$
  has $\tau_{r+1} = 1 \neq 0$.
- **Counterexample**: `Papers.arxiv_2310_14818.exists_underlyingCatastrophe_not_hasBoardmanSymbolAt`
  (`MorinEquivalence.lean`) shows that $\mathbf{F}((x_1, x_2), (\alpha_1, \alpha_2)) =
  (x_1^4 + \alpha_2 x_1 + \alpha_1 + x_2, x_2)$ at $(0, 0)$ satisfies `\label{0span}` and
  `IsUnderlyingCatastropheAt` for $r = 2$, satisfies `IsBoardmanPrefixAt` for $(1, 1)$, and has
  terminating symbol $(1, 1, 1)$ of length $3$, so `HasBoardmanSymbolAt` for length-2 $(1, 1)$
  does not hold.
- **Repaired theorems**: `Papers.arxiv_2310_14818.isBoardmanPrefixAt_replicate_one_iff`,
  `Papers.arxiv_2310_14818.hasBoardmanSymbolAt_replicate_one_iff`, and
  `Papers.arxiv_2310_14818.hasBoardmanSymbolAt_of_isFullUnderlyingCatastropheAt`
  (`MorinEquivalence.lean`) prove exact prefix equivalence, terminating symbol equivalence with
  $\mathcal{B}_{r+1}(x_0) \neq 0$, and automatic termination whenever the codimension-$r$
  underlying catastrophe is full.

---

### 8. Exponents in the Primary-Form $\mathcal{B}/\mathcal{G}$ Formulas (`\label{primaryBG}`, lines 865, 869–872)

- **Compiled source location**: `BG-TB-unifiedR.tex`, Section 4.4,
  equations `\label{primaryBG}` and accompanying bounds on lines 865 and 869–872.
- **Discrepancy**:
  1. Line 865 states $\mathcal{G}_r = c_1 (\lambda_2 \dots \lambda_n)^{r+1} f^{(r+1)}(x_1)$.
     Because rows $\nabla F_2, \dots, \nabla F_n$ contribute $(\lambda_2 \dots \lambda_n)^1$ and
     each row $\nabla\mathcal{B}_j$ ($1 \le j \le r$) contributes $(\lambda_2 \dots \lambda_n)^j$,
     the exact exponent on $(\lambda_2 \dots \lambda_n)$ in $\mathcal{G}_r$ is
     $1 + \sum_{j=1}^r j = \frac{r(r+1)}{2} + 1$, which exceeds $r + 1$ for every $r \ge 2$.
  2. Lines 869–872 write $\mathcal{B}_{r,K} = c_2 \lambda_2^{p_2}\dots\lambda_n^{p_n}
     \tau_2^{q_2}\dots\tau_n^{q_n} \mathcal{B}_r$ and
     $\mathcal{G}_{r,K} = c_3 \lambda_2^{s_2}\dots\lambda_n^{s_n}
     \tau_2^{t_2}\dots\tau_n^{t_n} \mathcal{G}_r$ with $-r \le p_i, q_i \le 0$ and
     $-r - 1 \le s_i, t_i \le 0$. Since $\mathcal{B}_r$ and $\mathcal{G}_r$ are independent of
     $\tau_2, \dots, \tau_n$ while replacing row $k_t > 1$ multiplies by $-\tau_{k_t}/\lambda_{k_t}$,
     the relative $\tau_j$-exponents $q_j = \#\{t : k_t = j\} \in [0, r - 1]$ and
     $t_j = \sum_{k_t = j} (r - t) \in [0, \frac{r(r-1)}{2}]$ are nonnegative (positive whenever
     $j > 1$ occurs in $K$), and the relative $\lambda_j$-exponent in $\mathcal{G}_{r,K}/\mathcal{G}_r$
     is $s_j = -t_j \in [-\frac{r(r-1)}{2}, 0]$, which reaches $-6 < -r - 1$ already at $r = 4$.
- **Counterexamples**: `Papers.arxiv_2310_14818.primaryBG_gDet_exponent_counterexample`,
  `Papers.arxiv_2310_14818.primaryBG_bDetSeq_exponent_counterexample`, and
  `Papers.arxiv_2310_14818.primaryBG_gDetSeq_exponent_counterexample` (`PrimaryForm.lean`).
- **Repaired theorems**: `Papers.arxiv_2310_14818.bDetSeq_primaryField`,
  `Papers.arxiv_2310_14818.bDetSeq_primaryField_eq_counts`,
  `Papers.arxiv_2310_14818.gDet_primaryParamField`,
  `Papers.arxiv_2310_14818.gDetSeq_primaryParamField`, and
  `Papers.arxiv_2310_14818.gDetSeq_primaryParamField_eq_counts` (`PrimaryForm.lean`).

---

### 9. Exceptional Parameter $k = 1$ in Closing Remarks (`\label{sec:conc}`, line 919)

- **Compiled source location**: `BG-TB-unifiedR.tex`, Section 5, line 919.
- **Discrepancy**: For $\mathbf{F} = (x_1 + x_2^2, x_1^2 + \alpha_1 x_1 + \alpha_2 + x_2^2 + k x_1)$
  (written with $k_1$ for $k$ in the prose), line 919 states that if $k \neq 0$, then full subrank
  holds and there is no higher-codimension catastrophe at $(0;0)$ since
  $\mathcal{B}_{2,1}(0;0), \mathcal{B}_{2,2}(0;0) \neq 0$. Evaluating at $(0;0)$ gives
  $\mathcal{B}_{2,1}(0;0) = -2k(1 - k)$ and $\mathcal{B}_{2,2}(0;0) = 2(1 - k)$, both of which
  vanish at $k = 1 \neq 0$.
- **Counterexample**: `Papers.arxiv_2310_14818.secConcField_one_higher_catastrophe`
  (`DefinitionWitnesses.lean`) proves that at $k = 1 \neq 0$, `secConcField 1` has full subrank $1$
  at $(0, 0)$ while $\mathcal{B}_{2,1}(0;0) = \mathcal{B}_{2,2}(0;0) = 0$ and
  `IsUnderlyingCatastropheAt (secConcField 1) 0 0` holds.
- **Repaired theorem**: `Papers.arxiv_2310_14818.exists_catastrophe_subrank_fold_witness`
  (`DefinitionWitnesses.lean`) proves $\mathcal{B}_{2,1}(0;0) \neq 0$ and
  $\mathcal{B}_{2,2}(0;0) \neq 0$ for all $k \notin \{0, 1\}$.

---

### 10. Cumulative Minor Sum $\mathcal{N}(r)$ vs. Table 1 Totals (`\label{sec:count}`, lines 978–1020)

- **Compiled source location**: `BG-TB-unifiedR.tex`, Appendix A, line 978,
  line 990, and Table 1 (`\label{tab:count}`, lines 993–1020).
- **Discrepancy**: Line 978 defines $\mathcal{N}(r) = \sum_{j=1}^r N_j$ (the number of new minors
  evaluated across stages $1, \dots, r$) and line 990 states that Table 1 displays $\mathcal{N}(r)$
  (top) and the number of $\mathcal{B}$-determinants (bottom). Both subtables of Table 1 include
  the $n$ base equations $\mathbf{F} = 0$, displaying $n + \mathcal{N}(r) = \sum_{j=0}^r N_j$ in
  the top table (e.g., $2, 4, 8, 16, 32$ for $n = 1$ rather than $1, 3, 7, 15, 31$) and $n + r$
  in the bottom table.
- **Counterexample**: `Papers.arxiv_2310_14818.tbMinorSum_ne_tbTotalCount` and
  `Papers.arxiv_2310_14818.tbMinorSum_one_one_counterexample` (`MinorCounting.lean`) prove that
  $\mathcal{N}(r) \neq n + \mathcal{N}(r)$ for all $n \ge 1$ (in particular $\mathcal{N}(1) = 1 \neq 2$
  for $n = 1$).
- **Repaired theorems**: `Papers.arxiv_2310_14818.tbTotalCount_eq_add_minorSum`,
  `Papers.arxiv_2310_14818.tbTotalCount_one_table`–`tbTotalCount_four_table`, and
  `Papers.arxiv_2310_14818.underlyingCatastropheCount_table` (`MinorCounting.lean`) formalize
  both $\mathcal{N}(r)$ (`tbMinorSum`) and the total system size $n + \mathcal{N}(r)$
  (`tbTotalCount`) and verify every entry of both subtables in Table 1.
