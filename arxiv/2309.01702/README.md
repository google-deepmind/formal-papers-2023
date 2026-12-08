# Lean 4 Formalization of `arXiv:2309.01702`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Pascal Remy and Maria Suwińska, *On Gevrey regularity of solutions
for inhomogeneous nonlinear moment partial differential equations* (`arXiv:2309.01702v1`, submitted
2023-09-04, `nonlinear_moment_PDE_V11.tex`).

## Scope

- **Scope**: 100% of compiled definitions, lemmas, propositions, theorems, corollaries, and worked
  examples in `nonlinear_moment_PDE_V11.tex` (Sections 2–6),
  including Theorem 5.7 (both the upper Gevrey regularity characterization and optimality lower
  bound), Corollary 5.8, Examples 5.9–5.11 (semilinear regular moment heat, generalized regular
  moment Boussinesq, generalized regular moment Burgers–KdV, KdV, and Burgers equations), and the
  Section 6.3 Cauchy–Kovalevskaya comparison example. Every theorem is proved under standard Lean
  axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.
- **Namespace**: All declarations are placed inside `namespace Papers.arxiv_2309_01702` and
  exported through `Papers/arxiv_2309_01702/`.
- **Formalization notes**: Eight minor source discrepancies in the literal compiled LaTeX are documented in
  `## Formalization Notes`, each paired with a counterexample proved under standard Lean
  axioms and the sharp amended statement used to complete all downstream results.

## Module Structure

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2309_01702/` | Umbrella module re-exporting all 16 submodules. |
| `Papers/arxiv_2309_01702/Polydisc.lean` | Holomorphic functions on open polydiscs $D_{\rho_1,\ldots,\rho_N}$, Taylor expansions, Cauchy estimates, and restriction maps. |
| `Papers/arxiv_2309_01702/SpacetimeDeriv.lean` | Analytic functions on $D_{\rho_0,\rho_1,\ldots,\rho_N}$, embedding into $\mathcal{O}(D_{\rho_1,\ldots,\rho_N})[[t]]$, and partial derivatives. |
| `Papers/arxiv_2309_01702/FussCatalan.lean` | Fuss–Catalan tree identities and convergence of nonlinear majorant fixed-point series. |
| `Papers/arxiv_2309_01702/NagumoNorms.lean` | Modified Nagumo norms (Definition 4.2), norm axioms (Proposition 4.4), binomial identities (Lemmas 4.5–4.6), product estimate (Proposition 4.7, Corollary 4.9), and supremum-norm control (Proposition 4.13). |
| `Papers/arxiv_2309_01702/MomentFunctions.lean` | Kernel pairs of order $s < 2$ and $s > 0$ (Definitions 2.1, 2.3, 2.4) and moment sequence Gamma bounds (Proposition 2.6). |
| `Papers/arxiv_2309_01702/RegularMoments.lean` | Classical Mittag-Leffler / Gamma kernels (Example 2.5), regular moment functions (Definition 2.7), and Stirling regularity of $\Gamma(1 + s\lambda)$ (Example 2.8). |
| `Papers/arxiv_2309_01702/MomentDeriv.lean` | Moment differential operators $\partial_{m_0;t}$ and $\partial_{m;x}^q$ (Definition 2.9) and preservation of analyticity (Proposition 2.10). |
| `Papers/arxiv_2309_01702/NagumoDeriv.lean` | Modified Nagumo norm estimates for moment derivatives (Proposition 4.10, Corollary 4.11) and Gevrey series (Proposition 4.12). |
| `Papers/arxiv_2309_01702/GevreySeries.lean` | $\sigma$-Gevrey formal power series (Definition 3.1), differential subalgebra structure (Proposition 3.3), and stability under moment derivatives (Proposition 3.4, Corollary 3.5). |
| `Papers/arxiv_2309_01702/NewtonPolygon.lean` | Nonlinear moment PDEs `(EQ1)`, formal well-posedness (Proposition 5.1), moment Newton polygon (Definition 5.2), `ASS1` (Assumption 5.3), geometric structure (Proposition 5.4), critical value $\sigma_c$ (Definition 5.5), and Newton-polygon inequality (Proposition 5.6). |
| `Papers/arxiv_2309_01702/RegularityUpper.lean` | Section 6.1 Steps 1–2 recurrence bounds for the proof of Theorem 5.7(1). |
| `Papers/arxiv_2309_01702/OptimalityCore.lean` | Section 6.2 extremal function (Lemma 6.5), lower-bound construction (Proposition 6.6), and factorial product inequality (Lemma 6.8). |
| `Papers/arxiv_2309_01702/MainTheorem.lean` | Section 6.1 Steps 3–4 majorant series (Lemma 6.1, Propositions 6.2–6.3, Corollary 6.4), Theorem 5.7(1)–(2) (`gevreyRegularity_iff_of_ge_criticalValue`, `isGevreyOrder_criticalValue_of_le`, `theorem_5_7_optimality`, `exists_optimality_pde_witness`), and Corollary 5.8 (`formalSolution_convergent_or_gevrey_of_convergent`, `formalSolution_convergent_or_gevrey_of_analytic`). |
| `Papers/arxiv_2309_01702/Examples.lean` | Examples 5.9, 5.10, 5.11 (including regular moment KdV and Burgers), Section 6.3 Cauchy–Kovalevskaya comparison example `(EQExKC)`, and Section 5 formalization notes disproofs. |
| `Papers/arxiv_2309_01702/ErrataDisproofs.lean` | Counterexamples for minor source discrepancies in Sections 2–4. |
| `Papers/arxiv_2309_01702/Section6Errata.lean` | Counterexamples and repaired lower bound for minor proof-line discrepancies in Section 6. |

## Formalization Notes

Source file: `nonlinear_moment_PDE_V11.tex` (`arXiv:2309.01702v1`,
submitted 2023-09-04; Pascal Remy and Maria Suwińska, *On Gevrey regularity of solutions for
inhomogeneous nonlinear moment partial differential equations*).

Every item below documents a minor discrepancy in the literal compiled LaTeX, accompanied by
a counterexample proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
within `namespace Papers.arxiv_2309_01702`, together with the sharp amended statement used to
complete all downstream proofs in the paper.

1. **Definition 2.1, item 2(b) (`nonlinear_moment_PDE_V11.tex:175`) —
   integrability at zero vs. infinity for $t^{-1} E(t)$.**
   The compiled text states that "$t^{-1}E(t)$ is integrable at zero in $S_\pi(\pi(2-s))$". Because
   $E(t) = \sum_{j \ge 0} t^j / m(j)$ with $m(0) = 1$ satisfies $E(0) = 1$, the integrand
   $t^{-1}E(t)$ behaves like $t^{-1}$ near $t = 0$ and is never integrable near zero along any ray
   in $S_\pi(\pi(2-s))$. As in Balser (Section 5.5), the intended condition is integrability at
   infinity along rays in $S_\pi(\pi(2-s))$.
   - **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_01702.not_integrable_inv_mul_classicalKernel_E_near_zero`
     (`Papers/arxiv_2309_01702/ErrataDisproofs.lean`).
   - **Formalization**: `Papers.arxiv_2309_01702.KernelPairLtTwo.E_integrable_infty`
     (`Papers/arxiv_2309_01702/MomentFunctions.lean`).

