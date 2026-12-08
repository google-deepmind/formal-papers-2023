# Orlicz log-Aleksandrov-Fenchel inequality (`arXiv:2304.01361v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Chang-Jian Zhao, *Orlicz log-Aleksandrov-Fenchel inequality*
(`arXiv:2304.01361v1`, `main.tex`), proved under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Orlicz log-Aleksandrov-Fenchel inequality*
- **Author(s)**: Chang-Jian Zhao
- **Copyright**: Copyright © 2022 Chang-Jian Zhao (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.01361 (`arXiv:2304.01361v1`); arXiv math.GM (2022)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` file are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization covers all definitions, inequalities, equality characterizations, and
specializations in `main.tex` (`arXiv:2304.01361v1`) for convex
bodies `ConvexBody (EuclideanSpace ℝ (Fin n))`, proved under standard Lean axioms:

1. **Admissible Orlicz functions & mixed volume measures (`Papers/arxiv-2304.01361/Measures.lean`)**:
   - `IsOrliczFunction`: convex functions $\varphi : [0, \infty) \to [0, \infty)$ with
     $\varphi(0) = 0$, $\varphi(1) = 1$, and $\varphi(t) > 0$ for $t > 0$, proving nonnegativity,
     strict monotonicity on $[0, \infty)$, and continuity on $[0, \infty)$.
   - `orliczMultipleMixedVolume`, `orliczMixedQuermassintegral`, `orliczMixedVolume`: Orlicz
     multiple mixed volume $V_\varphi$ (Definition 3.1, equation `(3.1)`) and its specializations
     $W_{\varphi, i}(K, L)$, $V(K_1, \dots, K_n)$, and $V_\varphi(K, L)$.
   - `mixedVolumeMeasure`, `normalizedMixedVolumeMeasure`: mixed volume measure $dv$ and its
     probability normalization $d\bar{V}$ (Definition 4.1, equations `(4.2)`--`(4.3)`).
   - `orliczMultipleMixedVolumeMeasure`, `normalizedOrliczMultipleMixedVolumeMeasure`: Orlicz
     multiple mixed volume measure $dv_\varphi$ and its probability normalization $d\bar{V}_\varphi$
     (Definition 4.2, equations `(4.5)`--`(4.7)`), together with the Radon--Nikodym bridge
     identity `(4.10)`.

2. **Area measure support & association helpers (`Papers/arxiv-2304.01361/AreaMeasureSupport.lean`)**:
   - Slope monotonicity $t \mapsto \varphi(t)/t$ (`orlicz_div_monotoneOn`), Chebyshev's association
     inequality on probability spaces (`chebyshev_association_prob`), non-degeneracy of the $i$-th
     area measure off hyperplanes (`areaMeasure_inner_ne_zero_ne_zero`,
     `eq_zero_of_ae_inner_areaMeasure_eq_zero`), and full-support dilate rigidity for
     `areaMeasure 0 L` (`isOpenPosMeasure_toSphere`, `eq_smul_of_ae_div_eq_areaMeasure_zero`).

3. **Classical and Orlicz Aleksandrov--Fenchel inequalities (`Papers/arxiv-2304.01361/OrliczAleksandrovFenchel.lean`)**:
   - `classical_aleksandrovFenchel_full`, `classical_aleksandrovFenchel_eq_1_8`, and
     `classical_aleksandrovFenchel_rpow`: multi-body classical Aleksandrov--Fenchel inequality
     `(1.8)` for all $1 \le r \le n$.
   - `orlicz_aleksandrovFenchel_le_dim` and `orlicz_aleksandrovFenchel`: Orlicz--Aleksandrov--Fenchel
     inequality `(3.2)` for $1 \le r \le n$ and $1 \le r \le n - 1$ (with the consistent last-slot
     argument order; see `## Formalization Notes`).

4. **Orlicz--Minkowski inequalities (`Papers/arxiv-2304.01361/OrliczMinkowski.lean`)**:
   - `orlicz_quermassintegral_minkowski_inequality` and
     `orlicz_quermassintegral_minkowski_inequality_eq_iff`: Orlicz--Minkowski inequality `(3.4)` for
     quermassintegrals under exact hypotheses $0 \in \mathrm{int}(K)$ and $0 \in L$ ($1 \le n$,
     $i < n$), together with the strict-convexity positive-dilate equality characterization.
   - `orlicz_minkowski_inequality` and `orlicz_minkowski_inequality_eq_iff`: Gardner--Hug--Weil
     Orlicz--Minkowski inequality `(3.3)` and its strict-convexity equality characterization.

5. **$L_p$-Minkowski specializations (`Papers/arxiv-2304.01361/LpMinkowski.lean`)**:
   - `lpAreaMeasure`, `lpMixedQuermassintegral`, `lpMixedVolume`: definitions `(2.6)`--`(2.7)`
     and `(2.10)`, together with the canonical `PaperLib` bridge
     `lpAreaMeasure_zero_eq_lpSurfaceAreaMeasure`, `lpMixedQuermassintegral_eq_inv_mul_integral_lpAreaMeasure`,
     and `lpMixedVolume_eq_inv_mul_integral_lpSurfaceAreaMeasure` (`Convex.lpSurfaceAreaMeasure`).
   - `lp_quermassintegral_minkowski_inequality`,
     `lp_quermassintegral_minkowski_inequality_eq_iff`: Lutwak's $L_p$-Minkowski inequality for
     mixed $p$-quermassintegrals (`main.tex:215-217`, `main.tex:267-271`, equations `(2.8)` and
     second `(3.3)`) and its $p > 1$ dilate equality characterization.
   - `lp_minkowski_inequality`, `lp_minkowski_inequality_eq_iff`,
     `lp_minkowski_inequality_eq_iff_or_eq_zero`: Firey's $L_p$-Minkowski inequality
     (`main.tex:271-274`, second `(3.4)`) and its $p > 1$ equality characterizations (both for
     convex bodies with $\mathrm{int}(L) \neq \emptyset$ and full `(∃ c, 0 < c ∧ L = c • K) ∨ L = 0`
     under $0 \in L$).

6. **Orlicz log-Aleksandrov--Fenchel inequality (`Papers/arxiv-2304.01361/OrliczLogAF.lean`)**:
   - `orliczLogAF_entropy_bound`: logarithmic entropy / Hölder-limit inequality `(4.16)`,
     together with dilate sufficiency (`orliczLogAF_entropy_bound_eq_of_smul`) and the exact
     almost-everywhere support-ratio constancy characterization
     (`orliczLogAF_entropy_bound_eq_iff_ae_const`).
   - `orlicz_log_aleksandrovFenchel`: Theorem 4.3 (equations `(4.9)` and `(1.4)`) for $2 \le n$
     and $1 \le r \le n - 1$.
   - `aleksandrovFenchel_of_orlicz_log_aleksandrovFenchel`: Remark 1 (equation `(1.8)`) deduced
     from Theorem 4.3 at $K_n = L_n$.

7. **Orlicz logarithmic Minkowski inequalities (`Papers/arxiv-2304.01361/OrliczLogMinkowski.lean`)**:
   - `orlicz_log_minkowski_quermassintegral`: Corollary 4.4 (equations `(4.17)`--`(4.19)`), with
     dilate sufficiency (`orlicz_log_minkowski_quermassintegral_eq_of_smul`) and the exact dilate
     equality characterization (`orlicz_log_minkowski_quermassintegral_eq_iff_smul`) for all
     $1 \le n$ and $i < n$.
   - `lpMultipleMixedVolume`, `lpMultipleMixedVolume_eq_integral`: $L_p$-multiple mixed volume
     `(4.4)` (`main.tex:295-297`).
   - `stancu_logMinkowski_of_orlicz_log_aleksandrovFenchel` and `stancu_logMinkowski_eq_iff_smul`:
     Remark 2 (Stancu's logarithmic Minkowski inequality `(1.2)`) and its dilate equality
     characterization for all $1 \le n$.
   - `log_minkowski_mixedVolume`, `lp_log_minkowski_mixedVolume`,
     `lp_log_minkowski_multipleMixedVolume`, `log_minkowski_quermassintegral`,
     `lp_log_minkowski_quermassintegral`: the four named logarithmic Minkowski specializations from
     Section 1 (`main.tex:98`).

8. **Counterexamples and joint non-vacuity (`Papers/arxiv-2304.01361/ErrataCounterexamples.lean`)**:
   - Concrete counterexamples on `ConvexBody (EuclideanSpace ℝ (Fin 2))` for the literal
     statement discrepancies recorded below (including `counterexample_entropy_homothetic_not_dilate_strict`
     for `(4.16)`), plus `nonvacuity_orliczLogAF_joint_hypotheses`.

## Module Map

- `Papers/arxiv_2304_01361/` — Top-level umbrella module exporting all paper modules.
- `Papers/arxiv-2304.01361/Measures.lean` — Orlicz functions $\Phi$, $V_\varphi$, $dv$, $d\bar{V}$,
  $dv_\varphi$, and $d\bar{V}_\varphi$.
- `Papers/arxiv-2304.01361/AreaMeasureSupport.lean` — Slope monotonicity, Chebyshev association,
  area-measure hyperplane non-degeneracy, and spherical full-support rigidity.
- `Papers/arxiv-2304.01361/OrliczAleksandrovFenchel.lean` — Classical multi-body and Orlicz
  Aleksandrov--Fenchel inequalities `(1.8)` and `(3.2)`.
- `Papers/arxiv-2304.01361/OrliczMinkowski.lean` — Orlicz--Minkowski inequalities `(3.3)` and
  `(3.4)` under exact $0 \in \mathrm{int}(K)$, $0 \in L$ hypotheses with strict-convexity equality
  characterizations.
- `Papers/arxiv-2304.01361/LpMinkowski.lean` — $L_p$ area measures `(2.7)`, `Convex.lpSurfaceAreaMeasure`
  bridge `(2.6)` / `(2.10)`, $L_p$-mixed quermassintegrals, $L_p$-mixed volumes, and Lutwak's and
  Firey's $L_p$-Minkowski inequalities with $p > 1$ equality characterizations.
- `Papers/arxiv-2304.01361/OrliczLogAF.lean` — Entropy bound `(4.16)`, Theorem 4.3 (`(4.9)` /
  `(1.4)`), and classical Aleksandrov--Fenchel specialization `(1.8)`.
- `Papers/arxiv-2304.01361/OrliczLogMinkowski.lean` — Corollary 4.4 (`(4.17)`--`(4.19)`), dilate
  equality characterizations for all $1 \le n$ and $i < n$, $L_p$-multiple mixed volume `(4.4)`,
  Stancu's inequality `(1.2)`, and Section 1 specializations.
- `Papers/arxiv-2304.01361/ErrataCounterexamples.lean` — Concrete $\mathbb{R}^2$ counterexamples
  for the literal source statement discrepancies and joint-hypothesis non-vacuity witness.

## Formalization Notes

During formalization of `main.tex` (`arXiv:2304.01361v1`), five
minor repairable statement discrepancies in the compiled preprint were identified, witnessed by
concrete counterexamples on `ConvexBody (EuclideanSpace ℝ (Fin 2))` under standard Lean axioms in
`Papers/arxiv-2304.01361/ErrataCounterexamples.lean`, and proved in sharp repaired form:

1. **Index bound $1 \le r \le n - 1$ in equations `(1.4)` and `(4.9)`**
   (`main.tex:101, 103` and `main.tex:312, 314`, `arXiv:2304.01361v1`):
   Both statements print $1 \le r \le n$, yet $K_n$ occupies the $n$-th slot of
   $V(L_i, \dots, L_i, L_{r+1}, \dots, L_{n-1}, K_n)$, leaving at most $n - 1$ slots for the $L_j$.
   When $r = n$, $K_n$ drops out of the numerator product and the inequality fails whenever $K_n$ is
   scaled down relative to $L_n$: `Papers.arxiv_2304_01361.counterexample_orliczLogAF_index_eq_dim`
   shows strict failure at $n = r = 2$, $\varphi = \mathrm{id}$, $L_1 = L_2 = B$, $K_2 = \frac{1}{2} B$
   ($\ln(1/2) < 0$). The repaired theorem `Papers.arxiv_2304_01361.orlicz_log_aleksandrovFenchel`
   proves `(1.4)` / `(4.9)` for all $2 \le n$ and $1 \le r \le n - 1$.

2. **Swapped last-slot arguments $K_n$ and $L_n$ in equation `(3.2)`**
   (`main.tex:246-249`, `arXiv:2304.01361v1`):
   With $V_\varphi(K_1, \dots, K_n, L_n) = \frac{1}{n}\int_{S^{n-1}} \varphi(h_{L_n}/h_{K_n}) h_{K_n}\,
   dS(K_1, \dots, K_{n-1}; u)$ from Definition 3.1 (`main.tex:232-234`, `(3.1)`), equation `(3.2)`
   prints $V(K_1, \dots, K_{n-1}, L_n)$ in the outer factor and denominator and $K_n$ in the
   numerator product, whereas Jensen's inequality against $d\bar{V}(K_1, \dots, K_{n-1}, K_n)$ places
   $K_n$ in the outer factor and denominator and $L_n$ in the numerator product (consistent with
   `(3.3)` and `(3.4)`). `Papers.arxiv_2304_01361.counterexample_orliczAF_swapped_last_slot`
   exhibits strict failure at $n = 2$, $r = 1$, $\varphi(t) = t^2$, $K_1 = K_2 = B$,
   $L_2 = \frac{1}{2} B$ ($\frac{1}{4} V(B) < 2 V(B)$). The repaired theorems
   `Papers.arxiv_2304_01361.orlicz_aleksandrovFenchel_le_dim` and
   `Papers.arxiv_2304_01361.orlicz_aleksandrovFenchel` prove `(3.2)` with consistent last-slot
   arguments for all $1 \le r \le n$ (resp. $1 \le r \le n - 1$). The same swapped $K_n \leftrightarrow L_n$
   notation appears in the specialization remarks at `main.tex:237, 240, 251`; our definitions
   `orliczMixedQuermassintegral` and `orliczMixedVolume` follow the consistent integral formulas in
   `(2.6)`--`(2.7)`, `(3.3)`, `(3.4)`, and `(4.18)`--`(4.19)`.

3. **Normalization slot mismatch between `(1.5)`--`(1.7)` and `(4.5)`--`(4.6)`**
   (`main.tex:107-114` and `main.tex:302-307`, `arXiv:2304.01361v1`):
   Combining `(1.6)` / `(4.5)` ($dv_\varphi(L_1, \dots, L_{n-1}, K_n, L_n) = \frac{1}{n}
   \varphi(h_{K_n}/h_{L_n}) h_{L_n} dS$) with `(1.7)` / `(3.1)` ($V_\varphi(L_1, \dots, L_{n-1}, K_n,
   L_n) = \frac{1}{n}\int \varphi(h_{L_n}/h_{K_n}) h_{K_n} dS$) makes the literal denominator in
   `(1.5)` / `(4.6)` unequal to the total mass of $dv_\varphi$ (whereas `main.tex:322-323` uses the
   matching integrand $\varphi(h_{K_n}/h_{L_n}) h_{L_n}$).
   `Papers.arxiv_2304_01361.counterexample_normalization_slot_mismatch` witnesses that at $n = 2$,
   $\varphi(t) = t^2$, $L_1 = L_2 = B$, $K_2 = \frac{1}{2} B$, the literal ratio of total mass to
   $V_\varphi(L_1, K_2, L_2)$ is $1/8 \neq 1$.
   `Papers.arxiv_2304_01361.normalizedOrliczMultipleMixedVolumeMeasure` normalizes by the true
   total mass `orliczMultipleMixedVolume φ C L K`.

4. **Positive dilation vs. homothety in equality characterizations of `(1.2)`, `(4.16)`, and `(4.17)`**
   (`main.tex:73`, `main.tex:402`, and `main.tex:414`, `arXiv:2304.01361v1`):
   Each statement asserts equality if and only if the bodies are homothetic ($K = x + c L$ with
   $c > 0$, $x \in \mathbb{R}^n$). Because support functions are evaluated relative to the origin,
   $h_{x + c L}(u) = \langle x, u \rangle + c h_L(u)$ is proportional to $h_L(u)$ only when $x = 0$,
   i.e., when $K = c L$ is a positive dilate of $L$.
   `Papers.arxiv_2304_01361.counterexample_homothetic_not_dilate_strict` shows strict inequality
   for `(1.2)` and `(4.17)` on the homothetic pair $L = B$, $K = \frac{1}{2} e_1 + B$ in
   $\mathbb{R}^2$ (both containing $0$ in their interior), and
   `Papers.arxiv_2304_01361.counterexample_entropy_homothetic_not_dilate_strict` witnesses strict
   inequality directly for `(4.16)`. The sharp equality characterizations are proved in
   `Papers.arxiv_2304_01361.orliczLogAF_entropy_bound_eq_iff_ae_const` (exact
   $S(L_1, \dots, L_{n-1}; \cdot)$-a.e. proportionality in `(4.16)`, since general polytopal mixed
   area measures need not have full support on $S^{n-1}$),
   `Papers.arxiv_2304_01361.orlicz_log_minkowski_quermassintegral_eq_iff_smul` (exact positive
   dilates $K = c L$ for all $1 \le n$, $i < n$), and
   `Papers.arxiv_2304_01361.stancu_logMinkowski_eq_iff_smul`.

5. **Positive dilation vs. homothety in equality characterizations of `(3.3)` and `(3.4)`**
   (`main.tex:258-259`, `main.tex:265-266`, and `main.tex:216-217`,
   `arXiv:2304.01361v1`):
   For the same reason, strict convexity of $\varphi$ yields equality in the Orlicz--Minkowski
   inequalities `(3.3)` and `(3.4)` (and the $L_p$-Minkowski inequality `(2.8)`) iff $L = c K$ for
   some $c > 0$ (not for translated homothetic copies; under $0 \in L$ without nonempty interior,
   `lp_minkowski_inequality_eq_iff_or_eq_zero` captures `(∃ c, 0 < c ∧ L = c • K) ∨ L = 0` from
   `main.tex:274`).
   `Papers.arxiv_2304_01361.counterexample_orliczMinkowski_homothetic_not_dilate_strict` exhibits
   strict inequality in `(3.3)` / `(3.4)` for $\varphi(t) = t^2$, $K = B$, $L = \frac{1}{2} e_1 + B$
   in $\mathbb{R}^2$. The sharp equality characterizations are proved in
   `Papers.arxiv_2304_01361.orlicz_quermassintegral_minkowski_inequality_eq_iff`,
   `Papers.arxiv_2304_01361.orlicz_minkowski_inequality_eq_iff`,
   `Papers.arxiv_2304_01361.lp_quermassintegral_minkowski_inequality_eq_iff`,
   `Papers.arxiv_2304_01361.lp_minkowski_inequality_eq_iff`, and
   `Papers.arxiv_2304_01361.lp_minkowski_inequality_eq_iff_or_eq_zero`.

6. **Minor notational adjustments**:
   - `main.tex:100` prints $\varphi : [0, \infty) \to (0, \infty)$ alongside $\varphi(0) = 0$;
     `IsOrliczFunction` models $\varphi : [0, \infty) \to [0, \infty)$ convex with $\varphi(0) = 0$,
     $\varphi(1) = 1$, and $\varphi(t) > 0$ for $t > 0$.
   - `main.tex:270` prints $0 \le i \le n$ for $W_{p, i}(K, L)^{n - i} \ge W_i(K)^{n - i - p} W_i(L)^p$
     (whereas `main.tex:166, 194, 262` require $0 \le i < n$); `lp_quermassintegral_minkowski_inequality`
     uses $i < n$.
   - `main.tex:244, 312, 410` write $\mathcal{K}^n_o$ (resp. $\mathcal{K}^n_0$), whereas `(1.4)`
     (`main.tex:100`) and `(1.2)` (`main.tex:70`) state the intended standing hypothesis that the
     bodies contain the origin in their interior (so support-function quotients and logarithms are
     finite on $S^{n-1}$).
