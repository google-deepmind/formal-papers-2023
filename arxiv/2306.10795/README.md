# Expected Connected Components of Random Polynomial Lemniscates (`arXiv:2306.10795`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *On the number of components of random polynomial lemniscates*
- **Author(s)**: Subhajit Ghosh
- **Copyright**: Copyright © 2023 Subhajit Ghosh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.10795 (`arXiv:2306.10795v1`, originally posted 2023); DOI: https://doi.org/10.1214/24-ejp1147; *Electronic Journal of Probability* (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Overview

This directory formalizes the mathematical definitions, lemmas, and main theorems of Subhajit Ghosh's paper *On the number of components of random polynomial lemniscates* (`main.tex`, `arXiv:2306.10795v1`) completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero additional axioms.

All formal statements in Sections 1, 2, 3, and 4—including Theorem 1.1, Theorem 1.2, Theorems 2.1–2.2 (Berry–Esseen with constant `3` and uncentered Bennett), Lemmas 2.3–2.8, Lemma 3.1 (proved via uncentered Bennett's inequality, the Bernstein rate comparison, and annular integration), Lemma 3.2 (proved directly via Rouché's theorem and an elementary $L^{3/2}$ von Bahr–Esseen inequality), and Lemma 4.1—are proved on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers inside `namespace Papers.arxiv_2306_10795`. Section 1.3 (*Remarks*) discusses off-critical radii $r \neq 1$ heuristically via external citations together with numerical illustrations (Figures 1–4 and Table 1), with the radial logarithmic potential identity in Section 1.3 (Eq. (3)) formally proved in `Potentials.lean`. Statement and proof refinements encountered during formalization are documented with compiling counterexamples and repaired statements in `## Formalization Notes` below.

## Main Results Mapping

| Paper Result | Lean Declaration(s) | Module |
| :--- | :--- | :--- |
| Theorem 1.1 (Uniform roots on the unit disk) | `disk_expected_components_bounds`, `disk_expected_components_bounds_of_one_le`, `exists_disk_expected_components_witness` | `DiskComponents.lean` |
| Theorem 1.2 (Uniform roots on the unit circle) | `tendsto_circle_expected_components_div`, `exists_circle_expected_components_witness` | `CircleComponents.lean` |
| Theorem 2.1 (Berry–Esseen, constant `3`) | `abs_measureReal_iid_sum_div_sub_cdf_gaussianReal_le`, `sSup_abs_measureReal_iid_sum_div_sub_cdf_gaussianReal_le` | `Concentration.lean` |
| Theorem 2.2 (Uncentered Bennett) | `measureReal_sum_sub_integral_ge_le_exp_bennettRate`, `measureReal_sum_sub_integral_gt_le_exp_bennettRate` | `Concentration.lean` |
| Lemma 2.3 (Logarithmic moments) | `integrable_and_integral_abs_log_norm_sub_rpow_le_of_smallBall`, `exists_bounds_integral_abs_log_norm_sub_rpow_circularLaw` | `Moments.lean` |
| Lemma 2.4 (Inverse-distance moments) | `integrable_norm_sub_neg_rpow_circularLaw`, `integral_norm_sub_neg_rpow_circularLaw_le` | `Moments.lean` |
| Lemma 2.5 (Root separation) | `cond_real_forall_lt_norm_sub_ge_pow`, `cond_real_lt_inf'_norm_sub_ge` | `Concentration.lean` |
| Lemma 2.6 (First-derivative lower bound) | `cond_real_exp_sqrt_le_norm_derivative_ge`, `exists_cond_real_exp_sqrt_le_norm_derivative_ge` | `DerivativeBounds.lean` |
| Lemma 2.7 (Higher-derivative moments) | `cond_real_norm_hasseDeriv_div_deriv_le`, `cond_real_inv_factorial_norm_iterated_deriv_div_deriv_le` | `DerivativeBounds.lean` |
| Lemma 2.8 (Critical-point formula) | `lemniscate_one_natCard_eq`, `lemniscate_one_natCard_le_natDegree_sub_card_filter` | `Defs.lean` |
| Lemma 3.1 (Upper-annulus derivative bound) | `cond_real_norm_derivative_le_exp_neg_half_sqrt`, `cond_real_norm_derivative_le_exp_neg_half_sqrt_of_one_le` | `DiskLower.lean` |
| Lemma 3.2 (Root–critical-point pairing) | `cond_real_existsUnique_criticalPoint_ball`, `cond_real_existsUnique_criticalPoint_ball_of_one_le` | `DiskPairing.lean` |
| Lemma 4.1 (Ball inside lemniscate) | `ball_subset_lemniscate_of_tail_taylor_bounds`, `measureReal_ball_subset_lemniscate_ge` | `CircleLemma.lean` |

