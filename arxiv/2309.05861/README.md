# Formalization of `arXiv:2309.05861v3`: Binary Forms Two-Variable Zeta Function

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of Eun Hye Lee and Ramin Takloo-Bighash, *"A two variable zeta function associated to the space of binary forms of degree $d$"* (`arXiv:2309.05861v3`, `main.tex`).

## Source & Attribution

- **Title**: *A two variable zeta function associated to the space of binary forms of degree $d$*
- **Author(s)**: Eun Hye Lee, Ramin Takloo-Bighash
- **Copyright**: Copyright © 2023 Eun Hye Lee, Ramin Takloo-Bighash (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.05861 (`arXiv:2309.05861v3`); arXiv math.NT (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Outcome Summary

This formalization covers all sound definitions, algebraic reductions, congruence-counting formulas, local prime-power evaluations, Euler-product factorizations, character-orthogonality decompositions, absolute convergence, and joint holomorphy on $\{\mathrm{Re}(s_1) > 1, \mathrm{Re}(s_2) > 1\}$, together with partial meromorphic continuation to `zetaMeroDomain` (`{(1 < s₁.re ∧ 1 < s₂.re) ∨ (2 < s₁.re ∧ 0 < s₂.re) ∨ (0 < s₁.re ∧ 2 < s₂.re)}`), proved strictly under standard Lean axioms. No sound definitions, intermediate lemmas, or partial-domain continuations are omitted.

The headline **global** $\mathbb{C}^2$ meromorphic continuation claims in **Proposition 2.3**, **Theorem 2.4**, and **Theorem 1.2** do not hold: accumulating zeros of $1 + p_0^{-s_2}$ at $z_0 = i\pi / \log p_0$ ($p_0 > 5$ prime, $p_0 \equiv 3 \pmod 4$) create a natural boundary along $\mathrm{Re}(s_2) = 0$. Each global $\mathbb{C}^2$ meromorphy claim is formally refuted under standard Lean axioms in `NaturalBoundary.lean`, and five repaired Section 2 statement discrepancies are documented with formal witnesses under `## Formalization Notes` below.

## Formalization Notes

### 1. Global $\mathbb{C}^2$ Meromorphy Claims (Natural Boundary on $\mathrm{Re}(s_2) = 0$)

1. **Proposition 2.3 (`main.tex:380–382`, `arXiv:2309.05861v3`)**
   - **Claim**: $\tilde\zeta_{A, B}(s_1, s_2)$ admits an analytic continuation to a meromorphic function on all of $\mathbb{C}^2$.
   - **Discrepancy**: On the imaginary axis $\mathrm{Re}(s_2) = 0$, the points $z_0 = i\pi / \log p_0$ ($p_0 > 5$ prime, $p_0 \equiv 3 \pmod 4$) accumulate at $0 \in \mathbb{C}$ while $1 + p_0^{-s_2}$ has simple zeros along $\{s_2 = z_0\}$ in $\zeta(2s_2)^{-1}$. Because the twisted $L$-factor $L(z_0, \eta_{p_0}) \neq 0$ and the boundary residue Dirichlet series $\sum_N c_{1, p_0}(N) N^{-s_1}$ is nonzero for all sufficiently large real $s_1$, polydisc pole propagation (`Papers.arxiv_2309_05861.IsMeromorphicOn.no_dense_imag_poles`) rules out any meromorphic extension of $\tilde\zeta_{1, 1}$ to all of $\mathbb{C} \times \mathbb{C}$.
   - **Formal refutation**: `Papers.arxiv_2309_05861.not_exists_meromorphic_univ_zetaTilde_one_one` and `Papers.arxiv_2309_05861.exists_coprime_not_meromorphic_univ_zetaTilde` (`NaturalBoundary.lean`).
   - **Partial positive result proved**: Meromorphic continuation of $\tilde\zeta_{A, B}$ to `zetaMeroDomain` (`{1 < s₁.re ∧ 1 < s₂.re} ∨ {2 < s₁.re ∧ 0 < s₂.re} ∨ {0 < s₁.re ∧ 2 < s₂.re}`) is proved in `Papers.arxiv_2309_05861.exists_meromorphic_zetaTilde`.
   - **Downstream results not formalized**: Extension of $\tilde\zeta_{A, B}$ past the natural boundary $\mathrm{Re}(s_2) = 0$ (`main.tex:380–382`) and global continuation of the inclusion--exclusion pieces $\zeta_{A, B}^I$ and $\zeta_{A, B}$ (`main.tex:405–406`) are replaced by unconditional partial continuations on `zetaMeroDomain`.

2. **Theorem 2.4 (`main.tex:407–409`, `arXiv:2309.05861v3`)**
   - **Claim**: $Z_{A, B}(s_1, s_2)$ in Equation (2) admits an analytic continuation to all of $\mathbb{C}^2$ as a meromorphic function.
   - **Discrepancy**: For coprime integers $(A, B) = (1, 1)$ ($A > 0$), $Z_{1, 1}(s_1, s_2) = \tilde\zeta_{1, 1}(s_1, s_2)$ on $\{1 < \mathrm{Re}(s_1) \land 1 < \mathrm{Re}(s_2)\}$, so $Z_{1, 1}$ likewise admits no meromorphic continuation to $\mathbb{C} \times \mathbb{C}$.
   - **Formal refutation**: `Papers.arxiv_2309_05861.not_exists_meromorphic_univ_zetaTwoVar_one_one` and `Papers.arxiv_2309_05861.exists_coprime_not_meromorphic_univ_zetaTwoVar` (`NaturalBoundary.lean`), paired with the non-vacuity check `Papers.arxiv_2309_05861.zetaTwoVar_one_one_two_two_re_pos` (`ZetaTwoVar.lean`).
   - **Partial positive result proved**: Meromorphic continuation of $Z_{A, B}$ to `zetaMeroDomain` for all coprime $A, B \in \mathbb{Z}$ is proved in `Papers.arxiv_2309_05861.exists_meromorphic_zetaTwoVar`.
   - **Downstream results not formalized**: Global extension of $Z_{A, B}$ past $\mathrm{Re}(s_2) = 0$ (`main.tex:407–409`) is replaced by unconditional partial continuation on `zetaMeroDomain`.

3. **Theorem 1.2 (`main.tex:88–90`, `arXiv:2309.05861v3`)**
   - **Claim**: $Z_d(s_1, s_2)$ converges absolutely for $\mathrm{Re}(s_1), \mathrm{Re}(s_2) \gg 0$ and has an analytic continuation to a meromorphic function on all of $\mathbb{C}^2$.
   - **Discrepancy**: While absolute convergence and joint complex analyticity hold on $\{\mathrm{Re}(s_1) > 1, \mathrm{Re}(s_2) > 1\}$ for every $d \in \mathbb{N}$ (`Papers.arxiv_2309_05861.zetaBinaryForm_norm_summable`, `Papers.arxiv_2309_05861.analyticOnNhd_zetaBinaryForm`), for degree $d = 2$ one has $Z_2(s_1, s_2) = \frac{1}{2} Z_{4, 1}(s_1, s_2) = \frac{1}{2} \tilde\zeta_{4, 1}(s_1, s_2)$, where $\tilde\zeta_{4, 1}$ has a natural boundary of simple poles along $z_0 = i\pi / \log p_0$ (with leading residue coefficient $L(z_0, \chi_1^{(8 p_0^2)}) - L(z_0, \chi_4^{(8 p_0^2)}) \neq 0$ at $N = p_0^2$). Hence $Z_2$ admits no meromorphic continuation to $\mathbb{C} \times \mathbb{C}$.
   - **Formal refutation**: `Papers.arxiv_2309_05861.not_exists_meromorphic_univ_zetaBinaryForm_two` and `Papers.arxiv_2309_05861.exists_deg_ge_two_not_meromorphic_univ_zetaBinaryForm` (`NaturalBoundary.lean`), paired with the non-vacuity checks `Papers.arxiv_2309_05861.nonempty_zetaBinaryForm_index_two` (`BinaryForms.lean`) and `Papers.arxiv_2309_05861.zetaBinaryForm_two_two_two_re_pos` (`BinaryFormContinuation.lean`).
   - **Partial positive result proved**: Meromorphic continuation of $Z_d$ to `zetaMeroDomain` for every $d \in \mathbb{N}$ is proved in `Papers.arxiv_2309_05861.exists_meromorphic_zetaBinaryForm`.
   - **Downstream results not formalized**: Global extension of $Z_d$ past $\mathrm{Re}(s_2) = 0$ (`main.tex:88–90`) is replaced by unconditional partial continuation on `zetaMeroDomain`.

### 2. Repaired Section 2 Statement Discrepancies

1. **Divisor reduction conditions (`main.tex:134`, `arXiv:2309.05861v3`)**
   - **Discrepancy**: The displayed decomposition writes
     $$\sum_{\delta \mid B} \frac{1}{\delta^{s_1 + s_2 - 1}} \sum_{\substack{m, n = 1 \\ \gcd(m, B/\delta) = 1 \\ n \text{ odd, square-free}}}^\infty \frac{C_{A, B/\delta}(m, n)}{m^{s_1} n^{s_2}},$$
     omitting the conditions that $\delta$ is odd and square-free and that $\gcd(n, \delta) = 1$ in the inner sum. Since $n_{\mathrm{old}} = \delta n$ is odd and square-free if and only if $\delta$ is odd and square-free, $n$ is odd and square-free, and $\gcd(n, \delta) = 1$, even or non-square-free divisors $\delta \mid B$ do not contribute to $Z_{A, B}$, and inner indices with $\gcd(n, \delta) > 1$ correspond to non-square-free $\delta n$.
   - **Formal witnesses and repair**: `Papers.arxiv_2309_05861.erratum_line134_even_divisor_witness` (`(A, B) = (1, 2)`, $\delta = 2$) and `Papers.arxiv_2309_05861.erratum_line134_coprime_witness` (`(A, B) = (1, 3)`, $\delta = 3$, $n = 3$); repaired in `Papers.arxiv_2309_05861.zetaTwoVar_eq_sum_divisors` (`ZetaTwoVar.lean`).

2. **Dyadic local zeta formula for $\mathrm{ord}_2(A) = 1$ and $n \equiv -B \pmod 8$ (`main.tex:279`, `arXiv:2309.05861v3`)**
   - **Discrepancy**: Line 279 prints $Z_{n, A, B, 2}(s) = 1 + \frac{1}{2^s} + \frac{4 \cdot 2^{-2s}}{1 - 2^{-s}}$. At $k = 1$, $2^{k + 1} = 4$ and $n \equiv -B \pmod 4$, so Proposition 2.1(iii) gives $C(4, -n f_4(B)) = 2$, making the linear term $\frac{2}{2^s}$.
   - **Formal witness and repair**: `Papers.arxiv_2309_05861.localZetaPrime_two_ord_one_witness` (at $A = 2, B = 1, n = 7, s = 2$, evaluating to $11/6 \neq 19/12$); repaired in `Papers.arxiv_2309_05861.localZetaPrime_two_eq_of_ord_one` (`LocalZeta.lean`).

3. **Periodicity remark after Proposition 2.2 (`main.tex:340`, `arXiv:2309.05861v3`)**
   - **Discrepancy**: Line 340 states that when $B$ is odd the period $8A$ of $\gamma_{n, A, B, p}(X)$ can be replaced by $A$. However, the $p = 2$ factor still depends on $n \pmod 8$ and $(-nB / 2)$ even when $A$ and $B$ are both odd.
   - **Formal counterexample**: `Papers.arxiv_2309_05861.gammaFactor_period_A_counterexample` (`LocalZeta.lean`) at $A = 1, B = 1, p = 2, X = 1/4$, where $n_1 = 1 \equiv 3 = n_2 \pmod 1$ gives distinct $\gamma$ values ($3/4 \neq 11/8$).

4. **Euler factors omitted in global formula for $\zeta_{A, B}$ (`main.tex:346`, `arXiv:2309.05861v3`)**
   - **Discrepancy**: Line 346 writes $\zeta_{A, B}(s_1, s_2) = \frac{\zeta(s_1)}{\zeta(2s_1)} \sum_n a_{n, A, B}(s_1) L_{2AB}((-nB/\cdot), s_1) n^{-s_2}$, omitting the $p = 2$ Euler factor of $L(s_1, (-4nB/\cdot))$ (or $(1 + 2^{-s_1})^{-1}$ when $2 \mid B$) and $(1 + p^{-s_1})^{-1}$ for odd primes $p \mid B$.
   - **Formal witness and repair**: `Papers.arxiv_2309_05861.erratum_line346_euler_witness` (at $A = 1, B = 1, n = 1, s = 2$, where `corrCoeff 1 1 1 2 = 1` whereas `aCoeff 1 1 1 2 = 3/4`); repaired via `Papers.arxiv_2309_05861.corrCoeff` and `Papers.arxiv_2309_05861.dirichletZetaN_eq_mul_LFunction` (`ZetaOrthogonality.lean`).

5. **Reduction of $a_{n' t(I), A, B}(s_1)$ to modulus $8$ (`main.tex:401–405`, `arXiv:2309.05861v3`)**
   - **Discrepancy**: Lines 401–405 state that after factoring out $t(I) = \prod_{q \in I} q$ from $8A$, repeating the process reduces $a_{n' t(I), A, B}(s_1)$ to $A = 1$ with coefficients $A_n(s_1)$ invariant under $n_1 \equiv n_2 \pmod 8$. When the odd squarefull part $A_2$ of $A$ is greater than $1$, odd primes $p \mid A_2$ still divide $8A / t(I)$ and govern $\gamma_{n' t(I), A, B, p}$ via $(-nB/p)$.
   - **Formal witness and avoidance**: `Papers.arxiv_2309_05861.erratum_line405_mod8_counterexample` (`BinaryFormContinuation.lean`) at $A = 45 = 5 \cdot 3^2$, $B = 1$, $I = \{5\}$, $s_1 = 2$, where $n'_1 = 1 \equiv 17 = n'_2 \pmod 8$ both satisfy $\gcd(n', 2 \cdot 45) = 1$, yet `aCoeff (5 * 1) 45 1 2 = 225 / 104` while `aCoeff (5 * 17) 45 1 2 = 0`. In `Papers.arxiv_2309_05861.exists_meromorphic_zetaSubset`, each inclusion--exclusion fiber is instead continued directly on `zetaMeroDomain` via `Papers.arxiv_2309_05861.exists_meromorphic_fiberSeries` using modulus $8 \lvert A \rvert$.

## Module Map

All declarations live in `namespace Papers.arxiv_2309_05861` under [Papers/arxiv_2309_05861/](Papers/arxiv_2309_05861/):

- `BinaryForms.lean` — Degree-$d$ binary forms `BinaryForm`, positive integral forms `integralPosForms`, unipotent subgroup `gammaInf`, $\mathrm{SL}_2(\mathbb{Z})$ action, fundamental domain (`exists_gammaInf_smul_coeff_bounds`), Lemma 1.1 (`invI2_smul_gammaInf`), and `zetaBinaryForm` with odd-degree vanishing.
- `ModularSquares.lean` — Congruence counts `countQuadCongruence`, `countSqMod`, explicit odd modular inverse `oddModInv`, Proposition 2.1 (`countSqMod` multiplicativity and prime-power formulas), and upper bound `countQuadCongruence_le`.
- `LocalZeta.lean` — Single-variable Dirichlet series `dirichletZetaN`, local factors `localZetaPrime`, Euler product `dirichletZetaN_eq_tprod`, odd and dyadic closed forms (repaired line 279 witness `localZetaPrime_two_ord_one_witness`), and Proposition 2.2 (`gammaFactor` and line 340 counterexample `gammaFactor_period_A_counterexample`).
- `ZetaTwoVar.lean` — Two-variable series `zetaTwoVar`, absolute convergence and joint holomorphy on `{1 < s₁.re ∧ 1 < s₂.re}`, congruence series equivalence, repaired divisor decomposition `zetaTwoVar_eq_sum_divisors` (line 134 witnesses), and `zetaBinaryForm_even_eq` ($Z_{2k} = \frac{1}{2} Z_{4k, 2k-1}$).
- `ZetaOrthogonality.lean` — Variants `zetaCoprimeFilter`, `zetaCoprime`, `zetaTilde`, `zetaSubset`, exact Kronecker Euler product via `corrCoeff` (`dirichletZetaN_eq_mul_LFunction`, line 346 witness `erratum_line346_euler_witness`), inclusion--exclusion (`zetaCoprime_eq_zetaTilde_add_sum_subset`), and character-orthogonality $k$--$n$ swap.
- `HalfPlaneLBounds.lean` — Multivariate quotient meromorphy `IsMeromorphicOn`, polydisc pole-propagation `IsMeromorphicOn.no_dense_imag_poles`, imaginary-axis nonvanishing of $\zeta(s)$ and $L(s, \chi)$, prime-power separation bounds, and right-half-plane Dirichlet $L$-function growth bounds.
- `FiberContinuation.lean` — Open domain `zetaMeroDomain`, meromorphy algebra, regularized entire $L$-function `regL` with uniform compact bounds, and continuation of `fiberSeries` on `U₀` and `U₂`.
- `MeromorphicContinuation.lean` — Meromorphic continuation of `fiberSeries`, `oddSqfCoprimeSeries`, and `zetaTwoVar 1 0` to `zetaMeroDomain`.
- `NaturalBoundaryStrip.lean` — Accumulating imaginary-axis poles `imagPolePoint p₀`, uniform vertical-strip bounds along $z_0 + [0, 1/2]$, period-8 quotient representation `zetaTilde_eq_div_of_mod8_periodic`, and boundary polydisc propagation.
- `NaturalBoundaryResidue.lean` — Explicit mod-8 polynomial weights `wCoeff` for $A \in \{1, 4\}$ and dominated-convergence odd-$k$ residue limits as $\sigma \to 0^+$.
- `NaturalBoundary.lean` — Boundary residue Dirichlet series nonvanishing and standard-Lean-axioms refutations of global $\mathbb{C}^2$ meromorphy for $\tilde\zeta_{1, 1}$, $Z_{1, 1}$, and $Z_2$.
- `BinaryFormContinuation.lean` — Partial meromorphic continuations on `zetaMeroDomain` for `zetaCoprimeFilter`, `zetaTilde`, `zetaCoprime`, `zetaSubset`, `zetaTwoVar` (all coprime $A, B$), and `zetaBinaryForm` (all $d \in \mathbb{N}$), all-degree convergence/holomorphy for `zetaBinaryForm`, and the line 405 mod-8 counterexample `erratum_line405_mod8_counterexample`.
