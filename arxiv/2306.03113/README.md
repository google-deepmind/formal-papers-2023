# Generalizing the Concept of Bounded Variation (`arXiv:2306.03113v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

All citations below refer to the compiled LaTeX source of Angshuman R. Goswami, *Generalizing the Concept of Bounded Variation*, `arXiv:2306.03113v1` (`main.tex`).

### 1. Missing Exponent in Corollary `903` (Section 2, `main.tex:186–187`, Equation `(980)`)

- **Source statement**: For any $0 \le x \le y$ and $p \in [0, 1]$, Equation `(980)` prints
  $$y^p - x^p \le (y - x)^p \le 2^{1-p} y - x^p.$$
- **Note**: The exponent $p$ is omitted from $y$ in the right-hand side (`2^{1-p} y` instead of `2^{1-p} y^p`). Applying Proposition `88` (`main.tex:165–166`, Equation `(902)`) to $\Phi(u) = u^p$ yields $2\Phi(y/2) - \Phi(x) = 2(y/2)^p - x^p = 2^{1-p} y^p - x^p$. At $x = 0$, $y = 1/100$, and $p = 1/2$, $(y - x)^p = 1/10$, whereas $2^{1-p} y - x^p = \sqrt{2}/100 < 2/100 < 1/10$.
- **Lean counterexample**: `Papers.arxiv_2306_03113.cor_903_printed_counterexample` (`Papers/arxiv-2306.03113/ApproxMonotone.lean`).
- **Amended formalization**: `Papers.arxiv_2306_03113.cor_903_repaired` (`Papers/arxiv-2306.03113/ApproxMonotone.lean`).

### 2. Unbounded Function in the Section 3 Product Remark (`main.tex:309–323`)

- **Source statement**: Following Proposition `inc` (`main.tex:296`), the text states that product closure of $r$-bounded variation fails for $r > 1$, claiming that on $I = [0, 1]$ with $r > 1$, both $g(x) := x\cos(\pi/x)$ ($g(0) = 0$) and $h(x) := 1/x$ on $(0, 1]$ ($h(0) = 0$) have finite $r$-variation while $f = g \cdot h$ does not.
- **Note**: Any function of finite $r$-variation ($r > 0$) on $[a, b]$ is bounded (`exists_abs_le_of_hasFinitePVariationOn_Icc`), so $h$ does not have finite $r$-variation on $[0, 1]$ for any $r > 0$. Moreover, for every $r > 0$, the space of functions of finite $r$-variation on $[a, b]$ is closed under pointwise multiplication via $|f(y)g(y) - f(x)g(x)| \le \|f\|_\infty |g(y) - g(x)| + \|g\|_\infty |f(y) - f(x)|$ and $(u + v)^r \le 2^r(u^r + v^r)$.
- **Lean counterexample**: `Papers.arxiv_2306_03113.not_hasFinitePVariationOn_inv_zero` (`Papers/arxiv-2306.03113/PowerVariationAlgebra.lean`).
- **Amended formalization**: `Papers.arxiv_2306_03113.hasFinitePVariationOn_mul` and `Papers.arxiv_2306_03113.prp_inc` (`Papers/arxiv-2306.03113/PowerVariationAlgebra.lean`).

### 3. Domain of Pointwise Bound `(258)` and Boundedness of $d$-BV Functions (Section 4, `main.tex:475–484`)

- **Source statement**: Under $\ell([a, b]) \ge 2d$, the text derives $|f(x)| - |f(b)| \le V_a^b{}_d(f)$ for $x \in [a, b - d]$ and $|f(x)| - |f(a)| \le V_a^b{}_d(f)$ for $x \in [a + d, b]$, and concludes in Equation `(258)` that $|f(x)| \le \max\{|f(a)|, |f(b)|\} + V_a^b{}_d(f)$ holds on all of $[a, b]$, hence that every function of $d$-bounded variation is bounded.
- **Note**: The two bounds cover $[a, b - d]$ and $[a + d, b]$, whose intersection is $[a + d, b - d]$. Points in $(a, a + d) \cup (b - d, b)$ cannot appear in any $d$-admissible partition of $[a, b]$ when $\ell([a, b]) = 2d$. On $[0, 2]$ with $d = 1$, every $1$-admissible partition has grid points inside $\{0, 1, 2\}$, so $f(x) = \frac{1}{x(1-x)}$ on $(0, 1)$ ($0$ elsewhere) satisfies $V_0^2{}_1(f) = 0$ while being unbounded and violating `(258)` at $x = 1/2$.
- **Lean counterexample**: `Papers.arxiv_2306_03113.hasFiniteDVariationOn_unbounded_counterexample` (`Papers/arxiv-2306.03113/PeriodicVariation.lean`).
- **Amended formalization**: `Papers.arxiv_2306_03113.abs_le_max_add_dTotalVar_repaired` (`Papers/arxiv-2306.03113/PeriodicVariation.lean`), establishing the bound for $x \in \{a, b\} \cup [a + d, b - d]$.

