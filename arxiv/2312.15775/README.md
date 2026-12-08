# Formalization of `arXiv:2312.15775v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Spectral analysis of self-adjoint first order differential operators with
nonlocal potentials* (`arXiv:2312.15775v1`, DOI `10.1007/s11253-025-02542-9`) by Kamila Dębowska
and Irina L. Nizhnik.

## Formalization Notes

The notes below record statement-level discrepancies identified in the compiled LaTeX source
`paper_DN_en_05.tex` (`arXiv:2312.15775v1`, *Spectral analysis of
self-adjoint first order differential operators with nonlocal potentials*, by Kamila Dębowska and
Irina L. Nizhnik), together with the formal repairs and compiling Lean 4 counterexamples under
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

### E1. Remark 2.2 (`paper_DN_en_05.tex`, line 202): variable phase in `U_α`

- **Source statement**: The proof of Remark `2.2` defines the unitary multiplication operator
  $U_\alpha$ implementing $\mathfrak{D}_\alpha = U_\alpha^* \mathfrak{D}_0 U_\alpha$ via
  $\chi_\alpha(x) = 1$ for $x > 0$ and $\chi_\alpha(x) = e^{-i\alpha x}$ for $x < 0$.
- **Note**: For $\psi_\alpha \in \mathcal{D}(\mathfrak{D}_\alpha)$ satisfying
  $\psi_\alpha(+0) = e^{i\alpha} \psi_\alpha(-0)$, multiplying by $e^{-i\alpha x}$ on
  $(-\infty, 0)$ yields $(U_\alpha \psi_\alpha)(-0) = e^0 \psi_\alpha(-0) = \psi_\alpha(-0)$,
  which fails to equal $(U_\alpha \psi_\alpha)(+0) = \psi_\alpha(+0)$ whenever $e^{i\alpha} \neq 1$
  and $\psi_\alpha(-0) \neq 0$, so $U_\alpha$ does not map $\mathcal{D}(\mathfrak{D}_\alpha)$ into
  $\mathcal{D}(\mathfrak{D}_0) = H^1(\mathbb{R})$ (and differentiates the phase on $(-\infty, 0)$ to
  an extra potential $\alpha \mathbf{1}_{(-\infty, 0)}$).
- **Formal repair & counterexample (`Papers/arxiv-2312.15775/PointMomentumEquiv.lean`)**:
  - Amended constant-phase multiplier $\chi_\alpha(x) = e^{i\alpha}$ for $x \le 0$ and $1$ for
    $x > 0$: `pointPhaseUnitary`, `unitaryConj_pointPhaseUnitary_pointMomentum`,
    `unitaryEquivalent_pointMomentum`.
  - Compiling counterexample at $\alpha = \pi$:
    `printedVarPhase_not_map_pointMomentum_to_freeMomentum`.

---

### E2. Theorem `thm2.5`, equations `(2.19d)`–`(2.20d)` (`paper_DN_en_05.tex`, lines 563–597): missing `1 + e^{iα} ≠ 0` hypothesis

- **Source statement**: Theorem `thm2.5` states that for every $v \in L^2(\mathbb{R})$ and every
  $\alpha \in \mathbb{R}$, the resolvent $(A(v,\alpha) - zI)^{-1}$ has kernel `(2.19d)` with
  parameters `(2.20d)` containing denominators $1 + e^{i\alpha}$ and $1 + e^{-i\alpha}$.
- **Note**: When $1 + e^{i\alpha} = 0$ (i.e., $\alpha \equiv \pi \pmod{2\pi}$), the
  denominators $1 + e^{\pm i\alpha}$ vanish, so the representation `(2.20d)` is singular.
