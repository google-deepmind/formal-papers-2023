# Theta Function Identities and *q* Series

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, theorems, lemmas, and identities in
**Hemant Masal, Subhash Kendre, and Hemant Bhate**, *Theta function identities and q series*
(`arXiv:2312.05844v2`, source file `JRMS.tex`, 2023-12-10).

## Formalization Notes

The following four statement discrepancies were identified in the compiled LaTeX source
(`JRMS.tex`) of Hemant Masal, Subhash Kendre, and Hemant Bhate,
*Theta function identities and q series* (`arXiv:2312.05844v2`, 2023-12-10). Each entry cites the
exact location in `JRMS.tex`, provides a formal Lean counterexample satisfying all standing and
local hypotheses of the paper, and names the amended theorem proved in the formalization.

### 1. Final Theta-Constant Factor in the Second Fourth-Order Identity

- **Source location**: `arXiv:2312.05844v2`, Section 4, Lemma 4.2, part 2 (second
  bullet on line 296), together with Eqs. (13) (line 351), (14) (line 365),
  and Eq. (15) (line 373) of `JRMS.tex`.
- **Note**: The second fourth-order Jacobi theta identity is stated as
  $$\theta^2(x, \tau)\theta_{1/2,0}^2(0, \tau) = \theta_{1/2,1/2}^2(x, \tau)\theta_{0,1/2}^2(0, \tau) + \theta_{1/2,0}^2(x, \tau)\theta_{0,1/2}^2(0, \tau),$$
  with $\theta_{0,1/2}^2(0, \tau)$ in the last term. Substituting Lemma 4.1, part 2 at
  $(x, \tau)$ and $(0, \tau)$ (using $\theta_{1/2,1/2}(0, 2\tau) = 0$) into the right-hand side of
  Eq. (12), rearranging terms, and renaming $2\tau \mapsto \tau$ yields Eq. (13) with
  $-\theta_{1/2,0}^2(x, \tau)\theta^2(0, \tau)$ as its final term, giving $\theta^2(0, \tau)$ rather
  than $\theta_{0,1/2}^2(0, \tau)$ as the coefficient of $\theta_{1/2,0}^2(x, \tau)$. Thus the
  published identity disagrees at $x = 0$ because $\theta_{1/2,1/2}(0, \tau) = 0$,
  $\theta_{1/2,0}(0, \tau) \ne 0$, and $\theta^2(0, \tau) \ne \theta_{0,1/2}^2(0, \tau)$ for pure
  imaginary $\tau = it$ ($t > 0$).
- **Lean witness**: `erratum_classical_fourth_order_two_counterexample` in
  `Papers/arxiv-2312.05844/ErrataCounterexamples.lean` proves that at $x = 0$ and $\tau = i$ (with
  $\mathrm{Im}\,\tau = 1 > 0$),
  $$\theta(0, i)^2 \theta_{1/2,0}(0, i)^2 \ne \theta_{1/2,1/2}(0, i)^2 \theta_{0,1/2}(0, i)^2 + \theta_{1/2,0}(0, i)^2 \theta_{0,1/2}(0, i)^2.$$
- **Formalized statement**: `classical_fourth_order_two` in
  `Papers/arxiv-2312.05844/ClassicalLanden.lean` proves the corrected identity
  $$\theta^2(x, \tau)\theta_{1/2,0}^2(0, \tau) = \theta_{1/2,1/2}^2(x, \tau)\theta_{0,1/2}^2(0, \tau) + \theta_{1/2,0}^2(x, \tau)\theta^2(0, \tau)$$
  for all $x \in \mathbb{C}$ and $\mathrm{Im}\,\tau > 0$.

### 2. Numerator Argument in the First Classical Landen Identity

- **Source location**: `arXiv:2312.05844v2`, Section 4, Eq. (16) (line 383 of `JRMS.tex`).
- **Note**: The first classical Landen identity is printed as
  $$\theta_{1/2,1/2}(2x, 2\tau) = \frac{\theta_{1/2,1/2}(0, \tau)\theta_{1/2,0}(x, \tau)}{\theta_{0,1/2}(0, 2\tau)}.$$
  Because $\theta_{1/2,1/2}(-x, \tau) = -\theta_{1/2,1/2}(x, \tau)$ is odd in $x$, the factor
  $\theta_{1/2,1/2}(0, \tau)$ vanishes identically for all $\mathrm{Im}\,\tau > 0$, making the
  displayed right-hand side identically zero whereas $\theta_{1/2,1/2}(2x, 2\tau)$ is non-zero in
  general (for example at $x = 1/4$, $\tau = i$). The intended numerator factor is
  $\theta_{1/2,1/2}(x, \tau)$.