## File Inventory

- `PaperLib/Dynamics/Complex/LemniscateComponents.lean`: paper-independent Fatou–Radó factorization, Walsh–Blaschke critical-point count, and Walsh–Titchmarsh component formula for polynomial lemniscates (`Polynomial.lemniscate`, `Polynomial.natCard_connectedComponents_lemniscate_eq`).
- `Papers/arxiv_2306_10795/`: root module exporting the full formalization.
- `Papers/arxiv_2306_10795/Potentials.lean`: uniform circle measure (`uniformCircleMeasure`), logarithmic potentials (Section 1.3, Eq. (3)), Cauchy/Herglotz–Riesz identities, and small-ball probability bounds.
- `Papers/arxiv_2306_10795/Moments.lean`: layer-cake logarithmic and inverse-distance moment estimates (Lemmas 2.3–2.4) and variance lower bounds.
- `Papers/arxiv_2306_10795/Concentration.lean`: Berry–Esseen theorem (Theorem 2.1), uncentered Bennett inequality (Theorem 2.2), and root separation (Lemma 2.5).
- `Papers/arxiv_2306_10795/Defs.lean`: root-product polynomials (`monicFromRoots`, `randomRootPoly`), Hasse-derivative identities, Lemma 2.8, Borel measurability, Fubini conditioning, and permutation symmetry.
- `Papers/arxiv_2306_10795/RootCriteria.lean`: isolated/good root criteria and deterministic component-partition bounds.
- `Papers/arxiv_2306_10795/DerivativeBounds.lean`: Gaussian log-product tail bounds, Lemma 2.6, and Lemma 2.7.
- `Papers/arxiv_2306_10795/DiskLower.lean`: disk lower bound (`C₁ * √n ≤ 𝔼[C(Λ_n)]`) and Lemma 3.1.
- `Papers/arxiv_2306_10795/DiskPairing.lean`: Lemma 3.2 via Rouché's theorem, truncated inverse-square bounds, and an elementary $L^{3/2}$ von Bahr–Esseen inequality.
- `Papers/arxiv_2306_10795/DiskComponents.lean`: disk upper bound (`𝔼[C(Λ_n)] ≤ C₂ * √n`), Theorem 1.1, and non-vacuity witness.
- `Papers/arxiv_2306_10795/CircleLemma.lean`: circle lower limit and Lemma 4.1 (ball inside lemniscate).
- `Papers/arxiv_2306_10795/CircleComponents.lean`: arc lower bound, Paley–Zygmund clustering, circle upper limit, Theorem 1.2, and non-vacuity witness.

## Formalization Notes

All line and theorem/equation references below refer to the compiled LaTeX source `main.tex` (`arXiv:2306.10795v1`, DOI `https://doi.org/10.1214/24-ejp1147`). All counterexamples and repaired theorems live inside `namespace Papers.arxiv_2306_10795` (or `PaperLib/Dynamics/Complex/LemniscateComponents.lean`) and compile under standard Lean axioms.

1. **Theorem 2.1 (Berry–Esseen, `main.tex:304–310`, `arXiv:2306.10795v1`): explicit non-degeneracy hypotheses $0 < \sigma$ and $1 \le n$.**
   - *Source statement*: States $|F_n(x) - \Phi(x)| \le \frac{3\rho}{\sigma^3 \sqrt{n}}$ for i.i.d. mean-zero random variables with $\mathbb{E}[X_i^2] = \sigma^2$ and $\mathbb{E}[|X_i|^3] = \rho < \infty$, leaving $0 < \sigma$ and $1 \le n$ implicit.
   - *Formalization*: `abs_measureReal_iid_sum_div_sub_cdf_gaussianReal_le` and `sSup_abs_measureReal_iid_sum_div_sub_cdf_gaussianReal_le` in `Concentration.lean` make the non-degeneracy hypotheses `0 < σ` and `1 ≤ n` (required to divide by `σ * √n` and `σ^3 * √n`) explicit, and prove the full Berry–Esseen inequality with constant `3` under standard Lean axioms.

