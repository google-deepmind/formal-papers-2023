# Asymptotic Equivalence of a Subclass of WCLT Non-Degenerate GKSL Generators

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Jorge R. Bolaños-Servín, *"Asymptotic equivalence of a subclass of WCLT non degenerate GKSL generator"*, `arXiv:2305.10514v2` (`https://arxiv.org/abs/2305.10514`).

## Formalization Notes

The notes below record minor mathematical discrepancies identified in the compiled LaTeX source (`main.tex`, `arXiv:2305.10514v2`) during formalization, along with compiling Lean 4 counterexamples on genuine carriers in `Papers/arxiv_2305_10514/ErrataCounterexamples.lean` and the amended statements proved in the main development.

### 1. Proposition 3 (Section 2.3, `main.tex` lines 206–207, Equation (4) `\label{M-circ}`): Number of Kraus Operators for $\mathcal{B}$-Invariant CP Maps

- **Source statement**: Proposition 3 states that if $\Phi : \mathcal{M}_n(\mathbb{C}) \to \mathcal{M}_n(\mathbb{C})$ is completely positive and satisfies $\Phi(\mathcal{B}_l) \subseteq \mathcal{B}_l$ for all $l = 0, 1, \dots, n - 1$, then there exists a Kraus representation $\Phi(x) = \sum_{l=0}^{n-1} L_l^* x L_l$ indexed by $l \in \{0, \dots, n - 1\}$ in which each $L_l$ has the form $J^m M_{m_l}$ or $J^{*m} M_{m_l}$.
- **Note**: In general, a $\mathcal{B}$-invariant completely positive map on $\mathcal{M}_n(\mathbb{C})$ has Choi rank up to $n^2$ and requires up to $n$ Kraus operators $J^m M_{m, r}$ per cyclic diagonal $m \in \{0, \dots, n - 1\}$ (i.e., $n^2$ Kraus operators in total, indexed by $(m, r) \in \mathrm{Fin}\, n \times \mathrm{Fin}\, n$), rather than one Kraus operator per cyclic diagonal.
- **Counterexample**: For $n = 2$, the normalized depolarizing channel $\Phi(x) = \frac{1}{2}\mathrm{tr}(x) I_2$ is completely positive (`Matrix.IsCompletelyPositive`) and leaves $\mathcal{B}_0$ and $\mathcal{B}_1$ invariant, yet has Choi rank $4 > 2$ and admits no $2$-term Kraus representation $\Phi(x) = \sum_{l=0}^1 L_l^* x L_l$ (`exists_cp_cyclicDiagInvariant_not_cyclicShift_kraus` in `ErrataCounterexamples.lean`).
- **Formalized statement**: `exists_kraus_cyclicLeftShift_mul_diagonal` in `Papers/arxiv_2305_10514/CPToeplitzCirculant.lean` establishes the exact $n \times n$ Kraus decomposition $\Phi(x) = \sum_{m=0}^{n-1} \sum_{r=0}^{n-1} (J^m M_{m, r})^* x (J^m M_{m, r})$ with diagonal matrices $M_{m, r}$.

### 2. Lemma 17(1) (Section 5, `main.tex` line 507): Non-Strict vs. Strict Inequality Under $\Gamma_m^\pm \ge 0$

- **Source statement**: Lemma 17(1) states $\frac{s(k) + s(k + j)}{2} < s$ for any $j = 1, \dots, n - 1$ and $k = 0, 1, \dots, n - 1 - j$.
- **Note**: Under the paper's standing assumption $\Gamma_m^\pm \ge 0$ (`main.tex` lines 474 and 568), the omitted boundary term $\Gamma_{n-1}^+$ in $s(k + j)$ may vanish even when $s > 0$, so only the non-strict inequality $\frac{s(k) + s(k + j)}{2} \le s$ holds in general (strict inequality $<$ holds when $\Gamma_m^+ > 0$ for $1 \le m \le n - 1$).
- **Counterexample**: Taking $n = 3$, $\Gamma_1^- = 1$, $\Gamma_2^- = 0$, $\Gamma_1^+ = \Gamma_2^+ = 0$, $j = 1$, and $k = 1$ gives $\Gamma_m^\pm \ge 0$, $s = 1 > 0$, $s(1) = 1$, and $s(2) = 1$, so $\frac{s(1) + s(2)}{2} = 1 = s$ (`not_lemma17_part1_strict_of_nonneg` in `ErrataCounterexamples.lean`).
- **Formalized statement**: `wcltRatePartialSum_avg_le` in `Papers/arxiv_2305_10514/WCLTGenerators.lean` proves $\frac{s(k) + s(k + j)}{2} \le s$ under $\Gamma_m^\pm \ge 0$ (which suffices for both Theorem 18(3) and Theorem 20), and `wcltRatePartialSum_avg_lt` proves the strict inequality $<$ under $\Gamma_m^+ > 0$.

