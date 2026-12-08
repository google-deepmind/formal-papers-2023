# A Nesterov Type Algorithm with Double Tikhonov Regularization

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Mikhail Karapetyants and Szilárd Csaba László**, *A Nesterov type algorithm with double Tikhonov regularization: fast convergence of the function values and strong convergence to the minimal norm solution* (`arXiv:2308.05056v1`, 2023-08-09).

## Formalization Notes

The notes below record a single algebraic transcription discrepancy encountered while formalizing **Mikhail Karapetyants and Szilárd Csaba László**, *A Nesterov type algorithm with double Tikhonov regularization: fast convergence of the function values and strong convergence to the minimal norm solution* (`arXiv:2308.05056v1`, 2023-08-09, https://arxiv.org/abs/2308.05056).

---

### 1. Omitted Stepsize Factor $s$ in Section 4 Formula `(Cp)` and Algorithm `(29)`

#### Source Location

- **File**: `mksl-final.tex` (`arXiv:2308.05056v1`, 2023-08-09)
- **Section**: Section 4 (*Particular choice of the parameter sequences $(q_k)$ and $(\varepsilon_k)$*)
- **Lines**: Formula `(Cp)` on line 566 and the second branch of Algorithm `(29)` on line 574

#### Mathematical Explanation

In Section 1 (line 174) and Section 3 (line 310), for $k \ge 2$ outside the singular denominator set $(1 - s \varepsilon_{k-1})(1 - s \varepsilon_k) q_{k-1} q_k = 0$, the Tikhonov parameter $c_k$ is defined by condition `(C)` as
$$
c_k = \frac{2s}{(1 - s \varepsilon_{k-1})(1 - s \varepsilon_k)^2 q_k}
  \left(\frac{s}{q_{k-1}} - \frac{s^2 \varepsilon_k}{q_{k-1}} - s(\varepsilon_{k-1} - \varepsilon_k)\right).
$$
Factoring $s$ out of the parenthesized expression gives
$$
c_k = \frac{2s^2}{(1 - s \varepsilon_{k-1})(1 - s \varepsilon_k)^2 q_k}
  \left(\frac{1}{q_{k-1}} - \frac{s \varepsilon_k}{q_{k-1}} - (\varepsilon_{k-1} - \varepsilon_k)\right).
$$
Substituting the Section 4 polynomial schedules $q_k = a k^q$ and $\varepsilon_k = c / k^p$ ($a, c, p > 0$, $k \ge 2$) yields
$$
\frac{1}{a (k - 1)^q} - \frac{c s}{a (k - 1)^q k^p} - \left(\frac{c}{(k - 1)^p} - \frac{c}{k^p}\right)
  = \frac{(k - 1)^p k^p - c s (k - 1)^p - a c (k - 1)^q k^p + a c (k - 1)^{q + p}}{a (k - 1)^{q + p} k^p},
$$
and combining with $(1 - s \varepsilon_{k-1})^{-1} (1 - s \varepsilon_k)^{-2} q_k^{-1}$ produces
$$
c_k = \frac{2 s^2 k^p \bigl((k - 1)^p k^p - c s (k - 1)^p - a c (k - 1)^q k^p + a c (k - 1)^{q + p}\bigr)}{a^2 (k - 1)^q k^q \bigl((k - 1)^p - c s\bigr) (k^p - c s)^2}.
$$
In Section 4, formula `(Cp)` (line 566) and Algorithm `(29)` (line 574) omit the factor $s$ in the second numerator term and write $-c (k - 1)^p$ instead of $-c s (k - 1)^p$.

For every $k \ge 2$ with $(k - 1)^p \ne c s$ and $k^p \ne c s$, the difference between the value of $c_k$ prescribed by `(C)` and the literal expression $c_k^{\mathrm{src}}$ written in `(Cp)` is
$$
c_k - c_k^{\mathrm{src}}
  = \frac{2 s^2 c (1 - s) (k - 1)^p k^p}{a^2 (k - 1)^q k^q \bigl((k - 1)^p - c s\bigr) (k^p - c s)^2},
$$
which is nonzero whenever $s \ne 1$ (for instance whenever $L \ge 1$ and $s \in (0, 1 / L)$).

This is purely an algebraic transcription slip when expanding `(C)` into rational-power form in Section 4: condition `(C)` itself in Sections 1 and 3 and the exact Lyapunov identity `(24)` in Theorem 5 are unaffected, and the omitted factor $s$ changes $c_k$ only by an asymptotically higher-order $\mathcal{O}(k^{-p - 2q})$ term when $s \ne 1$.

#### Lean Counterexample Under All Standing Assumptions

In [`PolynomialParameters.lean`](Papers/arxiv_2308_05056/PolynomialParameters.lean):

- `Papers.arxiv_2308_05056.polyTikhonovParamCpSource` formalizes the literal expression `(Cp)` from lines 566 and 574.
- `Papers.arxiv_2308_05056.tikhonovParamC_poly_sub_CpSource` proves the exact closed-form difference above for all $s, a, c, p > 0$ and regular $k \ge 2$.
- `Papers.arxiv_2308_05056.tikhonovParamC_poly_ne_CpSource_of_ne_one` proves that `tikhonovParamC s (polyEps c p) (polyQ a q) k ≠ polyTikhonovParamCpSource s a q c p k` for every regular $k \ge 2$ whenever $s \ne 1$.
- `Papers.arxiv_2308_05056.planarQuad_doubleTikhonov_witness` instantiates the Section 5 planar quadratic objective $f(x, y) = (\frac{1}{2} x + \frac{1}{2} y)^2$ on `EuclideanSpace ℝ (Fin 2)` with smoothness constant $L = 1$, stepsize $s = 1 / 2 \in (0, 1 / L)$, $a = 1$, $q = 3 / 4 \in (0, 1)$, $c = 1$, and $p = 1 \in (0, 2q)$, verifying all standing Hilbert-space, convexity, $L$-smoothness, nonempty non-singleton $\mathrm{argmin}\, f$, `(S)`, `(Q)`, monotonicity, and asymptotic hypotheses jointly while proving both `polyTikhonovParamCpSource (1 / 2) 1 (3 / 4) 1 1 2 = 0 < tikhonovParamC (1 / 2) (polyEps 1 1) (polyQ 1 (3 / 4)) 2` and `tikhonovParamC ≠ polyTikhonovParamCpSource` at every index in the `(Q)`-tail.

#### Amended Formula

- `Papers.arxiv_2308_05056.polyTikhonovParamCp` in [`PolynomialParameters.lean`](Papers/arxiv_2308_05056/PolynomialParameters.lean) restores the $-c s (k - 1)^p$ numerator term, and `Papers.arxiv_2308_05056.tikhonovParamC_poly_eq_repaired_Cp` proves exact equality `tikhonovParamC s (polyEps c p) (polyQ a q) k = polyTikhonovParamCp s a q c p k` for all $k \in \mathbb{N}$ whenever $s, a, c, p > 0$.
- In [`PolynomialConvergence.lean`](Papers/arxiv_2308_05056/PolynomialConvergence.lean), the polynomial-parameter sequences `polyDoubleTikhonovX` and `polyDoubleTikhonovY` formalize the amended Algorithm `(29)` using `polyTikhonovParamCp`, prove exact equivalence with the general Algorithm `(2)` under polynomial schedules (`polyDoubleTikhonovX_eq_doubleTikhonovX`, `polyDoubleTikhonovY_eq_doubleTikhonovY`), and establish Theorem 6 in full generality (`strongConvergence_poly` and `strongConvergence_poly_Ioo`).

## Source & Attribution

- **Title**: *A Nesterov type algorithm with double Tikhonov regularization: fast convergence of the function values and strong convergence to the minimal norm solution*
- **Authors**: Mikhail Karapetyants and Szilárd Csaba László
- **Copyright**: Copyright © 2023 Mikhail Karapetyants and Szilárd Csaba László (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2308.05056 (`arXiv:2308.05056v1`, 2023-08-09, `math.OC`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`), https://creativecommons.org/licenses/by/4.0/ (legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided without warranties of any kind; see Section 5 of the CC BY 4.0 license (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2308_05056/` and `Papers/arxiv_2308_05056/*.lean`) and companion documentation (`README.md`) are an AI-generated formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope & Foundations

All declarations are proved in **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero `megatheorem`s, and zero unproven or conditional conjecture assumptions:

- **Sections 1–4 (complete mathematical coverage)**: Every definition, parameter condition, auxiliary identity, lemma, and theorem of Sections 1–4 is formalized over arbitrary real Hilbert spaces (`[NormedAddCommGroup H] [InnerProductSpace ℝ H] [CompleteSpace H]`), without finite-dimensional or coordinate restrictions.
- **Section 5 (planar quadratic model and end-to-end convergence)**: The two-dimensional smooth convex test family $f(x, y) = (\alpha x + \beta y)^2$ on `EuclideanSpace ℝ (Fin 2)` (including both the sharp smoothness constant $2(\alpha^2 + \beta^2)$ and the paper's bound $2\sqrt{2}\sqrt{(\alpha^2 + \beta^2)\max(\alpha^2, \beta^2)}$, the one-dimensional minimizer line, the minimal-norm solution, and end-to-end strong convergence from $(1, -1)$ and $(-1, 1)$) is formalized alongside a shifted planar quadratic variant $f(x, y) = (x + y - 2)^2$ whose minimal-norm solution $(1, 1)$ is nonzero. The finite-iteration trajectory plots in Figures 1–3 (e.g., 20-step visual comparisons) are empirical numerical illustrations rather than theorem statements.
- **Section 4 transcription note**: Formula `(Cp)` and Algorithm `(29)` in Section 4 omit a factor $s$ in one numerator term when expanding the general formula `(C)`; both the literal formula (`polyTikhonovParamCpSource`, with a standing-assumption counterexample for $s \ne 1$) and the exact amended formula (`polyTikhonovParamCp`) are formalized. Details are recorded in `## Formalization Notes`.

## Module Overview & Source Correspondence

The formalization is exported by `Papers/arxiv_2308_05056/` and organized into four modules in namespace `Papers.arxiv_2308_05056` (building on reusable smooth Tikhonov regularization and Stolz–Cesàro infrastructure in `PaperLib.Optimization.FirstOrder.TikhonovSmooth` and `PaperLib.Analysis.SpecificLimits.StolzCesaro`):

| Source section & item (`mksl-final.tex`) | Module | Main Lean declarations |
|:--- |:--- |:--- |
| **Section 1** — Problem `(1)`, Algorithm `(2)`, conditions `(Q)`, `(B)`, `(C)` (`lines 138–175`) | `Basic.lean` | `SatisfiesQCondition`, `inertialParam`, `tikhonovParamC`, `doubleTikhonovStep`, `doubleTikhonovPair`, `doubleTikhonovX`, `doubleTikhonovY` |
| **Section 1** — Theorem 1, polynomial summary (`lines 178–183`) | `PolynomialConvergence.lean` | `strongConvergence_intro_poly` |
| **Section 2** — Lemmas 2–4 (Equations `(3)`–`(6)`) & Tikhonov properties (Equations `(7)`–`(11)`) | `PaperLib/Optimization/FirstOrder/Smoothness.lean`, `PaperLib/Optimization/FirstOrder/TikhonovSmooth.lean` | `TauCeti.HasLipschitzGrad.apply_le_add_inner_add_div_norm_sq`, `bregman_ge_div_two_mul_of_convexOn`, `apply_sub_smul_le_of_convexOn`, `apply_sub_smul_le_half_of_le_one_div`, `Optimization.tikhonovQuadObj`, `Optimization.tikhonovMin`, `Optimization.minNormMinimizer`, `Optimization.tendsto_tikhonovMin_minNormMinimizer`, `Optimization.norm_tikhonovMin_sub_le_min` |
| **Section 2** — Regularized descent `(12)` & equivalent recurrence `(13)` (`lines 274–286`) | `Basic.lean`, `StrongConvergence.lean` | `tikhonovQuadObj_step_le`, `doubleTikhonovX_succ_eq_tikhonovGrad` |
| **Section 3** — Step condition `(S)` & Lyapunov algebra `(16)`, `(24)`, `(25)` (`lines 298–431`) | `Basic.lean` | `SatisfiesStepCondition`, `exists_step_and_pos_indices`, `lyapunovP`, `lyapunovPi`, `lyapunovEta`, `lyapunovEta_succ`, `doubleTikhonov_lyapunovEta_succ`, `inner_grad_lyapunovEta_le` |
| **Section 3** — Theorem 5, Lyapunov descent `(26)`–`(28)`, Stolz–Cesàro limit (`lines 315–514`) | `StrongConvergence.lean` | `lyapunovEnergy`, `lyapunovEnergy_step_le`, `lyapunovEnergy_pi_step_le`, `lyapunovEnergy_pi_sum_le`, `tendsto_lyapunovEnergy_div_sq_mul_eps`, `strongConvergence` (and component rate theorems) |
| **Section 4** — Polynomial schedules $q_k = a k^q$, $\varepsilon_k = c / k^p$, step index $k_0$, condition `(Q)` for $0 < q < 1$ and $q = 1$, specialized `(Bp)` & `(Cp)` (`lines 521–569`) | `PolynomialParameters.lean` | `polyQ`, `polyEps`, `polyStepIndex`, `satisfiesStepCondition_polyEps`, `exists_satisfiesQCondition_poly_of_lt_one`, `exists_satisfiesQCondition_poly_of_eq_one`, `not_exists_satisfiesQCondition_poly_of_eq_one`, `polyInertialParamBp`, `inertialParam_poly_eq_Bp`, `polyTikhonovParamCp`, `polyTikhonovParamCpSource`, `tikhonovParamC_poly_eq_repaired_Cp`, `tikhonovParamC_poly_ne_CpSource_of_ne_one` |
| **Section 4** — Explicit Algorithm `(29)` & Theorem 6 (`lines 570–607`) | `PolynomialConvergence.lean` | `polyDoubleTikhonovX`, `polyDoubleTikhonovY`, `polyDoubleTikhonovX_eq_doubleTikhonovX`, `polyDoubleTikhonovY_eq_doubleTikhonovY`, `polyDoubleTikhonovY_eq_self_of_singular`, `polyDoubleTikhonovY_eq_of_regular`, `polyDoubleTikhonovX_succ`, `strongConvergence_poly`, `strongConvergence_poly_Ioo` |
| **Section 5** — Planar quadratic objective $f(x, y) = (\alpha x + \beta y)^2$ & shifted nonzero-minimizer model (`lines 616–648`) | `PolynomialParameters.lean`, `PolynomialConvergence.lean` | `planarQuadObj`, `planarQuadGrad`, `hasLipschitzGrad_planarQuadObj_sqrt`, `mem_argminSet_planarQuadObj_iff`, `minNormMinimizer_planarQuadObj`, `planarQuad_doubleTikhonov_witness`, `shiftedPlanarQuad_nonzero_minNorm_witness`, `tendsto_polyDoubleTikhonov_planarQuad`, `tendsto_polyDoubleTikhonov_shiftedPlanarQuad` |

## Summary of Main Formalized Results

1. **General Strong Convergence and Asymptotic Rates (`Papers.arxiv_2308_05056.strongConvergence`, Theorem 5)**:
   For any convex function $f : H \to \mathbb{R}$ on a real Hilbert space $H$ with $L$-Lipschitz gradient $g$ and nonempty $\mathrm{argmin}\, f$, and any positive nonincreasing sequence $\varepsilon_k \to 0$ and scaling sequence $q_k$ satisfying `(S)`, `(Q)`, boundedness of $q_k \varepsilon_k / (q_{k-1} \varepsilon_{k-1})$, monotonicity and divergence of $q_k^2 \varepsilon_k \to +\infty$, and $q_k (\varepsilon_k - \varepsilon_{k+1}) / \varepsilon_k \to 0$, the iterates $(x_k)$ and $(y_k)$ generated by Algorithm `(2)` with parameters `(B)` and `(C)` satisfy:
   - $x_k \to x^*$ and $y_k \to x^*$ strongly in $H$, where $x^* = \mathrm{minNormMinimizer}\, f$ is the unique minimal-norm element of $\mathrm{argmin}\, f$;
   - $f_k(x_k) - f_k(\bar{x}_k) = o(\varepsilon_k)$ as $k \to \infty$;
   - $f(x_k) - f(x^*) = \mathcal{O}(\varepsilon_k)$ and $f(y_k) - f(x^*) = \mathcal{O}(\varepsilon_k)$;
   - $\|x_k - x_{k-1}\| = o(\sqrt{\varepsilon_k})$, $\|x_k - y_k\| = o(\sqrt{\varepsilon_k})$, $\|g(x_k)\| = o(\sqrt{\varepsilon_k})$, and $\|g(y_k)\| = o(\sqrt{\varepsilon_k})$.

2. **Polynomial Parameter Specialization (`strongConvergence_poly`, `strongConvergence_poly_Ioo`, `strongConvergence_intro_poly`, Theorems 1 & 6)**:
   For $q_k = a k^q$ and $\varepsilon_k = c / k^p$ with $a, c > 0$, $0 < q < 1$, $0 < p < 2q$, and stepsize $s > 0$ satisfying $L s < 1$ (in particular $s \in (0, 1 / L)$ when $L > 0$), all conditions of Theorem 5 hold automatically (`polyStepIndex`, `exists_satisfiesQCondition_poly_of_lt_one`, `bddAbove_poly_ratio`, `monotoneOn_poly_sq_mul_eps`, `tendsto_poly_sq_mul_eps_atTop`, `tendsto_poly_q_eps_diff_zero`). Both the general recurrence Algorithm `(2)` (Theorem 1) and the explicit rational-power recurrence Algorithm `(29)` with amended `(Cp)` (Theorem 6) converge strongly to $x^*$ with rates $f(x_k) - f(x^*) = \mathcal{O}(k^{-p})$, $f(y_k) - f(x^*) = \mathcal{O}(k^{-p})$, $\|x_k - x_{k-1}\| = o(k^{-p/2})$, $\|g(x_k)\| = o(k^{-p/2})$, and $\|g(y_k)\| = o(k^{-p/2})$. Choosing $q$ arbitrarily close to $1$ and $p$ arbitrarily close to $2$ recovers potential-energy and velocity decay arbitrarily close to Nesterov's $\mathcal{O}(k^{-2})$ and $o(k^{-1})$ rates while guaranteeing strong convergence to the minimal-norm solution.
