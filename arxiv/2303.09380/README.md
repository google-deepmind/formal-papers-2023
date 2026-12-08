# A Small Remark on Bernstein's Theorem

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

- **Authors**: Michael Bildhauer, Bernhard Farquhar, and Martin Fuchs
- **Source**: `arXiv:2303.09380v1` (*Archiv der Mathematik*, 2023, DOI `10.1007/s00013-023-01908-4`), formalized from `SmallRemarkBernstein.tex` (Sections 1–3 including Theorem 1.9).
- **Package modules**: `Papers/arxiv_2303_09380/` (`Papers.arxiv_2303_09380`)

## Formalization Notes

Formalization notes for Michael Bildhauer, Bernhard Farquhar, and Martin Fuchs, *A small remark on Bernstein's theorem*, *Archiv der Mathematik* (2023), DOI `10.1007/s00013-023-01908-4`, `arXiv:2303.09380v1` (`SmallRemarkBernstein.tex`).

### 1. Omitted Multiplicative Constant $c(l, \alpha) > 0$ in Eq. (17) of Lemma 2.1

- **Source location**: Section 2, Lemma 2.1 (citing `[Bildhauer–Fuchs 2022, MR4502898, Proposition 6.1]`), lines 299–308, Eq. (17) (TeX label `22`, which compiles to `(17)` rather than `(22)`) of `SmallRemarkBernstein.tex` (`arXiv:2303.09380v1`).
- **Note**: Eq. (17) is printed without a multiplicative constant on the right-hand side:
  $$\int_{\Omega} D^2 f(\nabla u)(\nabla \partial_i u, \nabla \partial_i u)\,\eta^{2l}\,\Gamma_i^{\alpha}\,\mathrm{d}x \le \int_{\Omega} D^2 f(\nabla u)(\nabla \eta, \nabla \eta)\,\eta^{2l - 2}\,\Gamma_i^{\alpha + 1}\,\mathrm{d}x, \qquad \Gamma_i := 1 + |\partial_i u|^2.$$
  As indicated in the sentence immediately following Lemma 2.1 on lines 310–311 (*"Here and in what follows the letter $c$ denotes finite positive constants whose value may vary from line to line but being independent of the radius"*) and written explicitly when Eq. (17) is invoked with $l = 1$ in Eq. (18) on line 320, the right-hand side carries a finite positive constant factor $c = c(l, \alpha) > 0$ independent of the domain and radius (with $\mathbb{N} = \{1, 2, \dots\}$, i.e., $1 \le l$, so that $2l - 2 \ge 0$).
- **Counterexample on genuine carriers (`Papers.arxiv_2303_09380.exists_counterexample_unscaled_caccioppoli` in `Papers/arxiv_2303_09380/Caccioppoli.lean`)**: Let $\Omega = B_3(0) \subset \mathbb{R}^2$ (an open, connected, nonempty bounded domain), let $f_1(t) = f_2(t) = \sqrt{1 + t^2}$ (`Papers.arxiv_2303_09380.oneDimAreaDensity`, satisfying `(3)`–`(5)` with $C_1 = C_2 = 1 > 0$ and $\mu_1 = \mu_2 = 3 > 1$), and let $u(x_1, x_2) = x_1 x_2$ (`Papers.arxiv_2303_09380.bilinearSolution 1 0 0 0`, a smooth entire solution of `(6)`). Fix $\alpha = 0 > -1/2$, $i = 1$, and a radial bump $\eta \in C_c^\infty(\Omega)$ with $0 \le \eta \le 1$ and $\eta \equiv 1$ on $\overline{B_1(0)}$. At every $x \in \Omega$, either $\eta(x) = 1$ (a global maximum of $\eta$, so $\nabla \eta(x) = 0$) or $0 \le \eta(x) < 1$ (so $\eta(x)^{2l - 2} \to 0$ as $l \to \infty$); by dominated convergence, the unscaled right-hand side tends to $0$ as $l \to \infty$, whereas the left-hand side remains bounded below by $\int_{B_1(0)} (1 + x_1^2)^{-3/2}\,\mathrm{d}x > 0$ for all $l \ge 1$. Consequently, there exists $l \ge 1$ for which the unscaled inequality (17) with constant $1$ fails.
- **Sharp amended statement (`Papers.arxiv_2303_09380.caccioppoli_ineq`, `Papers.arxiv_2303_09380.caccioppoli_ineq_entire` in `Papers/arxiv_2303_09380/Caccioppoli.lean`)**: For every $l \ge 1$ and every $\alpha > -1/2$, the inequality holds with explicit radius-independent constant
  $$c(l, \alpha) = 4 l^2 \max\!\left(1, \frac{1}{2\alpha + 1}\right)^2$$
  (`Papers.arxiv_2303_09380.caccioppoliConst l α`). All main theorems of the paper (Theorems 1.4, 1.7, 1.8, and 1.9) hold verbatim as stated without modification.