2. **Lemma 2.3 (Logarithmic moments, `main.tex:328–337`, `arXiv:2306.10795v1`): positivity assumption $p > 0$.**
   - *Source statement*: States "Fix $p$, and define the function $F_p(z) := \mathbb{E}[|\log|z - X||^p] : \mathbb{D} \to \mathbb{R}$" without constraining $p > 0$.
   - *Counterexample*: For $p = -1$ and $X$ distributed according to the uniform measure on the unit disk (`TauCeti.Probability.circularLaw`, which satisfies the standing two-sided small-ball assumption on $\mathbb{D}$ with $\varepsilon = 2$), $|\log|0 - X||^{-1}$ has extended Lebesgue integral $\infty$ (`⊤`) and is not integrable.
   - *Formal verification*: `lintegral_abs_log_norm_sub_neg_one_circularLaw` and `not_integrable_abs_log_norm_sub_neg_one_circularLaw` in `Moments.lean`; proved under $p > 0$ in `integrable_and_integral_abs_log_norm_sub_rpow_le_of_smallBall` and `exists_le_integral_abs_log_norm_sub_rpow_of_smallBall`.

3. **Lemma 2.4 (Inverse-distance moments, `main.tex:352–367`, `arXiv:2306.10795v1`): non-negativity assumption $0 \le p$.**
   - *Source statement*: States "For $p < 2$, there exists a constant $C_p$ such that $\mathbb{E}[|z - X|^{-p}] \le C_p$" without assuming $0 \le p$ (or restricting $z$ to a bounded set).
   - *Counterexample*: For $p = -2 < 2$, $\mathbb{E}[|z - X|^2] = |z|^2 + \frac{1}{2}$ is unbounded over $z \in \mathbb{C}$, and at $z = 0$ evaluates to $\frac{1}{2}$ while the proof's closed-form bound $2 + \frac{p}{2 - p} 2^{(p - 2)/p}$ evaluates to $0$.
   - *Formal verification*: `unbounded_integral_norm_sub_neg_neg_two_circularLaw` and `formula_at_neg_two_lt_integral_zero` in `Moments.lean`; proved under $0 \le p < 2$ in `integral_norm_sub_neg_rpow_circularLaw_le`.

4. **Lemma 2.5 (Distance between roots, `main.tex:368–385`, `arXiv:2306.10795v1`): range bounds $0 \le f(t) \le 1$ and exponent $n - 1$ vs. $n$.**
   - *Source statement*: Assumes $\mathbb{P}(|z - X_j| > t) \ge 1 - f(t)$ for all $z \in \mathbb{D}$ with no range restriction on $f(t)$, concluding $(1 - f(t))^n$ at line 371 while the proof arrives at $(1 - f(t))^{n - 1}$ at line 383.
   - *Counterexample*: Taking i.i.d. symmetric roots $\pm \frac{1}{2} \in \mathbb{D}$, $B = \mathbb{D}$, $t = \frac{1}{4}$, and $f \equiv 3$, the hypothesis holds vacuously ($1 - f(t) = -2 \le \mathbb{P}(\cdot)$), while $(1 - f(t))^2 = 4 > 1$ violates line 371 at $n = 2$ and $(1 - f(t))^{3 - 1} = 4 > 1$ violates line 383 at $n = 3$. (Additionally, $0 \le f(t)$ is needed to pass from exponent $n - 1$ to $n$.)
   - *Formal verification*: `exists_root_separation_erratum_counterexample` in `Concentration.lean`; proved under $0 \le f(t) \le 1$ (and $0 < \mathbb{P}(X_1 \in B)$) in `cond_real_forall_lt_norm_sub_ge_pow`.