### 4. Forward Decomposition and Auxiliary Function ${}_d w_f$ in Theorem `2222` (Section 4, `main.tex:538–560`)

- **Source statement**: Theorem `2222` states that every function of $d$-bounded variation on $[a, b]$ can be written as the difference of a monotone function and a $d$-periodically increasing function—defining ${}_d w_f(x) := \sup_{z \in [a, x - d]} V_z^x{}_d(f)$ for $x \in [a + d, b]$ ($0$ on $[a, a + d)$) and claiming ${}_d w_f$ is nondecreasing—and conversely that the difference of two $d$-periodically increasing functions has $d$-bounded variation.
- **Note**:
  1. Any difference of a monotone function and a $d$-periodically increasing function on $[a, b]$ is bounded, whereas an unbounded function can have finite $d$-variation (Section 3 above). On $[0, 2]$ with $d = 1$, $f(x) = 1/x$ on $(0, 1)$, $f(x) = 1/(2 - x)$ on $(1, 2)$, and $0$ at $\{0, 1, 2\}$ has $V_0^2{}_1(f) = 0$ but admits no decomposition $g - h$ or $h - g$ with $g$ monotone/antitone and $h$ $1$-periodically increasing.
  2. Even for bounded functions, ${}_d w_f$ need not be nondecreasing: for $f = \mathbf{1}_{\{1\}}$ on $[0, 3]$ with $d = 1$, ${}_1 w_f(1) = V_0^1{}_1(f) = 1$, whereas for every $z \in [0, 1/2]$ the unique $1$-admissible partition of $[z, 3/2]$ is $\{z, 3/2\}$ with $f(z) = f(3/2) = 0$, yielding ${}_1 w_f(3/2) = 0 < 1$.
  3. Restricting the forward theorem to bounded functions $f$ on $[a, b]$ restores the decomposition (explicitly via $g(x) = \frac{2M}{d}x$ and $h(x) = g(x) - f(x)$ when $|f| \le M$), while the converse holds unconditionally for all $d$-periodically increasing functions on $[a, b]$ with $d \le b - a$ directly from Proposition `11` (`main.tex:525`).
- **Lean counterexamples**: `Papers.arxiv_2306_03113.thm_2222_forward_counterexample` and `Papers.arxiv_2306_03113.dWFun_not_monotone_counterexample` (`Papers/arxiv-2306.03113/PeriodicVariation.lean`).
- **Amended formalization**: `Papers.arxiv_2306_03113.thm_2222_forward_repaired` and `Papers.arxiv_2306_03113.thm_2222_converse` (`Papers/arxiv-2306.03113/PeriodicVariation.lean`).

## Source & Attribution

