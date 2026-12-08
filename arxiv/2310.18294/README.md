# `arxiv-2310.18294` — Hypergeometric Expressions for Type I Jacobi--Piñeiro Orthogonal Polynomials with Arbitrary Number of Weights

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

While formalizing Amílcar Branquinho, Juan E. F. Díaz, Ana Foulquié-Moreno, and Manuel Mañas,
*Hypergeometric Expressions for Type I Jacobi--Piñeiro Orthogonal Polynomials with Arbitrary Number
of Weights* (`arXiv:2310.18294`), we identified three omitted domain-regularity hypotheses in the
preliminary Karp--Prilepkina summation statement and its block-reversed
reformulation (`\label{KP}` / `\label{KPTheoremReformulated}`), together with an invalid $\beta > 0$
coefficient and modulus domination step in the Dominated Convergence proof of Theorem 3. The main multiple orthogonal polynomial theorem statements in
Sections 2–3 (`\label{JPTypeITheorem}` and `\label{LaguerreITypeITheorem}`) satisfy the Section 1
regularity hypotheses automatically, and the Section 3 Dominated Convergence proof goes through once
restricted to $\beta \ge 1$, so the main theorem statements hold verbatim.

---

### Note 1: Positive-Integer Pole of $\Gamma(1 - a)$ in Theorem 1.1

1. **Source location & verbatim claim (`main.tex`, lines 418–437)**:
   > Let be $a\in\mathbb C,\,\vec{f}=(f_1,\ldots,f_r)\in\mathbb C^r,\,\vec{b}=(b_1,\ldots,b_l)\in\mathbb C^l$,
   > $\vec{m} =(m_1,\ldots, m_r)\in\mathbb N^r$ and $\vec{k}=(k_1,\ldots,k_l)\in\mathbb N^l$ such that all the elements of the vector
   > $(\beta_1,\ldots,\beta_{k_1+\cdots+k_l}) \coloneqq (b_1,b_1+1,\ldots,b_1+k_1-1,\ldots,b_l,b_l+1,\ldots,b_l+k_l-1)$
   > are distinct. If $\Re(k_1+\cdots+k_l-a-m_1-\cdots-m_r)>0$, then
   > ${}_{r+l+1}F_{r+l}[a,f_1+m_1,\ldots,f_r+m_r,b_1,\ldots,b_l;\, f_1,\ldots,f_r,b_1+k_1,\ldots,b_l+k_l;\,1]
   > = \Gamma(1-a)\frac{(b_1)_{k_1}\cdots(b_l)_{k_l}}{(f_1)_{m_1}\cdots(f_r)_{m_r}} \sum_{i=1}^{k_1+\cdots+k_l}\frac{\Gamma(\beta_i)}{\Gamma(\beta_i-a+1)}\frac{\prod_{j=1}^{r}(f_j-\beta_i)_{m_j}}{\prod_{j\neq i}(\beta_j-\beta_i)}$.

2. **Mathematical explanation**:
   - Even when the convergence condition $\Re(\sum k_q - a - \sum m_j) > 0$ holds and all lower
     parameters $f_j, b_q \notin -\mathbb{N}_0$ are non-poles, taking $a \in \mathbb{N} = \{1, 2, \dots\}$
     (equivalently $1 - a \in -\mathbb{N}_0$) puts $1 - a$ at a simple pole of $\Gamma(1 - a)$
     while the finite residue sum vanishes, producing an undefined $\infty \cdot 0$ expression on
     the right-hand side whereas the left-hand hypergeometric series converges to a finite (in
     general nonzero) value. (Under Lean's convention `Complex.Gamma 0 = 0`, the unregularized
     right-hand side evaluates to $0$.)
   - Concretely, for $r = l = 1$, $a = 1$, $f_1 = 1$, $m_1 = 1$, $b_1 = 1$, and $k_1 = 3$, we have
     $\beta = (1, 2, 3)$ (pairwise distinct), $\Re(3 - 1 - 1) = 1 > 0$, and the left-hand series
     is ${}_3F_2(1, 2, 1; 1, 4; 1) = {}_2F_1(2, 1; 4; 1) = 3$, whereas $\Gamma(1 - a) = \Gamma(0)$
     has a pole and the residue sum evaluates to $\frac{0}{2} + \frac{-1}{-1} + \frac{-2}{2} = 0$.
   - Note also that the standard hypergeometric and Gamma non-pole conditions
     $f_j \notin -\mathbb{N}_0$ and $b_q \notin -\mathbb{N}_0$ are implicit for the series
     denominators and $\Gamma(\beta_i)$.