### 3. Lemma 17(2) (Section 5, `main.tex` line 508): Missing Factor $\frac{1}{2}$

- **Source statement**: Lemma 17(2) states
  $$\sum_{j=1}^{n-1} \sum_{k=0}^{n-1-j} \left(s - \frac{s(k) + s(k+j)}{2}\right) = (n - 1) \sum_{m=1}^{n-1} m (\Gamma_m^+ + \Gamma_m^-).$$
- **Note**: Symmetrizing the triangular sum $\sum_{0 \le k < k + j \le n - 1}$ over all ordered pairs $(a, b) \in \{0, \dots, n - 1\}^2$ with $a \ne b$ divides by $2$, yielding $\frac{n - 1}{2} \sum_{m=1}^{n-1} m (\Gamma_m^+ + \Gamma_m^-)$ rather than $(n - 1) \sum_{m=1}^{n-1} m (\Gamma_m^+ + \Gamma_m^-)$.
- **Counterexample**: Taking $n = 2$, $\Gamma_1^+ = 1$, and $\Gamma_1^- = 0$ gives $s = 1$, $s(0) = 1$, $s(1) = 0$, so the left-hand side is $1 - \frac{1 + 0}{2} = \frac{1}{2}$, whereas $(2 - 1) \cdot 1 \cdot (1 + 0) = 1 \ne \frac{1}{2}$ (`not_lemma17_part2_unscaled` in `ErrataCounterexamples.lean`).
- **Formalized statement**: `sum_wcltRateSum_sub_avg` in `Papers/arxiv_2305_10514/WCLTGenerators.lean` proves the exact identity with factor $\frac{n - 1}{2}$, which still suffices for Theorem 20.

### 4. Theorem 18(3) (Section 5, `main.tex` line 531): Imaginary Hamiltonian Contribution in $\|\Psi\|_{\mathrm{op}}$

- **Source statement**: Theorem 18(3) states $\|\Psi\| \le s$, where $\Psi(x) = G^* x + x G$ and $s = \sum_{m=1}^{n-1} (\Gamma_m^+ + \Gamma_m^-)$.
- **Note**: By Theorem 18(1), the off-diagonal blocks $G_l$ ($l \ne 0$) have diagonal entries $-\bigl(\frac{s(k) + s(k + |l|)}{2} + \mathrm{i} \frac{l}{|l|} (\tilde{s}(k) - \tilde{s}(k + |l|))\bigr)$, whose modulus depends on both the real decay rates $\Gamma_m^\pm$ and the real frequency shifts $\zeta_m^\pm$. Even when all active decay rates are strictly positive ($\Gamma_m^\pm > 0$), a nonzero Lamb-shift difference $\tilde{s}(k) - \tilde{s}(k + |l|)$ can make $\|\Psi\|_{\mathrm{op}}$ strictly exceed $s$.
- **Counterexample**: Taking $n = 2$, $\Gamma_1^+ = \Gamma_1^- = 1 > 0$, $\zeta_1^+ = 2$, and $\zeta_1^- = 0$ yields strictly positive dissipation ($\Phi \ne 0$) with $s = 2$, while $(G_1)_{0,0} = -(1 + 2\mathrm{i})$, so $\|\Psi\|_{\mathrm{op}} \ge \sqrt{5} > 2 = s$ (`not_theorem18_part3_without_imag` in `ErrataCounterexamples.lean`).
- **Formalized statement**: `wcltNonDissipativeOp_l2OpNorm_le` in `Papers/arxiv_2305_10514/WCLTGenerators.lean` establishes the bound $\|\Psi\|_{\mathrm{op}} \le \sqrt{s^2 + \tilde{s}_{\mathrm{abs}}^2}$ where $\tilde{s}_{\mathrm{abs}} = \sum_{m=1}^{n-1} (|\zeta_m^+| + |\zeta_m^-|)$ (and `wcltNonDissipativeOp_l2OpNorm_le_of_freq_zero` recovers $\|\Psi\|_{\mathrm{op}} \le s$ when $\zeta_m^\pm = 0$), which preserves the uniform operator-norm bound in Theorem 20.

## Source & Attribution

