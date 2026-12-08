# A Note on Twisted Moments of Dirichlet $L$-Functions (`arXiv:2306.08493v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of **J. C. Andrade and J. MacMillan**,
*A Note on Twisted Moments of Dirichlet $L$-functions*, `arXiv:2306.08493v1` (`2023-06-14`).

## Formalization Notes

The notes below record four mathematical statement discrepancies identified while formalizing
J. C. Andrade and J. MacMillan, *"A Note on Twisted Moments of Dirichlet $L$-functions"*,
`arXiv:2306.08493v1` (`main.tex`, dated `2023-06-14`). Every
counterexample below is proved over the odd-order finite field $\mathbb{F}_3 = \mathrm{ZMod}\ 3$
($q = 3$, satisfying the paper's standing assumption on lines 117 and 190 that $q$ is a power of an
odd prime) on canonical polynomial carriers in `namespace Papers.arxiv_2306_08493`.

---

### 1. Lemma 2.4 (`\thlabel{Omegaboundsum}`, `main.tex:240–245`): Prime-Power Case $\omega(R) = 1$

- **Compiled statement**: For $R \in \mathbb{A}^+$,
  $$\sum_{P \mid R} \frac{\deg(P)}{|P| - 1} \ll \log \omega(R).$$
- **Note**: When $R = P^k$ ($k \ge 1$) is a monic prime power, $\omega(R) = 1$ so
  $\log \omega(R) = \log 1 = 0$, whereas $\sum_{Q \mid P^k} \frac{\deg(Q)}{|Q| - 1} =
  \frac{\deg(P)}{|P| - 1} > 0$. Over $\mathbb{F}_3[T]$, the monic prime-power family $R_k = T^k$
  has arbitrarily large degree $k \to \infty$ while $\omega(T^k) = 1$ and the left-hand sum equals
  $1 / 2 > 0$.
- **Lean counterexamples** (`Papers/arxiv_2306_08493/ArithmeticBounds.lean`):
  - `Papers.arxiv_2306_08493.not_exists_const_sum_deg_div_polyNorm_sub_one_le_log`
  - `Papers.arxiv_2306_08493.not_exists_const_sum_deg_div_polyNorm_sub_one_le_log_unconditional`
- **Amended statements** (`Papers/arxiv_2306_08493/ArithmeticBounds.lean`):
  - For $\omega(R) \ge 2$, the unshifted bound holds with explicit constant $9$:
    `Papers.arxiv_2306_08493.sum_deg_div_polyNorm_sub_one_le_log_of_two_le` and
    `Papers.arxiv_2306_08493.exists_sum_deg_div_polyNorm_sub_one_le_log_of_two_le`.
  - For all monic $R \in \mathbb{A}^+$, shifting the logarithm argument gives
    $\sum_{P \mid R} \frac{\deg(P)}{|P| - 1} \le 9 \log(\omega(R) + 2)$:
    `Papers.arxiv_2306_08493.sum_deg_div_polyNorm_sub_one_le_log_add_two` and
    `Papers.arxiv_2306_08493.exists_sum_deg_div_polyNorm_sub_one_le_log_add_two`.

---

### 2. Lemma 3.1 (`\thlabel{AFE}`, `main.tex:303–308`): Individual-Character Central Remainder

- **Compiled statement**: Citing `Gao–Zhao (arXiv:2203.14458, Lemma 2.5)`, Lemma 3.1 writes for a
  primitive Dirichlet character $\chi$ modulo $R$:
  $$\left|L\left(\frac{1}{2}, \chi\right)\right|^2 =
    2 \sum_{\substack{A, B \in \mathbb{A}^+ \\ \deg(AB) < \deg(R)}}
      \frac{\chi(A)\overline{\chi}(B)}{|AB|^{1/2}} + O\left(|R|^{-1/2 + \epsilon}\right).$$
