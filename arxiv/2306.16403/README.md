# Moment Inequalities for Sums of Weakly Dependent Random Fields

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Gilles Blanchard, Alexandra Carpentier, and Oleksandr Zadorozhnyi, *"Moment inequalities for sums of weakly dependent random fields"*, `arXiv:2306.16403v1` (2023 preprint; published in *Bernoulli*, 2024, DOI: https://doi.org/10.3150/23-bej1682), staged at `rev_bernoulli_dependentspatialsprocesses.tex`.

## Formalization Notes

- **Paper**: Gilles Blanchard, Alexandra Carpentier, and Oleksandr Zadorozhnyi, *"Moment inequalities for sums of weakly dependent random fields"*, `arXiv:2306.16403v1` (2023 preprint; *Bernoulli*, 2024, DOI: https://doi.org/10.3150/23-bej1682).
- **Compiled TeX source**: `rev_bernoulli_dependentspatialsprocesses.tex` (`arXiv:2306.16403v1`).
- **Counterexamples module**: `Papers/arxiv_2306_16403/Counterexamples.lean` (`namespace Papers.arxiv_2306_16403`).

The notes below record five mathematical statement discrepancies identified in the compiled LaTeX source under the paper's standing assumptions, together with the corresponding Lean 4 counterexamples and amended statements.

---

### 1. Marginal `r = 0` Bound in Assumption 1 ($\mathbf{WD}(p)$, Eq. (1))

- **Source location**: `rev_bernoulli_dependentspatialsprocesses.tex`, Section 1, Assumption 1 ($\mathbf{WD}(p)$), Eq. (1), lines 173–187 (`arXiv:2306.16403v1`).
- **Source statement**: Defines $\mathcal{M}_{t, k} := \sigma\{X_u : \sup_i (t_i - u_i) \ge k\}$ for $k \in \mathbb{N}_{>0}$ and states
  $$\forall t \in \mathbb{Z}^d,\; \forall r > 0:\quad \|\mathbb{E}[X_t \mid \mathcal{M}_{t, r}] - \mathbb{E}[X_t]\|_p \le M_p \varphi_p(r),$$
  with $\varphi_p$ non-increasing and $\varphi_p(0) = 1$, omitting $r = 0$ from the quantification even though the normalization $\varphi_p(0) = 1$ and the proof of Proposition 4 (Section 4.2, lines 1368–1375, bounding $\|Z_{b, 0}\|_p \le 2 M_p$) require the marginal centered norm bound $\|X_t - \mathbb{E}[X_t]\|_p \le M_p$ corresponding to $r = 0$ (where $u = t$ satisfies $\sup_i (t_i - u_i) = 0 \ge 0$, so $X_t$ is $\mathcal{M}_{t, 0}$-measurable).
- **Counterexample**: On the fair Rademacher space `(Bool, ceMeasure)`, the 1D field `erratum1Field` supported at a single site $t = 1$ with amplitude $100$ has $\mathcal{M}_{1, r} = \{\emptyset, \Omega\}$ for all $r > 0$ (since $X_u = 0$ for all $u \ne 1$), so $\|\mathbb{E}[X_t \mid \mathcal{M}_{t, r}] - \mathbb{E}[X_t]\|_2 = 0 \le 1 \cdot \varphi(r)$ for every $t \in \mathbb{Z}$ and every $r > 0$ (`erratum1_isWeakDepStrict` with $M_2 = 1$). However, at $N = 1$ on $\mathcal{R} = \{1\}$, $\|S_{\mathcal{R}}\|_2 = 100 > 16 \sqrt{2} = 4 \sqrt{2} \cdot 4$, violating the conclusion of Theorem 1 (`erratum1_not_isWeakDep`, `erratum1_thm1_bound_fails`).
- **Formalization**: `IsWeakDep` (`Papers/arxiv_2306_16403/WeakDependence.lean`) quantifies over all $r \ge 0$ (`0 ≤ r`), which is proved equivalent both to `IsWeakDepStrict` ($r > 0$) conjoined with $\|X_t - \mathbb{E}[X_t]\|_p \le M_p$ (`isWeakDep_iff_isWeakDepStrict_and_centeredLp_le`) and to integer radii $k \in \mathbb{N}$ (`isWeakDep_iff_nat`).

---

### 2. Factor $\sqrt{p}$ in Stretched-Exponential $L^p$ Rate of Corollary 2

- **Source location**: `rev_bernoulli_dependentspatialsprocesses.tex`, Section 2, Corollary 2, lines 453–455 (`arXiv:2306.16403v1`).
- **Source statement**: For $\varphi_p(t) \le c \exp(-\gamma t^\eta)$ and finite $p \in [2, \infty)$, line 453 states
  $$\|N^{-1} S_{\mathcal{D}_n}\|_p \le c M_p C_{\gamma, \eta, d} N^{-1/2}$$
  for a constant $C_{\gamma, \eta, d} > 0$ depending only on $\gamma, \eta, d$, omitting the factor $\sqrt{p}$ present in Theorem 1 (lines 405–407) and in the polynomial-rate bounds (Eqs. (5)–(6), lines 441–442).
- **Counterexample**: Taking i.i.d. Rademacher variables on $\mathcal{D}_n = \{1, \dots, n\}^d$ ($N = n^d$) gives centered $0$-dependent variables satisfying $\mathbf{WD}(p)$ for every $p \in [2, \infty)$ with $M_p = 1$, $c = 1$, and $\varphi_p(r) = \mathbf{1}_{r = 0} \le \exp(-\gamma r^\eta)$. Setting $p = N$, the all-ones atom has probability $2^{-N}$ and normalized sum $1$, so $\|N^{-1} S_{\mathcal{D}_n}\|_N \ge (2 \cdot 2^{-N})^{1/N} \ge 1/2$ for all $n \ge 2$. Choosing $n$ large enough that $C_{\gamma, \eta, d} n^{-d/2} < 1/2$ refutes any $p$-independent factor $C_{\gamma, \eta, d}$ (`erratum2_stretched_exp_missing_sqrt_p`).
- **Formalization**: `cor_specific_rates_stretched_exp_lp` and `cor_specific_rates_stretched_exp_lp_exists` (`Papers/arxiv_2306_16403/SpecificRates.lean`) retain the factor $\sqrt{p}$ from Theorem 1: $\|N^{-1} S_{\mathcal{D}_n}\|_p \le c \sqrt{p} M_p C_{\gamma, \eta, d} N^{-1/2}$ with explicit `stretchedExpConst`.

---

### 3. Telescoping Difference Order for $k \ge 1$ in Multiscale Martingale Decomposition (Section 4.2)

- **Source location**: `rev_bernoulli_dependentspatialsprocesses.tex`, Section 4.2, multiscale martingale decomposition and difference definitions, lines 1267–1280 (`arXiv:2306.16403v1`).
- **Source statement**: Defines $Z_{t, 0}(A) := X_t - \mathbb{E}[X_t \mid \mathcal{F}^\prec_0(t)]$ and, for $k \ge 1$,
  $$Z_{b, k}(A) := \sum_{t \in \mathcal{C}_{k, b} \cap A} \bigl(\mathbb{E}[X_t \mid \mathcal{F}^\prec_k(t)] - \mathbb{E}[X_t \mid \mathcal{F}^\prec_{k - 1}(t)]\bigr),$$
  claiming $S_A = \sum_{t \in A} (X_t - \mathbb{E}[X_t]) = \sum_{k = 0}^K \sum_{b \in \pi_k(A)} Z_{b, k}(A)$ where $K = \lfloor \log_2 \|A\|_\infty \rfloor + 1$. Because $\mathcal{F}^\prec_K(t) = \{\emptyset, \Omega\}$ has $\mathbb{E}[X_t \mid \mathcal{F}^\prec_K(t)] = \mathbb{E}[X_t]$, summing $\mathbb{E}[X_t \mid \mathcal{F}^\prec_k(t)] - \mathbb{E}[X_t \mid \mathcal{F}^\prec_{k - 1}(t)]$ over $k = 1, \dots, K$ yields $\mathbb{E}[X_t] - \mathbb{E}[X_t \mid \mathcal{F}^\prec_0(t)]$; adding $Z_{t, 0}(A)$ therefore gives $X_t + \mathbb{E}[X_t] - 2 \mathbb{E}[X_t \mid \mathcal{F}^\prec_0(t)]$ instead of $X_t - \mathbb{E}[X_t]$.
- **Counterexample**: For `erratum3Field` on $A = \{0, 1\} \subset \mathbb{N}^1$ ($X_0 = X_1 = \varepsilon$ with $\varepsilon$ fair Rademacher on `(Bool, ceMeasure)`), $\mathbb{E}[X_0 \mid \mathcal{F}^\prec_0(0)] = 0$ and $\mathbb{E}[X_1 \mid \mathcal{F}^\prec_0(1)] = X_1 = \varepsilon$, so the sum of `paperMartingaleDiffAt` equals $0$ at $\omega = \mathrm{true}$ whereas $S_A(\mathrm{true}) = 2$, and the two random variables are not a.e. equal (`erratum3_reversed_sign_sum_ne`).
- **Formalization**: `martingaleDiffAt` (`Papers/arxiv_2306_16403/FramedEstimate.lean`) sets $Z_{b, k}(A) := \sum_{t \in \mathcal{C}_{k, b} \cap A} (\mathbb{E}[X_t \mid \mathcal{F}^\prec_{k - 1}(t)] - \mathbb{E}[X_t \mid \mathcal{F}^\prec_k(t)])$ for $k \ge 1$, giving exact telescoping to $S_A$ (`sum_martingaleDiffAt_eq_centeredSum`) while preserving Lemma 6 (`condExp_martingaleDiffAt_eq_zero`) and all norm estimates in Proposition 4 (`prop_framedestimate_01_lp`, `prop_framedestimate_01_subg`).

---

### 4. Boundary Innovation Index $\varepsilon_0$ in Causal 1D Bernoulli Coupling (Section 3.2)

- **Source location**: `rev_bernoulli_dependentspatialsprocesses.tex`, Section 3.2, lines 741–746 (`arXiv:2306.16403v1`).
- **Source statement**: For a 1D causal Bernoulli field $X_t = g(\varepsilon_{t - s}, s \ge 0)$ with $\mathcal{F}_k := \sigma((\varepsilon_u)_{u \le k})$, lines 743–745 state
  $$\|\mathbb{E}[X_k \mid \mathcal{M}_{k, k}] - \mathbb{E}[X_k]\|_p \le \|\mathbb{E}[X_k \mid \mathcal{F}_0] - \mathbb{E}[X_k]\|_p \le \|g(\varepsilon_k, \varepsilon_{k - 1}, \dots) - g(\varepsilon_k, \varepsilon_{k - 1}, \dots, \varepsilon_0, \varepsilon'_{-1}, \varepsilon'_{-2}, \dots)\|_p,$$
  retaining $\varepsilon_0$ unreplaced in the coupled argument even though $\varepsilon_0$ is $\mathcal{F}_0$-measurable.
- **Counterexample**: On the i.i.d. Rademacher product space `erratum4Measure` with bounded measurable two-tap filter `erratum4Filter` ($g(x) = 2\,\mathrm{clamp}(x_0) + \mathrm{clamp}(x_1)$, $|g(x)| \le 3$), at $t = 1, k = 1, p = 2$, $X_1 = 2 \varepsilon_1 + \varepsilon_0$ coincides identically with `paperCoupledCausalBernoulliField` (giving $\|X_1 - X_{\mathrm{paper}}(1)\|_2 = 0$), whereas $\varepsilon_0 = \mathbf{1}_{X_0 > 0} - \mathbf{1}_{X_0 \le 0}$ is $\mathcal{M}_{1, 1}$-measurable so $\|\mathbb{E}[X_1 \mid \mathcal{M}_{1, 1}] - \mathbb{E}[X_1]\|_2 = \|\mathbb{E}[X_1 \mid \mathcal{F}_0] - \mathbb{E}[X_1]\|_2 = 1$ (`erratum4_uncoupled_zero_index_fails`).
- **Formalization**: `coupledCausalBernoulliField` and `lpNorm_condExp_causalBernoulliField_le_coupled` (`Papers/arxiv_2306_16403/Discussion.lean`) replace $\varepsilon_u$ by the independent copy $\varepsilon'_u$ for all $u \le t_0 - k$ (including $u = 0$ when $t_0 = k$).

---

### 5. Lexicographical $\ell_\infty$-Shell Cardinality in Section 3.3

- **Source location**: `rev_bernoulli_dependentspatialsprocesses.tex`, Section 3.3, Dedecker projective criterion comparison, lines 805–811 (`arXiv:2306.16403v1`).
- **Source statement**: Under centered $\mathbf{WD}'(p)$ ($p \ge 2$), bounding each summand $\|X_k \mathbb{E}[X_t \mid \mathcal{F}_{V_t^{|k - t|}}]\|_{p/2} \le M_p^2 \varphi_p(|k - t|)$ in Dedecker's coefficient $b_{t, p/2}(X)$ over $k \in V_t^1 = \{k \in \mathbb{Z}^d : k \prec_{\mathrm{lex}} t\}$ and grouping by $\ell_\infty$-distance $r = |k - t|_\infty \ge 1$, line 810 writes
  $$\sqrt{2 p \sum_{t \in \{1, \dots, n\}^d} b_{t, p/2}(X)} \le M_p \sqrt{2 p \sum_{t \in \{1, \dots, n\}^d} \Bigl(1 + \sum_{r = 1}^\infty r^{d - 1} \varphi_p(r)\Bigr)},$$
  substituting $r^{d - 1}$ without a dimensional constant for the shell cardinality $|\{k \prec_{\mathrm{lex}} t : |k - t|_\infty = r\}| = \frac{1}{2}((2r + 1)^d - (2r - 1)^d)$. While $\frac{1}{2}((2r + 1)^1 - (2r - 1)^1) = 1 = r^0$ in dimension $d = 1$, for $d \ge 2$ the shell size strictly exceeds $r^{d - 1}$ (for $d = 2, r = 1$, it equals $4 > 1$).
- **Counterexample**: For $d = 2, n = 1, p = 2$, `erratum5Field` (equal to a fair Rademacher variable on $\{0, 1\}^2$ and $0$ outside) satisfies centered `IsWeakDepBall` with $M_2 = 1$ and $\varphi_2(r) = \mathbf{1}_{r \le 1}$ (`erratum5_isWeakDepBall`). At $t = (1, 1)$, the three points $(0, 0), (0, 1), (1, 0) \prec_{\mathrm{lex}} (1, 1)$ in $\{0, 1\}^2$ lie at $\ell_\infty$-distance $1$, giving $b_{(1, 1), 1}(X) = 4$ and $\sqrt{2 p b_{(1, 1), p/2}(X)} = 4$, whereas line 810's right-hand side evaluates to $\sqrt{8} < 4$ (`erratum5_shell_factor_missing`).
- **Formalization**: `card_lexShell`, `dedeckerCoeff_le_of_isWeakDepBall`, `sqrt_sum_dedeckerCoeff_le`, and `sqrt_sum_dedeckerCoeff_le_rpow` (`Papers/arxiv_2306_16403/Discussion.lean`) establish both the exact bound with `lexShellCard d r = ((2 * r + 1) ^ d - (2 * r - 1) ^ d) / 2` and the polynomial upper bound with $d \cdot 3^{d - 1} r^{d - 1}$ (preserving the rate comparison $O(n^{-(d/2 \wedge \alpha/2)})$ vs $O(n^{-(d/2 \wedge \alpha)})$ in lines 813–822 and specializing at $d = 1$ to line 810 verbatim via `sqrt_sum_dedeckerCoeff_le_dim_one`).

## Source & Attribution

- **Title**: *Moment inequalities for sums of weakly dependent random fields*
- **Author(s)**: Gilles Blanchard, Alexandra Carpentier, Oleksandr Zadorozhnyi
- **Copyright**: Copyright © 2023–2024 Gilles Blanchard, Alexandra Carpentier, Oleksandr Zadorozhnyi (2023 arXiv preprint; 2024 *Bernoulli* publication; retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.16403v1 (`arXiv:2306.16403v1`, submitted 2023-06-28); published in *Bernoulli* (2024), DOI: https://doi.org/10.3150/23-bej1682
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All declarations reside in `namespace Papers.arxiv_2306_16403` (exported via `Papers/arxiv_2306_16403/`) and are proved under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero external megatheorems, and zero unproved conjecture or preprint hypotheses.

Every compiled mathematical definition, lemma, proposition, theorem, corollary, and proof argument in `rev_bernoulli_dependentspatialsprocesses.tex` is formalized on `Mathlib`, `TauCeti`, and `PaperLib` measure-theoretic and probabilistic carriers (`MeasureTheory.condExp`, `MeasureTheory.lpNorm`, `ProbabilityTheory.HasSubgaussianMGF`, Azuma–Hoeffding, and Rio's Marcinkiewicz–Zygmund martingale inequality):

- **Section 1 (Projective weak dependence)**: Assumption 1 ($\mathbf{WD}(p)$, Eq. (1): `IsWeakDep`, integer-radius equivalence `isWeakDep_iff_nat`), variational $L^p$–covariance duality (Remark 1: `lpNorm_condExp_sub_integral_eq_sSup_covariance`), two-sided ball-complement criterion (Remark 2, Eq. (2): `isWeakDep_of_ballCompl`), and subdomain zero-padding invariance (`isWeakDep_padZero`).
- **Section 2 (Main moment & sub-Gaussian inequalities and specific rates)**: Theorem 1 (Eqs. (3)–(4): `thm_mres_rect2_new_lp`, `thm_mres_rect2_new_subg`, `thm_mres_rect2_new_lp_floor_logb`, `thm_mres_rect2_new_subg_floor_logb`), Corollary 2 (Eqs. (5)–(8): `cor_specific_rates_poly_lp_ne`, `cor_specific_rates_poly_lp_eq`, `cor_specific_rates_poly_subg_ne`, `cor_specific_rates_poly_subg_eq`, `cor_specific_rates_stretched_exp_lp`, `cor_specific_rates_stretched_exp_subg`), and Remark 3 (`constRademacherField_isWeakDep`, `constRademacherField_centeredSum_lpNorm`, `constRademacherField_centeredSum_subgaussianNorm`).
- **Section 3 (Discussion & comparisons)**: Multiparameter martingale-difference hierarchy (Section 3.1: `(iii) ⇒ (ii) ⇒ (i)`, strictness witnesses, Cairoli–Walsh commuting marginals `(F4)`, `(i) + (F4) ⇒ (ii)`, `(iii) ⇏ (F4)`, and Rio's lexicographical $O(\sqrt{p} n^{d/2} M_p)$ bound in Eq. (9), `strongMartDiff_lpNorm_rectOne_le`), 1D causal Bernoulli coupling (Section 3.2: `lpNorm_condExp_causalBernoulliField_le_coupled`), and Dedecker's projective criterion comparison (Section 3.3: `dedeckerCoeff_of_isStrongMartDiff`, `dedeckerCoeff_le_of_isWeakDepBall`, `sqrt_sum_dedeckerCoeff_le`).
- **Section 4 (Multiscale dyadic order, framed compression & main proofs)**: Rectangle shift invariance (`isWeakDep_shiftField`), coordinate-compression stability (Section 4.1, Lemma 3: `isWeakDep_compressProcess`), framed cardinality and compression sum-of-squares bounds (Section 4.1), dyadic order Lemma 5 (parts `(0)`–`(vi)`), coordinate separation Lemma 7 (`exists_add_le_of_mem_dyadicPrefixLt`), multiscale martingale decomposition Lemma 6 (Section 4.2: `sum_martingaleDiffAt_eq_centeredSum`, `condExp_martingaleDiffAt_eq_zero`), and framed partial-sum Proposition 4 (Section 4.2: `prop_framedestimate_01_lp`, `prop_framedestimate_01_subg`).
- **Formalization notes & non-vacuity witnesses**: Five statement discrepancies in the compiled preprint (`r = 0` marginal bound in Assumption 1 / Eq. (1), factor $\sqrt{p}$ in stretched-exponential $L^p$ rate of Corollary 2, reversed difference order in Section 4.2 multiscale martingale differences, boundary innovation $\varepsilon_0$ in Section 3.2, and $\ell_\infty$-shell cardinality in Section 3.3) are documented in `## Formalization Notes` with compiling counterexamples in `Counterexamples.lean`, alongside a shift-stationary `1`-dependent moving-average random field on $\mathbb{Z}^d$ jointly instantiating all main theorems and specific-rate corollaries in `StationaryWitness.lean`.

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2306_16403/DyadicOrder.lean` | Hyperrectangles `rectZero`/`rectOne`, `rectMaxLog`, coordinatewise and lexicographical orders, multiscale projections `dyadicProj`, dyadic total order `dyadicLe`/`dyadicLt`, dyadic cells, and Lemma 5. |
| `Papers/arxiv_2306_16403/FramedCompression.lean` | Framed index sets `framedSet`, boundary frame slices `framePart`, Lemma 7, framed cardinality bounds, spatial compression `compressRect`, and compression sum-of-squares bound. |
| `Papers/arxiv_2306_16403/WeakDependence.lean` | Field $\sigma$-algebras `fieldSigma`, `orthantComplSigma`, `ballComplSigma`, `centeredSum`, `IsSubgaussian`/`subgaussianNorm`, `IsWeakDep` (Assumption 1, Eq. (1)), integer-radius equivalence `isWeakDep_iff_nat`, two-sided ball-complement criterion (Remark 2, Eq. (2)), and variational covariance duality (Remark 1). |
| `Papers/arxiv_2306_16403/Compression.lean` | Translation invariance `isWeakDep_shiftField`, compression stability (Section 4.1, Lemma 3: `isWeakDep_compressProcess`), and zero-padding stability `isWeakDep_padZero`. |
| `Papers/arxiv_2306_16403/FramedEstimate.lean` | Multiscale martingale differences `martingaleDiffAt`, Section 4.2 telescoping decomposition, Lemma 6, functional `psiFunc`, and Proposition 4. |
| `Papers/arxiv_2306_16403/MainResults.lean` | Hyperrectangle induction proving Theorem 1 (`thm_mres_rect2_new_lp`, `thm_mres_rect2_new_subg`, and `Nat.floor (Real.logb 2 ...)` specializations). |
| `Papers/arxiv_2306_16403/SpecificRates.lean` | Explicit rate constants `polyConst`, `critPolyConst`, `stretchedExpConst`, and Corollary 2 for polynomial ($\alpha \ne d/2$, $\alpha = d/2$) and stretched-exponential decay. |
| `Papers/arxiv_2306_16403/Discussion.lean` | Exact polynomial-rate tightness (Remark 3), multiparameter martingale hierarchy and `(F4)` (Section 3.1), causal 1D Bernoulli coupling (Section 3.2), and Dedecker projective criterion bounds (Section 3.3). |
| `Papers/arxiv_2306_16403/StationaryWitness.lean` | Shift-stationary `1`-dependent moving-average random field `movingAvgLatticeField` on $\mathbb{Z}^d$ over `latticeMeasure`, proving positive covariance, positive cube partial-sum norms, and joint instantiation of Theorem 1 and Corollary 2. |
| `Papers/arxiv_2306_16403/Counterexamples.lean` | Compiling counterexamples on genuine probability spaces for each item recorded in `## Formalization Notes`. |
| `Papers/arxiv_2306_16403/` | Root umbrella re-exporting all modules above. |