- **Title**: *Generalizing the Concept of Bounded Variation*
- **Author(s)**: Angshuman R. Goswami
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2306.03113 (`arXiv:2306.03113v1`); arXiv math.GM (2023)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, propositions, theorems, corollaries, and examples across Sections 1–4 of Angshuman R. Goswami, *Generalizing the Concept of Bounded Variation* (`arXiv:2306.03113v1`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

1. **Approximate Monotonicity and Monotone Majorants (Sections 1 & 2)**:
   - $\Phi$-monotone and $\Phi$-Hölder functions (`Function.IsPhiMonotoneOn`, `Function.IsPhiHolderOn`), including the Section 1 power-monotonicity observations for $p = 1$ and $p > 1$.
   - Inequalities for subadditive, concave error functions (`prp_88_sub_ineq`, `prp_88_ineq`, `neg_isPhiMonotoneOn`) and the repaired power corollary (`cor_903_repaired`, together with `cor_903_printed_counterexample`).
   - Tight approximation of $\Phi$-monotone functions by monotone majorants (`thm_777_forward`, `thm_777_converse`, `cor_2233`, `cor_2233_unit`).

2. **Power-Dependent Bounded Variation ($r$-Variation, Section 3)**:
   - Endpoint-pinned partitions (`Partition`, `partitionPVariation`), equivalence with canonical $p$-variation (`ePVariationOn`, `HasFinitePVariationOn`), the $r$-variation function `${}^r v_f` (`rVarFun`), boundedness of $r$-variation functions, and failure of finite $r$-variation for the Dirichlet indicator `1_{ℚ}` (`not_hasFinitePVariationOn_dirichletIndicator`).
   - Monotonicity of `${}^r v_f` (`prp_91`), superadditivity of total $r$-variation for $r > 0$, and exact additivity across subintervals for $r \in (0, 1]$ (`prp_9991_superadditive`, `prp_9991_eq_of_le_one`, `prp_9991_toReal_eq_of_le_one`).
   - The $r$-variation modulus $\Phi$ (`rVarModulus`), its subadditivity (`prp_phi`), $\Phi$-Hölder regularity (`prp_000`), the generalized Jordan decomposition for $r \in (0, 1]$, characterization at $r = 1$, and monotone majorant approximation for $r > 1$ (`thm_233_le_one`, `thm_233_one_iff`, `thm_233_gt_one`), counterexamples to the converse (`not_thm_233_converse_lt_one`, `not_thm_233_converse_gt_one`), and sufficient conditions via $\Phi^r$ superadditivity (`prp_99`).
   - Exponent inclusion $\mathcal{BV}_{r_1}([a, b]) \subseteq \mathcal{BV}_{r_2}([a, b])$ for $0 < r_1 < r_2$ (`thm_last_bound`, `thm_last`) and strictness (`thm_last_strict`), vector-space and pointwise product closure of $\mathcal{BV}_r([a, b])$ for all $r > 0$ (`hasFinitePVariationOn_add`, `hasFinitePVariationOn_smul`, `hasFinitePVariationOn_mul`, `prp_inc`), and strict inclusions $\bigcup_{r \in (0, 1)} \mathcal{BV}_r([a, b]) \subsetneq \mathcal{BV}([a, b]) \subsetneq \bigcap_{r > 1} \mathcal{BV}_r([a, b])$ (`thm_bv_inclusions`, `thm_bv_strict_left`, `thm_bv_strict_right`).

3. **$d$-Periodically Increasing Functions and $d$-Bounded Variation (Section 4)**:
   - $d$-periodically increasing functions (`IsDPeriodicallyIncreasingOn`) and closure under monotone functions, convex combinations, nonnegative powers, and pointwise limits.
   - $d$-admissible partitions (`DPartition`), $d$-variation (`dVarSum`, `eDVariationOn`, `HasFiniteDVariationOn`, `dTotalVar`), and the $d$-variation function `${}_d v_f` (`dVarFun`).
   - Boundedness implies finite $d$-variation (`hasFiniteDVariationOn_of_bounded`, `dTotalVar_le_ceil_mul_osc`), localized pointwise bound on $\{a, b\} \cup [a + d, b - d]$ (`abs_le_max_add_dTotalVar_repaired`), and an unbounded counterexample on $[0, 2]$ (`hasFiniteDVariationOn_unbounded_counterexample`).
   - $d$-periodic monotonicity of `${}_d v_f` (`prp_223`), superadditivity of total $d$-variation on $[a + d, b - d]$ (`prp_113`), exact formula $V_a^b{}_d(f) = f(b) - f(a)$ for $d$-periodically increasing functions (`prp_11`), and the $d$-variation decomposition (`thm_2222_converse`, `thm_2222_forward_repaired`, `thm_2222_forward_counterexample`, `dWFun_not_monotone_counterexample`).

## Module Organization

| Paper Section | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Root export | `Papers/arxiv_2306_03113/` | Imports and re-exports all modules below |
| Sections 1 & 2 | `Papers/arxiv-2306.03113/ApproxMonotone.lean` | `monotoneOn_add_id_of_isPhiMonotoneOn_id`, `monotoneOn_of_rpow_monotone`, `prp_88_ineq`, `cor_903_repaired`, `thm_777_forward`, `thm_777_converse`, `cor_2233` |
| Section 3 (definitions & basic properties) | `Papers/arxiv-2306.03113/PowerVariationDefs.lean` | `Partition`, `partitionPVariation`, `rVarFun`, `dirichletIndicator`, `prp_91`, `prp_9991_superadditive`, `prp_9991_eq_of_le_one` |
| Section 3 (modulus & Jordan decomposition) | `Papers/arxiv-2306.03113/PowerVariationDecomposition.lean` | `rVarModulus`, `prp_phi`, `prp_000`, `thm_233_le_one`, `thm_233_one_iff`, `thm_233_gt_one`, `prp_99` |
| Section 3 (inclusions & algebraic closure) | `Papers/arxiv-2306.03113/PowerVariationAlgebra.lean` | `thm_last_bound`, `thm_last`, `thm_last_strict`, `hasFinitePVariationOn_mul`, `prp_inc`, `thm_bv_inclusions`, `thm_bv_strict_left`, `thm_bv_strict_right` |
| Section 4 ($d$-bounded variation) | `Papers/arxiv-2306.03113/PeriodicVariation.lean` | `IsDPeriodicallyIncreasingOn`, `DPartition`, `HasFiniteDVariationOn`, `dTotalVar`, `dVarFun`, `prp_223`, `prp_113`, `prp_11`, `thm_2222_converse`, `thm_2222_forward_repaired` |
