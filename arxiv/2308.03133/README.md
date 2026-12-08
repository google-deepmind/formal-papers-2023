# Formalization of `arXiv:2308.03133`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Title**: *A Duality-Based Proof of the Triangle Inequality for the Wasserstein Distances*
**Author**: François Golse
**Venue**: *La Matematica* (2024), DOI `10.1007/s44007-023-00082-x`, `arXiv:2308.03133`
**Source**: `main.tex`
**Umbrella module**: `Papers.arxiv_2308_03133` ([`Papers/arxiv_2308_03133/`](Papers/arxiv_2308_03133/))

## Formalization Notes

Source audited: François Golse, *A Duality-Based Proof of the Triangle Inequality for the
Wasserstein Distances* (`main.tex`).

### Counterexamples and Repaired Statements

#### Note 1: Insufficient `\mathcal P_2(\mathcal E)` moment hypothesis for `(1)` when `p > 2`

1. **Source location**: `main.tex:310-313` (`(1)`).
2. **Counterexample explanation**: The text states that
   $$\mathcal W_p(\lambda, \nu) \le \mathcal W_p(\lambda, \mu) + \mathcal W_p(\mu, \nu)$$
   for all $p \ge 1$ and all $\lambda, \mu, \nu \in \mathcal P_2(\mathcal E)$. Because Section 1
   (`main.tex:39-53`) defines $\mathcal W_p(\mu, \nu) < +\infty$ for $\mu, \nu \in \mathcal P_p(\mathcal E)$,
   and $\mathcal P_2(\mathcal E) \not\subset \mathcal P_p(\mathcal E)$ whenever $p > 2$, take
   $\mathcal E = \mathbb R$, $p = 3$, $\lambda = \delta_0$, $\nu = \delta_1$, and
   $$\mu := \sum_{k=0}^{\infty} \frac{5}{6}\cdot 6^{-k}\,\delta_{2^k}.$$
   Then $\int |x|^2\,\mu(dx) = \frac{5}{6}\sum_{k=0}^\infty (2/3)^k = 5/2 < +\infty$ so
   $\mu \in \mathcal P_2(\mathbb R)$, whereas $\int |x|^3\,\mu(dx) = \frac{5}{6}\sum_{k=0}^\infty (4/3)^k = +\infty$
   so $\mu \notin \mathcal P_3(\mathbb R)$. Thus the extended distance
   `TauCeti.wassersteinEDist (ENNReal.ofReal 3) (Measure.dirac 0) (dyadicBadMeasure : Measure ℝ)`
   equals `⊤` (violating `< +\infty` in `main.tex:52`), and the real totalization
   `Papers.arxiv_2308_03133.wassersteinDist 3` violates the triangle inequality (`1 > 0 + 0`).
   Note that later in Section 4 (`main.tex:444`), the paper writes `since \mu,\nu \in \mathcal P_p(\mathcal E)`,
   confirming `\mathcal P_2(\mathcal E)` at line 313 was a typographical slip from Section 3.
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2308_03133.erratum_triangle_p2_counterexample` in
     [`Papers/arxiv-2308.03133/GeneralTriangle.lean`](Papers/arxiv_2308_03133/GeneralTriangle.lean), built on
     `Papers.arxiv_2308_03133.dyadicBadMeasure`,
     `Papers.arxiv_2308_03133.hasFiniteMoment_two_dyadicBadMeasure`, and
     `Papers.arxiv_2308_03133.not_hasFiniteMoment_three_dyadicBadMeasure`.
4. **Amended Lean theorem**:
   - `Papers.arxiv_2308_03133.wassersteinDist_triangle` in
     [`Papers/arxiv-2308.03133/GeneralTriangle.lean`](Papers/arxiv_2308_03133/GeneralTriangle.lean), proving the triangle
     inequality for all `1 ≤ p < ∞` (including `p = 2`) under `TauCeti.HasFiniteMoment (ENNReal.ofReal p)`
     for `l`, `m`, and `n` (i.e., $\lambda, \mu, \nu \in \mathcal P_p(\mathcal E)$).

#### Note 2: codomain of the derivative bijection in Section 4

1. **Source location**: `main.tex:345`.
2. **Counterexample explanation**: For $p > 1$, the source states that
   $$Z \mapsto (Z^{-1/p} + 1)^{p-1}$$
   defines a decreasing bijection from $(0, +\infty)$ to itself. In fact, for every $Z > 0$ we
   have $Z^{-1/p} > 0$, hence $Z^{-1/p} + 1 > 1$, and since $p - 1 > 0$,
   $$(Z^{-1/p} + 1)^{p-1} > 1.$$
   No $Z > 0$ attains any value in $(0, 1]$ (in particular, $1 \in (0, +\infty)$ has no
   preimage). The actual image is $(1, +\infty)$, which is precisely what `main.tex:347` requires
   when solving $(Z^{-1/p} + 1)^{p-1} = \eta + 1$ for $\eta > 0$.
3. **Lean 4 counterexample and formalization**:
   - `Papers.arxiv_2308_03133.erratum_bijection_counterexample` in
     [`Papers/arxiv-2308.03133/GeneralTriangle.lean`](Papers/arxiv_2308_03133/GeneralTriangle.lean), proving
     `¬ Set.BijOn (fun Z : ℝ ↦ (Z ^ (-1 / p) + 1) ^ (p - 1)) (Set.Ioi 0) (Set.Ioi 0)` for `1 < p`.
4. **Amended Lean theorem**:
   - `Papers.arxiv_2308_03133.deriv_concave_aux_strictAntiOn_and_bijOn` in
     [`Papers/arxiv-2308.03133/GeneralTriangle.lean`](Papers/arxiv_2308_03133/GeneralTriangle.lean), proving strict
     antitonicity on `Set.Ioi 0` and `Set.BijOn` from `Set.Ioi 0` onto `Set.Ioi 1`.

---

### Non-Statement Proof-Step Corrections & Minor Typos

The following issues occur inside internal proof arguments or prose notation in `main.tex` (not in
formal theorem statements) and are fixed internally in the Lean proofs:

1. **`main.tex:206` and `main.tex:434` (false pointwise upper bound on `|\beta_\eta(y)|`)**:
   The paper writes $|\beta_\eta(y)| \le (1 + 1/\eta) d(y, z)^2 + |\gamma(z)|$ (Section 3) and
   $|\beta_\eta(y)| \le C (d(x_0, y) + d(x_0, z))^p + |\gamma(z)|$ (Section 4). Taking the infimum
   over $z$ in the definition of $\beta_\eta(y)$ yields only an upper bound on $\beta_\eta(y)$, not
   on $-\beta_\eta(y)$ (for example, take $E = \mathbb R$, $y = z = 1$, and $\gamma(1) = 0$ while
   $\gamma(0) = K > (1 + 1/\eta) d(1, 0)^2$; then $\beta_\eta(1) \le (1 + 1/\eta) - K < 0$, so
   $|\beta_\eta(1)| \ge K - (1 + 1/\eta) > 0 = (1 + 1/\eta) d(1, 1)^2 + |\gamma(1)|$ for large $K$).
   In Lean, `Papers.arxiv_2308_03133.betaEtaTwo_integrable` (`QuadraticTriangle.lean`) and
   `Papers.arxiv_2308_03133.betaEta_integrable` (`GeneralTriangle.lean`) avoid this false step by sandwiching
   $\beta_\eta(y)$ from below via Lemma 1 / Lemma 3 at one point $x_0$ with $\alpha(x_0) \ne -\infty$,
   and from above at one point $z_0$ with $\gamma(z_0) \ne -\infty$.
2. **`main.tex:243` (missing `μ = ν` exclusion for `η > 0`)**:
   Choosing $\eta := \mathcal W_2(\mu, \nu) / \mathcal W_2(\lambda, \mu)$ requires both $\lambda \ne \mu$
   and $\mu \ne \nu$ so that $\eta > 0$. `Papers.arxiv_2308_03133.wassersteinDist_two_triangle` and
   `Papers.arxiv_2308_03133.wassersteinDist_triangle` handle both `l = m` and `m = n` explicitly.
3. **`main.tex:264`**: $z_\varepsilon \in \mathbf R^d$ is a typographical slip for $z_\varepsilon \in \mathcal E$.
4. **`main.tex:439`**: $\int_{\mathcal E} d(x_0, z)^p \nu(dy)$ is a typographical slip for $\nu(dz)$.

## Source & Attribution

- **Title**: *A Duality-Based Proof of the Triangle Inequality for the Wasserstein Distances*
- **Author(s)**: François Golse
- **Copyright**: Copyright © 2023 François Golse (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.03133 (`arXiv:2308.03133v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules

