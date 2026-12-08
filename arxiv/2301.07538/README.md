# Computing the Coefficients for Non-Periodic Highly Oscillatory Orthonormal Functions (`arXiv:2301.07538v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Computing the Coefficients for Non-Periodic Highly Oscillatory Orthonormal Functions*
- **Author(s)**: Rockford Sison (Department of Mathematics, University of Cincinnati)
- **Source**: https://arxiv.org/abs/2301.07538 (`arXiv:2301.07538v1`, submitted 2023-01-18)
- **Copyright**: Copyright © 2023 Rockford Sison, retained under CC BY 4.0.
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — https://creativecommons.org/licenses/by/4.0/ (legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: The source preprint is provided "as is", without warranties or conditions of any kind, as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules in `Papers/arxiv-2301.07538/` and `Papers/arxiv_2301_07538/`, together with `README.md`, are an AI-generated mathematical formalization adapted from `arXiv:2301.07538v1`. No endorsement by or affiliation with the original author or copyright holder is implied.

## Mathematical Scope

This directory formalizes all compiled mathematical definitions, identities, recurrences, asymptotic
limits, and spectral differentiation matrices of `arXiv:2301.07538v1` strictly inside
`namespace Papers.arxiv_2301_07538`, with zero `sorry`s and zero external axiomatic assumptions
or open-conjecture hypotheses:

1. **Frequency-shift reduction and paired three-term recurrence (Section 2)**:
   - Reduction of $f(x)\sin(\omega x) + g(x)\cos(\omega x)$ with $\omega = 2\pi k + \varepsilon$
     ($|\varepsilon| \le \pi$, and $|\varepsilon| < \pi$ away from odd multiples of $\pi$, with
     sharpness at $\omega = \pi$) to resonant integer-multiple frequency $2\pi k$ via smooth
     trigonometric addition-formula envelopes (`Papers.arxiv_2301_07538.oscShift_eq`,
     `Papers.arxiv_2301_07538.exists_int_shift_abs_le_pi`,
     `Papers.arxiv_2301_07538.exists_int_shift_abs_lt_pi`).
   - Exact linear independence of $\{x^k \cos(\omega x), x^k \sin(\omega x)\}_{k=0}^N$ on $[-1, 1]$
     for every nonzero frequency $\omega \neq 0$
     (`Papers.arxiv_2301_07538.oscPolyTrig_eq_zero_on_Icc_iff`), isometric embedding
     `Papers.arxiv_2301_07538.oscTrigSpanToOscL2` into the canonical $L^2([-1, 1])$ Hilbert
     space `Papers.arxiv_2301_07538.oscL2`, and dimension
     $\dim_{\mathbb{R}} \mathrm{span}\{x^k \sin(\omega x), x^k \cos(\omega x)\}_{k=0}^N = 2(N + 1)$
     (`Papers.arxiv_2301_07538.finrank_oscTrigSpan`).
   - The paired three-term recurrence
     `(Papers.arxiv_2301_07538.oscBasisP, Papers.arxiv_2301_07538.oscBasisQ)` (Theorem 2.1,
     `osc_int.tex:159-170`), monic degree-$k$ polynomial envelope structure ensuring strictly
     positive $L^2([-1, 1])$ norms $\langle p_k, p_k \rangle > 0$ and $\langle q_k, q_k \rangle > 0$
     for every $\omega \neq 0$ and $k \in \mathbb{N}$, alternating even/odd parity, explicit
     `Module.Basis` `Papers.arxiv_2301_07538.oscPairedBasis` and its $L^2([-1, 1])$ span
     (`Papers.arxiv_2301_07538.range_oscTrigSpanToOscL2_eq_span_oscPairedBasis`), pairwise and
     mutual orthogonality at resonant frequencies $\sin \omega = 0$ (in particular $\omega = 2\pi m$,
     $m \in \mathbb{Z} \setminus \{0\}$, packaged in
     `Papers.arxiv_2301_07538.oscPairedBasis_orthogonal_of_two_pi_mul_int` and witnessed in
     `Papers.arxiv_2301_07538.oscPairedBasis_orthonormal_two_pi_mul_int_witness`), normalized
     orthonormal families `(Papers.arxiv_2301_07538.oscOrthonormalP,
     Papers.arxiv_2301_07538.oscOrthonormalQ)` certified via Mathlib's `Orthonormal ℝ` in
     `oscL2` (`Papers.arxiv_2301_07538.orthonormal_oscOrthonormalP`,
     `Papers.arxiv_2301_07538.orthonormal_oscOrthonormalQ`), and non-resonant sharpness at
     $\omega = 1$.