- **Note**: Over $\mathbb{F}_q[T]$, $L(s, \chi)$ is a Dirichlet polynomial of degree at most
  $\deg(R) - 1$. By the exact functional equation at $s = 1 / 2$ (derived via primitive polynomial
  Gauss sums $|G(\psi_0, \chi)|^2 = |R|$ in `GaussSums.lean`), for an odd primitive character
  $\chi$ modulo $R$,
  $$\left|L\left(\frac{1}{2}, \chi\right)\right|^2 -
    2 \sum_{\deg(AB) < \deg(R)} \frac{\chi(A)\overline{\chi}(B)}{|AB|^{1/2}} =
    -\sum_{\deg(AB) = \deg(R) - 1} \frac{\chi(A)\overline{\chi}(B)}{|AB|^{1/2}},$$
  and for an even primitive character $\chi$ modulo $R$ ($\deg(R) \ge 2$) there is an analogous
  exact boundary expression with geometric weights `evenAfeWeight`. For an individual primitive
  character $\chi$, the middle-degree slice at $\deg(AB) = \deg(R) - 1$ has magnitude $\asymp 1$
  rather than $O(|R|^{-1/2 + \epsilon})$ as $\deg(R) \to \infty$ (over $\mathbb{F}_3[T]$ on
  $R_m = T^{2m + 1}$, there exist primitive characters whose remainder has magnitude bounded below
  by a positive constant independent of $m$, giving a counterexample to $O(|R|^{-1/4})$). When averaged over all
  primitive characters modulo $R$ in Sections 4 and 5, character orthogonality reduces each
  boundary slice to $O(|H_0 K_0|^{-1/2}) + O_\varepsilon(|H_0 K_0| |R|^{\varepsilon - 1/2})$.
- **Lean counterexample** (`Papers/arxiv_2306_08493/OffDiagBounds.lean`):
  - `Papers.arxiv_2306_08493.not_exists_afe_single_sum_o_inv_sqrt`
- **Amended statements** (`Papers/arxiv_2306_08493/PreliminaryLemmas.lean`):
  - Exact central-value identities and remainder formulas for odd and even primitive characters:
    `Papers.arxiv_2306_08493.norm_sq_dirichletL_half_of_isOddChar`,
    `Papers.arxiv_2306_08493.norm_sq_dirichletL_half_of_isEvenChar`,
    `Papers.arxiv_2306_08493.norm_sq_dirichletL_half_sub_two_mul_afeDoubleSum_of_isOddChar`,
    `Papers.arxiv_2306_08493.norm_sq_dirichletL_half_sub_two_mul_afeDoubleSum_of_isEvenChar`, and
    `Papers.arxiv_2306_08493.sum_range_abs_evenAfeWeight_le`.

---

### 3. Lemma 3.2 (`\thlabel{maintermlemma}`, `main.tex:313–363`): Substitution $E L = A H$ in Coprime Harmonic Sum

- **Compiled statement**: For monic $H, R \in \mathbb{F}_q[T]$ with $\deg(H) < \deg(R)$ and
  integer $x \ge 1$, Lemma 3.2 states that $\sum_{A \in \mathbb{A}^+_{\le x},\, (A H, R) = 1}
  |A|^{-1}$ equals $|H| \frac{\phi(R)}{|R|} (x + \deg(H)) + O(|H| \log \omega(R))$ when
  $x \ge \deg(R) - \deg(H)$, with an extra $O(2^{\omega(R)} q^{-x}(x + \deg(H)))$ term when
  $x < \deg(R) - \deg(H)$.