3. **Compiling Lean counterexample (`Papers/arxiv_2310_18294/KarpPrilepkina.lean`)**:
   - `Papers.arxiv_2310_18294.kp_errata_counterexample_pos_nat_a` (also illustrated in
     `Complex.karpPrilepkina_sharpness_pos_nat` in
     `PaperLib/Analysis/SpecialFunctions/Hypergeometric/KarpPrilepkina.lean`).

4. **Amended Lean theorems (`Papers/arxiv_2310_18294/KarpPrilepkina.lean`)**:
   - Unconditional pole-free regularized identity (dividing by $\Gamma(1 - a)$, valid for all $a$
     with $\Re(|k| - a - |m|) > 0$): `Papers.arxiv_2310_18294.karpPrilepkina_theorem_regularized`
     (and `Complex.karpPrilepkina_regularized`).
   - Guarded quotient form requiring `∀ n : ℕ, 1 - a ≠ -(n : ℂ)`:
     `Papers.arxiv_2310_18294.karpPrilepkina_theorem` (and `Complex.karpPrilepkina_summation`).

---

### Note 2: Overlapping Block Shifts $\beta_{q,s} = b_q + s$ in Lemma 1.2

1. **Source location & verbatim claim (`main.tex`, lines 457–484)**:
   > Let be $a\in\mathbb C,\,\vec{f}=(f_1,\ldots,f_r)\in\mathbb C^r,\,\vec{b}=(b_1,\ldots,b_l)\in\mathbb C^l$ with all its components distinct, $\vec{m}=(m_1,\ldots,m_r)\in\mathbb N^r$ and $\vec{k}=(k_1,\ldots,k_l)\in\mathbb N^l$. If $\Re(k_1+\cdots+k_l-a-m_1-\cdots-m_r)>0$, then `\eqref{KPTheoremReformulated}` holds.

2. **Mathematical explanation**:
   - Theorem 1.1 requires pairwise distinctness of all $k_1 + \cdots + k_l$ shifted nodes
     $\beta_{q, s} = b_q + s$ ($1 \le q \le l$, $0 \le s < k_q$), whereas Lemma 1.2 replaces that
     hypothesis with mere distinctness of $(b_1, \dots, b_l)$.
   - Whenever $b_v - b_q \in \{1, \dots, k_q - 1\}$, the blocks $\{b_q, \dots, b_q + k_q - 1\}$
     and $\{b_v, \dots, b_v + k_v - 1\}$ overlap (giving repeated poles in `\eqref{KPTheorem}`),
     and every denominator $\prod_{j \neq q} (b_j - b_q - k_q + 1)_{k_j}$ in
     `\eqref{KPTheoremReformulated}` vanishes!
   - Concretely, for $r = 1$, $l = 2$, $a = -1$, $f = (5/2)$, $m = (1)$, $b = (1/2, 3/2)$, and
     $k = (2, 1)$, the entries of $b$ are distinct ($1/2 \neq 3/2$), $\Re(3 - (-1) - 1) = 3 > 0$,
     and the left-hand series equals $1 - \frac{7/2 \cdot 1/2 \cdot 3/2}{5/2 \cdot 5/2 \cdot 5/2} = \frac{104}{125}$,
     while for $q = 1$: $(b_2 - b_1 - k_1 + 1)_{k_2} = (3/2 - 1/2 - 2 + 1)_1 = 0$, and for $q = 2$:
     $(b_1 - b_2 - k_2 + 1)_{k_1} = (1/2 - 3/2 - 1 + 1)_2 = (-1)_2 = 0$.