2. **Legendre-trigonometric moment matrices and skew-diagonal recursion (Section 3)**:
   - Convergence as $\omega \to +\infty$ of the monomial-cosine Gram matrix
     $H^\omega_{i,j} = \langle x^i \cos(\omega x), x^j \cos(\omega x) \rangle$ to
     $\frac{1}{2}\int_{-1}^1 x^{i+j}\,dx = \frac{1 + (-1)^{i+j}}{2(i + j + 1)}$
     (`Papers.arxiv_2301_07538.tendsto_monomialCosGram_atTop`,
     `Papers.arxiv_2301_07538.half_integral_pow_neg_one_one_parity`), matching the canonical
     Hilbert matrix `Matrix.hilbertMatrix` on even-sum indices and `0` on odd-sum indices
     (`Papers.arxiv_2301_07538.tendsto_monomialCosGram_even_eq_hilbertMatrix`,
     `Papers.arxiv_2301_07538.tendsto_monomialCosGram_odd_eq_zero`), plus asymptotic orthogonality
     of $\{P_k(x)\cos(\omega x), P_k(x)\sin(\omega x)\}$.
   - Symmetry, diagonal form of `M1` (`Papers.arxiv_2301_07538.oscMatrixM1_eq_diagonal`),
     algebraic reductions, and coupled skew-diagonal recurrence of the six Legendre moment matrices
     `M1`–`M6` (`Papers.arxiv_2301_07538.oscMatrixM1`–`Papers.arxiv_2301_07538.oscMatrixM6`),
     together with the symmetric constructive skew-diagonal evaluator
     `Papers.arxiv_2301_07538.skewDiagM5M6` proved equal to `(M5, M6)` for all $\omega \neq 0$
     (`Papers.arxiv_2301_07538.skewDiagM5M6_eq`, `Papers.arxiv_2301_07538.skewDiagM5M6_symm`).
   - The rectangular $(N + 1) \times (M + 1)$ bilinear inner-product formula
     $\langle f, g \rangle = a^T M2\, d + a^T M3\, c + b^T M2\, c + b^T M4\, d$
     (`Papers.arxiv_2301_07538.oscInner_oscLegendreSeries` and end-to-end
     `Papers.arxiv_2301_07538.oscInner_oscLegendreSeries_eq_skewDiag`), its direct specialization
     computing the recurrence inner products of `(oscBasisP, oscBasisQ)`, and quantitative row-sum
     and non-amplifying perturbation bounds for the skew-diagonal recursion when
     $N(N + 1) < 2|\omega|$ (`Papers.arxiv_2301_07538.skewDiag_perturbation_bound`,
     `Papers.arxiv_2301_07538.skewDiag_perturbation_bound_witness`,
     `Papers.arxiv_2301_07538.skewDiag_perturbation_bound_witness_general`).