- **Lean witness**: `erratum_landen_classical_odd_counterexample` in
  `Papers/arxiv-2312.05844/ErrataCounterexamples.lean` proves that at $x = 1/4$ and $\tau = i$
  (with $\mathrm{Im}\,\tau = 1 > 0$ and nonzero denominator $\theta_{0,1/2}(0, 2i) \ne 0$),
  $$\theta_{1/2,1/2}(1/2, 2i) \ne \frac{\theta_{1/2,1/2}(0, i)\theta_{1/2,0}(1/4, i)}{\theta_{0,1/2}(0, 2i)}.$$
- **Formalized statement**: `landen_classical_odd` in `Papers/arxiv-2312.05844/ClassicalLanden.lean`
  proves the corrected identity
  $$\theta_{1/2,1/2}(2x, 2\tau) = \frac{\theta_{1/2,1/2}(x, \tau)\theta_{1/2,0}(x, \tau)}{\theta_{0,1/2}(0, 2\tau)}$$
  for all $x \in \mathbb{C}$ and $\mathrm{Im}\,\tau > 0$.

### 3. Characteristic Indices on the Right-Hand Side of the Even-$n$ Landen Remark

- **Source location**: `arXiv:2312.05844v2`, Section 4, Remark 4.5 following the proof of Lemma
  4.4 (lines 458–464 of `JRMS.tex`).
- **Note**: For even $n \ge 6$, Remark 4.5 states
  $$\left(\sum_{k=0}^{n/2-1} \theta_{2k/n,0}\!\left(\frac{nx}{2}, \frac{n^2\tau}{2}\right)\right)^2 - \left(\sum_{k=0}^{n/2-1} \theta_{(2k+1)/n,0}\!\left(\frac{nx}{2}, \frac{n^2\tau}{2}\right)\right)^2 = \theta_{1/2,0}(x, \tau)\theta_{1/2,0}(0, \tau).$$
  The two sums on the left-hand side collapse to $\theta(x, 2\tau)$ and $\theta_{1/2,0}(x, 2\tau)$,
  so by the second-order identity (`classical_second_order`, and matching Lemma 4.4, part 2
  for $n = 4$), the right-hand side is $\theta_{0,1/2}(x, \tau)\theta_{0,1/2}(0, \tau)$ rather than
  $\theta_{1/2,0}(x, \tau)\theta_{1/2,0}(0, \tau)$. Note that evaluating at $(x, \tau) = (0, i)$
  does not detect this discrepancy because $\theta_{1/2,0}(0, i) = \theta_{0,1/2}(0, i)$ by modular
  $S$-duality, whereas at $x = 1/2$ the anti-periodicity and evenness of $\theta_{1/2,0}$ force
  $\theta_{1/2,0}(1/2, \tau) = 0$ identically while $\theta_{0,1/2}(1/2, i)\theta_{0,1/2}(0, i) \ne 0$.
- **Lean witness**: `erratum_landen_even_remark_counterexample` in
  `Papers/arxiv-2312.05844/ErrataCounterexamples.lean` proves that at $n = 6$, $x = 1/2$, and
  $\tau = i$ (satisfying $n \ge 6$, `Even n`, and $\mathrm{Im}\,\tau > 0$), the left-hand side
  differs from $\theta_{1/2,0}(1/2, i)\theta_{1/2,0}(0, i) = 0$.
- **Formalized statement**: `landen_even` in `Papers/arxiv-2312.05844/ClassicalLanden.lean` proves
  the corrected identity with right-hand side $\theta_{0,1/2}(x, \tau)\theta_{0,1/2}(0, \tau)$
  for every even $n \ge 2$, $x \in \mathbb{C}$, and $\mathrm{Im}\,\tau > 0$.

### 4. Missing Sign in the Infinite-Product Expansion of $\theta_{-1/2,1/2}(x, \tau)$