3. **Compiling Lean counterexample (`Papers/arxiv_2310_18294/KarpPrilepkina.lean`)**:
   - `Papers.arxiv_2310_18294.kp_reformulated_errata_counterexample_overlapping_shifts`.

4. **Amended Lean theorems (`Papers/arxiv_2310_18294/KarpPrilepkina.lean`)**:
   - `Papers.arxiv_2310_18294.karpPrilepkina_reformulated` and
     `Papers.arxiv_2310_18294.karpPrilepkina_reformulated_real`, assuming
     `Function.Injective (Complex.kpBeta b k)` (respectively `kpBetaReal b k`). In Sections 2–3,
     the AT-system condition $\alpha_i - \alpha_j \notin \mathbb{Z}$ (`IsATParams α`) guarantees
     this injectivity automatically.

---

### Note 3: Zero Lower Parameter $(\tilde{f}_j - m_j)_{k_q - 1} = 0$ in Slater Reversal of Lemma 1.2

1. **Source location & verbatim claim (`main.tex`, lines 460–483, 513–519)**:
   > Lemma 1.2 expresses each $q$-block via Slater's reversal formula
   > (`lines 513–519`) as a terminating ${}_{r+l+1}F_{r+l}(1)$ series with lower parameters
   > $\tilde{f}_j - m_j = f_j - b_q + 1 - k_q$ ($1 \le j \le r$) and prefactor
   > $\prod_{j=1}^r (\tilde{f}_j - m_j)_{m_j}$.

2. **Mathematical explanation**:
   - Slater's reversal formula (`\cite[Eq. 2.2.3.2]{slater}`) requires the reversed lower parameters
     at truncation order $k_q - 1$ to satisfy $(\tilde{f}_j - m_j)_{k_q - 1} \neq 0$ (otherwise the
     reversed hypergeometric series in `\eqref{KPTheoremReformulated}` divides by zero at summation
     index $l \ge 1$).
   - Concretely, for $r = l = 1$, $a = -1$, $f = (3/2)$, $m = (1)$, $b = (1/2)$, and $k = (2)$, all
     other hypotheses hold ($\beta = (1/2, 3/2)$ is injective, $\Re(2 - (-1) - 1) = 2 > 0$,
     $1 - a = 2 \notin -\mathbb{N}_0$) and the left-hand series equals $1 - \frac{5/2 \cdot 1/2}{3/2 \cdot 5/2} = \frac{2}{3}$,
     yet $\tilde{f}_1 - m_1 = 3/2 - 1/2 + 1 - 2 = 0$ vanishes as a lower parameter of the
     ${}_3F_2(1)$ series in `\eqref{KPTheoremReformulated}` (as well as in the prefactor
     $(\tilde{f}_1 - m_1)_1 = 0$).

3. **Compiling Lean counterexample (`Papers/arxiv_2310_18294/KarpPrilepkina.lean`)**:
   - `Papers.arxiv_2310_18294.kp_reformulated_errata_counterexample_slater_zero`.

4. **Amended Lean theorems (`Papers/arxiv_2310_18294/KarpPrilepkina.lean`)**:
   - `Papers.arxiv_2310_18294.karpPrilepkina_reformulated` and
     `Papers.arxiv_2310_18294.karpPrilepkina_reformulated_real`, under the explicit
     non-vanishing condition `(ascPochhammer ℂ (k q - 1)).eval (kpTildeF f m b k q j - m j) ≠ 0`
     for all $q, j$. In Sections 2–3, all shifted parameters $\alpha_i + 1$ and $\alpha_i + \beta + j + 2$
     are strictly positive, so this condition holds automatically.

---