3. **Block-triangular derivative matrix and orthogonal-basis conjugation (Section 4)**:
   - Unique Legendre-trigonometric expansion and pointwise derivative formulas for $p_k$ and $q_k$.
   - The explicit $2(N + 1) \times 2(N + 1)$ block upper-triangular derivative matrix $\mathbf{D}$
     (`Papers.arxiv_2301_07538.oscDerivMatrix`) with $2 \times 2$ diagonal blocks
     $\omega \mathbf{I}_2$, superdiagonal blocks $(2r + 1)\mathbf{I}_1$ for odd $c - r > 0$,
     determinant $\omega^{2(N+1)}$, and coordinate differentiation identity $\mathbf{D}\vec{f} = \vec{g}$
     in `Papers.arxiv_2301_07538.legendreTrigBasis`.
   - Scalar upper-triangularity and positive determinant of the change-of-basis matrix $\mathbf{B}$
     (`Papers.arxiv_2301_07538.oscBasisChangeMatrix`), similarity conjugation
     $\mathbf{B}^{-1}\mathbf{D}\mathbf{B}$ (`Papers.arxiv_2301_07538.oscOrthDerivMatrix`) and
     its orthonormal rescaling `Papers.arxiv_2301_07538.oscOrthonormalDerivMatrix` (certified in
     `oscL2` via `Papers.arxiv_2301_07538.orthonormal_oscOrthonormalBasis`), and concrete witnesses
     at $\omega = 6\pi$, $N = 3$
     (`Papers.arxiv_2301_07538.oscOrthDerivMatrix_six_pi_three_joint_witness`) and $\omega = 2\pi$,
     $N = 2$ (`Papers.arxiv_2301_07538.oscOrthDerivMatrix_subblock_two_zero_witness`).

Section 5 (*Future Directions*) consists of qualitative outlook remarks on multi-frequency and
singular-basis extensions and contains no formal theorem statements.

## Formalization Notes

All notes below refer to the compiled LaTeX source `osc_int.tex` of Rockford Sison,
*"Computing the Coefficients for Non-Periodic Highly Oscillatory Orthonormal Functions"*,
`arXiv:2301.07538v1` (submitted 2023-01-18), under the paper's standing resonant frequency
convention $\omega = 2\pi k$ ($k \in \mathbb{Z} \setminus \{0\}$).

1. **Frequency-shift remainder inequality (Section 2, `osc_int.tex:148`)**:
   Line 148 writes $\omega = 2\pi k + \varepsilon$ with $|\varepsilon| < \pi$. At odd multiples
   of $\pi$ (such as $\omega = \pi$), every integer $k$ yields $|\omega - 2\pi k| \ge \pi$, so
   general $\omega \in \mathbb{R}$ admits $|\varepsilon| \le \pi$
   (`Papers.arxiv_2301_07538.exists_int_shift_abs_le_pi`, sharp at $\omega = \pi$ by
   `Papers.arxiv_2301_07538.not_exists_int_shift_abs_lt_pi_pi`), while strict inequality
   $|\varepsilon| < \pi$ holds whenever $\omega \notin (2\mathbb{Z} + 1)\pi$
   (`Papers.arxiv_2301_07538.exists_int_shift_abs_lt_pi`).

2. **Monomial-cosine Gram limit on $[-1, 1]$ vs. $[0, 1]$ (Section 3, `osc_int.tex:190`)**:
   Line 190 remarks that $H^\omega_{i,j} = \int_{-1}^1 x^{i+j} \cos^2(\omega x)\,dx$ converges to
   "the coefficients of the infamously ill-conditioned Hilbert matrix divided by two" as
   $\omega \to +\infty$. Because the integration domain here is $[-1, 1]$ rather than $[0, 1]$,
   $\frac{1}{2} \int_{-1}^1 x^{i+j}\,dx$ equals $\frac{1}{i + j + 1}$ when $i + j$ is even (matching
   the canonical Hilbert matrix `Matrix.hilbertMatrix ℝ N i j`, proved in
   `Papers.arxiv_2301_07538.tendsto_monomialCosGram_even_eq_hilbertMatrix`, without an extra
   factor of $1/2$ as witnessed by
   `Papers.arxiv_2301_07538.monomialCosGram_limit_zero_zero_ne_half_hilbertMatrix` at $(0, 0)$)
   and $0$ when $i + j$ is odd (`Papers.arxiv_2301_07538.tendsto_monomialCosGram_odd_eq_zero`).