- **Note**: On line 330 of the proof, rewriting $E \mid A H$ as $E L = A H$ sums over all
  monic polynomials $L$ of degree at most $x + \deg(H) - \deg(E)$ without keeping the divisibility
  condition $H \mid E L$:
  1. When $(H, R) = 1$, $(A H, R) = 1 \iff (A, R) = 1$, so the sum is independent of $H$ and has
     main term $\frac{\phi(R)}{|R|} x$ rather than $|H| \frac{\phi(R)}{|R|} (x + \deg(H))$. Over
     $\mathbb{F}_3[T]$, $H = T - 1$ ($\deg(H) = 1$, $|H| = 3$) and $R = T(T + 1)$ ($\deg(R) = 2$,
     $\omega(R) = 2$, $(H, R) = 1$) give $\sum_{A \in \mathbb{A}^+_{\le x},\, (AH, R) = 1} |A|^{-1}
     \le x + 1$, whereas $|H| \frac{\phi(R)}{|R|} (x + \deg(H)) = \frac{4}{3}(x + 1)$ diverges
     linearly from the sum as $x \to \infty$.
  2. When $(H, R) \neq 1$, no polynomial $A$ satisfies $(A H, R) = 1$, so the sum vanishes
     identically while the main term grows linearly in $x$.
  3. As in Lemma 2.4, $\log \omega(R) = 0$ when $\omega(R) = 1$, whereas for $H = T - 1$ and
     $R = T^2$ over $\mathbb{F}_3[T]$ the remainder is nonzero for all $x \ge 2$.
- **Lean counterexamples** (`Papers/arxiv_2306_08493/MainTermLemma.lean`):
  - `Papers.arxiv_2306_08493.not_exists_maintermlemma_unrepaired` and
    `Papers.arxiv_2306_08493.exists_counterexample_maintermlemma_unrepaired`
  - `Papers.arxiv_2306_08493.not_exists_const_coprimeHarmonicSum_without_isCoprime`
  - `Papers.arxiv_2306_08493.not_exists_const_coprimeHarmonicSum_log_polyOmega_one`
- **Amended statements** (`Papers/arxiv_2306_08493/MainTermLemma.lean`):
  - `Papers.arxiv_2306_08493.coprimeHarmonicSum_eq_zero_of_not_isCoprime` and
    `Papers.arxiv_2306_08493.coprimeHarmonicSum_eq_of_isCoprime`
  - `Papers.arxiv_2306_08493.abs_coprimeHarmonicSum_sub_le_of_le` and
    `Papers.arxiv_2306_08493.abs_coprimeHarmonicSum_sub_le_log_of_two_le` (for $\deg(R) \le x$)
  - `Papers.arxiv_2306_08493.abs_coprimeHarmonicSum_sub_le`,
    `Papers.arxiv_2306_08493.abs_coprimeHarmonicSum_sub_le_of_two_le`, and
    `Papers.arxiv_2306_08493.abs_sum_monicPolysLt_filter_inv_polyNorm_sub_le` (for general
    cutoffs)

---

### 4. Theorems 1.6 & 1.7 (`\thlabel{onetwist}` and `\thlabel{twotwist}`, `main.tex:152–167`, `464–489`, `519–547`): Main-Term Scaling, Coprimality, and Off-Diagonal Range

- **Compiled statements**:
  - Theorem 1.6 (`\thlabel{onetwist}`, eq. (1.4)): For monic $H, R \in \mathbb{F}_q[T]$ with
    $\deg(H) < \deg(R)$,
    $$\frac{1}{\phi^*(R)} \sideset{}{^*}\sum_{\chi \pmod R}
      \left|L\left(\frac{1}{2}, \chi\right)\right|^2 \chi(H) =
      |H|^{1/2} \frac{\phi(R)}{|R|} \deg(H R) + O\left(|H|^{1/2} \log \omega(R)\right).$$
  - Theorem 1.7 (`\thlabel{twotwist}`, eq. (1.5)): For monic $H, K, R \in \mathbb{F}_q[T]$ with
    $\deg(H) + \deg(K) < \deg(R)$,
    $$\frac{1}{\phi^*(R)} \sideset{}{^*}\sum_{\chi \pmod R}
      \left|L\left(\frac{1}{2}, \chi\right)\right|^2 \chi(H)\overline{\chi}(K) =
      |H K|^{1/2} \frac{\phi(R)}{|R|} \deg(H K R) + O\left(|H K|^{1/2} \log \omega(R)\right).$$