| Module | Source correspondence | Summary |
|:--- |:--- |:--- |
| [`Preliminaries.lean`](Papers/arxiv_2308_03133/Preliminaries.lean) | Section 1 (`main.tex:34-94`) | Polish product Borel σ-algebra (`prod_borel_eq_prod`), `wassersteinDist`, moment equivalence & basepoint independence (`hasFiniteMoment_iff_forall_integrable_dist_rpow`), couplings (`isCoupling_iff_forall_boundedContinuous_integral_eq`, `coupling_nonempty`), finite transport cost & primal infimum (`wassersteinDist_rpow_eq_sInf`), gluing remark (`exists_glued_measure_of_couplings`), and optimal transport maps (`IsOptimalTransportMap`). |
| [`KantorovichDuality.lean`](Papers/arxiv_2308_03133/KantorovichDuality.lean) | Section 2 (`main.tex:98-160`) | `pLegendreTransform` and `IsDPConcave`, null-set normalization (`normalize_feasible_of_ae_prod`), weak/strong Kantorovich duality over `C_b(E)` and `L¹` (`wassersteinDist_rpow_eq_sSup_boundedContinuous`, `wassersteinDist_rpow_eq_sSup_integrable_ae`), conjugate optimal Kantorovich potentials (`exists_optimal_kantorovich_potentials`), Kantorovich–Rubinstein duality (`wassersteinDist_one_eq_sSup_lipschitz`, `double_oneLegendreTransform_eq_neg`, `oneLegendreTransform_lipschitzWith`), and quadratic Fenchel–Legendre reduction (`twoLegendreTransform_iff_fenchelConjugate`). |
| [`QuadraticTriangle.lean`](Papers/arxiv_2308_03133/QuadraticTriangle.lean) | Section 3 (`main.tex:164-301`) | Potential `betaEtaTwo`, `d²`-concavity (`betaEtaTwo_div_isDPConcave`), Lemma 1 (`lemma1_potential_bound`), `L¹(μ)`-integrability (`betaEtaTwo_integrable`), dual bounds (`div_betaEtaTwo_add_div_gamma_integral_le`, `alpha_sub_betaEtaTwo_integral_le`, `wassersteinDist_two_sq_le_eta`), and the `W_2` triangle inequality (`wassersteinDist_two_triangle`). |
| [`GeneralTriangle.lean`](Papers/arxiv_2308_03133/GeneralTriangle.lean) | Sections 4–5 (`main.tex:305-521`) | `optConvexSlack` and `youngShiftFactor`, Lemma 2 (`lemma2_pow_add_le`), `betaEta` and Lemma 3 (`lemma3_potential_bound`), `L¹(μ)`-integrability (`betaEta_integrable`), `W_p^p` bound (`wassersteinDist_rpow_le_eta`), optimal `η` identity (`optEta_identity`), `W_1` triangle inequality (`wassersteinDist_one_triangle`), full repaired `W_p` triangle inequality for `1 ≤ p < ∞` (`wassersteinDist_triangle`), and compiling disproofs (`erratum_bijection_counterexample`, `erratum_triangle_p2_counterexample`). |