### Note 4: $\beta > 0$ Coefficient and Uniform Modulus Bounds in the Proof of Theorem 3

1. **Source location & verbatim claim (`main.tex`, lines 745–758)**:
   > Now, our objective is to apply the limit as $\beta\rightarrow\infty$ to both sides of the preceding equation. To ensure that the limit can be interchanged with the integral, we need to establish that the modulus of the expression within the integral is bounded for all $\beta>0$.
   > ...
   > On the other hand, based on its definition, the coefficients of the polynomial:
   > $\dfrac{\Gamma(\beta+|\vec{n}|)}{\prod_{k=1}^{p}(\alpha_k+\beta+|\vec{n}|)_{n_k}\Gamma(\alpha_i+\beta+|\vec{n}|)}P^{(i)}_{\vec{n}}\left(\dfrac{x}{\beta};\alpha_1,\ldots,\alpha_p,\beta\right)$
   > are bounded by the coefficients of the respective polynomial $L_{\vec{n}}^{(i)}(x;\alpha_1,\ldots,\alpha_p)$, cf. `\eqref{LaguerreITypeI}`, for all $\beta>0$ and $x\in\mathbb R^+$. This implies that the modulus of the aforementioned polynomial can be bounded for all $\beta>0$ and $x\in\mathbb R^+$ by the sum of the moduli of the coefficients of $L_{\vec{n}}^{(i)}(x;\alpha_1,\ldots,\alpha_p)$ plus an additive constant. This entire sum can then be multiplied by $x^{n_i-1}$ if $x>1$ or by $x^0$ if $x\leq1$.

2. **Mathematical explanation**:
   - By `rescaledJacobiPineiroPoly_coeff_eq`, the $l$-th coefficient of the rescaled Jacobi--Piñeiro
     polynomial equals the $l$-th coefficient of $L_{\vec{n}}^{(i)}(x;\alpha_1,\ldots,\alpha_p)$
     multiplied by
     $\frac{(\alpha_i + \beta + |\vec{n}|)_l}{\beta^l} = \prod_{r=0}^{l-1} \left(1 + \frac{\alpha_i + |\vec{n}| + r}{\beta}\right)$.
   - Under the standing AT-system hypotheses ($\alpha_i > -1$ and $n_i \ge 1$, hence
     $\alpha_i + |\vec{n}| + r > 0$), each factor $1 + (\alpha_i + |\vec{n}| + r)/\beta$ is strictly
     greater than $1$ for **every** $\beta > 0$, and grows without bound like $\beta^{-l}$ as
     $\beta \to 0^+$. Thus every nonzero coefficient of degree $l \ge 1$ strictly exceeds the
     corresponding Laguerre coefficient in modulus for all $\beta > 0$, and no additive constant
     independent of $\beta$ can bound the polynomial uniformly over $\beta > 0$.
   - Concretely, for $p = 2$, $\alpha = (0, 1/2)$, $\vec{n} = (2, 1)$, and $i = 0$ (which satisfies
     all hypotheses of Theorem 3), $L_{(2,1)}^{(0)}(x; 0, 1/2) = 2 + 2x$ (so its coefficients at
     degrees $0$ and $1$ are both $2$), while for every $\beta > 0$ the linear coefficient of the
     rescaled Jacobi--Piñeiro polynomial is $2 \cdot \frac{\beta + 3}{\beta} = 2 + \frac{6}{\beta} > 2$,
     and its value at $x = 1 > 0$ is $4 + \frac{6}{\beta} \to +\infty$ as $\beta \to 0^+$.
   - The Theorem 3 limit itself remains true because Lebesgue's Dominated Convergence Theorem as
     $\beta \to \infty$ requires domination only for sufficiently large $\beta$, e.g., $\beta \ge 1$:
     when $\beta \ge 1$, $\frac{(\alpha_i + \beta + |\vec{n}|)_l}{\beta^l} \le (\alpha_i + |\vec{n}| + 1)_l$,
     yielding an explicit uniform polynomial majorant for all $\beta \ge 1$ and $x \ge 0$.

