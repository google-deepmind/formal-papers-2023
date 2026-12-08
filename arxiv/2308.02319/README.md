# `arxiv-2308.02319` — On the Number of Irreducible Representations of $\mathfrak{su}(3)$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, standard Lean axioms: `propext`, `Classical.choice`, `Quot.sound`) formalization of:

> Walter Bridges, Kathrin Bringmann, and Johann Franke, *On the number of irreducible representations of $\mathfrak{su}(3)$*, *Acta Arithmetica* (2024), DOI `10.4064/aa230813-9-4` (`arXiv:2308.02319`).

## Formalization Notes

Source file: `main.tex` (Walter Bridges, Kathrin Bringmann, and Johann Franke, *On the number of irreducible representations of $\mathfrak{su}(3)$*, *Acta Arithmetica* (2024), DOI `10.4064/aa230813-9-4`, `arXiv:2308.02319`).

---

### Index Convention Note: $j, k \in \mathbb{N}_0$ vs. $j, k \ge 1$ for $W_{j,k}$

1. **Source location and verbatim quote (`main.tex`, Section 1, lines 377–380)**:
   > The irreducible representations of the Lie algebra $\mathfrak{su}(3)$ are a family of representations $W_{j,k}$ of dimension $\frac{jk(j+k)}{2}$ for $j,k\in\mathbb{N}_0$ (see \cite[Theorem 6.27]{Hall}). Let $r(n)$ denote the number of $n$-dimensional representations of $\mathfrak{su}(3)$. Then
   > \[
   > \sum_{n \geq 0} r(n)q^n = \prod_{j,k\geq 1} \frac{1}{1-q^{\frac{jk(j+k)}{2}}}.
   > \]

2. **Mathematical explanation**:
   - Throughout `main.tex`, $\mathbb{N}_0$ denotes the nonnegative integers $\{0, 1, 2, \dots\}$ (as also used in `\frac{1}{2} - \mathbb{N}_0` on line 445).
   - When $j = 0$ or $k = 0$, the expression $\frac{jk(j+k)}{2}$ evaluates to $0$. However, every irreducible representation of a Lie algebra is nontrivial by definition (since the zero space $\{0\}$ has no proper nontrivial submodules, violating `Nontrivial M`), so its complex dimension is strictly positive ($\ge 1$).
   - In Hall (*Lie Groups, Lie Algebras, and Representations*, 2nd ed., Theorem 6.27), the finite-dimensional irreducible representations of $\mathfrak{sl}(3, \mathbb{C}) \cong \mathbb{C} \otimes_{\mathbb{R}} \mathfrak{su}(3)$ are indexed by pairs of nonnegative integers $(m_1, m_2) \in \mathbb{N}_0^2$ with dimension $\frac{1}{2}(m_1 + 1)(m_2 + 1)(m_1 + m_2 + 2)$. Shifting to $j = m_1 + 1 \ge 1$ and $k = m_2 + 1 \ge 1$ yields the formula $\frac{jk(j+k)}{2}$ over $(j, k) \in \mathbb{N}_{\ge 1}^2$, matching the product in line 379 and the definition of $\varrho(n)$ in line 401 of `main.tex`.

3. **Compiling counterexample witness (`Papers/arxiv_2308_02319/Representations.lean`)**:
   - `Papers.arxiv_2308_02319.not_exists_zero_dim_irreducible_rep`: proves that no irreducible complex representation of `su3LieAlgebra` has `Module.finrank ℂ M = 0` or `Module.rank ℂ M = 0`, whereas `j * k * (j + k) / 2 = 0` whenever `j = 0 ∨ k = 0`.

4. **Sharp amended definitions and classification (`Papers/arxiv_2308_02319/Representations.lean`)**:
   - `Papers.arxiv_2308_02319.su3IrredRep (j k : ℕ+)` indexes $W_{j,k}$ by positive integers $(j, k) \in \mathbb{N}_+^2$ (corresponding to highest weight $(j - 1)\omega_0 + (k - 1)\omega_1$).
   - `Papers.arxiv_2308_02319.finrank_su3IrredRep` establishes $\dim_{\mathbb{C}} W_{j,k} = jk(j+k)/2 \ge 1$.
   - `Papers.arxiv_2308_02319.existsUnique_equiv_su3IrredRep` establishes Hall Theorem 6.27: every finite-dimensional irreducible complex representation of $\mathfrak{su}(3)$ is isomorphic to $W_{j,k}$ for a unique pair $(j, k) \in \mathbb{N}_+^2$.
   - `Papers.arxiv_2308_02319.card_su3IrredRep_classes_eq_varrho` identifies the number of isomorphism classes of $n$-dimensional irreducible complex representations with `varrho n`.

## Source & Attribution