- **Discrepancies**:
  1. **Norm exponent and degree sign from Lemma 3.2**: Substituting the amended Lemma 3.2 into
     lines 461–466 (`2 |H|^{-1/2} \sum_{\deg(A) < (\deg(R) - \deg(H))/2,\, (A, R) = 1} |A|^{-1}`)
     and lines 516–523 (for coprime twists $(H, K) = 1$ with $(H K, R) = 1$; note also that on
     line 514 the diagonal $A H = B K$ writes $A = M K, B = M H$ so $\deg(M) < (\deg(R) - \deg(H) -
     \deg(K)) / 2$ rather than $(\deg(R) + \deg(K) - \deg(H)) / 2$, with prefactor
     $2 |H K|^{-1/2}$) yields main terms
     $$|H|^{-1/2} \frac{\phi(R)}{|R|} (\deg(R) - \deg(H)) \quad \text{and} \quad
       |H K|^{-1/2} \frac{\phi(R)}{|R|} (\deg(R) - \deg(H) - \deg(K))$$
     rather than $|H|^{1/2} \frac{\phi(R)}{|R|} \deg(H R)$ and $|H K|^{1/2} \frac{\phi(R)}{|R|}
     \deg(H K R)$. Over $\mathbb{F}_3[T]$ on $R_m = T^{2m+5}(T + 1)$ ($\omega(R_m) = 2$) with
     $H = T - 1$ (and $K = T^2 + 1$ in Theorem 1.7), the difference between the normalized moment
     and the un-repaired main term grows linearly in $m$ while $\log \omega(R_m) = \log 2$ is
     bounded.
  2. **Coprimality with $R$ and cancellation of $\gcd(H, K)$**: When $(H, R) \neq 1$ (resp.
     $(H K, R) \neq 1$), the moment is identically $0$ (`twistedSecondMomentOne_eq_zero_of_not_isCoprime`,
     `twistedSecondMomentTwo_eq_zero_of_not_isCoprime`). In Theorem 1.7, when $G = \gcd(H, K) \neq 1$
     with $(H K, R) = 1$, $\chi(G)\overline{\chi(G)} = 1$ cancels (`twistedSecondMomentTwo_mul_left_cancel`),
     reducing $(H, K)$ to the coprime monic quotients $(H_0, K_0) = (H / G, K / G)$.
  3. **Off-diagonal error absorption (lines 481–487 and 539–545)**: Across the full range
     $\deg(H_0 K_0) < \deg(R)$, the off-diagonal congruence bound contributes
     $O_\varepsilon(|H_0 K_0| |R|^{\varepsilon - 1/2})$. Absorbing $|H_0 K_0| |R|^{\varepsilon - 1/2}$
     into the diagonal remainder $O(|H_0 K_0|^{-1/2} \log(\omega(R) + 2))$ requires
     $|H_0 K_0|^{3/2} |R|^{\varepsilon - 1/2} \le 1$, i.e., $\deg(H_0 K_0) \le (1/3 - \delta)\deg(R)$.
     Over $\mathbb{F}_3[T]$, for $R_m = T^{2m+5}(T + 1)$ and $H_m = (R_m + 1) / (T - 1)$
     ($\deg(H_m) = \deg(R_m) - 1$, $(H_m, R_m) = 1$, $\omega(R_m) = 2$), $(T - 1) H_m \equiv 1
     \pmod{R_m}$ implies that the single-twist moment at $H_m$ is the complex conjugate of the
     moment at $T - 1$, growing linearly in $m$ while $|H_m|^{-1/2} \log(\omega(R_m) + 2) \to 0$.
- **Lean counterexamples** (`Papers/arxiv_2306_08493/TwistedMomentCounterexamples.lean`):
  - `Papers.arxiv_2306_08493.not_exists_onetwist_unrepaired` and
    `Papers.arxiv_2306_08493.not_exists_onetwist_unrepaired_of_coprime_two_le_omega`
  - `Papers.arxiv_2306_08493.not_exists_twotwist_unrepaired` and
    `Papers.arxiv_2306_08493.not_exists_twotwist_unrepaired_of_coprime_two_le_omega`
  - `Papers.arxiv_2306_08493.not_exists_onetwist_without_isCoprime` and
    `Papers.arxiv_2306_08493.not_exists_twotwist_without_isCoprime`
  - `Papers.arxiv_2306_08493.not_exists_twotwist_without_gcd_cancel`
  - `Papers.arxiv_2306_08493.not_exists_onetwist_diag_error_full_range` and
    `Papers.arxiv_2306_08493.not_exists_twotwist_diag_error_full_range`