- **Formal repair & counterexample (`Papers/arxiv-2312.15775/WholeLineSingleResolvent.lean`)**:
  - Amended statements under the explicit hypothesis `1 + Complex.exp (I * α) ≠ 0`:
    `singleFreeResolventCLM_eq_singleResolventCLM`,
    `singleMomentum_subInv_eq_singleFreeResolventCLM`, and
    `singleMomentum_subInv_apply_ae_singleFreeGreen`. (Theorem `thm2.4` and `singleResolventCLM`
    remain valid for all $\alpha \in \mathbb{R}$.)
  - Compiling counterexample at $v = 0$, $\alpha = \pi$, $z = i$:
    `thm2_5_missing_hypothesis_counterexample`.

---

### E3. Remark `3.1` (`paper_DN_en_05.tex`, lines 674–678): missing `R_z` on RHS vector and transposed off-diagonals in `Γ(z)`

- **Source statement**: For a self-adjoint operator $A$ on a complex Hilbert space $H$ and the
  rank-at-most-two symmetric perturbation $V\psi = v_1\langle\psi, v_2\rangle + v_2\langle\psi, v_1\rangle$,
  Remark `3.1` prints
  $[(A+V-zI)^{-1}]h = R_z h - (R_z v_1, R_z v_2) \Gamma^{-1}(z) (\langle h, v_1\rangle, \langle h, v_2\rangle)^T$
  with $\Gamma_{12}(z) = 1 + \langle R_z v_1, v_2\rangle$ and
  $\Gamma_{21}(z) = 1 + \langle R_z v_2, v_1\rangle$.
- **Note**: Setting $u = (A + V - zI)^{-1} h$ yields $u = R_z h - c_1 R_z v_1 - c_2 R_z v_2$
  with $c_1 = \langle u, v_2\rangle$ and $c_2 = \langle u, v_1\rangle$. Taking inner products with
  $v_1$ and $v_2$ gives the right-hand vector $(\langle R_z h, v_1\rangle, \langle R_z h, v_2\rangle)^T$
  (evaluating $R_z h$ rather than $h$) and the transposed off-diagonal entries
  $\Gamma_{12}(z) = 1 + \langle R_z v_2, v_1\rangle$ and
  $\Gamma_{21}(z) = 1 + \langle R_z v_1, v_2\rangle$.
- **Formal repair & counterexample (`Papers/arxiv-2312.15775/WholeLineNonlocal.lean`)**:
  - Repaired matrix and Hilbert-space resolvent formula: `rankTwoGamma`,
    `subInv_rankTwoSymmPerturb_vadd`.
  - Compiling counterexample on $L^2(\mathbb{R}; \mathbb{C})$ with $A = 0$, unit vector
    $v_1 = v_2 = h = \sqrt{2}\, g_{-i}$, and $z = i$: `printedRankTwoFormula_counterexample`.

---

### E4. Remark following Theorem `thm3.5`, `(809)`–`(812)` and `(815)` (`paper_DN_en_05.tex`, lines 808–816): `3 × 3` coefficients `c_{jk}`

- **Source statement**: Substituting $\mathcal{E}_1 = E_1 + 2i E_0$ and
  $\mathcal{E}_2 = E_2 - 2i e^{-i\alpha} E_0$ (`(3.32d)`) into `(3.31d)` prints `(809)`–`(812)`
  with factors $\pm \frac{i}{2}$ on the $2 \times 2$ block $c_{11}, c_{12}, c_{21}, c_{22}$ and
  swapped $\gamma_{jk}$ indices, together with column relation `(815)`
  $\mathrm{col}(c_{00}, c_{10}, c_{20}) = -2i\,\mathrm{col}(c_{01}, c_{11}, c_{21}) + 2i e^{i\alpha}\,\mathrm{col}(c_{02}, c_{12}, c_{22})$.