2. **Proposition 2.6, Eq. (4) (`nonlinear_moment_PDE_V11.tex:223`) —
   shifted-order Gamma macro `\G{j}`.**
   The display invokes `\G{j}`, defined at `nonlinear_moment_PDE_V11.tex:68` as
   `\Gamma(1+(s+1)#1)`, yielding $c a^j \Gamma(1 + (s + 1)j) \le m(j) \le C A^j \Gamma(1 + (s + 1)j)$
   instead of $\Gamma(1 + s j)$. For the classical order-$1$ moment function $m(\lambda) = \Gamma(1 + \lambda)$,
   $m(j) = j!$ cannot satisfy $c a^j (2j)! \le j!$ for all $j \ge 0$.
   - **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_01702.not_exists_gamma_shift_one_bounds`
     (`Papers/arxiv_2309_01702/ErrataDisproofs.lean`).
   - **Formalization**: `Papers.arxiv_2309_01702.IsMomentFunction.exists_gamma_bounds`
     (`Papers/arxiv_2309_01702/MomentFunctions.lean`), using $\Gamma(1 + s j)$.

3. **Example 2.8 (`nonlinear_moment_PDE_V11.tex:244–250`) — Stirling ratio inequalities at
   $j = 0$.**
   With $\mathbb{N} = \{0, 1, 2, \dots\}$ (`nonlinear_moment_PDE_V11.tex:134`), the displayed upper
   and lower bounds for $\Gamma(1 + js) / \Gamma(1 + js - s)$ against $j^s$ are quantified over
   "every $j \in \mathbb{N}$", but fail at $j = 0$ (e.g., for $s = 1/2$ the upper bound asks
   $1/\Gamma(1/2) \le 0$, and for $s = 3/2$ the lower bound asks $0 \le 1/\Gamma(-1/2) < 0$).
   Writing the ratio as $m(j+1)/m(j) = \Gamma(1 + (j+1)s) / \Gamma(1 + js)$ with $(j+1)^s$ (matching
   Definition 2.7) holds for every $j \in \mathbb{N}$.
   - **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_01702.not_stirling_ratio_upper_forall_nat` and
     `Papers.arxiv_2309_01702.not_stirling_ratio_lower_forall_nat`
     (`Papers/arxiv_2309_01702/ErrataDisproofs.lean`).
   - **Formalization**: `Papers.arxiv_2309_01702.isRegularMomentFunction_gamma`
     (`Papers/arxiv_2309_01702/RegularMoments.lean`).