- **Amended statements** (`Papers/arxiv_2306_08493/TwistedMomentDecomposition.lean` and
  `Papers/arxiv_2306_08493/TwistedMomentAsymptotics.lean`):
  - Explicit deterministic error bounds:
    `Papers.arxiv_2306_08493.norm_twistedSecondMomentOne_sub_le_explicit` and
    `Papers.arxiv_2306_08493.norm_twistedSecondMomentTwo_sub_le_explicit`.
  - Full-range ($\deg(H) < \deg(R)$ and $\deg(H) + \deg(K) < \deg(R)$) repaired asymptotics with
    two-part error $O_\varepsilon(|H_0 K_0|^{-1/2} \log(\omega(R) + 2) + |H_0 K_0| |R|^{\varepsilon - 1/2})$:
    `Papers.arxiv_2306_08493.exists_norm_twistedSecondMomentOne_sub_le`,
    `Papers.arxiv_2306_08493.exists_norm_twistedSecondMomentTwo_sub_le`, and
    `Papers.arxiv_2306_08493.exists_norm_twistedSecondMomentTwo_sub_le_general`.
  - Pure diagonal-error regime $\deg(H_0 K_0) \le (1/3 - \delta)\deg(R)$ (with both
    $\log(\omega(R) + 2)$ and unshifted $\log \omega(R)$ for $\omega(R) \ge 2$):
    `Papers.arxiv_2306_08493.exists_norm_twistedSecondMomentOne_sub_le_diag`,
    `Papers.arxiv_2306_08493.exists_norm_twistedSecondMomentOne_sub_le_diag_of_two_le`,
    `Papers.arxiv_2306_08493.exists_norm_twistedSecondMomentTwo_sub_le_diag`,
    `Papers.arxiv_2306_08493.exists_norm_twistedSecondMomentTwo_sub_le_diag_of_two_le`, and
    `Papers.arxiv_2306_08493.exists_norm_twistedSecondMomentTwo_sub_le_diag_general`.

## Source & Attribution