- **Note**: Expanding `(3.31d)` directly in $E_0, E_1, E_2$ preserves the inner block
  $c_{jk} = \gamma_{jk}$ for $j, k \in \{1, 2\}$ and yields
  $c_{01} = 2i(\gamma_{11} - e^{-i\alpha}\gamma_{21})$,
  $c_{02} = 2i(\gamma_{12} - e^{-i\alpha}\gamma_{22})$,
  $c_{10} = -2i(\gamma_{11} - e^{i\alpha}\gamma_{12})$,
  $c_{20} = -2i(\gamma_{21} - e^{i\alpha}\gamma_{22})$, and
  $c_{00} = 4(\gamma_{11} - e^{i\alpha}\gamma_{12} - e^{-i\alpha}\gamma_{21} + \gamma_{22})$,
  satisfying $\mathrm{col}(c_{00}, c_{10}, c_{20}) = -2i\,\mathrm{col}(c_{01}, c_{11}, c_{21}) + 2i e^{i\alpha}\,\mathrm{col}(c_{02}, c_{12}, c_{22})$.
- **Formal repair & counterexample (`Papers/arxiv-2312.15775/WholeLineTwoResolvent.lean`)**:
  - Repaired matrix and identities: `twoPotCMatrix`, `twoPotGreen_eq_threeByThree`,
    `twoPotCMatrix_col_zero_eq`, `det_twoPotCMatrix_eq_zero`, `conjTranspose_twoPotCMatrix_star`.
  - Compiling counterexample at $v_1 = v_2 = 0$, $\alpha = 0$, $z = i$, $(x, y) = (-1, 1)$:
    `printedTwoPotCMatrix_counterexample`.

---

### E5. Example `4.2` (`paper_DN_en_05.tex`, line 865; also line 870): missing oscillatory factor in `ψ_γ`

- **Source statement**: For $v(x) = \theta(x) k e^{-(1 + i\gamma)x}$ and $k = 2i e^{i\alpha}$,
  Example `4.2` prints the eigenfunction for $\lambda = \gamma$ as
  $\psi_\gamma(x) = \theta(x)(-i k e^{-x})$ (and line 870 prints $e^{-i\alpha(\lambda - y)}$
  inside the integral).
- **Note**: On $(0, \infty)$, the eigenvalue equation $i\psi' = \lambda \psi$ requires the
  oscillatory factor $e^{-i\gamma x}$; the printed formula omits $e^{-i\gamma x}$ and fails to be
  an eigenfunction for $\gamma \neq 0$, whereas line 870 itself reduces to $\psi_\gamma = -i v$.
- **Formal repair & counterexample (`Papers/arxiv-2312.15775/WholeLineSpectral.lean`)**:
  - Repaired eigenfunction and point spectrum: `example42Eigenfun`, `pointSpectrum_example42Pot`.
  - Compiling counterexample at $\gamma = 1$, $\alpha = 0$, $k = 2i$:
    `example42_printed_eigenfun_counterexample`.

---

### E6. Example `4.3` (`paper_DN_en_05.tex`, line 896): average trace value in eigenvalue check

- **Source statement**: For $\psi_\lambda(x) = \frac{2}{1 + \lambda^2} e^{-|x|}(1 + i\lambda\,\mathrm{sign}\,x)$,
  line 896 states that the condition $\frac{1}{2}(\psi_\lambda(-0) + \psi_\lambda(+0)) = 2$ holds
  only for $\lambda = 1$ and $\lambda = -1$.
- **Note**: One has $\psi_\lambda(\pm 0) = \frac{2(1 \pm i\lambda)}{1 + \lambda^2}$, so
  $\frac{1}{2}(\psi_\lambda(-0) + \psi_\lambda(+0)) = \frac{2}{1 + \lambda^2}$, which equals $1$ if
  and only if $\lambda = \pm 1$, whereas $\frac{2}{1 + \lambda^2} = 2$ holds if and only if
  $\lambda = 0$.
- **Formal repair & counterexample (`Papers/arxiv-2312.15775/WholeLineExampleAC.lean`)**:
  - Equivalence for both conditions (`= 1 ↔ λ = ±1` and `= 2 ↔ λ = 0`):
    `example43Eigenfun_avg_trace_eq_one_iff`, `example43Eigenfun_printed_line896_iff`.

---

### E7. Section 6, equations `(3.9)` and `(3.10)` (`paper_DN_en_05.tex`, lines 1332 and 1345): `\tilde v` vs `\hat v`