4. **Proposition 4.12 (`nonlinear_moment_PDE_V11.tex:543–549`) —
   same-radius bound fails for $\alpha = 0$.**
   The statement asserts that for a $\sigma$-Gevrey series on $D_{\rho_1,\ldots,\rho_N}$ with
   radius $0 < r < \min\{\rho_1,\ldots,\rho_N\}$ from Definition 3.1, the bound
   $\|u_{j,*}\|_{j\alpha, r, s} \le A B^j \Gamma(1 + \sigma j)$ holds for all
   $\alpha \in [1, +\infty)^N \cup \{0\}$ at the *same* radius $r$. When $\alpha = 0$, the modified
   Nagumo norm $\|f\|_{0,r,s} = \sum_k |f_k| r^{|k|}$ is the $\ell^1$ Taylor norm on $D_r$, which
   is not controlled by the supremum norm on $D_r$: using normalized Rudin–Shapiro polynomials of
   degree $< 2^{2j^2}$, a $0$-Gevrey series bounded by $1$ on $D_1$ has $\|u_{j,*}\|_{0,1,1} = 2^{j^2}/\sqrt{2}$,
   growing superexponentially in $j$. The same-radius bound holds for all $\alpha \in [1, +\infty)^N$,
   and the bound for all $\alpha \in [1, +\infty)^N \cup \{0\}$ holds on every shrunk radius
   $0 < r' < r$.
   - **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_01702.not_same_radius_gevrey_nagumo_alpha_zero` and
     `Papers.arxiv_2309_01702.not_same_radius_isGevreyOrder_zero_nagumo_alpha_zero`
     (`Papers/arxiv_2309_01702/ErrataDisproofs.lean`).
   - **Repairs**: `Papers.arxiv_2309_01702.exists_modifiedNagumoNorm_natCast_smul_le` (for
     $\alpha \in [1, +\infty)^N$ at the same radius $r$) and
     `Papers.arxiv_2309_01702.exists_modifiedNagumoNorm_natCast_smul_le_of_lt` (for all
     $\alpha \in [1, +\infty)^N \cup \{0\}$ on any $0 < r' < r$), both in
     `Papers/arxiv_2309_01702/NagumoDeriv.lean`.

5. **Example 5.9, Eq. (15) (`nonlinear_moment_PDE_V11.tex:806, 843–847`) — index choice
   $d^*$ in the semilinear regular moment heat equation.**
   The text defines $d^* = \max\{d \in \{1,\ldots,N\} : 2 s_d > s_0\}$ and writes
   $\sigma_c = (2 s_{d^*} - s_0)/(1 + v)$. When $N \ge 2$ and $(s_1,\ldots,s_N)$ is not sorted in
   nondecreasing order (for instance $N = 2$, $s_0 = 1$, $s = (3, 2)$, $v = 0$), maximizing the
   *index* $d$ yields $d^* = 2$ and $2 s_2 - s_0 = 3$, whereas the true critical value maximizes
   $s_d$ and equals $2 s_1 - s_0 = 5$.
   - **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_01702.not_semilinearHeat_criticalValue_eq_max_index`
     (`Papers/arxiv_2309_01702/Examples.lean`).
   - **Formalization**: `Papers.arxiv_2309_01702.criticalValue_semilinearHeatPDE`
     (`Papers/arxiv_2309_01702/Examples.lean`), maximizing $(2 s_d - s_0)/(1 + v)$ over $d$.