- **Source location**: `arXiv:2312.05844v2`, Section 5, Eq. (21) (line 482 of `JRMS.tex`).
- **Note**: Eq. (21) prints
  $$\theta_{-1/2,1/2}(x, \tau) = 2 q^{1/4} \sin(\pi x)\,(q^2, q^2 e^{2\pi i x}, q^2 e^{-2\pi i x}; q^2)_\infty$$
  with $q = e^{\pi i \tau}$ ($\|q\| < 1$). Under the paper's characteristic convention (Eq. (2),
  lines 128–130),
  $$\theta_{-1/2,1/2}(x, \tau) = \sum_{m=-\infty}^{\infty} q^{(m - 1/2)^2} e^{2\pi i (m - 1/2)(x + 1/2)} = i q^{1/4} e^{\pi i x} \sum_{m=-\infty}^{\infty} (-1)^m q^{m^2 + m} e^{2\pi i m x}.$$
  Because $i e^{\pi i x}(1 - e^{-2\pi i x}) = i(e^{\pi i x} - e^{-\pi i x}) = -2\sin(\pi x)$,
  applying the Jacobi triple product yields a leading minus sign:
  $$\theta_{-1/2,1/2}(x, \tau) = -2 q^{1/4} \sin(\pi x)\,(q^2, q^2 e^{2\pi i x}, q^2 e^{-2\pi i x}; q^2)_\infty.$$
  (By comparison, in Whittaker and Watson, cited on line 488, $\theta_1(\pi x)$ is defined as
  $-\theta_{-1/2,1/2}(x, \tau) = 2 q^{1/4}\sin(\pi x)\cdots$, which matches the positive prefactor
  only after negating $\theta_{-1/2,1/2}$.)
- **Lean witness**: `erratum_theta_neg_half_half_product_counterexample` in
  `Papers/arxiv-2312.05844/ErrataCounterexamples.lean` proves that at $x = 1/2$ and $\tau = i$
  (where $\mathrm{Im}\,\tau = 1 > 0$ and $q = e^{-\pi} \in (0, 1)$ satisfies $\|q\| < 1$),
  $\theta_{-1/2,1/2}(1/2, i)$ has strictly negative real part whereas the displayed product without
  the minus sign has strictly positive real part.
- **Formalized statement**: `thetaChar_neg_half_half_eq_qPochhammerInf` (and
  `thetaChar_half_half_eq_qPochhammerInf`) in `Papers/arxiv-2312.05844/QSeriesIdentities.lean`
  proves the corrected product formula with prefactor $-2 q^{1/4} \sin(\pi x)$ for all
  $x \in \mathbb{C}$ and $\mathrm{Im}\,\tau > 0$ (with $q^{1/4} = e^{\pi i \tau / 4}$).

## Source & Attribution

- **Title**: *Theta function identities and q series*
- **Author(s)**: Hemant Masal, Subhash Kendre, Hemant Bhate
- **Copyright**: Copyright © 2023 Hemant Masal, Subhash Kendre, Hemant Bhate (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.05844 (`arXiv:2312.05844v2`); arXiv math.NT (2023-12-10)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

All declarations in this formalization are proved unconditionally in **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), with no external megatheorems and no unproven
conjecture hypotheses.

- **Formalized mathematical content**:
  - Generalized theta functions $\theta(x, \tau, \nu)$ and $\theta_{a,b}(x, \tau, \nu)$ with
    characteristics $(a, b)$, their $\nu = 1$ classical specializations $\theta(x, \tau)$ and
    $\theta_{a,b}(x, \tau)$, absolute series convergence for $\nu \ge 1$ and $\mathrm{Im}\,\tau > 0$,
    bridges to Mathlib's `jacobiTheta₂` and `jacobiTheta`, characteristic shifts, integer
    periodicity, parity, quasi-periodicity under $x \mapsto x + \tau$, modular $\tau$-shifts, and
    nonvanishing on the upper half-plane (Section 1, Section 3, and Section 4).
  - Unitary positive-phase DFT matrix $A_{jk} = n^{-1/2} e^{2\pi i j k / n}$, explicit entrywise
    formula for $A^2$, fourth-power periodicity $A^4 = I$ and $A^3 = A^*$, exact eigenspace
    multiplicities $[(n + 4)/4]$, $[(n + 2)/4]$, $[(n + 1)/4]$, and $[(n - 1)/4]$ for eigenvalues
    $1, -1, i, -i$ via spectral projectors and quadratic Gauss-sum traces, Matveev's explicit
    theta-function eigenvector theorem for $i^k$, and the resulting linear theta identities for
    $n = 2$, $n = 4$, and $n \in \{5, 6, 7, 8\}$ both at general $\nu \ge 1$ and at $\nu = 1$
    (Section 2 and Section 3).
  - Classical product identities of Lemma 4.1 (all five parts), second-order and
    fourth-order Jacobi theta identities, the classical null identity, classical doubling Landen
    identities, and higher-order Landen transformations for $n = 3$, $n = 4$, and every even
    $n \ge 2$ (Section 4).
  - Infinite $q$-Pochhammer product representations for $\theta$, $\theta_{-1/2,1/2}$,
    $\theta_{1/2,1/2}$, $\theta_{1/2,0}$, and $\theta_{0,1/2}$ on $\mathrm{Im}\,\tau > 0$, Bailey's
    Rogers–Ramanujan identity via parity splitting and the degree-$4$ theta identity for
    $\lVert q \rVert < 1$ and $z \ne 0$, $q$-series representations for squares and odd squares, and
    the triangular-number $q$-identity from the $n = 4$ Landen transformation at $x = 0$ with
    explicit denominator nonvanishing (Section 5).
  - Explicit counterexamples on $\mathrm{Im}\,\tau > 0$ and $\lVert q \rVert < 1$ witnessing all
    four typographical or sign discrepancies identified in `JRMS.tex`, paired with repaired
    theorems (`## Formalization Notes`).