- **Source statement**: Equation `(3.9)` prints $C_1(2i + \tilde v^*) + i C_2(2 - \tilde v) = 0$,
  and equation `(3.10)` prints
  $\chi(\lambda) = i(2i + \tilde v^*)(e^{-i\lambda} + i e^{i\alpha}\hat v) + i(2 - \hat v)(e^{-i\lambda} - e^{i\alpha} + i e^{i\alpha}\tilde v^*)$.
- **Note**: Eliminating $\psi(0)$ and $\langle\psi, v\rangle$ from `(3.3)`, `(3.4)`, and
  `(3.6)` yields $C_1(2i + \tilde v^*) + i C_2(2 - \hat v) = 0$ in `(3.9)` (`\hat v`, not
  `\tilde v`), and the determinant of the `(3.8)`–`(3.9)` system is
  $\chi(\lambda) = i(2i + \tilde v^*)(e^{-i\lambda}\tilde v + i e^{i\alpha}\hat v) + i(2 - \hat v)(e^{-i\lambda} - e^{i\alpha} + i e^{i\alpha}\tilde v^*)$
  (preserving the factor $\tilde v$ multiplying $e^{-i\lambda}$ in the first term).
- **Formal repair & counterexamples (`Papers/arxiv-2312.15775/IntervalCharFun.lean`)**:
  - Repaired matrix and characteristic function: `unitCharMatrix`, `unitCharFun`,
    `mem_pointSpectrum_unitNonlocalOp_zero_iff`, `eigenfun_unitNonlocalOp_zero_iff`.
  - Compiling counterexamples: `printedUnitCharRow1_counterexample` (at $v \equiv 2i$, $\alpha = \pi$,
    $\lambda = 0$, $C_1 = -1/2$, $C_2 = 1/2$) and `printedUnitCharFun_counterexample` (at
    $v \equiv 4i$, $\alpha = \pi$, $\lambda = \pi$).

---

### E8. Section 6, Theorem `(6.15)` (`paper_DN_en_05.tex`, lines 1438, 1442, 1446): asymptotic coefficient `4` vs `2` and `+` sign for `S⁻¹(V) < 0`

- **Source statement**: Theorem `(6.15)` states the large-$n$ eigenvalue asymptotics:
  - for $V = 2i$: $\lambda_n = (2n + 1)\pi - \frac{2}{(2n + 1)\pi} + O(n^{-3})$ (line 1438);
  - for $S^{-1}(V) > 1$: $\lambda_n = (2n + 1)\pi - \frac{2}{(2n + 1)\pi S^{-1}(V)} + O(n^{-3})$
    (line 1442);
  - for $S^{-1}(V) < 0$: $\lambda_n = (2n - 1)\pi - \frac{2}{(2n - 1)\pi |S^{-1}(V)|} + O(n^{-3})$
    (line 1446).
- **Note**: In `tan(λ/2)/(λ/2) = S⁻¹(V)`, setting $\delta = (2n+1)\pi - \lambda$ when
  $S(V) > 0$ gives $\tan(\delta/2) = \frac{2}{c\lambda}$ ($c = S^{-1}(V)$), so
  $\delta = 2\arctan(2/(c\lambda)) = \frac{4}{c(2n+1)\pi} + O(n^{-3})$. Thus the first-order
  numerator is $4$ rather than $2$ in all three regimes; furthermore, when $S^{-1}(V) < 0$, every
  positive root $\lambda_n$ lies in $((2n-1)\pi, 2n\pi)$, so its asymptotic deviation from
  $(2n-1)\pi$ is $+ \frac{4}{(2n-1)\pi |S^{-1}(V)|}$ (positive, not negative).
- **Formal repair & counterexamples (`Papers/arxiv-2312.15775/IntervalConstAsymptotics.lean`)**:
  - Amended bounds and $O(n^{-3})$ asymptotics: `constPiPosEigvalUpper_asymptotic_bound`,
    `resonant_posEigval_isBigO`, `one_lt_inv_posEigval_isBigO`, `inv_lt_zero_posEigval_isBigO`.
  - Compiling counterexamples: `resonant_printed_coeff2_not_isBigO_inv_cube` ($V = 2i$) and
    `neg_spectralChar_printed_sign_and_coeff_counterexample` ($V = 2$, $S(2) = -1 < 0$).

