# Characterization of Entire Solutions of Systems of Quadratic Trinomial Difference and Partial Differential Difference Equations in $\mathbb{C}^n$

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Goutam Haldar, *"Characterization of entire solutions of systems of quadratic trinomial difference and partial differential difference equations in $\mathbb{C}^n$"*, [`arXiv:2311.00011`](https://arxiv.org/abs/2311.00011) (`main.tex`).

## Scope

All declarations live inside `namespace Papers.arxiv_2311_00011`, live under `Papers/arxiv_2311_00011/`, and are proved completely under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

The formalization covers all compiled main theorems and examples in `main.tex`:

- **Theorem 3.1 (system `(3.1)`)**: Complete classification of finite-order transcendental entire solution pairs $(f, g)$ on $\mathbb{C}^n$ ($c \in \mathbb{C}^n$, $w^2 \neq 0, 1$, polynomial exponents $g_1, g_2 \in \mathbb{C}[z_1, \dots, z_n]$) into the single-exponential branch `(i)` and the two-exponential branches `(ii)(a)`–`(d)` and `(iii)(a)`–`(d)`.
- **Examples 3.1 and 3.2**: Verification of Example 3.1 ($n = 2$, $w = 3$, Branch `(i)`) and the repaired $c$-shift-periodic form of Example 3.2 ($n = 3$, $w = 2$, Branch `(ii)(a)`), together with a compiling counterexample showing that the unshifted polynomials in the source statement of Example 3.2 fail $c$-periodicity and `(3.1)` at $z = 0$ (see `## Formalization Notes`).
- **Theorem 3.2 (system `(3.2)`)**: Complete classification of non-degenerate ($\partial_{z_0}^k f \neq 0$, $\partial_{z_0}^k g \neq 0$) finite-order transcendental entire solution pairs $(f, g)$ on $\mathbb{C}^2$ ($k \ge 1$, $c \in \mathbb{C}^2$, $w^2 \neq 0, 1$) into `TrinomialPDDCase1`, `TrinomialPDDCase2`, and `TrinomialPDDCase3`, together with a compiling counterexample demonstrating why non-degeneracy is required (see `## Formalization Notes`).
- **Examples 3.3 and 3.4**: Explicit verification of Example 3.3 ($k = 1$, Branch `(i)`) and Example 3.4 ($k = 1$, $w = 2$, Branch `(ii)`).
- **Theorem 3.3 (system `(2.5)`)**: Complete repaired classification of finite-order transcendental entire non-$c$-periodic solution pairs $(f, g)$ on $\mathbb{C}^2$ ($k \ge 1$, $c \in \mathbb{C}^2$, $w^2 \neq 0, 1$), together with the zero-kernel specialization (`characterization_trinomial_pdd_difference_system_zero_kernel`) under $\partial_{z_0}^{2k} f = \mu f$, $\partial_{z_0}^{2k} g = \mu g$ ($\mu \neq 0$) and compiling counterexamples for every omitted hypothesis or sign factor in the source statement (see `## Formalization Notes`).
- **Example 3.5**: Explicit verification of Example 3.5 ($k = 2$, $w = 2$, $\alpha^2 = -2$, $\alpha c_0 + c_1 = (2m + 1)\pi i$) and its concrete specialization $c = (0, (2m + 1)\pi i)$.

*(Indexing convention: Lean `Fin n` is $0$-based, so coordinate $z_1, z_2, \dots, z_n$ in the source paper corresponds to `z 0, z 1, ..., z (n - 1)`.)*

## Module Map

| Source reference (`main.tex`) | Lean module | Main declarations |
|:--- |:--- |:--- |
| Section 3 (`A_1, A_2`, `(3.3)`–`(3.4)`), Proofs of Theorems 3.1–3.2 (`(4.1)`–`(4.7)`, `(4.21)`) | [`Papers/arxiv_2311_00011/Basic.lean`](Papers/arxiv_2311_00011/Basic.lean) | `trinomialA1`, `trinomialA2`, `trinomial_reconstruction`, `trinomial_factorization_mvPolynomial`, `IsShiftPeriodicPoly`, `translateMvPolynomial`, `mvPolynomial_eq_C_of_cexp_eq_const`, `exists_linear_add_periodic_of_shift_sub_eq_const_any`, `mvExpPolyDerivStep`, `iterate_partialDeriv_cexp_eval_finTwo`, `iterate_partialDeriv_cexp_affine_finTwo`, `iterate_partialDeriv_cexp_neg_affine_finTwo` |
| Section 3, Theorem 3.1 (`(3.1)`), lines 113–130 & 191–240 | [`Papers/arxiv_2311_00011/Theorem1.lean`](Papers/arxiv_2311_00011/Theorem1.lean) | `characterization_trinomial_difference_system` |
| Section 3, Examples 3.1 & 3.2, lines 132–136 | [`Papers/arxiv_2311_00011/Theorem1Examples.lean`](Papers/arxiv_2311_00011/Theorem1Examples.lean) | `trinomialA1_two`, `trinomialA2_two`, `example_trinomial_difference_case1`, `example_trinomial_difference_case2`, `example_trinomial_difference_case2_concrete`, `example_trinomial_difference_case2_literal_counterexample` |
| Section 3, Theorem 3.2 branch predicates, lines 137–152 | [`Papers/arxiv_2311_00011/Theorem2Defs.lean`](Papers/arxiv_2311_00011/Theorem2Defs.lean) | `TrinomialPDDCase1`, `TrinomialPDDCase2`, `TrinomialPDDCase3` |
| Section 3, Theorem 3.2 (`(3.2)`), lines 137–152 & 241–301 | [`Papers/arxiv_2311_00011/Theorem2.lean`](Papers/arxiv_2311_00011/Theorem2.lean) | `characterization_trinomial_pdd_system` |
| Section 3, Examples 3.3 & 3.4, lines 154–157 | [`Papers/arxiv_2311_00011/Theorem2Examples.lean`](Papers/arxiv_2311_00011/Theorem2Examples.lean) | `example_trinomial_pdd_case1`, `example_trinomial_pdd_case2` |
| Section 3, Theorem 3.3 (`(2.5)`), Case 1 & helpers, lines 158–166 & 302–324 | [`Papers/arxiv_2311_00011/Theorem3Case1.lean`](Papers/arxiv_2311_00011/Theorem3Case1.lean) | `solve_four_term_shift_cexp`, `pderiv0_nonzero_case1` |
| Section 3, Theorem 3.3 (`(2.5)`), Case 2, lines 325–347 | [`Papers/arxiv_2311_00011/Theorem3Case2.lean`](Papers/arxiv_2311_00011/Theorem3Case2.lean) | `pderiv0_nonzero_case2` |
| Section 3, Theorem 3.3 & Example 3.5, lines 158–169 & 302–347 | [`Papers/arxiv_2311_00011/Theorem3.lean`](Papers/arxiv_2311_00011/Theorem3.lean) | `characterization_trinomial_pdd_difference_system`, `characterization_trinomial_pdd_difference_system_zero_kernel`, `example_trinomial_pdd_difference_case2`, `example_trinomial_pdd_difference_case2_concrete` |
| Counterexamples for Theorem 3.2 | [`Papers/arxiv_2311_00011/ErrataTheorem2.lean`](Papers/arxiv_2311_00011/ErrataTheorem2.lean) | `counterexample_theorem2_degenerate_derivative` |
| Counterexamples for Theorem 3.3 | [`Papers/arxiv_2311_00011/Errata.lean`](Papers/arxiv_2311_00011/Errata.lean), [`Papers/arxiv_2311_00011/ErrataTheorem3.lean`](Papers/arxiv_2311_00011/ErrataTheorem3.lean) | `SolvesTrinomialPDDDiffSystem`, `counterexample_theorem3_odd_k_sign`, `counterexample_theorem3_kernel_perturbation`, `counterexample_theorem3_alpha_zero` |

## Formalization Notes

The items below document mathematical discrepancies identified in the compiled LaTeX source (`main.tex`, `arXiv:2311.00011`), together with compiling Lean 4 counterexamples on genuine carriers satisfying all standing hypotheses of the paper and the corresponding amended statements.

---

### 1. Example 3.2 (`main.tex`, Section 3, lines 134–136)

- **Note**: For $n = 3$, $w = 2$, $L_1(z) = z_1 + z_2 + z_3$, $L_2(z) = z_1 + z_2 - z_3$, and $c = (\pi i, 2\pi i, -\pi i)$, the source specifies
  $$\Phi(z) = -\pi^2(z_1 - z_2)^2 + i\pi^3(z_1 + z_2)^3 + \pi^4(z_2 - z_3)^4, \qquad \Psi(z) = \pi^4(z_1 + 2z_2 - z_3)^2,$$
  and writes $d_3, d_1$ in place of $d_4, d_2$ in the exponents of $g(z)$. Because the linear forms $z_1 - z_2$, $z_1 + z_2$, $z_2 - z_3$, and $z_1 + 2z_2 - z_3$ have non-zero inner products with $c = (\pi i, 2\pi i, -\pi i)$ (namely $-\pi i, 3\pi i, 3\pi i, 6\pi i$), neither $\Phi$ nor $\Psi$ is $c$-shift-periodic, and the first equation of `(3.1)` fails at $z = 0$ (for $d_1 = 0, d_2 = -2\pi i, d_3 = 0, d_4 = -4\pi i$).
- **Counterexample**: [`Papers.arxiv_2311_00011.example_trinomial_difference_case2_literal_counterexample`](Papers/arxiv_2311_00011/Theorem1Examples.lean) proves `¬ IsShiftPeriodicPoly c Φ_lit`, `¬ IsShiftPeriodicPoly c Ψ_lit`, and `f 0 ^ 2 + 2 * w * f 0 * g (0 + c) + g (0 + c) ^ 2 ≠ Complex.exp (MvPolynomial.eval 0 g₁)`.
- **Formalized statement**: [`Papers.arxiv_2311_00011.example_trinomial_difference_case2`](Papers/arxiv_2311_00011/Theorem1Examples.lean) and [`Papers.arxiv_2311_00011.example_trinomial_difference_case2_concrete`](Papers/arxiv_2311_00011/Theorem1Examples.lean) establish the example for any $c$-shift-periodic polynomials $\Phi, \Psi$ (instantiated with $c$-orthogonal forms $2z_1 - z_2$, $z_1 + z_3$, $z_2 + 2z_3$ and $z_1 - z_2 - z_3$), writing exponents $d_3, d_1$ in $g(z)$ (equal to $d_4, d_2$ modulo $2\pi i$ under $d_1 - d_2 = 2\pi i$ and $d_3 - d_4 = 4\pi i$, matching Case `(ii)(a)` of Theorem 3.1).

---

### 2. Theorem 3.2 (`main.tex`, Section 3, lines 137–152, Eq. `(3.2)`)

- **Note**: Theorem 3.2 omits the non-degeneracy condition $\frac{\partial^k f}{\partial z_1^k} \not\equiv 0$ and $\frac{\partial^k g}{\partial z_1^k} \not\equiv 0$. In $\mathbb{C}^2$, a function independent of $z_1$ can still be transcendental entire of finite order (for example, $e^{z_2}$). When $\frac{\partial^k f}{\partial z_1^k} \equiv \frac{\partial^k g}{\partial z_1^k} \equiv 0$, system `(3.2)` reduces to $g(z + c)^2 = e^{g_1(z)}$ and $f(z + c)^2 = e^{g_2(z)}$, which admits solutions excluded from all three families `(i)`–`(iii)` (since Branch `(i)` requires $a_1 \neq 0$, while Branches `(ii)` and `(iii)` require $e^{L_1(c)} = \pm a_1^k \neq 0$ or $\pm A_2 a_1^k / A_1 \neq 0$).
- **Counterexample**: [`Papers.arxiv_2311_00011.counterexample_theorem2_degenerate_derivative`](Papers/arxiv_2311_00011/ErrataTheorem2.lean) constructs $k = 1$, $w = 2$, $c = (1, 2\pi i)$, $g_1(z) = g_2(z) = 2z_2$, and $f(z) = g(z) = e^{z_2}$, proving that $(f, g)$ is finite-order transcendental entire on $\mathbb{C}^2$ and solves `(3.2)`, yet satisfies `¬ TrinomialPDDCase1`, `¬ TrinomialPDDCase2`, and `¬ TrinomialPDDCase3`.
- **Formalized statement**: [`Papers.arxiv_2311_00011.characterization_trinomial_pdd_system`](Papers/arxiv_2311_00011/Theorem2.lean) adds `(hfd : (TauCeti.partialDeriv 0)^[k] f ≠ 0)` and `(hgd : (TauCeti.partialDeriv 0)^[k] g ≠ 0)` and establishes the complete three-branch classification.

---

### 3. Theorem 3.3 (`main.tex`, Section 3, lines 158–166, Eq. `(2.5)`)

Four distinct issues occur in the statement of Theorem 3.3:

1. **Missing $(-1)^k$ phase factor in Branch `(i)` for odd $k$**:
   - **Note**: In `main.tex` line 161, the second exponential term in $f(z)$ and $g(z)$ carries coefficient $+A_2$ instead of $(-1)^k A_2$. Differentiating $k$ times with respect to $z_1$ multiplies $e^{-(L(z) + \Phi_1(z_2) + \gamma)}$ by $(-\alpha)^k = (-1)^k \alpha^k$, so reconstructing `(4.39)` requires $(-1)^k A_2$ in $f$ and $g$.
   - **Counterexample**: [`Papers.arxiv_2311_00011.counterexample_theorem3_odd_k_sign`](Papers/arxiv_2311_00011/Errata.lean) exhibits $k = 1$, $w = 2$, $\alpha = -2\sqrt{3}$, and $c = (\frac{\log(7 + 4\sqrt{3})}{\alpha}, 0)$, where $f(z) = g(z) = \frac{A_1 e^{\alpha z_1} - A_2 e^{-\alpha z_1}}{\sqrt{2}\alpha}$ solves `(2.5)` and violates the un-signed $+A_2$ formula of Branch `(i)`.
2. **Parity condition `Even k` in Branch `(ii)`**:
   - **Note**: `main.tex` line 163 states that $k$ is an even positive integer in Branch `(ii)` (as proved in Section 4 of `main.tex`, line 336), which is formalized explicitly as `Even k ∧ ...` in the second disjunct.
3. **Omitted additive kernel remainders $P_f, P_g \in \ker(\partial_{z_1}^k) \cap \ker(\Delta_c)$**:
   - **Note**: System `(2.5)` depends on $(f, g)$ only through $\partial_{z_1}^k f$, $\partial_{z_1}^k g$, $\Delta_c f(z) = f(z+c) - f(z)$, and $\Delta_c g(z) = g(z+c) - g(z)$. Adding any entire functions $P_f, P_g$ annihilated by both $\partial_{z_1}^k$ and $\Delta_c$ preserves `(2.5)`, finite order, transcendence, and non-$c$-periodicity, whereas `main.tex` lines 161–164 omit $P_f, P_g$.
   - **Counterexample**: [`Papers.arxiv_2311_00011.counterexample_theorem3_kernel_perturbation`](Papers/arxiv_2311_00011/ErrataTheorem3.lean) perturbs a Branch-`(ii)` solution ($k = 2$, $w = 2$, $c = (1, 2\pi i)$, $\alpha = i\sqrt{2}$) by $P_f(z) = e^{z_2}$ and proves that $(f_0 + P_f, g_0)$ solves `(2.5)` without being a 2-exponential sum.
4. **Omitted degenerate $\alpha = 0$ solution family**:
   - **Note**: Both branches in `main.tex` lines 161–164 divide by $\alpha^k$ and require $\alpha \neq 0$, omitting the family where $\partial_{z_1} p_1 \equiv \partial_{z_1} p_2 \equiv 0$, in which $\partial_{z_1}^k f$, $\partial_{z_1}^k g$, $\Delta_c f$, and $\Delta_c g$ are exponential combinations in $z_2$ alone and $f, g$ grow linearly in $z_1$ and $z_2$.
   - **Counterexample**: [`Papers.arxiv_2311_00011.counterexample_theorem3_alpha_zero`](Papers/arxiv_2311_00011/ErrataTheorem3.lean) constructs $k = 1$, $w = 2$, $c = (0, 2\pi i)$, and $f(z) = g(z) = z_1 U(z_2) + \frac{z_2}{2\pi i} V(z_2)$, proving that $(f, g)$ is finite-order transcendental entire and non-$c$-periodic, solves `(2.5)`, and has $\partial_{z_1} f(z_1, z_2) = \partial_{z_1} f(0, z_2)$ independent of $z_1$.

- **Amended statements**: [`Papers.arxiv_2311_00011.characterization_trinomial_pdd_difference_system`](Papers/arxiv_2311_00011/Theorem3.lean) incorporates the $(-1)^k$ factor, `Even k`, the kernel remainders $P_f, P_g$, and the $\alpha = 0$ branch; [`Papers.arxiv_2311_00011.characterization_trinomial_pdd_difference_system_zero_kernel`](Papers/arxiv_2311_00011/Theorem3.lean) recovers the pure two-branch form without $P_f, P_g$ or $\alpha = 0$ under the additional eigen-condition $\partial_{z_1}^{2k} f = \mu f$, $\partial_{z_1}^{2k} g = \mu g$ ($\mu \neq 0$).

---

### 4. Example 3.5 (`main.tex`, Section 3, lines 168–169)

- **Note**: Example 3.5 writes $c_1 + c_2 = (2m + 1)\pi i$ while taking $L(z) = \alpha z_1 + z_2 + 1$ ($\alpha^2 = -2$), where Branch `(ii)` requires $e^{L(c)} = 1 + e^{-\eta}\alpha^2 = 1 - 2 = -1$, i.e., $\alpha c_1 + c_2 = (2m + 1)\pi i$.
- **Amended statements**: [`Papers.arxiv_2311_00011.example_trinomial_pdd_difference_case2`](Papers/arxiv_2311_00011/Theorem3.lean) proves the example under $\alpha c_0 + c_1 = (2m + 1)\pi i$, and [`Papers.arxiv_2311_00011.example_trinomial_pdd_difference_case2_concrete`](Papers/arxiv_2311_00011/Theorem3.lean) instantiates $c = (0, (2m + 1)\pi i)$, where both $c_0 + c_1 = (2m + 1)\pi i$ and $\alpha c_0 + c_1 = (2m + 1)\pi i$ hold simultaneously.

## Source & Attribution

- **Title**: *Characterization of entire solutions of systems of quadratic trinomial difference and partial differential difference equations in $\mathbb{C}^n$*
- **Author(s)**: Goutam Haldar
- **Copyright**: Copyright © 2023 Goutam Haldar (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.00011 (`arXiv:2311.00011v1`); arXiv math.CV (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