- **Title**: *On the number of irreducible representations of $\mathfrak{su}(3)$*
- **Author(s)**: Walter Bridges, Kathrin Bringmann, Johann Franke
- **Copyright**: Copyright © 2024 Walter Bridges, Kathrin Bringmann, Johann Franke (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.02319 (`arXiv:2308.02319v1`); DOI: https://doi.org/10.4064/aa230813-9-4; Acta Arithmetica (Rank #212)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results in this formalization are proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero extra axioms. In particular:
- The paper's main asymptotic theorem (`\label{T:Main}`, `summatory_varrho_asymptotic` and its explicit quantitative bound `abs_summatory_varrho_sub_main_le`) and the Section 2 Remark integral identity (`remark_integral_identity`) are proved directly by combining the hyperbola lattice decomposition, Abel partial summation, an elementary antiderivative and elliptic curve involution with Beta/Gamma evaluations for $F(0)$, and the Euler–Maclaurin fractional-part representation of $\zeta(1/2)$ (`PaperLib.NumberTheory.LSeries.FractionalIntegral`).
- The leading-term equivalence `\eqref{E:mainterm}` (`summatory_varrho_main_term_isEquivalent`) is deduced directly from the main asymptotic theorem without invoking Romik's Theorem 1.2(3) or the Ikehara–Wiener Tauberian theorem.
- External historical motivation quoted in Section 1—namely Romik's asymptotic theorem for unrestricted representations (`\cite{Ro}`, Theorem 1.1) and the two open research questions concluding Section 1—are background context not proved in the paper.

## Module Architecture

All paper-local declarations live in `namespace Papers.arxiv_2308_02319`. Reusable infrastructure is imported from `PaperLib.NumberTheory.LSeries.FractionalIntegral` (for the fractional-part integral representation of $\zeta(s)$ and $\zeta(1/2)$) and `PaperLib.NumberTheory.ArithmeticDirichletSeries.HyperbolaMethod` (for `ArithmeticFunction.summatory` and Dirichlet's divisor asymptotic).

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2308_02319/` | Public re-export umbrella for all 6 leaf modules. |
| `Sl3Weights.lean` | Root system, simple coroots, positive base `slThreePositiveBase`, dominant integral weights, Weyl dimension formula `finrank_irreducibleQuotient_slThree`, and highest-weight classification `existsUnique_equiv_irreducibleQuotient_slThree` for `SpecialLinear.sl (Fin 3) K`. |
| `Representations.lean` | Skew-Hermitian traceless Lie algebra `su3LieAlgebra`, complexification equivalence `su3ComplexificationEquiv`, representation correspondence `su3ComplexRepEquiv`, irreducible representations `su3IrredRep j k` ($W_{j,k}$), Hall Theorem 6.27 (`existsUnique_equiv_su3IrredRep`), `card_su3IrredRep_classes_eq_varrho`, zero-dimension index witness `not_exists_zero_dim_irreducible_rep`, and direct-sum multiplicity bijection `nonempty_quotient_su3RepSetoid_equiv` for `r(n)`. |
| `GeneratingFunctions.lean` | Finite-dimensional representation transport `exists_equiv_su3ComplexRep_of_finrank`, infinite-product generating functions for `r(n)` and integer partitions `p(n)`, and absolute convergence and Dirichlet series identity for the Witten zeta series `wittenZetaSu3` on $\mathrm{Re}(s) > 2/3$. |
| `HyperbolaLattice.lean` | Irreducible dimension-counting arithmetic function `varrho`, parity divisibility `two_dvd_mul_mul_add`, lattice-point identities, symmetric hyperbola decomposition `summatory_varrho_eq_hyperbola`, and explicit $O(x^{1/3})$ simplified hyperbola bound `abs_summatory_varrho_sub_hyperbola_sum_le`. |
| `EllipticBetaIntegral.lean` | Tail integral `ellipticTailIntegral` ($F(y)$), integrability on $[0, 1/2]$, quantitative near-zero expansion `abs_ellipticTailIntegral_sub_le` ($O(y^{7/2})$), and direct antiderivative + elliptic involution + Beta/Gamma proof of `remark_integral_identity`. |
| `Asymptotics.lean` | Abel partial summation `abel_summation_hyperbola_sqrt`, change of variables `integral_hyperbola_eq_ellipticTailIntegral`, fractional-part integral split `fracpart_integral_split`, quantitative and asymptotic main theorems (`abs_summatory_varrho_sub_main_le`, `summatory_varrho_asymptotic_real`, `summatory_varrho_asymptotic`), leading-term equivalence (`summatory_varrho_main_term_isEquivalent`), and Dirichlet's divisor asymptotic (`summatory_divisor_asymptotic`). |

## Source Correspondence Table

| Source item (`main.tex`) | Lean declaration(s) (`Papers.arxiv_2308_02319.*`) | Notes |
|:--- |:--- |:--- |
| Section 1, Hall Theorem 6.27 (`lines 377–378`) | `su3LieAlgebra`, `su3ComplexificationEquiv`, `su3ComplexRepEquiv`, `su3IrredRep`, `finrank_su3IrredRep`, `existsUnique_equiv_su3IrredRep`, `not_exists_zero_dim_irreducible_rep` | Classifies irreducible complex $\mathfrak{su}(3)$-representations by $(j, k) \in \mathbb{N}_{\ge 1}^2$ with $\dim W_{j,k} = jk(j+k)/2$; resolves the `ℕ₀` index typo in `## Formalization Notes`. |
| Section 1, `\label{E:rngenfn}` (`lines 378–380`) | `unrestrictedRepCount`, `unrestrictedRepCount_eq_card_finsupp`, `unrestrictedRepCount_zero`, `unrestrictedRepCount_one`, `unrestrictedRepCount_powerSeries_eq_tprod`, `unrestrictedRepCount_powerSeries_complex_eq_tprod` | Direct-sum multiplicity bijection and formal power-series infinite-product identity for $r(n)$. |
| Section 1, Witten zeta series (`lines 381–384`) | `wittenZetaSu3`, `summable_wittenZetaSu3`, `wittenZetaSu3_eq_tsum_varrho` | Series $\zeta_{\mathfrak{su}(3)}(s) = \sum_{j,k \ge 1} (jk(j+k)/2)^{-s}$, absolute convergence for $\mathrm{Re}(s) > 2/3$, and Dirichlet series $\sum_{n \ge 1} \varrho(n) n^{-s}$. |
| Section 1, `\label{E:pngenfn}` (`lines 393–396`) | `partition_card_eq_card_finsupp`, `partition_powerSeries_eq_tprod`, `partition_powerSeries_complex_eq_tprod` | Euler's partition generating function via `Nat.Partition`. |
| Section 1, $\varrho(n)$ & divisor comparison (`lines 399–411`) | `varrho`, `card_su3IrredRep_classes_eq_varrho`, `summatory_divisor_asymptotic` | Dimension count $\varrho(n)$ and Dirichlet's two-term asymptotic for $d(n)$. |
| Section 1, Theorem `\label{T:Main}` (`lines 415–420`) | `abs_summatory_varrho_sub_main_le`, `summatory_varrho_asymptotic_real`, `summatory_varrho_asymptotic` | Main $O(x^{1/3})$ asymptotic formula (explicit bound $13 x^{1/3}$ for $x \ge 1$, real and complex forms). |
| Section 2, `\label{E:mainterm}` (`lines 441–448`) | `summatory_varrho_main_term_isEquivalent` | Leading-term equivalence $\sum_{1 \le n \le x} \varrho(n) \sim \frac{2^{2/3}\sqrt{3}\,\Gamma(1/3)^3}{4\pi} x^{2/3}$. |
| Section 2, `\label{E:hyperbolasymplified}` (`lines 450–463`) | `two_dvd_mul_mul_add`, `summatory_varrho_eq_card_lattice`, `hyperbolaBound`, `summatory_varrho_eq_hyperbola`, `abs_summatory_varrho_sub_hyperbola_sum_le`, `summatory_varrho_hyperbola_asymptotic` | Parity divisibility, symmetric hyperbola decomposition at $x^{1/3}$, and $O(x^{1/3})$ square-root sum reduction. |
| Section 2, Abel summation & `\label{E:sqrtsum}` (`lines 464–489`) | `abel_summation_hyperbola_sqrt`, `abs_hyperbola_sqrt_sum_sub_abel_le`, `ellipticTailIntegral`, `integral_hyperbola_eq_ellipticTailIntegral`, `abs_ellipticTailIntegral_sub_le`, `abs_hyperbola_sqrt_sum_sub_elliptic_le` | Abel partial summation, substitution $t = 2x^{1/3}r$, and $O(y^{7/2})$ near-zero expansion of $F(y)$. |
| Section 2, `\label{E:fracpartint}` & $\zeta(1/2)$ (`lines 490–528`) | `fracpart_integral_split`, `abs_hyperbola_sqrt_sum_sub_asymptotic_le`, `RiemannZeta.riemannZeta_one_half_re_eq`, `RiemannZeta.riemannZeta_one_half_im_eq` | Split of the $\{t\}$-integral and evaluation via the Euler–Maclaurin representation of $\zeta(1/2)$. |
| Section 2, Remark (`lines 531–536`) | `ellipticTailIntegral_zero_eq`, `remark_integral_identity` | Direct evaluation $\int_0^{1/2} \frac{2t^{5/2} - t^{-1/2}}{\sqrt{1 + t^3}}\, dt = \frac{3}{4} - \frac{2^{2/3}\sqrt{3}\,\Gamma(1/3)^3}{8\pi}$. |