- **Scope boundary**:
  - Section 6 (`Concluding remarks`) consists of narrative discussion without additional displayed
    theorems or explicit modular-equation formulas in `JRMS.tex`; no unstated modular equations are
    extrapolated beyond the identities formalized from Sections 1–5.

## Section-to-Module Mapping

All paper-specific declarations live inside `namespace Papers.arxiv_2312_05844`.

| Paper Section (`JRMS.tex`, `arXiv:2312.05844v2`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2312_05844/` | Re-exports all five modules below |
| §1 Eqs. (1)–(2), §3 ($\nu = 1$), §4 $\tau$-shifts | `Papers/arxiv-2312.05844/ThetaDefs.lean` | `genThetaChar`, `genTheta`, `thetaChar`, `theta`, `summable_genThetaCharTerm`, `theta_eq_jacobiTheta₂`, `theta_zero_ne_zero`, `thetaChar_zero_half_zero_ne_zero`, `thetaChar_half_zero_zero_ne_zero` |
| §2 (Theorem 2.1, Eq. (4)) & §3 (Lemmas 3.1, 3.2, 3.4, Remark 3.5, $n = 5, 6, 7, 8$, general $\nu$) | `Papers/arxiv-2312.05844/DFTEigenvectors.lean` | `posDFTMatrix_sq_apply`, `posDFTMatrix_pow_four`, `trace_posDFTMatrix`, `finrank_eigenspace_posDFTMatrix_one`, `finrank_eigenspace_posDFTMatrix_neg_one`, `finrank_eigenspace_posDFTMatrix_I`, `finrank_eigenspace_posDFTMatrix_neg_I`, `matveevVector`, `matveev_theorem`, `genTheta_identity_n2_one`, `theta_identity_n2_one`, `genTheta_identity_n4_one`, `theta_identity_n4_one`, `genTheta_identity_n_5678`, `theta_identity_n_5678` |
| §4 (Lemmas 4.1, 4.2, 4.4, Eq. (6), Eq. (16), Remark 4.5, even-$n$ Landen) | `Papers/arxiv-2312.05844/ClassicalLanden.lean` | `theta_mul_thetaChar_zero_half`, `thetaChar_zero_half_zero_mul_theta`, `theta_mul_thetaChar_zero_third`, `theta_mul_thetaChar_zero_neg_third`, `theta_mul_thetaChar_third_zero`, `classical_second_order`, `classical_fourth_order_one`, `classical_fourth_order_two`, `classical_null_identity`, `landen_classical_odd`, `landen_classical_sq`, `landen_n3`, `landen_n4`, `landen_even` |
| §5 (Eq. (21), Lemma 5.1, Eqs. (22)–(24)) | `Papers/arxiv-2312.05844/QSeriesIdentities.lean` | `theta_eq_qPochhammerInf`, `thetaChar_neg_half_half_eq_qPochhammerInf`, `thetaChar_half_zero_eq_qPochhammerInf`, `thetaChar_zero_half_eq_qPochhammerInf`, `rogers_ramanujan_bailey`, `qSeries_squares`, `qSeries_odd_squares`, `qSeries_triangular_denom_ne_zero_theta`, `qSeries_triangular_theta`, `qSeries_triangular_denom_ne_zero`, `qSeries_triangular_of_pow_eight` |
| Discrepancy witnesses (§4 & §5) | `Papers/arxiv-2312.05844/ErrataCounterexamples.lean` | `erratum_classical_fourth_order_two_counterexample`, `erratum_landen_classical_odd_counterexample`, `erratum_landen_even_remark_counterexample`, `erratum_theta_neg_half_half_product_counterexample` |

See `## Formalization Notes` for the four statement discrepancies noted in `JRMS.tex` (`arXiv:2312.05844v2`), their Lean counterexamples, and the amended theorems.