- **Title**: *Asymptotic equivalence of a subclass of WCLT non degenerate GKSL generator*
- **Author(s)**: Jorge R. Bolaños-Servín
- **Copyright**: Copyright © 2023 Jorge R. Bolaños-Servín (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.10514 (`arXiv:2305.10514v2`); arXiv math-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All formalizable results in Sections 1–6 of `arXiv:2305.10514v2` are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2305_10514`:

1. **Asymptotic Equivalence & Gray's Theory (Section 2)**: Hilbert–Schmidt and normalized Hilbert–Schmidt norms, asymptotic equivalence (Definition 1, `AsymptoticallyEquivalent`), Gray's eigenvalue moment and polynomial distribution theorem (Theorem 2 / `\label{gray-theo}` and Eq. (1) / `\label{Hoff}`), Gray's circulant approximation $T_0^{(n)} \sim C^{(n)}$ for $\ell^1(\mathbb{Z})$ symbols (Eqs. (2) & (9) / `\label{gray}`), and block/principal-submatrix strong-norm bounds (Lemmas 12–13).
2. **Diagonal & Cyclic-Diagonal Vectorizations and CP Superoperators (Sections 2.3–2.5 & 3)**: Orthogonal decompositions $M_n(\mathbb{C}) = \bigoplus_{l=-(n-1)}^{n-1} \mathcal{V}_l = \bigoplus_{j=0}^{n-1} \mathcal{B}_j$ (Eq. (3) / `\label{1Rdecomp}`), unitary vectorization isomorphisms $v$ and $b$, Kraus representations and complete positivity (`Matrix.IsCompletelyPositive`) of CP Toeplitz ($\Phi$) and CP circulant ($\tilde{\Phi}$) superoperators (Proposition 3 and Definition 4 / `\label{def}`), block-diagonal representations $[\tilde{\Phi}]_b = I_n \otimes C^{(n)}$ (Proposition 7 / `\label{iso-C}`) and $[\Phi]_v = \overline{\bigoplus}_l T_{|l|}^{(n)}$ (Lemma 8 & Theorem 9 / `\label{iso-T}`), and characteristic polynomial factorization and explicit eigenvalues/eigenvectors (Corollary 11(a)–(b) / `\label{block-spectrum}`).
3. **Asymptotic Equivalence of CP Toeplitz and CP Circulant Maps (Section 4)**: Cyclic-diagonal block decomposition of $\Phi^{(n)} - \tilde{\Phi}^{(n)}$ (Eq. (11) / `\label{dif-phi}`), exact Hilbert–Schmidt difference formulas and $\frac{1}{n^2}\sum_{j=1}^{n-1} |(T_{-j}^{(n)} \oplus T_{n-j}^{(n)}) - C^{(n)}|^2 \to 0$ (Lemma 14(1)–(3) / `\label{suma-HS}` and Eq. (12) / `\label{cp-lim}`), and $\Phi^{(n)} \sim \tilde{\Phi}^{(n)}$ for $t \in \ell^1(\mathbb{Z})$ (Theorem 15 / `\label{AE-CP}`).
4. **Non-Degenerate Harmonic Oscillator WCLT Generators & Asymptotic Equivalence (Sections 2.3 & 5–6)**: Toeplitz and circulant QMS generator predicates (Definition 5 / `\label{GKSL-def}`), derivation of the harmonic oscillator Bohr-frequency jump operators $D_m = S^m$ (Eq. (15) / `\label{WCLT}`), GKSL structure of $\mathcal{L}_T^{(n)}$ and $\mathcal{L}_C^{(n)}$ (bridged to `Matrix.gklsGenerator` and `Matrix.IsQDSGenerator`), partial sum identities (Definition 16 and Lemma 17(1)–(3) / `\label{aux}`), block-diagonal representations of $\Psi$ and $\mathcal{L}_T^{(n)}$ (Theorems 18–19 / `\label{WCLT-iso}` and Eq. (16) / `\label{G-theo}`), asymptotic equivalence $\mathcal{L}_T^{(n)} \sim \mathcal{L}_C^{(n)}$ for $\Gamma, \zeta \in \ell^1(\mathbb{Z})$ with $\Gamma_m \ge 0$ (Theorem 20 / `\label{AE-WCLT}`), and the spectral distribution corollaries referenced in the Introduction.

Four minor statement discrepancies in `arXiv:2305.10514v2` (Proposition 3 Kraus rank, Lemma 17(1) non-strict vs. strict inequality under $\Gamma_m^\pm \ge 0$, Lemma 17(2) scalar factor $\frac{1}{2}$, and Theorem 18(3) imaginary Hamiltonian norm term) are documented in `## Formalization Notes`, accompanied by compiling counterexamples on genuine carriers and sharp amended theorems.

## Module Structure

| Module | Paper Section | Key Declarations |
|:--- |:--- |:--- |
| `Papers/arxiv_2305_10514/Defs.lean` | Section 2.1, 2.3, 2.4 | `hsInner`, `hsNorm`, `normHsNorm`, `AsymptoticallyEquivalent` (Def 1), `leftShift`, `cyclicLeftShift`, `diagSubspace`, `cyclicDiagSubspace`, `diagSuperopMatrix`, `cyclicSuperopMatrix` |
| `Papers/arxiv_2305_10514/AsymptoticGray.lean` | Section 2.1–2.2, 4 | `tendsto_eigenvalue_moment_of_asymptoticallyEquivalent`, `tendsto_eigenvalue_moment_iff_of_asymptoticallyEquivalent` (Thm 2), `tendsto_eigenvalue_poly_avg_of_asymptoticallyEquivalent` (Eq. (1) / `Hoff`), `asymptoticallyEquivalent_toeplitz_grayCirculant`, `l2OpNorm_blockDiagonal'` (Lem 12), `l2OpNorm_finBlockDiag_toeplitzSubmatrix_le` (Lem 13) |
| `Papers/arxiv_2305_10514/CPToeplitzCirculant.lean` | Section 2.3, 2.5, 3, 4 | `exists_kraus_cyclicLeftShift_mul_diagonal` (Prop 3 repaired), `cpToeplitzOp`, `cpCirculantOp` (Def 4), `cyclicSuperopMatrix_cpCirculantOp` (Prop 7), `diagSuperopMatrix_cpToeplitzOp` (Lem 8 & Thm 9), `charpoly_cpToeplitzOp`, `roots_charpoly_cpToeplitzOp_eq_iUnion` (Cor 11(a)), `cpToeplitzOp_eigenvector_t0`, `cpToeplitzOp_eigenvector_t0_swap`, `cpToeplitzOp_eigenvector_pm`, `cpToeplitzOp_eigenvector_pm_swap`, `exists_eigenvector_cpToeplitzOp_pm` (Cor 11(b)), `cyclicSuperopMatrix_cpToeplitzOp_sub_cpCirculantOp` (Eq. (11)) |
| `Papers/arxiv_2305_10514/CPAsymptoticEquivalence.lean` | Section 4 | `hsNorm_cpToeplitzCyclicBlock_sub_sq` (Lem 14(1)), `sum_hsNorm_cpToeplitzCyclicBlock_sub_sq` (Lem 14(2)), `tendsto_sum_hsNorm_cpToeplitzCyclicBlock_sub_sq` (Lem 14(3)), `asymptoticallyEquivalent_cpToeplitzOp_cpCirculantOp` (Thm 15) |
| `Papers/arxiv_2305_10514/WCLTGenerators.lean` | Section 2.3, 5 | `IsToeplitzQMSGenerator`, `IsCirculantQMSGenerator` (Def 5), `wcltJumpOp_eq_leftShift_pow`, `wcltGenerator`, `isQDSGenerator_wcltGenerator_dual`, `isToeplitzQMSGenerator_wcltGenerator`, `wcltRatePartialSum_avg_le`, `wcltRatePartialSum_avg_lt` (Lem 17(1)), `sum_wcltRateSum_sub_avg` (Lem 17(2) repaired), `sum_wcltRateTail` (Lem 17(3)), `diagSuperopMatrix_wcltNonDissipativeOp`, `cyclicSuperopMatrix_wcltNonDissipativeOp` (Thm 18(1)–(2)), `wcltNonDissipativeOp_l2OpNorm_le` (Thm 18(3) repaired), `diagSuperopMatrix_wcltGenerator`, `cyclicSuperopMatrix_wcltGenerator` (Thm 19) |
| `Papers/arxiv_2305_10514/WCLTAsymptoticEquivalence.lean` | Section 1, 6 | `circulantQMSGenerator`, `isQDSGenerator_circulantQMSGenerator`, `isCirculantQMSGenerator_circulantQMSGenerator`, `asymptoticallyEquivalent_wcltGenerator_circulantQMSGenerator` (Thm 20), `tendsto_eigenvalue_moment_cpToeplitzOp_cpCirculantOp`, `tendsto_eigenvalue_moment_wcltGenerator_circulantQMSGenerator` |
| `Papers/arxiv_2305_10514/ErrataCounterexamples.lean` | Sections 2.3, 5, 6 | `exists_cp_cyclicDiagInvariant_not_cyclicShift_kraus`, `not_lemma17_part1_strict_of_nonneg`, `not_lemma17_part2_unscaled`, `not_theorem18_part3_without_imag`, `exists_nondegenerate_wclt_asymptoticallyEquivalent_witness` |
| `Papers/arxiv_2305_10514/` | All | Root module re-exporting all submodules |