## Source & Attribution

- **Title**: *Spectral analysis of self-adjoint first order differential operators with nonlocal
  potentials*
- **Author(s)**: Kamila Dębowska, Irina L. Nizhnik
- **Copyright**: Copyright © 2023 Kamila Dębowska, Irina L. Nizhnik (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.15775 (`arXiv:2312.15775v1`); DOI:
  https://doi.org/10.1007/s11253-025-02542-9; Springer Mathematics Journals
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0;
  see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` /
  `## Formalization Notes` files are an AI-generated mathematical formalization adapted from the source preprint.
  No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Namespace**: All declarations are placed inside `namespace Papers.arxiv_2312_15775` and
  exported via [`Papers/arxiv_2312_15775/`](Papers/arxiv_2312_15775/).
- **Paper Coverage & Amended Statements**: Every compiled definition, lemma, theorem, example,
  remark, statement, and Figure 1 branch-intersection property in Sections 2–6 of
  `paper_DN_en_05.tex` (`arXiv:2312.15775v1`) is formalized on
  canonical `Mathlib`, `TauCeti`, and `PaperLib` Hilbert-space, Sobolev, spectral-measure,
  and Hilbert–Schmidt operator carriers. Eight statement-level discrepancies identified in the
  source preprint (E1–E8, including the missing `1 + exp(i α) ≠ 0` assumption in Theorem `thm2.5`,
  index/sign slips in Remarks `2.2` and `3.1`, `(809)`–`(812)`, Examples `4.2`–`4.3`,
  `(3.9)`–`(3.10)`, and the asymptotic coefficient `4` vs `2` and sign in Theorem `(6.15)`) are
  repaired in the formal statements and refuted as written by compiling counterexamples in
  `## Formalization Notes`.

## Module Map

### Sobolev Foundations & Boundary Density (`H¹(ℝ \ {0})`, `H¹(ℝ)`, `H¹(0, 1)`)

| Module | Contents |
|:--- |:--- |
| [`Common.lean`](Papers/arxiv_2312_15775/Common.lean) | Hilbert spaces `L2Real` (`L²(ℝ; ℂ)`) and `L2Unit` (`L²((0, 1); ℂ)`), sesquilinear pairing bridges, `H¹(ℝ \ {0})` (`h1SplitSubmodule`), one-sided continuous representatives vanishing at `±∞`, and traces `ψ(-0)`, `ψ(+0)` |
| [`RealSobolev.lean`](Papers/arxiv_2312_15775/RealSobolev.lean) | Whole-line Sobolev space `H¹(ℝ)` (`h1RealSubmodule`), global continuous representative `realRep`, trace-gluing theorem `ψ ∈ H¹(ℝ) ↔ ψ(-0) = ψ(+0)`, and countable-exception derivative constructors |
| [`SobolevGreen.lean`](Papers/arxiv_2312_15775/SobolevGreen.lean) | Unit-interval Sobolev space `H¹(0, 1)` (`h1UnitSubmodule`), endpoint traces `ψ(0)`, `ψ(1)`, sesquilinear Green's formulas on `ℝ \ {0}`, `ℝ`, `(0, 1)`, and Von Neumann self-adjointness / resolvent criteria |
| [`DomainDensity.lean`](Papers/arxiv_2312_15775/DomainDensity.lean) | Density of trace-zero Sobolev subspaces on `ℝ`, `ℝ \ {0}`, and `(0, 1)` via smooth compactly supported bump approximations; abstract `2 × 2` dual-bump density criterion |
| [`BoundaryDensity.lean`](Papers/arxiv_2312_15775/BoundaryDensity.lean) | Explicit vanishing-width quadratic boundary bump sequences and density of arbitrary bounded-functional-coupled domains in `H¹(ℝ \ {0})` and `H¹(0, 1)` |

### Section 2: Free & Point-Interaction Momentum Operators on `ℝ`

| Module | Contents |
|:--- |:--- |
| [`FreeMomentum.lean`](Papers/arxiv_2312_15775/FreeMomentum.lean) | Free momentum operator `freeMomentum` (`i d/dx`), Green's kernel `freeGreen`, Young convolution resolvent `(2.1)`–`(2.3)`, Bochner–Plancherel diagonalization, and purely absolutely continuous spectrum `ℝ` |
| [`PointMomentum.lean`](Papers/arxiv_2312_15775/PointMomentum.lean) | Minimal/maximal pair `minMomentum† = maxMomentum` (`(2.4)`), self-adjoint extensions `pointMomentum α` (`D_α`), point Green's kernel `pointGreen`, and full self-adjoint extension classification (Theorem `thm2.1`, `(2.5)`–`(2.8)`) |
| [`PointMomentumEquiv.lean`](Papers/arxiv_2312_15775/PointMomentumEquiv.lean) | Boundary-trace identities `pointW`, `pointE1` (Remark `2.1`), unitary equivalence `pointPhaseUnitary` between `D_α` and `D_0` (Remark `2.2`), and counterexample `printedVarPhase_not_map_pointMomentum_to_freeMomentum` (Formalization note E1) |

### Section 3: Whole-Line Momentum Operators with Nonlocal Potentials

| Module | Contents |
|:--- |:--- |
| [`WholeLineNonlocal.lean`](Papers/arxiv_2312_15775/WholeLineNonlocal.lean) | Two-potential operator `nonlocalMomentum` (`A(v₁, v₂, α)`), Green's formula and density (Definition `def2.1`, Lemma `thm2.2`), domain equality and rank-`≤ 2` / rank-`≤ 4` difference (Theorem `thm2.3`), `singleMomentum` (Remark `rem2.1`), and Hilbert-space rank-two resolvent formula (Remark `3.1`, Formalization note E3) |
| [`WholeLineSingleResolvent.lean`](Papers/arxiv_2312_15775/WholeLineSingleResolvent.lean) | Self-adjointness and Krein resolvent formulas for `singleMomentum v α`: relative to `pointGreen` (Theorem `thm2.4`, `(2.18)`–`(2.20)`) and relative to `freeGreen` under `1 + exp(i α) ≠ 0` (amended Theorem `thm2.5`, `(2.16d)`–`(2.20d)`, Formalization note E2 counterexample) |
| [`WholeLineTwoResolvent.lean`](Papers/arxiv_2312_15775/WholeLineTwoResolvent.lean) | Self-adjointness and Krein resolvent formula for `nonlocalMomentum v₁ v₂ α` (Theorem `thm3.5`, `(3.30d)`–`(3.32d)`), `3 × 3` expansion `twoPotCMatrix` (Remark `(801)`–`(821)`), and counterexample `printedTwoPotCMatrix_counterexample` (Formalization note E4) |

### Section 4: Whole-Line Spectral Analysis & Embedded Eigenvalues

| Module | Contents |
|:--- |:--- |
| [`WholeLineSpectral.lean`](Papers/arxiv_2312_15775/WholeLineSpectral.lean) | Essential and full spectrum `σ_ess = σ = ℝ` (`σ_disc = ∅`), improper-integral eigenvalue criterion and multiplicity `1` (Theorem `4.1`, `(4.1)`–`(4.4)`), Example `4.1`, repaired Example `4.2`, and Formalization note E5 counterexample |
| [`WholeLineExampleAC.lean`](Papers/arxiv_2312_15775/WholeLineExampleAC.lean) | Example `4.3` (`v(x) = 2i sign(x) e^{-|x|}`): point spectrum `{1, -1}` of multiplicity `1`, upper-half-plane Krein determinant `(z² - 1)/(1 - i z)²`, and average-trace checks (Formalization note E6) |
| [`WholeLineExampleACSubspace.lean`](Papers/arxiv_2312_15775/WholeLineExampleACSubspace.lean) | Spectral Lebesgue decomposition for Example `4.3`: pure absolute continuity on `ℝ \ {±1}` via Stieltjes inversion, `singularContinuousSubspace = ⊥`, `purePointSubspace = span {ψ₁, ψ_{-1}}`, `absolutelyContinuousSubspace = (span {ψ₁, ψ_{-1}})ᗮ`, and full AC support `ℝ` |

### Section 5: Finite-Interval Operators & Compact Resolvents

| Module | Contents |
|:--- |:--- |
| [`IntervalAlphaKernel.lean`](Papers/arxiv_2312_15775/IntervalAlphaKernel.lean) | Maximal and boundary-coupled operators `unitMaxOp`, `unitNonlocalOp`, Green's formula (Lemma `5.1`), symmetry and density (Definition `df5.2`, Lemma `5.2`, Remark `rem5.1`), eigenvalues/eigenfunctions and Hilbert–Schmidt resolvent `unitAlphaResolventCLM` for `A_α` (Theorem `2th1`, `(21.1)`–`(21.12)`) |
| [`IntervalAlphaSpectral.lean`](Papers/arxiv_2312_15775/IntervalAlphaSpectral.lean) | Self-adjointness of `A_α`, resolvent characterization, exact spectrum `{-α + 2π n | n ∈ ℤ}`, empty essential spectrum, and compact resolvent (Theorem `2th1`) |
| [`IntervalReduction.lean`](Papers/arxiv_2312_15775/IntervalReduction.lean) | Rank-one kernel decomposition of `g(x, y; z)` over `freeGreen` (Remark `5.2`), domain equality and rank-two reduction `unitDiffOp` (Theorem `2th2`), and symmetrized single-potential operator `unitSingleOp` (Remark `k5`) |
| [`IntervalResolvent.lean`](Papers/arxiv_2312_15775/IntervalResolvent.lean) | Self-adjointness, Krein resolvent formula, compact resolvent, and empty essential spectrum of `unitNonlocalOp v₁ v₂ α` (Theorem `thm5.3`), degenerate `3 × 3` expansion `unitCMatrix` (Remark `k4`), and single-potential resolvent `unitSingleResolventCLM` (Remark lines 1260–1281) |

### Section 6: Finite-Interval Characteristic Function & Eigenvalue Asymptotics

| Module | Contents |
|:--- |:--- |
| [`IntervalCharFun.lean`](Papers/arxiv_2312_15775/IntervalCharFun.lean) | Integral transforms `\tilde v` (`unitCharTilde`) and `\hat v` (`unitCharHat`), `2 × 2` eigenvalue system `(3.8)`–`(3.9)`, characteristic determinant `χ(λ)` (`(3.10)`), main spectral characterization `σ(A(v, 0, α)) = {λ ∈ ℝ | χ(λ) = 0}` (Theorem lines 1348–1357), and Formalization note E7 counterexamples |
| [`IntervalConstPotential.lean`](Papers/arxiv_2312_15775/IntervalConstPotential.lean) | Constant-potential operator `A(V, 0, π)` (`unitConstPiOp V`), spectral characteristic `S(V) ≤ 1`, explicit `χ(λ)` (`(3.11)`–`(3.12)`), isospectrality (including `S(V) = 0` classification), trigonometric equation `F((2/π) λ) = S(V)⁻¹` (`(3.13)`, `(6.15)`), and double zero eigenvalue for resonant `V = 2i` |
| [`IntervalConstAsymptotics.lean`](Papers/arxiv_2312_15775/IntervalConstAsymptotics.lean) | Monotonicity and branch bijections for `tan t / t` (Figure 1 `wykres.png`), full positive/negative eigenvalue classification across `S(V)` regimes, sharp `O(1 / n³)` asymptotics (Theorem `(6.15)`), and Formalization note E8 counterexamples |

## Verification

Build the umbrella module and inspect axioms from the repository root:

```bash
lake build
lake exe axioms --module 'Papers.arxiv_2312_15775'
```