- **Title**: *A Note on Twisted Moments of Dirichlet $L$-functions*
- **Author(s)**: J. C. Andrade, J. MacMillan (Department of Mathematics, University of Exeter)
- **Copyright**: Copyright © 2023 J. C. Andrade, J. MacMillan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.08493 (`arXiv:2306.08493v1`, submitted `2023-06-14`;
  `arXiv math.NT`; LaTeX source in `main.tex`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0)
  (https://creativecommons.org/licenses/by/4.0/, legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of
  CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2306_08493/` and
  `Papers/arxiv_2306_08493/*.lean`) and companion `README.md` is an
  AI-generated mathematical formalization adapted from the source preprint, including statement
  refinements and counterexamples documented in `## Formalization Notes`. No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

- **Axiom profile**: Every definition, lemma, corollary, reciprocity law, asymptotic bound, and
  counterexample in this directory is proved **under standard Lean axioms** (`propext`,
  `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero imported megatheorems, and zero
  assumed open-conjecture or preprint hypotheses.
- **Function-field coverage (`Sections 1–5`)**: Formalizes every function-field definition,
  equation, lemma, corollary, prime-modulus reciprocity theorem (including Djanković's single-twist
  prime reciprocity law in Theorem 1.4 and the Djanković–Đokić–Lelas odd and even triple
  reciprocity formulas in Theorem 1.5), and composite-modulus primitive twisted second-moment
  theorem (Theorems 1.6 and 1.7) of `arXiv:2306.08493v1` on canonical polynomial and multiplicative
  character carriers (`Polynomial Fq`, `MulChar (Fq[X] ⧸ Ideal.span {R}) ℂ`, `Polynomial.polyNorm`,
  `Polynomial.polyTotient`, `Polynomial.monicDivisors`). The introductory classical number-field
  literature survey over $\mathbb{Q}$ in Section 1 (`main.tex:73–115`: Equations (1.1)–(1.2) and
  Theorems 1.1–1.3, quoting Conrey `arXiv:0708.2699`, Young 2011, and Bettin 2016) provides
  historical motivation by analogy and is not used in the paper's function-field definitions or
  proofs.
- **Standing conventions & statement refinements**: Following `main.tex:117` and `main.tex:190`,
  results requiring odd finite-field cardinality ($q \ge 3$, avoiding the degenerate $q = 2$ case
  where a linear prime dividing $R$ to exponent $1$ forces $\phi^*(R) = 0$) take `Odd (Nat.card Fq)`
  (or `3 ≤ Nat.card Fq`) explicitly, and equation (2.4) guards the imaginary poles $|P|^s = 1$.
  Four mathematical statement discrepancies in `arXiv:2306.08493v1` (Lemma 2.4 at $\omega(R) = 1$,
  Lemma 3.1's individual-character remainder, Lemma 3.2's $E L = A H$ substitution, and the
  resulting main-term scaling and off-diagonal absorption range in Theorems 1.6–1.7) are documented
  with $\mathbb{F}_3[T]$ counterexamples and adjusted formulations in `## Formalization Notes`.

## Module Map

| Module | Lines | Scope (`main.tex`) |
|:--- | ---: |:--- |
| [Papers/arxiv_2306_08493/](Papers/arxiv_2306_08493/) | 87 | Top-level umbrella exporting all 13 modules in `namespace Papers.arxiv_2306_08493`. |
| [Defs.lean](Papers/arxiv_2306_08493/Defs.lean) | 993 | Section 2: monic polynomial strata $\mathbb{A}^+_{\le n}$ and $\mathbb{A}^+_{< n}$, $\omega(R)$ and $\mu(R)$, Eq. (2.1) rational and Euler-product formulas for $\zeta_{\mathbb{A}}(s)$, Eqs. (2.3)–(2.4) weighted Möbius divisor sums, and Lemma 2.6(a) ($\sum_{E \mid R} \lvert\mu(E)\rvert = 2^{\omega(R)}$). |
| [Characters.lean](Papers/arxiv_2306_08493/Characters.lean) | 1,489 | Section 2: Definition 2.1 (`DirichletCharMod`, `evalChar`, parity classes and $\phi^\pm(R)$), Definition 2.2 (`changeModulus`, `conductorPoly`, `IsPrimitiveChar`, $\phi^*(R)$), Definition 2.3 (`dirichletL`, finite degree truncation, Dirichlet series convergence), Lemma 2.9 (`sum_primitiveChars_evalChar_mul_conj_ite`, `sum_primitiveChars_evalChar_mul_conj_divisors_ite`), and Corollary 2.10 (`polyPrimitiveTotient_eq_sum_moebius_mul_totient`). |
| [ArithmeticBounds.lean](Papers/arxiv_2306_08493/ArithmeticBounds.lean) | 1,189 | Sections 2 & 3: base-$q$ logarithm `logBaseQ`, Lemma 2.4 (`sum_deg_div_polyNorm_sub_one_le_log_of_two_le`, `sum_deg_div_polyNorm_sub_one_le_log_add_two`, and $\mathbb{F}_3[T]$ counterexample), Lemma 2.5 (`polyOmega_le_eight_mul_log_div_log_log`), Lemma 2.6(b) (`exists_two_pow_polyOmega_le_rpow`), Lemma 2.7 (`polyNorm_div_log_log_le_polyTotient`), Lemma 2.8 (`polyTotient_div_log_log_le_polyPrimitiveTotient_of_odd`), and Lemma 3.5 (`exists_two_pow_polyOmega_mul_sqrt_mul_deg_div_primitiveTotient_le_of_odd`). |
| [GaussSums.lean](Papers/arxiv_2306_08493/GaussSums.lean) | 539 | Section 3 prerequisite: top-residue additive characters modulo $R$, subspace orthogonality, primitive polynomial Gauss sums $G(\psi_0, \chi)$, multiplicative separability, and $\lvert G(\psi_0, \chi)\rvert^2 = \lvert R\rvert$. |
| [PreliminaryLemmas.lean](Papers/arxiv_2306_08493/PreliminaryLemmas.lean) | 1,281 | Section 3, Lemma 3.1 (`\thlabel{AFE}`): exact central functional equations at $s = 1 / 2$ for odd and even primitive Dirichlet characters and $\ell^1$ summability bounds for `evenAfeWeight`. |
| [OffDiagBounds.lean](Papers/arxiv_2306_08493/OffDiagBounds.lean) | 1,300 | Section 3: $\mathbb{F}_3[T]$ counterexample `not_exists_afe_single_sum_o_inv_sqrt` to the un-repaired single-character remainder in Lemma 3.1, Lemma 3.3 (`offDiagSumOne_le`), and Lemma 3.4 (`offDiagSumTwo_le`, `offDiagSumTwisted_le`). |
| [MainTermLemma.lean](Papers/arxiv_2306_08493/MainTermLemma.lean) | 1,014 | Section 3, Lemma 3.2 (`\thlabel{maintermlemma}`): `coprimeHarmonicSum`, exact Möbius divisor expansion, sharp repaired high-cutoff and general asymptotic bounds, and $\mathbb{F}_3[T]$ counterexamples. |
| [PrimeReciprocity.lean](Papers/arxiv_2306_08493/PrimeReciprocity.lean) | 1,477 | Section 1: prime-modulus moments $\mathcal{S}(P, H)$ and $\mathcal{S}^\pm(Q; H, K)$ (Eq. (1.3)), character-orthogonality congruence expansions, and `master_congruence_reciprocity`. |
| [PrimeReciprocityLaws.lean](Papers/arxiv_2306_08493/PrimeReciprocityLaws.lean) | 592 | Section 1: Theorem 1.4 (`djankovic_prime_reciprocity`), Theorem 1.5 (`ddl_odd_triple_reciprocity`, `ddl_even_triple_reciprocity`), and joint $\mathbb{F}_3[T]$ instantiation `zmod3_prime_reciprocity_instantiation`. |
| [TwistedMoments.lean](Papers/arxiv_2306_08493/TwistedMoments.lean) | 632 | Sections 1, 4, 5: `twistedSecondMomentOne`, `twistedSecondMomentTwo`, coprimality vanishing, `monicGcd` factor cancellation, congruence-inverse conjugation, and `sum_primitiveEvenChars_evalChar_mul_conj`. |
| [TwistedMomentDecomposition.lean](Papers/arxiv_2306_08493/TwistedMomentDecomposition.lean) | 1,144 | Sections 4 & 5: diagonal/off-diagonal slice decomposition, boundary slice bounds, and explicit deterministic bounds `norm_twistedSecondMomentTwo_sub_le_explicit` and `norm_twistedSecondMomentOne_sub_le_explicit`. |
| [TwistedMomentAsymptotics.lean](Papers/arxiv_2306_08493/TwistedMomentAsymptotics.lean) | 432 | Sections 1, 4, 5: amended Theorem 1.6 (`exists_norm_twistedSecondMomentOne_sub_le`, `_diag`, `_diag_of_two_le`) and amended Theorem 1.7 (`exists_norm_twistedSecondMomentTwo_sub_le`, `_general`, `_diag`, `_diag_of_two_le`, `_diag_general`). |
| [TwistedMomentCounterexamples.lean](Papers/arxiv_2306_08493/TwistedMomentCounterexamples.lean) | 844 | Sections 1, 4, 5: $\mathbb{F}_3[T]$ counterexamples refuting the un-repaired main terms, omitted coprimality/$\gcd$ hypotheses, and full-range pure-diagonal error, plus composite non-squarefree witness `zmod3_twisted_moment_witness`. |

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2306_08493'
lake exe axioms --module 'Papers.arxiv_2306_08493'
```