3. **Duplicated $\frac{1}{4\omega}$ factor in Section 3, Equations (3.5) and (3.9)–(3.10) (`osc_int.tex:206, 211–212`)**:
   - **Discrepancy**: In passing from Eq. (3.8) (line 210) to Eq. (3.10) (line 212), the prefactor
     $-\frac{1}{4\omega}$ is factored outside the second summation while $\frac{1}{4\omega}$ is
     simultaneously retained inside the summand, yielding combined factor $-\frac{1}{16\omega^2}$
     instead of $-\frac{1}{4\omega}$ on the second sum. In addition, the integration-by-parts
     boundary term in Eq. (3.5) (line 206) writes denominator $2\omega$ rather than $4\omega$ after
     multiplying $\frac{\sin(2\omega x)}{2\omega}$ by $\frac{1}{2}$ (which vanishes under the
     standing condition $\omega = 2\pi m$). Notably, the matrix recurrence stated immediately
     afterwards on lines 231–236 ($M3_{j,k} = \frac{1}{2}M1_{j,k} + \frac{1}{2}M5_{j,k}$ with
     $-\frac{1}{2\omega}$ on both sums in $M5_{j,k}$) uses the unduplicated factor.
   - **Counterexamples**: At $\omega = 2\pi$ ($m = 1$) and $k = j = 1$,
     $\langle P_1(x), P_0(x)\sin(4\pi x) \rangle = -\frac{1}{2\pi} \neq 0$, so the literal RHS of
     Eqs. (3.9)–(3.10) differs from $\langle P_1(x)\cos(2\pi x), P_1(x)\cos(2\pi x) \rangle$ by
     $\frac{1}{16\pi^2}(1 - \frac{1}{8\pi}) > 0$, formalized in
     `Papers.arxiv_2301_07538.oscInner_legendre_cos_ne_paper_eq_3_10` and the standing-hypothesis
     witness `Papers.arxiv_2301_07538.oscInner_legendre_cos_eq_3_10_disproof_witness`
     (`Papers/arxiv-2301.07538/MomentMatrices.lean`).
   - **Repaired statement**: Both summations carry the single factor $-\frac{1}{4\omega}$ (with
     boundary term $\frac{(1 + (-1)^{k+j})\sin(2\omega)}{4\omega}$ for general $\omega \neq 0$,
     vanishing when $\omega = 2\pi m$), proved in `Papers.arxiv_2301_07538.oscM3_eq_sum_oscM6`
     and `Papers.arxiv_2301_07538.oscM3_eq_sum_oscM6_of_two_pi_mul_int`.