3. **Compiling Lean counterexample (`Papers/arxiv_2310_18294/Asymptotics.lean`)**:
   - `Papers.arxiv_2310_18294.rescaledJacobiPineiroPoly_errata_counterexample_small_beta`.

4. **Amended Lean theorems (`Papers/arxiv_2310_18294/Asymptotics.lean`)**:
   - Uniform polynomial and piecewise-monomial domination restricted to `β ≥ 1`:
     `Papers.arxiv_2310_18294.exists_poly_majorant_rescaledJacobiPineiroPoly` and
     `Papers.arxiv_2310_18294.exists_abs_rescaledJacobiPineiroPoly_eval_le_max`.

## Source & Attribution

- **Title**: *Hypergeometric Expressions for Type I Jacobi-Pi\~neiro Orthogonal Polynomials with Arbitrary Number of Weights*
- **Author(s)**: Amílcar Branquinho, Juan EF Díaz, Ana Foulquié Moreno, Manuel Mañas
- **Copyright**: Copyright © 2024 Amílcar Branquinho, Juan EF Díaz, Ana Foulquié Moreno, Manuel Mañas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.18294 (`arXiv:2310.18294v1`); DOI: https://doi.org/10.1090/bproc/225; Proceedings of the American Mathematical Society, Series B (Rank #249)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This Lean 4 (`v4.36.0`) formalization covers **every** compiled definition, lemma, theorem, and proof in `main.tex` (`arXiv:2310.18294`, strictly up to `\end{document}` and excluding commented-out draft sections on Laguerre II, Charlier, Meixner I, Kravchuk, and Rodrigues formulas). All declarations in `Papers/arxiv_2310_18294/` live inside `namespace Papers.arxiv_2310_18294` and depend strictly on **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero external axiomatic pillars.

The general complex-analytic proof of the Karp--Prilepkina unit-argument hypergeometric summation theorem and Slater's terminating reversal formula (`\cite[Theorem 2.2]{KP}`, `\cite[Eq. 2.2.3.2]{slater}`) is proved from first principles under standard Lean axioms in `PaperLib.Analysis.SpecialFunctions.Hypergeometric.KarpPrilepkina`.