6. **Example 5.11, Eq. (17) (`nonlinear_moment_PDE_V11.tex:982`) — typo in
   third branch condition for the generalized regular moment Burgers–KdV equation.**
   Line 982 prints the third branch condition as
   $\frac{1+v_2}{q_1 s_1 - s_0} \le \frac{1+v_2}{q_2 s_1 - s_0}$ (with $1 + v_2$ in both
   numerators, which holds automatically when $s_0 < q_2 s_1 < q_1 s_1$ and conflicts with the
   fifth branch when $\frac{1+v_2}{q_2 s_1 - s_0} < \frac{1+v_1}{q_1 s_1 - s_0}$, e.g.
   $s_0 = s_1 = 1$, $q_1 = 3$, $q_2 = 2$, $v_1 = 5$, $v_2 = 0$), whereas Figure 4(e) (line 960)
   gives the intended comparison $\frac{1+v_1}{q_1 s_1 - s_0} \le \frac{1+v_2}{q_2 s_1 - s_0}$.
   - **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_01702.grmBKdV_literal_L982_contradicts_criticalValue`
     (`Papers/arxiv_2309_01702/Examples.lean`).
   - **Formalization**: `Papers.arxiv_2309_01702.criticalValue_grmBKdVPDE`
     (`Papers/arxiv_2309_01702/Examples.lean`).

7. **Section 6.1, Step 1 (`nonlinear_moment_PDE_V11.tex:1055–1060`) — applying Corollary 4.11 at
   zero multi-index $h + i_\ell = 0$.**
   In the expansion of $B_{\underline{i},\underline{q},\underline{r},\underline{j},n}$, applying
   Corollary 4.11 at multi-index $(h + i_\ell)\alpha_\sigma$ produces the factor
   $\binom{(h + i_\ell)(\sigma + s_0)(\kappa + v) + q_{\ell,d} - 1}{q_{\ell,d}}^{s_d}$. Whenever
   $h + i_\ell = 0$ and $q_{\ell,d} \ge 1$, this binomial coefficient equals
   $\binom{q_{\ell,d} - 1}{q_{\ell,d}} = 0$, making the right-hand side vanish even when
   $\|\partial_{m;x}^{q_\ell} \varphi_0\|_{q_\ell, r, s} > 0$ (e.g., $\varphi_0(x) = x$, $q = (1)$,
   $r = 1/2$, $s = (1)$). Bounding the finitely many $h + i_\ell = 0$ factors directly using
   fixed norms of $\partial_{m;x}^{q_\ell} \varphi_0$ recovers the Step 2 recurrence inequality and
   Theorem 5.7(1) in full.
   - **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_01702.not_nagumo_deriv_bound_at_zero_alpha`
     (`Papers/arxiv_2309_01702/Section6Errata.lean`).
   - **Formalization**: `Papers.arxiv_2309_01702.stepTwo_recurrence_ineq`
     (`Papers/arxiv_2309_01702/RegularityUpper.lean`).

8. **Section 6.2 (`nonlinear_moment_PDE_V11.tex:1410–1413`) — missing exponent $j$ on $a_0^v$ in
   the proof of Proposition 6.6.**
   Taking the product of the single-step lower bound (line 1408, with factor $a_0^v$) over
   $k = 0, \ldots, j - 1$ yields $a_0^{jv}$, whereas line 1412 writes $a_0^v$. For the regular
   moment function $m_0(\lambda) = 2^{-\lambda}\Gamma(1 + \lambda)$ (with $a_0 = 1/2$, $v = 1$),
   the unexponentiated inequality fails at $j = 2$ (and for every $a_0 > 0$ for sufficiently large
   $j$). Because $a_0^{jv} = (a_0^v)^j$ is absorbed into the geometric constant $K^j$ in line 1420,
   Proposition 6.6 and Theorem 5.7(2) hold unmodified.
   - **Lean 4 counterexample and formalization**: `Papers.arxiv_2309_01702.not_moment_ratio_prod_lower_bound_without_j_exponent`
     (`Papers/arxiv_2309_01702/Section6Errata.lean`).
   - **Repairs**: `Papers.arxiv_2309_01702.moment_ratio_prod_lower_bound_repaired`
     (`Papers/arxiv_2309_01702/Section6Errata.lean`) and
     `Papers.arxiv_2309_01702.momentTimeCoeff_lower_bound_of_exEq`
     (`Papers/arxiv_2309_01702/OptimalityCore.lean`).

## Source & Attribution

- **Title**: *On Gevrey regularity of solutions for inhomogeneous nonlinear moment partial differential equations*
- **Author(s)**: Pascal Remy, Maria Suwińska
- **Copyright**: Copyright © 2023 Pascal Remy, Maria Suwińska (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.01702 (`arXiv:2309.01702v1`); arXiv math.AP (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