5. **Lemma 2.6 (Lower bound on first derivative, `main.tex:386–417`, `arXiv:2306.10795v1`): signed log-mean hypothesis and centered variance lower bound.**
   - *Source statement*: Line 387 prints an outer absolute value in $E[|\log|z - X_1||] \ge -M/\sqrt{n}$, whereas line 403 of the proof uses the signed expectation $\mathbb{E}[\log|z - X_1|] \ge -M/\sqrt{n}$. Lines 387 and 405–407 also write the uncentered second moment $\sigma^2(z) = \mathbb{E}[(\log|z - X_j|)^2]$ in Berry–Esseen after centering and assert a uniform positive lower bound on $\sigma^2(z)$ from upper $L^p$ moment bounds alone.
   - *Counterexample*: For i.i.d. roots uniform on $\frac{1}{2}\mathbb{S}^1$ and $B = \{z : \frac{1}{4} \le |z| \le \frac{1}{2}\}$, all $L^p$ moment bounds ($1 \le p \le 3$), non-atomicity, and a uniform positive centered variance lower bound $v_0 > 0$ hold, and $\mathbb{E}[|\log|z - X_1||] \ge 0$ holds with $M = 0$, yet $|P_n'(X_1)| \le 1$ everywhere so $\mathbb{P}(|P_n'(X_1)| \ge e^{\sqrt{n}} \mid X_1 \in B) \to 0$ as $n \to \infty$.
   - *Formal verification*: `exists_derivative_L_bound_abs_log_erratum_counterexample` in `DerivativeBounds.lean`; proved using the signed mean bound $\mathbb{E}[\log|z - X_1|] \ge -M/\sqrt{n}$ and explicit uniform centered variance lower bound $v_0 > 0$ in `exists_cond_real_exp_sqrt_le_norm_derivative_ge`.