## Source & Attribution

- **Title**: *A small remark on Bernstein's theorem*
- **Author(s)**: Michael Bildhauer, Bernhard Farquhar, Martin Fuchs
- **Copyright**: Copyright © 2023 Michael Bildhauer, Bernhard Farquhar, Martin Fuchs (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.09380 (`arXiv:2303.09380v1`); arXiv math.AP (2023), DOI `10.1007/s00013-023-01908-4`
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Summary

Classical Bernstein theory states that every smooth entire solution $u : \mathbb{R}^2 \to \mathbb{R}$ of the non-parametric minimal surface equation $\mathrm{div}(\nabla u / \sqrt{1 + |\nabla u|^2}) = 0$ is affine. Bildhauer, Farquhar, and Fuchs study two-dimensional splitting-type variational densities

$$f(p_1, p_2) = f_1(p_1) + f_2(p_2), \qquad f_i \in C^2(\mathbb{R}),$$

and entire $C^2(\mathbb{R}^2)$ solutions of the associated Euler–Lagrange equation $\mathrm{div}(Df(\nabla u)) = 0$:

1. **Counterexample and balancedness (Section 1, Definition 1.1, Remarks 1.2–1.3, Definition 1.6)**: The hyperbolic paraboloid family $w(x_1, x_2) = \alpha x_1 x_2 + \beta x_1 + \gamma x_2 + \delta$ ($\alpha \neq 0$) solves $\mathrm{div}(Df(\nabla w)) = 0$ on $\mathbb{R}^2$ for every $C^2$ splitting density $f$ without being affine, and is *unbalanced* in the sense that both asymptotic gradient ratios $|\partial_1 u| / (1 + |\partial_2 u|)$ and $|\partial_2 u| / (1 + |\partial_1 u|)$ have upper limit $+\infty$ as $|x| \to \infty$.
2. **Negative-exponent Caccioppoli inequality and affine rigidity (Section 2, Lemma 2.1; Theorems 1.4 and 1.7)**: Under strict convexity and polynomial second-derivative decay $0 < f_i''(t) \le C_i (1 + t^2)^{-\mu_i / 2}$ with $\mu_i > 1$, every entire $C^2$ solution of $\mathrm{div}(Df(\nabla u)) = 0$ is either affine or unbalanced (Theorem 1.4); more generally, every $\mu$-balanced entire $C^2$ solution is affine (Theorem 1.7).
3. **Directional partial-derivative decay (Section 1, Theorem 1.8; Section 3)**: Controlling $|\partial_1 u(x_1, x_2)| / |x_2|^{\kappa_2}$ ($0 \le \kappa_2 < 1$) along the curved region $M_{2,\rho} = \{|x_1| \le 2 |x_2|^{1/(1+\rho)}\}$ as $|x_2| \to \infty$ forces $\liminf_{|x_1| \to \infty} |\partial_1 u(x_1, x_2)| / |x_1|^{\kappa_1} = 0$ along $M_{1,\rho} = \{|x_2| \le 2 |x_1|^{1+\rho}\}$ whenever $\mu_1 > 1 + \frac{1}{\kappa_1}\frac{\kappa_2}{1 - \kappa_2}$.
4. **Bounded-slope Hessian-ratio rigidity without power decay (Section 1, Theorem 1.9; Section 3)**: For strictly convex $C^2$ profiles $f_1, f_2$ with bounded first derivatives $f_1', f_2' \in L^\infty(\mathbb{R})$ (without power-decay upper bounds on $f_i''$), if $\Theta = f_2''(\partial_2 u) / f_1''(\partial_1 u) \in L^\infty(\mathbb{R}^2)$ or $1 / \Theta \in L^\infty(\mathbb{R}^2)$, then every entire $C^2$ solution $u$ is affine.

## Section-to-Module Mapping

| Source section | Lean module | Key declarations |
|:--- |:--- |:--- |
| Section 1 (setup, Defs. 1.1 & 1.6, Remarks 1.2 & 1.3, eq. (7)) | `Papers/arxiv_2303_09380/Defs.lean` | `Papers.arxiv_2303_09380.splittingDensity`, `Papers.arxiv_2303_09380.IsEulerLagrangeSol`, `Papers.arxiv_2303_09380.IsAffineFun`, `Papers.arxiv_2303_09380.IsUnbalanced`, `Papers.arxiv_2303_09380.IsBalanced`, `Papers.arxiv_2303_09380.isBalanced_iff_linear_bound`, `Papers.arxiv_2303_09380.bilinearSolution`, `Papers.arxiv_2303_09380.IsMuBalanced`, `Papers.arxiv_2303_09380.IsBalanced.isMuBalanced`, `Papers.arxiv_2303_09380.oneDimAreaDensity` |
| Section 2 (Lemma 2.1, eqs. (17), (22)–(28), radial cutoffs) | `Papers/arxiv_2303_09380/Caccioppoli.lean` | `Papers.arxiv_2303_09380.directionalEnergyWeight`, `Papers.arxiv_2303_09380.integral_iteratedFDeriv_two_splittingDensity_grad_partialDeriv_eq_zero`, `Papers.arxiv_2303_09380.caccioppoliConst`, `Papers.arxiv_2303_09380.caccioppoli_cauchy_schwarz_support_grad`, `Papers.arxiv_2303_09380.caccioppoli_ineq`, `Papers.arxiv_2303_09380.caccioppoli_ineq_entire`, `Papers.arxiv_2303_09380.exists_counterexample_unscaled_caccioppoli`, `Papers.arxiv_2303_09380.isAffineFun_of_gradient_partialDeriv_eq_zero` |
| Sections 1–3 (Theorems 1.4 & 1.7, eq. (21)) | `Papers/arxiv_2303_09380/BalancedBernstein.lean` | `Papers.arxiv_2303_09380.integrable_hessian_directionalEnergyWeight_of_rpow_bound`, `Papers.arxiv_2303_09380.integrable_hessian_directionalEnergyWeight_of_linear_bound`, `Papers.arxiv_2303_09380.isAffineFun_of_isMuBalanced`, `Papers.arxiv_2303_09380.isAffineFun_of_isBalanced`, `Papers.arxiv_2303_09380.isAffineFun_or_isUnbalanced` |
| Sections 1 & 3 (Theorem 1.8) | `Papers/arxiv_2303_09380/DirectionalDecay.lean` | `Papers.arxiv_2303_09380.curvedRegionM2`, `Papers.arxiv_2303_09380.curvedRegionM1`, `Papers.arxiv_2303_09380.atTopAbsCoord`, `Papers.arxiv_2303_09380.liminf_partialDeriv_div_rpow_curvedRegionM1_eq_zero`, `Papers.arxiv_2303_09380.liminf_partialDeriv_div_rpow_univ_eq_zero` |
| Sections 1 & 3 (Theorem 1.9) | `Papers/arxiv_2303_09380/BoundedSlope.lean` | `Papers.arxiv_2303_09380.hessianRatio`, `Papers.arxiv_2303_09380.isAffineFun_of_hessianRatio_memLp_top`, `Papers.arxiv_2303_09380.logCoshDensity` |

See `## Formalization Notes` for a formalization note on the omitted multiplicative constant $c(l, \alpha) > 0$ in Eq. (17) of Lemma 2.1.