4. **Basis label and coordinate-transpose conventions for $\mathbf{D}$ in Section 4 (`osc_int.tex:275, 277, 300–310`)**:
   - **Discrepancies**:
     1. Line 310 describes the explicit matrix $\mathbf{D}$ in Eq. (4.5) — with $2 \times 2$
        diagonal blocks $\omega \mathbf{I}_2$ and superdiagonal blocks $(2r + 1)\mathbf{I}_1$ for odd
        $c - r > 0$ — as the derivative matrix in the monomial-trigonometric basis
        $\{\cos(\omega x), \sin(\omega x), \dots, x^N\cos(\omega x), x^N\sin(\omega x)\}$. Because the
        weights $2r + 1$ come from $P_c'(x) = \sum_{r < c,\, c - r\text{ odd}} (2r + 1) P_r(x)$,
        $\mathbf{D}$ is the coordinate derivative matrix in the **Legendre-trigonometric basis**
        introduced on line 273.
     2. Eq. (4.3) (line 275) writes $\vec{b}' = \mathbf{D}\vec{b}$ on the basis vector, whereas
        lines 313–315 write $\mathbf{D}\vec{f} = \vec{g}$ on coordinate vectors. Under left
        multiplication by $\mathbf{D}$ from Eq. (4.5), coordinate column vectors satisfy
        $\vec{g} = \mathbf{D}\vec{f}$, while the column vector $\vec{\Phi}(x)$ of
        Legendre-trigonometric basis functions satisfies $\vec{\Phi}'(x) = \mathbf{D}^T \vec{\Phi}(x)$.
     3. Line 277 describes $\mathbf{D}$ as triangular; because each diagonal $2 \times 2$ block
        $\omega \mathbf{I}_2 = \bigl(\begin{smallmatrix} 0 & \omega \\ -\omega & 0 \end{smallmatrix}\bigr)$
        has subdiagonal entry $-\omega$, $\mathbf{D}$ is $2 \times 2$-block upper-triangular rather
        than scalar upper-triangular for $\omega \neq 0$.
   - **Counterexamples (`Papers/arxiv-2301.07538/DerivativeMatrix.lean`)**:
     - For every $\omega \neq 0$, the matrix of `oscDerivEndo ω 2` in `monomialTrigBasis hω 2`
       has $(2, 4)$ entry $2$ whereas `oscDerivMatrix ω 2` has $(2, 4)$ entry $3$
       (`Papers.arxiv_2301_07538.toMatrix_monomialTrigBasis_oscDerivEndo_ne_oscDerivMatrix_forall`),
       and at $\omega = 2\pi$, $N = 2$, $x = 1/2$, applying $\mathbf{D}$ to the monomial-basis
       coordinate vector $e_4$ of $x^2 \cos(2\pi x)$ gives $-3/2 \neq -1$
       (`Papers.arxiv_2301_07538.oscDerivMatrix_ne_monomialTrigBasis_deriv`,
       `Papers.arxiv_2301_07538.toMatrix_monomialTrigBasis_oscDerivEndo_ne_oscDerivMatrix`).
     - At $\omega = 2\pi$, $N = 2$, $x = 0$, the second entry of $\mathbf{D}\vec{\Phi}(0)$ is
       $-2\pi \neq 2\pi = \frac{d}{dx}\sin(2\pi x)\big|_{x=0}$
       (`Papers.arxiv_2301_07538.oscDerivMatrix_mulVec_basis_ne_deriv_at_zero`), and the $(1, 0)$
       entry of `oscDerivMatrix (2 * π) 2` is $-2\pi \neq 0$
       (`Papers.arxiv_2301_07538.oscDerivMatrix_not_upperTriangular`).
   - **Repaired statements**: `Papers.arxiv_2301_07538.oscDerivMatrix` represents differentiation
     on coordinate vectors in `Papers.arxiv_2301_07538.legendreTrigBasis`
     (`Papers.arxiv_2301_07538.hasDerivAt_sum_legendreTrigFun`,
     `Papers.arxiv_2301_07538.toMatrix_legendreTrigBasis_oscDerivEndo`), acts by $\mathbf{D}^T$ on
     the basis column vector (`Papers.arxiv_2301_07538.deriv_legendreTrigFun_eq_transpose_mulVec`),
     is $2 \times 2$-block upper-triangular (`Papers.arxiv_2301_07538.oscDerivMatrix_blockTriangular`),
     and conjugates via the scalar upper-triangular change-of-basis matrix $\mathbf{B}$ to
     $\mathbf{B}^{-1}\mathbf{D}\mathbf{B}$ in `oscPairedBasis`
     (`Papers.arxiv_2301_07538.toMatrix_oscPairedBasis_oscDerivEndo`,
     `Papers.arxiv_2301_07538.hasDerivAt_sum_oscPairedFun` in
     `Papers/arxiv-2301.07538/OrthogonalDerivative.lean`).

## Section-to-Module Mapping

All declarations below live in `namespace Papers.arxiv_2301_07538`.