6. **Lemma 2.8 (Components and critical points, `main.tex:438–451`, `arXiv:2306.10795v1`): critical-point multiplicity (or separability of $Q_n'$).**
   - *Source statement*: Line 439 defines $\{\beta_j\}_{j=1}^{n-1}$ as the *set* of critical points of $Q_n$ (with $|S|$ denoting set cardinality at line 225) and line 441 states $C(\Lambda) = 1 + |\{\beta_j : |P(\beta_j)| \ge 1\}|$ without counting multiplicity (also writing $P$ for $Q_n$ at lines 441 and 447).
   - *Counterexample*: For $Q_3(z) = z^3 - 1$ (whose roots all lie on $\mathbb{S}^1 \subset \overline{\mathbb{D}}$), the distinct critical-point set is $\{0\}$ (with multiplicity $2$ as a root of $Q_3'(z) = 3z^2$) and $|Q_3(0)| = 1 \ge 1$, giving $C(\Lambda(Q_3)) = 3$ whereas $1 + |\{\beta \in \mathcal{C}(Q_3) : |Q_3(\beta)| \ge 1\}| = 2 < 3$.
   - *Formal verification*: `Polynomial.natCard_connectedComponents_lemniscate_X_cube_sub_one` in `PaperLib/Dynamics/Complex/LemniscateComponents.lean`; proved for general degree $n \ge 1$ by summing `Q.derivative.rootMultiplicity β` (`lemniscate_one_natCard_eq` in `Defs.lean` and `Polynomial.natCard_connectedComponents_lemniscate_eq` in `PaperLib/Dynamics/Complex/LemniscateComponents.lean`), with distinct-critical-point equality proved under `Q.derivative.Separable` (`lemniscate_one_natCard_eq_one_add_card_of_separable`) and general inequality forms in `one_add_card_criticalPoints_le_lemniscate_one_natCard` and `lemniscate_one_natCard_le_natDegree_sub_card_filter` (`Defs.lean`).

7. **Upper bound in Theorem 1.1 (`main.tex:575`, `arXiv:2306.10795v1`): `+ 1` arithmetic slip in the critical-point count.**
   - *Source statement*: Line 575 writes $\mathbb{E}[C(\Lambda_n)] = n - \mathbb{E}[\#\{\beta_j : |P(\beta_j)| < 1\}] + 1$.
   - *Counterexample*: Since a degree-$n$ polynomial has $n - 1$ critical points counted with multiplicity, the multiplicity-weighted Lemma 2.8 yields $C(\Lambda_n) = 1 + \sum_{|P_n(\beta)| \ge 1} \mathrm{mult}(\beta) = n - \sum_{|P_n(\beta)| < 1} \mathrm{mult}(\beta) \le n - \#\{\beta : |P_n(\beta)| < 1\}$ without `+ 1` (with equality for $n = 2$, where $P_2'$ has a single simple critical point). Thus at $n = 2$ for i.i.d. uniform roots in $\mathbb{D}$, $\mathbb{E}[C(\Lambda_2)] \le 2 - \mathbb{E}[\#\{\beta : |P_2(\beta)| < 1\}] < 2 - \mathbb{E}[\#\{\beta : |P_2(\beta)| < 1\}] + 1$.
   - *Formal verification*: `exists_disk_upper_plus_one_erratum_counterexample` in `DiskComponents.lean`; the sharp inequality `C(\Lambda) \le \mathrm{natDegree}(Q) - \#\{\beta : |Q(\beta)| < 1\}` is proved unconditionally in `lemniscate_one_natCard_le_natDegree_sub_card_filter` (`Defs.lean`). (In addition, `exists_isGoodRootAt_repeated_root_counterexample` in `RootCriteria.lean` verifies that applying the `n - S.card` good-root upper bound over root indices requires injectivity/separation on `S`.)

8. **Lower limit in Theorem 1.2 (`main.tex:769–770`, `arXiv:2306.10795v1`): $k = 2$ ratio bound.**
   - *Source statement*: Lines 769–770 bound $\frac{k(n - 1)\cdots(n - k + 1)\,n^{3(k - 1)}}{n^{6(k - 1)}\,k!} \le \frac{1}{2n^2}$ for $2 \le k \le n$.
   - *Counterexample*: At $k = 2$, the left-hand side simplifies to $(n - 1)/n^3$, which strictly exceeds $1/(2n^2)$ for every $n \ge 3$ (since $(n - 1)/n^3 - 1/(2n^2) = (n - 2)/(2n^3) > 0$).
   - *Formal verification*: `circle_lower_k2_ratio_erratum_counterexample` in `CircleLemma.lean`; proved using the $k$-th power geometric ratio $(1/n^2)^{k - 1}$ (summing to $\le 2/n^2 < 1/2$) in `isIsolatedRootAt_zero_of_taylor_inv_sq_pow` (`RootCriteria.lean`) and `isIsolatedRootAt_of_circle_event` (`CircleLemma.lean`).

9. **Lemma 4.1 (Ball inside lemniscate, `main.tex:845–916`, `arXiv:2306.10795v1`): $1/k!$ Taylor scaling and Cauchy–Schwarz exponent split.**
   - *Source statement*: Lines 850, 871, 884–885, and 909 omit the $1/k!$ factorial scaling on $\tilde{Q}_n^{(k)}$ and $\tilde{P}_n^{(k)}$, line 903 writes $(n - 1)\cdots(n - k)$ instead of $\binom{n - 1}{k}$, and lines 862–865 apply Cauchy–Schwarz with $(n^{-1/2 - \varepsilon/2})^k (4 n^{-1/2 + 3\varepsilon/2})^k$, whose product has exponent $-(1 - \varepsilon)k$ rather than $-(1 - \varepsilon)k/2$ while $(1 + n^{-1/2 - \varepsilon/2})^{(n - 1)/2}$ grows faster than $e^{n^{1/2 - \varepsilon}}$ for $\varepsilon \in (0, 1/4)$.
   - *Counterexample*: Without the $1/k!$ factor at $k = n - 1$, $\tilde{P}_n^{(n - 1)} = (n - 1)!$ identically, and for every $\varepsilon \in (0, 1/4)$ and all sufficiently large $n$, the intersection $\mathcal{G}_1 \cap \mathcal{G}_{n - 1}$ is disjoint from $(\mathbb{S}^1)^n$ and has probability $0$.
   - *Formal verification*: `exists_unscaled_lemma_ball_erratum_counterexample` in `CircleLemma.lean`; proved by absorbing $1/k!$ into Hasse derivatives (`Polynomial.hasseDeriv k`), using the binomial coefficient $\binom{n - 1}{k}$ (whose square root appears in the $\mathcal{G}_k$ threshold), indexing $1 \le k \le n - 1$ (instead of $2 \le k \le n$ at line 871), and splitting $4 / n^{1 - \varepsilon} = a \cdot b$ with $a = n^{-(1/2 + \varepsilon)}$, $b = 4\,n^{-(1/2 - 2\varepsilon)}$, $u_k = \sqrt{\binom{n - 1}{k}\,a^k}$, and $v_k = \sqrt{b^k}$ in `ball_subset_lemniscate_of_tail_taylor_bounds` and `measureReal_ball_subset_lemniscate_ge` (`CircleLemma.lean`).

## Verification

```bash
lake build PaperLib.Dynamics.Complex.LemniscateComponents
lake exe runLinter --no-build PaperLib.Dynamics.Complex.LemniscateComponents
```