## Module Architecture

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2310_18294/` | Public root re-exporting all 6 paper modules. |
| `Defs.lean` | Multi-index norm `multiIndexNorm`, coordinate-omission maps `removeIndex`/`removeEntry`, `onesVec`, continuous multiple orthogonality predicates `IsTypeIIOrthogonal` and `IsTypeIOrthogonal`, AT-system parameter condition `IsATParams` (with `p = 3` positive and `p = 2` negative witnesses), and `terminatingGeneralizedPoly`. |
| `Weights.lean` | Jacobi--Piñeiro weights `jacobiPineiroWeight`, density measure `jacobiPineiroMeasure`, exact Beta/Gamma moment evaluations, Laguerre of the first kind weights `laguerreIWeight` and Gamma moment evaluations, and explicit polynomial definitions `jacobiPineiroTypeIPoly` and `laguerreITypeIPoly`. |
| `KarpPrilepkina.lean` | Hypergeometric parameter-reindexing invariance, multi-index norm forms of Karp--Prilepkina summation (regularized and quotient forms), intermediate unreversed block formula, Slater-reversed Karp--Prilepkina reformulation over `ℂ` and `ℝ`, and compiling counterexamples for three omitted regularity hypotheses. |
| `Asymptotics.lean` | Continuous real Stirling Gamma-ratio limits (`Γ(β + a) / (Γ(β) β^a) → 1`), Pochhammer scaling limits, rescaled Jacobi--Piñeiro polynomials `rescaledJacobiPineiroPoly` and their `β → ∞` coefficient/pointwise limit, uniform polynomial majorant for `β ≥ 1, x ≥ 0` (plus small-`β` counterexample `rescaledJacobiPineiroPoly_errata_counterexample_small_beta`), exponential kernel bound `(1 - x/β)^β 1_{[0,β)} ≤ e^{-x}`, and Dominated Convergence moment limit. |
| `JacobiPineiro.lean` | Exact evaluation of Jacobi--Piñeiro moment integrals as `_{p+2}F_{p+1}(1)`, sub-maximal (`j < |n| - 1`) and top-degree (`j = |n| - 1`) block-reversed hypergeometric reductions, continuous type I multiple orthogonality `isTypeIOrthogonal_jacobiPineiroTypeIPoly` for `p ≥ 2` (and `ℕ₀^p` generalizations), `p = 2` specialization, and `p = 3` non-vacuity witness. |
| `LaguerreFirstKind.lean` | Rescaled Jacobi--Piñeiro orthogonality sum identities on `[0, ∞)` and `0..β`, Dominated Convergence proof of continuous type I multiple orthogonality `isTypeIOrthogonal_laguerreITypeIPoly` for `p ≥ 2`, bundled Theorem 3 (`laguerreI_typeI_theorem`), `p = 2` specialization, and `p = 3` non-vacuity witness. |

Supporting reusable hypergeometric theory added in `PaperLib/`:

- `PaperLib.Analysis.SpecialFunctions.Hypergeometric.KarpPrilepkina`: Slater's terminating reversal formula over characteristic-zero fields (`Hypergeometric.terminatingGeneralized_reversal`, `Hypergeometric.generalized_reversal_one`), Lagrange partial-fraction decomposition (`Hypergeometric.exists_poly_partialFraction`), rising-factorial polynomial moment vanishing (`Complex.hasSum_ascPochhammer_div_factorial_mul_poly_eval_zero`), and the regularized and quotient Karp--Prilepkina summation theorems (`Complex.karpPrilepkina_regularized`, `Complex.karpPrilepkina_summation`, `Complex.hasSum_karpPrilepkina`) proved via complex Gauss summation and analytic continuation.

## Source Correspondence Table

| Source item (`main.tex`) | Lean declaration(s) | Notes |
|:--- |:--- |:--- |
| Section 1, `\label{ortogonalidadTipoIIContinua}` (`L328–334`) | `Papers.arxiv_2310_18294.IsTypeIIOrthogonal` | Continuous type II multiple orthogonality (`B` monic, `deg B ≤ |n|`, simultaneous moments vanish). |
| Section 1, `\label{ortogonalidadTipoIContinua}` (`L336–344`) | `Papers.arxiv_2310_18294.IsTypeIOrthogonal`, `isTypeIOrthogonal_iff_of_forall_pos` | Continuous type I multiple orthogonality using `(A i).degree < (n i : WithBot ℕ)` (equivalent to `natDegree ≤ n i - 1` for `n i ≥ 1` and `A i = 0` for `n i = 0`). |
| Section 1, `\label{GeneralizedHypergeometricFuntions}` (`L398–412`) | `Hypergeometric.generalized`, `Papers.arxiv_2310_18294.terminatingGeneralizedPoly` | Reuses `PaperLib.Analysis.SpecialFunctions.Racah` and `ascPochhammer`. |
| Section 1, Theorem (`\label{KPTheorem}`, `L418–437`) | `Complex.karpPrilepkina_summation`, `karpPrilepkina_theorem_regularized`, `karpPrilepkina_theorem`, `karpPrilepkina_theorem_real` | Generalized to `ℕ₀`; regularized pole-free form plus explicit non-pole guards (Note 1). |
| Section 1, Remark (`L439–452`) | `multiIndexNorm`, `removeIndex`, `removeEntry`, `prod_removeIndex`, `onesVec` | Coordinate removal `v^{(i)}`, product omission `\prod^{p,(i)}`, and all-ones vector `e_p`. |
| Section 1, Lemma (`\label{KP}`, `L457–520`) | `karpPrilepkina_unreversed_blocks`, `kpUnreversed_generalized_eq_reformulated`, `karpPrilepkina_reformulated`, `karpPrilepkina_reformulated_real` | Full block-splitting + Slater reversal proof (`L490–520`), with disjoint-shift and non-zero lower-parameter guards (Formalization notes 2–3). |
| Section 2, `\label{WeightsJP}` & `\label{MomentJP}` (`L560–575`) | `IsATParams`, `jacobiPineiroWeight`, `jacobiPineiroMeasure`, `integral_interval_jacobiPineiro_moment`, `integral_jacobiPineiro_moment` | AT-system parameter condition and Beta/Gamma moment formulas via `TauCeti.Analysis.SpecialFunctions.Beta`. |
| Section 2, `p = 2` formula (`L578–587`) | `jacobiPineiroPartnerParam`, `jacobiPineiroPartnerIndex`, `jacobiPineiroTypeIPoly_fin_two_eval` | Recovers the classical `₃F₂` two-weight formula. |
| Section 2, Theorem (`\label{JPTypeITheorem}`, `L590–601`) | `jacobiPineiroTypeIPoly`, `jacobiPineiroTypeIPoly_eval`, `isTypeIOrthogonal_jacobiPineiroTypeIPoly`, `isTypeIOrthogonal_jacobiPineiroTypeIPoly_of_two_le_norm` | Proves continuous type I orthogonality on `[0, 1]` for all `p ≥ 2` and positive multi-indices (and `ℕ₀^p` with `|n| ≥ 2`). |
| Section 2, proof & `\label{OrthogonalityJPTypeI}` (`L602–677`) | `integral_jacobiPineiroTypeIPoly_eq_generalized`, `jacobiPineiroHypergeomTerm_eq_neg_sum_erase`, `jacobiPineiroHypergeomTerm_top_eq_sub_sum_erase`, `jacobiPineiro_orthogonality_hypergeometric_sum` | Follows the paper's `_{p+2}F_{p+1}(1)` reduction and `j < |n| - 1` vs `j = |n| - 1` Karp--Prilepkina split verbatim. |
| Section 3, `\label{WeightsLaguerreI}` (`L682–686`) | `laguerreIWeight`, `integrableOn_laguerreI_moment`, `integral_laguerreI_moment` | Weight `e^{-x} x^{α_i}` on `[0, ∞)` and Gamma moments. |
| Section 3, `p = 2` limit & `₂F₂` (`L690–702`) | `tendsto_jacobiPineiro_to_laguerreI_fin_two`, `laguerreITypeIPoly_fin_two_eval` | Two-weight limit from Jacobi--Piñeiro and `₂F₂` specialization. |
| Section 3, Theorem (`\label{LaguerreITypeITheorem}`, `L705–722`) | `laguerreITypeIPoly`, `laguerreITypeIPoly_eval`, `tendsto_rescaledJacobiPineiro_eval_atTop`, `isTypeIOrthogonal_laguerreITypeIPoly`, `laguerreI_typeI_theorem` | Bundles orthogonality on `[0, ∞)`, explicit `_pF_p` evaluation, and the `β → ∞` limit from Jacobi--Piñeiro. |
| Section 3, Dominated Convergence proof (`L725–773`) | `sum_div_pow_mul_integral_jacobiPineiro_eq`, `indicator_one_sub_div_rpow_le_exp_neg`, `exists_poly_majorant_rescaledJacobiPineiroPoly`, `rescaledJacobiPineiroPoly_errata_counterexample_small_beta`, `tendsto_integral_rescaledJacobiPineiroPoly_atTop`, `tendsto_jacobiPineiroIntegralPrefactor_atTop` | Proves rescaled orthogonality, repaired `β ≥ 1` polynomial + exponential domination (documenting and refuting the unguarded `β > 0` bound in Note 4), Dominated Convergence interchange, and continuous Stirling Gamma-ratio prefactor convergence to `1`. |