| Paper Section (`osc_int.tex`) | Lean Module | Key Declarations |
| :--- | :--- | :--- |
| §2 Preliminaries & Legendre derivative sum (lines 144–160) | `Papers/arxiv-2301.07538/PolyTrig.lean` | `oscInner`, `oscL2`, `oscTrigSpanToOscL2`, `oscShift_eq`, `exists_int_shift_abs_le_pi`, `exists_int_shift_abs_lt_pi`, `oscPolyTrig`, `oscTrigSpan`, `legendreTrigBasis`, `monomialTrigBasis`, `derivative_legendre_eq_sum` |
| §2 Paired three-term recurrence & basis (lines 159–186) | `Papers/arxiv-2301.07538/Basis.lean` | `oscBasisP`, `oscBasisQ`, `oscPoly_monic_degree`, `oscInner_oscBasisP_self_pos`, `oscBasisPQ_parity`, `oscPairedBasis`, `range_oscTrigSpanToOscL2_eq_span_oscPairedBasis` |
| §2 Resonant orthogonality & normalization (lines 159–186, 251) | `Papers/arxiv-2301.07538/Orthogonality.lean` | `oscInner_oscBasisP_eq_zero`, `oscInner_oscBasisQ_eq_zero`, `oscInner_oscBasisP_oscBasisQ`, `oscPairedBasis_orthogonal_of_two_pi_mul_int`, `oscOrthonormalP`, `oscOrthonormalQ`, `orthonormal_oscOrthonormalP`, `orthonormal_oscOrthonormalQ` |
| §3 Asymptotics, moment matrices `M1`–`M6` & skew-diagonal recursion (lines 188–240) | `Papers/arxiv-2301.07538/MomentMatrices.lean` | `monomialCosGram`, `monomialCosGramMatrix`, `tendsto_monomialCosGram_even_eq_hilbertMatrix`, `oscMatrixM1`–`oscMatrixM6`, `oscMatrixM1_eq_diagonal`, `oscM5_eq`, `oscM6_eq`, `skewDiagM5M6_eq`, `skewDiagM5M6_symm`, `oscM3_eq_sum_oscM6`, `oscInner_legendre_cos_ne_paper_eq_3_10` |
| §3 Bilinear inner product & stability bounds (lines 239–260) | `Papers/arxiv-2301.07538/Coefficients.lean` | `oscLegendreSeries`, `oscInner_oscLegendreSeries`, `oscInner_oscLegendreSeries_eq_skewDiag`, `oscBasisP_recurrence_inner_eq`, `oscBasisQ_recurrence_inner_eq`, `skewDiag_perturbation_bound`, `skewDiag_perturbation_bound_witness_general`, `max_abs_oscM5_oscM6_le` |
| §4 Legendre-trigonometric derivative matrix `D` & convention disproofs (lines 262–310) | `Papers/arxiv-2301.07538/DerivativeMatrix.lean` | `oscDerivMatrix`, `hasDerivAt_sum_legendreTrigFun`, `toMatrix_legendreTrigBasis_oscDerivEndo`, `oscDerivMatrix_ne_monomialTrigBasis_deriv`, `toMatrix_monomialTrigBasis_oscDerivEndo_ne_oscDerivMatrix_forall`, `oscDerivMatrix_mulVec_basis_ne_deriv_at_zero`, `oscDerivMatrix_not_upperTriangular` |
| §4 Change of basis `B`, `B⁻¹DB` & orthonormal differentiation (lines 310–318) | `Papers/arxiv-2301.07538/OrthogonalDerivative.lean` | `oscBasisChangeMatrix`, `oscOrthDerivMatrix`, `toMatrix_oscPairedBasis_oscDerivEndo`, `hasDerivAt_sum_oscPairedFun`, `oscOrthonormalDerivMatrix`, `orthonormal_oscOrthonormalBasis`, `oscOrthDerivMatrix_six_pi_three_joint_witness` |
| All sections (re-export) | `Papers/arxiv_2301_07538/` | Exports all 7 modules above |
