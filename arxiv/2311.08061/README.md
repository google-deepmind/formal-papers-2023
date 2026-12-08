# Copula-Based Extropy Measures, Properties and Dependence in Bivariate Distributions

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Shital Saha and Suchandan Kayal, *"Copula-based extropy measures, properties and dependence in bivariate distributions"* ([arXiv:2311.08061v2](https://arxiv.org/abs/2311.08061)).

## Scope and Verification

All mathematical definitions, closed-form evaluations, transformation laws, section and dual extropies, dependence bounds, rank-correlation inequalities, empirical resubstitution estimators, and dataset computations across Sections 1–6 of `arXiv:2311.08061v2` are formalized in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

- Qualitative parameter-curve figures (Figures 1–4, whose `.eps` sources are omitted from the arXiv tarball) are not rendered; every mathematical formula, monotonicity claim, and bound illustrated by those figures is proved directly.
- Several closed-form table entries, mixed-monotone transformation branches, and numerical constants in `arXiv:2311.08061v2` contain typographical or algebraic errors under the paper's standing assumptions; each discrepancy is documented with a verified counterexample and sharp repair in [Formalization Notes](#formalization-notes).

## Module Map

| Module | Contents |
| :--- | :--- |
| [Papers/arxiv_2311_08061/](Papers/arxiv_2311_08061/) | Umbrella module exporting all formalization leaves |
| [Defs.lean](Papers/arxiv_2311_08061/Defs.lean) | Copula density, copula extropy (`CEx`), copula entropy, and continuous-density integral representations |
| [ExtropyDefs.lean](Papers/arxiv_2311_08061/ExtropyDefs.lean) | Cumulative copula extropy (`CCEx`), survival copula extropy (`SCEx`), section extropies, dual/co-copula extropies, linear moments, weighted `CCEx`, and empirical resubstitution estimators |
| [Families.lean](Papers/arxiv_2311_08061/Families.lean) | Smooth parametric copula families (iterated FGM, Nelsen polynomial, extended FGM) and parameter-domain boundary counterexamples |
| [SingularFamilies.lean](Papers/arxiv_2311_08061/SingularFamilies.lean) | Singular and asymmetric copula families (Marshall–Olkin, Cuadras–Augé, linear Spearman, Shih–Louis, asymmetric polynomial, and radially symmetric non-exchangeable witnesses) |
| [CopulaExtropy.lean](Papers/arxiv_2311_08061/CopulaExtropy.lean) | Section 2: multivariate dimensional parity, sharp `1/4` lower bound on `CEx`, Table 1 evaluations, Proposition 2.1 entropy bound, and Theorem 2.1 monotone/antitone transformation laws |
| [CumCopulaExtropy.lean](Papers/arxiv_2311_08061/CumCopulaExtropy.lean) | Section 3 (Part I): multivariate `CCEx`, Table 2 evaluations and refutations, and Theorem 3.1 monotone/antitone transformation laws |
| [CumCopulaSections.lean](Papers/arxiv_2311_08061/CumCopulaSections.lean) | Section 3 (Part II): horizontal/vertical/diagonal section extropies (Table 3), Remark 3.1, Proposition 3.1 (`1/24` sharp diagonal bound), dual extropy bridge (Proposition 3.2, Table 4, Example 3.1), and concordance ordering (Propositions 3.3–3.4, Examples 3.2–3.3) |
| [SurvCopulaExtropy.lean](Papers/arxiv_2311_08061/SurvCopulaExtropy.lean) | Section 4 (Part I): reflection integral bridge for `SCEx` and Table 6 closed-form evaluations |
| [SurvCopulaProperties.lean](Papers/arxiv_2311_08061/SurvCopulaProperties.lean) | Section 4 (Part II): survival copula transformation laws (Theorem 4.1), radial symmetry equivalence (Remark 4.1), co-copula extropy bridge (Proposition 4.1, Table 7, Example 4.1), and concordance ordering (Propositions 4.2–4.3, Examples 4.2–4.3) |
| [DependenceBounds.lean](Papers/arxiv_2311_08061/DependenceBounds.lean) | Section 5 (Part I): `PQD`/`NQD` bounds (Proposition 5.1, Remark 5.1), concordance-ordered class characterizations (Propositions 5.2–5.4, Remark 5.2), algebraic verification of Example 5.1 (`Copula.cumExtropy_extendedFgm_example5_1`), and Examples 5.2–5.3 evaluations and refutations |
| [BlestKendallRepresentations.lean](Papers/arxiv_2311_08061/BlestKendallRepresentations.lean) | Section 5 (Part IIa): Blest's rank correlation `η` (Eq. (5.20), Remark 5.3) and smooth-density Kendall's `τ` formulas (Eq. (5.19)) |
| [RankCorrelationBounds.lean](Papers/arxiv_2311_08061/RankCorrelationBounds.lean) | Section 5 (Part IIb): Daniels' universal inequality (Eq. (5.4), `-1 ≤ 3τ - 2ρ ≤ 1`) and `L²` probability-integral-transform identities |
| [DurbinStuartBounds.lean](Papers/arxiv_2311_08061/DurbinStuartBounds.lean) | Section 5 (Part IIc): Durbin–Stuart universal inequalities (Eq. (5.5), `(1 ± τ)² / 2 ≤ 1 ± ρ`) |
| [ExtropyRankBounds.lean](Papers/arxiv_2311_08061/ExtropyRankBounds.lean) | Section 5 (Part IId): upper bounds on `CCEx`/`SCEx` via `ρ`, `τ`, and `η` (Propositions 5.5–5.7, Remark 5.3, Eqs. (5.18)–(5.20)), closed-form FGM Example 5.4 (`Copula.example5_4_fgm_closedForm_le`), weighted-`CCEx` sign comparison, and Cuadras–Augé Example 5.5 evaluations and refutations (`Copula.example5_5_cuadrasAuge_ne_printed`) |
| [EmpiricalApplication.lean](Papers/arxiv_2311_08061/EmpiricalApplication.lean) | Section 6: coordinate monotonicity, `[0, 1/4]` bounds, empirical `PQD` verification (`kumar2007Sample_pqd`) and lower bounds, permutation-maximality across all `20!` row pairings (`kumar2007Sample_max_of_perm`), Proposition 5.1/5.5/5.6 consistency (`kumar2007Sample_prop5_bounds`), and exact evaluations on the 20-patient Kumar (2007) dataset |

## Source & Attribution

- **Title**: *Copula-based extropy measures, properties and dependence in bivariate distributions*
- **Authors**: Shital Saha and Suchandan Kayal
- **Copyright**: Copyright © 2023 Shital Saha and Suchandan Kayal
- **Source e-print**: `arXiv:2311.08061v2` (<https://arxiv.org/abs/2311.08061>)
- **License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>)
- **Warranty disclaimer**: This adapted work is provided without warranties or representations of any kind (see Section 5 of <https://creativecommons.org/licenses/by/4.0/legalcode>).
- **Adaptation notice**: This directory contains an AI-generated Lean 4 formalization and accompanying documentation adapted from `arXiv:2311.08061v2`, translating the paper's definitions, mathematical statements, proofs, and examples into machine-checked Lean 4.
- **Non-endorsement**: No endorsement of this formalization by the original authors or licensors is implied.

## Formalization Notes

This document logs compiled mathematical statements and numerical table entries in Shital Saha and Suchandan Kayal, *"Copula-based extropy measures, properties and dependence in bivariate distributions"* ([arXiv:2311.08061v2](https://arxiv.org/abs/2311.08061), `paper-ss-modified.tex`) that are false or require sharper parameter constraints under the paper's standing assumptions, together with the verified counterexamples and exact formulas established in this formalization.

### 1. Table 1 (`paper-ss-modified.tex:172–200`, Section 2): Iterated FGM Domain and Nelsen Polynomial `CEx`

- **Compiled claims**:
  1. Table 1 (`paper-ss-modified.tex:180`) states the iterated FGM copula domain as $|\alpha| \le 1$, $|\beta| \le 1$.
  2. Table 1 (`paper-ss-modified.tex:181`) prints $J_c(X, Y) = \frac{1}{4}\bigl[1 - 8\alpha + \frac{50938}{1575}\alpha^2\bigr]$ for Nelsen's polynomial copula ($0 \le \alpha \le \frac{1}{4}$).
- **Discrepancies**:
  1. Without $0 \le 1 + \alpha + \beta$ (Lai and Balakrishnan 2009, p. 42), the density becomes negative near $(1, 1)$ (at $\alpha = \beta = -1$, rectangle volume fails).
  2. Because the shifted Legendre modes $(1 - 2u)(1 - 2v)$ and $(1 - 3(1-2u)^2)(1 - 3(1-2v)^2)$ are orthogonal to $1$ and to each other on $[0, 1]^2$, exact integration yields $J_c = \frac{1}{4}\bigl(1 + \frac{26}{25}\alpha^2\bigr)$ (valid across $\alpha \in [-\frac{1}{2}, \frac{1}{4}]$). At $\alpha = \frac{1}{8}$, the printed formula evaluates to $\frac{25469}{201600} < \frac{1}{4}$, contradicting the universal lower bound $J_c \ge \frac{1}{4}$.
- **Counterexamples & repairs**: Proved in [Families.lean](Papers/arxiv_2311_08061/Families.lean) (`not_isCopula_iteratedFgmFun_neg_one_neg_one`, `Copula.iteratedFgm`, `Copula.nelsenPoly`) and [CopulaExtropy.lean](Papers/arxiv_2311_08061/CopulaExtropy.lean) (`Copula.copulaExtropy_nelsenPoly`, `copulaExtropy_measure_nelsenPoly_one_eighth_ne`). *(Commented-out rows at `paper-ss-modified.tex:182–194` are inactive in the compiled manuscript.)*

### 2. Eq. (2.4) (`paper-ss-modified.tex:239–254`, Section 2): Swapped Leading Marginals in Mixed-Monotone Sklar Branches

- **Compiled claim**: Eq. (2.4) prints $C_{\phi(X)\psi(Y)}(u, v) = u - C(1 - u, v)$ when $\phi$ is strictly decreasing and $\psi$ is strictly increasing, and $v - C(u, 1 - v)$ when $\phi$ is strictly increasing and $\psi$ is strictly decreasing.
- **Discrepancy**: The leading marginal terms $u$ and $v$ are swapped between the two mixed-monotone branches (Nelsen 2006, Theorem 2.4.4): the strictly decreasing/increasing branch yields $v - C(1 - u, v)$, and the strictly increasing/decreasing branch yields $u - C(u, 1 - v)$. Because the affine marginal term vanishes under $\partial_u\partial_v$, the squared-density integrals displayed in Theorem 2.1 (`paper-ss-modified.tex:256–276`) remain unaffected.
- **Counterexamples & repairs**: Proved in [Defs.lean](Papers/arxiv_2311_08061/Defs.lean) (`sklarCopula_map_prodMap_of_strictAnti_strictMono`, `sklarCopula_map_prodMap_of_strictMono_strictAnti`) and [CopulaExtropy.lean](Papers/arxiv_2311_08061/CopulaExtropy.lean) (`sklarCopula_map_exp_neg_id_asymPolyCopula_ne_swapped`, `sklarCopula_map_id_exp_neg_asymPolyCopula_ne_swapped`, `copulaExtropy_map_prodMap_of_strictAnti_strictMono_eq_integral`, `copulaExtropy_map_prodMap_of_strictMono_strictAnti_eq_integral`).

### 3. Table 2 (`paper-ss-modified.tex:293–321`, Section 3): Closed-Form `CCEx` Entries and Domains

- **Compiled claims**: Table 2 (`paper-ss-modified.tex:300–315`) prints:
  1. Product copula $C(u, v) = uv$: $J_C = \frac{1}{16}$.
  2. Extended FGM copula ($|\theta| \le 1, p > 0$): $J_C = \frac{1}{36} + \frac{\theta}{2(p+2)^2(p+3)^2} + \frac{\theta^2}{4}\bigl[\frac{p^2}{(2p+1)(p+1)^2} + \frac{2(2p^2+6p+1)}{(p+1)(2p+1)(2p+3)^2}\bigr]$.
  3. Iterated FGM copula ($|\alpha| \le 1, |\beta| \le 1$): $J_C = \frac{1}{4}\bigl[\frac{1}{9} + \frac{\alpha}{72} + \frac{\beta}{200} + \frac{\alpha^2}{900} + \frac{241\alpha\beta}{1800} + \frac{\beta^2}{11025}\bigr]$.
  4. Marshall–Olkin copula: negative branch expressions $-\frac{1}{6(3 - 2\alpha)}$ and $-\frac{1}{6(3 - 2\beta)}$.
- **Discrepancies**:
  1. Direct integration gives $\frac{1}{4}\int_0^1\int_0^1 u^2 v^2\,du\,dv = \frac{1}{36} \neq \frac{1}{16}$.
  2. For $0 < p < 1$, extended FGM fails to be a copula at $(p, \theta) = (\frac{1}{2}, \frac{1}{2})$, requiring $p \ge 1$; exact integration yields $\frac{1}{36} + \frac{2\theta}{(p+1)^2(p+2)^2(p+3)^2} + \frac{\theta^2}{4(p+1)^2(2p+1)^2(2p+3)^2}$.
  3. Iterated FGM requires $0 \le 1 + \alpha + \beta$, and the $\alpha\beta$ coefficient is $\frac{1}{1800}$ rather than $\frac{241}{1800}$.
  4. Cumulative copula extropy is nonnegative, and integrating $\min(u^{1-\alpha}v, uv^{1-\beta})^2$ over $[0, 1]^2$ gives $\frac{\alpha + \beta}{12(3\alpha + 3\beta - 2\alpha\beta)}$ for $(\alpha, \beta) \neq (0, 0)$ (and $\frac{1}{36}$ at $(0, 0)$).
- **Counterexamples & repairs**: Proved in [Families.lean](Papers/arxiv_2311_08061/Families.lean) (`not_isCopula_extendedFgmFun_half_half`, `Copula.extendedFgm`) and [CumCopulaExtropy.lean](Papers/arxiv_2311_08061/CumCopulaExtropy.lean) (`Copula.cumExtropy_indep`, `Copula.cumExtropy_indep_ne_one_sixteenth`, `cumCopulaExtropy_measure_indep_ne_one_sixteenth`, `Copula.cumExtropy_extendedFgm`, `Copula.cumExtropy_extendedFgm_one_one_ne_printed`, `Copula.cumExtropy_iteratedFgm`, `Copula.cumExtropy_iteratedFgm_one_one_ne_printed`, `Copula.cumExtropy_marshallOlkin`, `Copula.cumExtropy_marshallOlkin_ne_printed`).

### 4. Theorem 3.1 (`paper-ss-modified.tex:334–353`, Section 3): Swapped Integrands in Mixed-Monotone `CCEx` Branches

- **Compiled claim**: Theorem 3.1 prints $J_C(\phi(X), \psi(Y)) = \frac{1}{4}\int_0^1\int_0^1 [u - C(u,v)]^2\,du\,dv$ when $\phi$ is strictly decreasing and $\psi$ is strictly increasing, and $\frac{1}{4}\int_0^1\int_0^1 [v - C(u,v)]^2\,du\,dv$ when $\phi$ is strictly increasing and $\psi$ is strictly decreasing.
- **Discrepancy**: The two integrals are swapped: the strictly decreasing/increasing branch yields $\frac{1}{4}\int_0^1\int_0^1 [v - C(u,v)]^2\,du\,dv$, while the strictly increasing/decreasing branch yields $\frac{1}{4}\int_0^1\int_0^1 [u - C(u,v)]^2\,du\,dv$.
- **Counterexamples & repairs**: Proved in [CumCopulaExtropy.lean](Papers/arxiv_2311_08061/CumCopulaExtropy.lean) (`cumCopulaExtropy_map_prodMap_of_strictAnti_strictMono`, `cumCopulaExtropy_map_prodMap_of_strictMono_strictAnti`, `cumCopulaExtropy_map_exp_neg_id_asymPolyCopula_ne_swapped`, `cumCopulaExtropy_map_id_exp_neg_asymPolyCopula_ne_swapped`).

### 5. Table 3 (`paper-ss-modified.tex:387–420`), Remark 3.1 (`paper-ss-modified.tex:424–426`), and Proposition 3.1 (Eq. (3.5), `paper-ss-modified.tex:430–442`)

- **Compiled claims**:
  1. Table 3 prints uncombined region expressions for the Cuadras–Augé horizontal and vertical section extropies and prints $J_{\mathcal{D}_C} = \frac{1}{4(3 - \alpha)}$.
  2. Remark 3.1 states that $J_{\mathcal{H}_C} = J_{\mathcal{V}_C}$ whenever $(X, Y)$ is radially symmetric.
  3. Proposition 3.1 (Eq. (3.5)) states that $J_{\mathcal{D}_C} \ge \frac{1}{12}$ for every copula $C$.
- **Discrepancies**:
  1. Exact integration over $[0, 1]$ yields $J_{\mathcal{H}_C}(a) = J_{\mathcal{V}_C}(a) = \frac{1}{4}\bigl(\frac{a^2}{3 - 2\alpha} + (\frac{1}{3} - \frac{1}{3 - 2\alpha})a^{5 - 2\alpha}\bigr)$ (valid for all $\alpha \in [0, 1]$, reducing to $\frac{a^2}{4} - \frac{a^3}{6}$ at $\alpha = 1$) and $J_{\mathcal{D}_C} = \frac{1}{4(5 - 2\alpha)} \neq \frac{1}{4(3 - \alpha)}$.
  2. Equality of horizontal and vertical section extropies follows from exchangeability ($C.\mathrm{swap} = C$), not radial symmetry ($C.\mathrm{survival} = C$).
  3. Integrating $\max(2u - 1, 0)^2$ on $[0, 1]$ yields the sharp lower bound $\frac{1}{24}$ attained at `ProbabilityTheory.Copula.frechetLower`, while even the product copula gives $\frac{1}{20} < \frac{1}{12}$.
- **Counterexamples & repairs**: Proved in [CumCopulaSections.lean](Papers/arxiv_2311_08061/CumCopulaSections.lean) (`Copula.horizExtropy_cuadrasAuge`, `Copula.vertExtropy_cuadrasAuge`, `Copula.diagExtropy_cuadrasAuge`, `Copula.horizExtropy_cuadrasAuge_ne_printed`, `Copula.diagExtropy_cuadrasAuge_ne_printed`, `Copula.horizExtropy_eq_vertExtropy_of_swap_eq`, `Copula.exists_horizExtropy_ne_vertExtropy_radSymNonExchCopula`, `Copula.diagExtropy_frechetLower`, `Copula.one_twenty_fourth_le_diagExtropy`, `Copula.diagExtropy_indep_lt_one_twelfth`).

### 6. Table 4 (`paper-ss-modified.tex:477–501`), Example 3.1 (Eqs. (3.11)–(3.12), `paper-ss-modified.tex:530–546`), Table 5 (`paper-ss-modified.tex:572–584`), and Example 3.3 (`paper-ss-modified.tex:588–590`)

- **Compiled claims**:
  1. Table 4 prints uncombined branch expressions with $-\frac{1}{3(3 - 2\alpha)}$ and $-\frac{1}{3(3 - 2\beta)}$ for Marshall–Olkin dual extropy.
  2. Example 3.1 prints $\mathcal{R} = \frac{12 - 5\alpha}{6(2 - \alpha)(3 - \alpha)}$ (Eq. (3.11)), $J_{C^*} = \frac{1}{4}\bigl[\frac{7}{6} - \frac{12 - 5\alpha}{3(2 - \alpha)(3 - \alpha)} + \frac{1}{3(3 - 2\alpha)}\bigr]$, and $J_C = \frac{1}{12(3 - 2\theta)}$ (Eq. (3.12)).
  3. Across all nine columns ($\alpha \in \{0.1, \dots, 0.9\}$), Table 5 (`paper-ss-modified.tex:579`) prints `0.02976, 0.03205, 0.03472, 0.03789, 0.04167, 0.04630, 0.005208, 0.05952, 0.06944`.
  4. Example 3.3 substitutes $J_\Pi = \frac{1}{16} = 0.0625$ and $J_{\mathrm{FGM}(1)} = 0.0312499$ to claim $J_{C_1} \ge J_{C_2}$ with $C_1 \prec C_2$.
- **Discrepancies**:
  1. Integrating over both triangles yields `Copula.dualExtropy_marshallOlkin`, and on Cuadras–Augé gives $\mathcal{R} = \frac{5}{3(5 - \alpha)}$, $J_{C^*} = \frac{7}{24} + \frac{1}{12(3 - \alpha)} - \frac{5}{6(5 - \alpha)}$, and $J_C = \frac{1}{12(3 - \alpha)}$.
  2. All nine entries of Table 5 evaluate the erroneous Eq. (3.12) formula $\frac{1}{12(3 - 2\alpha)}$ instead of the true $J_{C^\alpha} = \frac{1}{12(3 - \alpha)}$ (`5/174, 5/168, 5/162, 5/156, 1/30, 5/144, 5/138, 5/132, 5/126`, i.e. $\approx$ `0.02874, 0.02976, 0.03086, 0.03205, 0.03333, 0.03472, 0.03623, 0.03788, 0.03968`), with an extra rounding discrepancy at $\alpha = 0.4$ (`0.03789` vs `0.037879`) and a decimal-shift typo at $\alpha = 0.7$ (`0.005208` vs `0.052083`, violating monotonicity in Example 3.2).
  3. In Example 3.3, $J_\Pi = \frac{1}{36} < \frac{227}{7200} = J_{\mathrm{FGM}(1)}$, so `indep ≤ fgm 1` obeys Proposition 3.3 rather than refuting its converse; genuine counterexamples to the converse exist on incomparable copulas.
- **Counterexamples & repairs**: Proved in [CumCopulaSections.lean](Papers/arxiv_2311_08061/CumCopulaSections.lean) (`Copula.dualExtropy_marshallOlkin`, `Copula.dualExtropy_marshallOlkin_ne_printed`, `Copula.linearMomentR_cuadrasAuge`, `Copula.dualExtropy_cuadrasAuge`, `Copula.example3_1_cuadrasAuge_consistency`, `Copula.linearMomentR_cuadrasAuge_ne_printed`, `Copula.dualExtropy_cuadrasAuge_ne_printed`, `Copula.cumExtropy_cuadrasAuge_ne_printed_ex3_1`, `Copula.cumExtropy_cuadrasAuge_lt_printed_ex3_1`, `Copula.cumExtropy_cuadrasAuge_seven_tenths_ne_table5`, `Copula.cumExtropy_cuadrasAuge_ne_table5`, `Copula.example3_3_indep_lt_fgm_one`, `Copula.exists_cumExtropy_le_and_not_le`, `Copula.exists_cumExtropy_lt_and_not_le`).

### 7. Table 6 (`paper-ss-modified.tex:646–705`, Section 4): Closed-Form `SCEx` Entries and Shih–Louis $\rho \le 0$ Formula

- **Compiled claims**: Table 6 prints $J_{\bar{C}} = \frac{1}{16}$ for the product copula, uncombined branch expressions for Marshall–Olkin, $(1 + \rho)uv + \rho(u + v - 1)\xi(u + v - 1)$ for Shih–Louis ($\rho \le 0$), and region-dependent Shih–Louis `SCEx` expressions $\frac{1}{36}[2 + 5\rho - 4\rho^2]$ ($\rho > 0$), $\frac{1}{72}[2 + 7\rho + 2\rho^2]$ ($\rho \le 0, \xi = 1$), and $\frac{1}{72}[4 - 22\rho - 5\rho^2]$ ($\rho \le 0, \xi = 0$).
- **Discrepancies**:
  1. For the product copula, $J_{\bar{\Pi}} = \frac{1}{36} \neq \frac{1}{16}$.
  2. For $\rho \le 0$, $(1 + \rho)uv + \rho\max(u + v - 1, 0)$ evaluates to $-1$ at $(1, 1)$ when $\rho = -1$ and is not a copula; the Shih–Louis copula is $(1 + \rho)uv - \rho\max(u + v - 1, 0)$.
  3. Definite integration over $[0, 1]^2$ gives single parameter-only rational expressions for Marshall–Olkin (`Copula.survExtropy_marshallOlkin`), Shih–Louis $\rho \ge 0$ ($\frac{\rho^2 + 4\rho + 10}{360}$), and Shih–Louis $\rho \le 0$ ($\frac{2\rho^2 + 7\rho + 20}{720}$).
- **Counterexamples & repairs**: Proved in [SingularFamilies.lean](Papers/arxiv_2311_08061/SingularFamilies.lean) (`Copula.shihLouis`, `not_isCopula_add_mul_frechetLower_neg_one`) and [SurvCopulaExtropy.lean](Papers/arxiv_2311_08061/SurvCopulaExtropy.lean) (`Copula.survExtropy_indep`, `Copula.survExtropy_indep_ne_one_sixteenth`, `survCopulaExtropy_measure_indep_ne_one_sixteenth`, `Copula.survExtropy_marshallOlkin`, `Copula.survExtropy_marshallOlkin_ne_printed`, `Copula.survExtropy_shihLouis_of_nonneg`, `Copula.survExtropy_shihLouis_of_nonpos`, `Copula.survExtropy_shihLouis_ne_printed`, `Copula.survExtropy_shihLouis_neg_third_ne_printed`, `Copula.survExtropy_shihLouis_pos_ne_printed`).

### 8. Eq. (4.2) (`paper-ss-modified.tex:711–726`) and Theorem 4.1 (`paper-ss-modified.tex:728–747`, Section 4): Mixed-Monotone Survival Copula Branches

- **Compiled claim**: Both Eq. (4.2) and the displayed equation in Theorem 4.1 print $u - \bar{C}(u, 1 - v)$ (and $\frac{1}{4}\int_0^1\int_0^1 [u - \bar{C}(u, 1 - v)]^2\,du\,dv$) when $\phi$ is strictly decreasing and $\psi$ is strictly increasing, and $v - \bar{C}(1 - u, v)$ (and $\frac{1}{4}\int_0^1\int_0^1 [v - \bar{C}(1 - u, v)]^2\,du\,dv$) when $\phi$ is strictly increasing and $\psi$ is strictly decreasing.
- **Discrepancy**: The two mixed-monotone branches are swapped: strictly decreasing/increasing gives $v - \bar{C}(1 - u, v)$ (with integral $\frac{1}{4}\iint [v - \bar{C}(1 - u, v)]^2 = \frac{1}{4}\iint [u - C(u, v)]^2$), and strictly increasing/decreasing gives $u - \bar{C}(u, 1 - v)$ (with integral $\frac{1}{4}\iint [u - \bar{C}(u, 1 - v)]^2 = \frac{1}{4}\iint [v - C(u, v)]^2$).
- **Counterexamples & repairs**: Proved in [Defs.lean](Papers/arxiv_2311_08061/Defs.lean) (`survivalCopula_map_prodMap_of_strictAnti_strictMono`, `survivalCopula_map_prodMap_of_strictMono_strictAnti`) and [SurvCopulaProperties.lean](Papers/arxiv_2311_08061/SurvCopulaProperties.lean) (`survCopulaExtropy_map_prodMap_of_strictAnti_strictMono`, `survCopulaExtropy_map_prodMap_of_strictMono_strictAnti`, `survivalCopula_map_exp_neg_id_asymPolyCopula_ne_swapped`, `survivalCopula_map_id_exp_neg_asymPolyCopula_ne_swapped`, `survCopulaExtropy_map_exp_neg_id_asymPolyCopula_ne_swapped`, `survCopulaExtropy_map_id_exp_neg_asymPolyCopula_ne_swapped`).

### 9. Table 7 (`paper-ss-modified.tex:771–793`), Example 4.1 (Eq. (4.7), `paper-ss-modified.tex:817–831`), and Example 4.3 (Eqs. (4.11)–(4.12), `paper-ss-modified.tex:879–902`)

- **Compiled claims**:
  1. Table 7 (`paper-ss-modified.tex:785–788`) prints uncombined branch expressions with $(2 - \theta)^{-1}$ and $3^{-1}(3 - 2\theta)^{-1}$ for Marshall–Olkin co-copula extropy.
  2. Example 4.1 (Eq. (4.7)) prints $\mathcal{R}^* = \frac{\theta + 5}{36}$ for the FGM copula.
  3. Example 4.3 prints $J_{\bar{C}_\alpha} = \frac{\alpha^2 + \alpha + 1}{36}$ (Eq. (4.11)) for the linear Spearman copula ($\alpha \in [0, 1]$) and swaps $u < v$ and $u > v$ in Eq. (4.12).
- **Discrepancies**:
  1. Exact integration yields `Copula.coCopulaExtropy_marshallOlkin`, and for FGM gives $\mathcal{R}^* = \frac{\theta + 12}{36}$.
  2. For the linear Spearman copula, direct integration gives $J_{\bar{C}_\alpha} = \frac{\alpha^2 + 4\alpha + 10}{360}$ (matching $\frac{1}{36}$ at $\alpha = 0$ and $\frac{1}{24}$ at $\alpha = 1$), and $\bar{C}_\alpha(u, v) = (1 - \alpha)uv + \alpha u$ on $u \le v$ and $(1 - \alpha)uv + \alpha v$ on $v \le u$.
- **Counterexamples & repairs**: Proved in [SurvCopulaProperties.lean](Papers/arxiv_2311_08061/SurvCopulaProperties.lean) (`Copula.coCopulaExtropy_marshallOlkin`, `Copula.coCopulaExtropy_marshallOlkin_ne_printed`, `Copula.survLinearMomentR_fgm`, `Copula.survLinearMomentR_fgm_ne_printed`, `Copula.coCopulaExtropy_fgm`, `Copula.survExtropy_linearSpearman`, `Copula.survExtropy_linearSpearman_ne_printed`, `Copula.survival_linearSpearman_of_le`, `Copula.survival_linearSpearman_of_ge`).

### 10. Section 5 `PQD` Sign Condition (`paper-ss-modified.tex:911`), Example 5.2 (Eq. (5.2), Table 9, `paper-ss-modified.tex:981–1008`), and Example 5.3 (Eq. (5.3), `paper-ss-modified.tex:1024–1031`)

- **Compiled claims**:
  1. Line 911 states that FGM and Nelsen's copula families are `PQD` without parameter sign conditions.
  2. Example 5.2 (Eq. (5.2), line 991; Table 9, line 1002) prints $J_{\bar{C}^\alpha} = \frac{1}{12}\bigl[\frac{1}{2} + \frac{2\alpha - 3}{(2 - \alpha)(3 - \alpha)} + \frac{1}{3 - 2\alpha}\bigr]$.
  3. Example 5.3 (Eq. (5.3), line 1028) prints $J_{C_\theta} = \frac{1}{4}\bigl[\frac{1}{9} + 0.1389\theta + 2.58\theta^2\bigr]$.
- **Discrepancies**:
  1. Both FGM and Nelsen's polynomial copulas are `PQD` when the parameter is nonnegative and `NQD` when nonpositive.
  2. Integrating $\bar{C}_\alpha(u, v)^2$ over both triangles $v \le u$ and $u \le v$ gives $J_{\bar{C}_\alpha} = \frac{1}{12}\bigl[\frac{1}{2} + \frac{2(2\alpha - 5)}{(4 - \alpha)(5 - \alpha)} + \frac{1}{3 - \alpha}\bigr]$ (strictly less than Eq. (5.2) for all $\alpha \in (0, 1]$, e.g. $\frac{247}{7560} \approx 0.03267 < \frac{7}{180} \approx 0.03889$ at $\alpha = \frac{1}{2}$, while Table 9 tabulates Eq. (5.2) across $\alpha \in \{0.1, \dots, 0.9\}$). *(By contrast, Example 5.1 at `paper-ss-modified.tex:960–966` is algebraically exact, verified in `Copula.cumExtropy_extendedFgm_example5_1`.)*
  3. Exact polynomial integration for Nelsen's family gives $J_{C_\theta} = \frac{1}{4}\bigl(\frac{1}{9} + \frac{37}{900}\theta + \frac{221}{22050}\theta^2\bigr)$ ($\frac{37}{900} \approx 0.04111$, $\frac{221}{22050} \approx 0.010023$).
- **Counterexamples & repairs**: Proved in [Families.lean](Papers/arxiv_2311_08061/Families.lean) (`Copula.indep_le_fgm`, `Copula.fgm_le_indep`, `Copula.indep_le_nelsenPoly`, `Copula.nelsenPoly_le_indep`) and [DependenceBounds.lean](Papers/arxiv_2311_08061/DependenceBounds.lean) (`Copula.survExtropy_cuadrasAuge`, `Copula.survExtropy_cuadrasAuge_ne_printed`, `Copula.cumExtropy_nelsenPoly`, `Copula.cumExtropy_nelsenPoly_ne_printed`, `Copula.cumExtropy_extendedFgm_example5_1`).

### 11. Proposition 5.7 (Eq. (5.13), `paper-ss-modified.tex:1119–1138`) and Example 5.5 + Table 10 (`paper-ss-modified.tex:1142–1166`)

- **Compiled claims**:
  1. Proposition 5.7 (line 1124) defines $J_C^u = \frac{1}{4}\int_0^1\int_0^1 u\,C(u, v)\,du\,dv$, while line 1135 uses $\frac{1}{4}\int_0^1\int_0^1 u\,C(u, v)^2\,du\,dv$.
  2. Example 5.5 restricts globally to $C(u, v) = u v^{1 - \alpha}$ on $[0, 1]^2$ and prints $J_C = \frac{1}{12(2 - \alpha)}$, $J_C^u = \frac{1}{12(3 - \alpha)}$, and $\eta = \frac{4}{2 - \alpha} - 2$ (yielding Table 10 entries across all nine columns $\alpha \in \{0.1, \dots, 0.9\}$, e.g., `0.02222` and `0.02778` at $\alpha = 0.5$).
- **Discrepancies**:
  1. Eq. (5.13) holds for both `Copula.weightedSqCumExtropy` and (since $C^2 \le C$) `Copula.weightedCumExtropy`, though under the linear definition $J_C - J_C^u$ can be negative (at `indep`, $\frac{1}{36} - \frac{1}{24} = -\frac{1}{72} < 0$).
  2. Integrating the full Cuadras–Augé copula $C_\alpha(u, v) = \min(u^{1-\alpha}v, uv^{1-\alpha})$ over both triangles of $[0, 1]^2$ yields $J_C = \frac{1}{12(3 - \alpha)}$, linear $J_C^u = \frac{5}{24(5 - \alpha)}$, quadratic $J_{C,\mathrm{sq}}^u = \frac{7}{48(7 - 2\alpha)}$, and $\eta = \frac{24}{4 - \alpha} - \frac{20}{5 - \alpha} - 2$.
- **Counterexamples & repairs**: Proved in [ExtropyRankBounds.lean](Papers/arxiv_2311_08061/ExtropyRankBounds.lean) (`Copula.cumExtropy_sub_weightedSqCumExtropy_le_blestEta`, `Copula.cumExtropy_sub_weightedCumExtropy_le_blestEta`, `Copula.weightedCumExtropy_indep`, `Copula.cumExtropy_sub_weightedCumExtropy_indep_neg`, `Copula.weightedCumExtropy_cuadrasAuge`, `Copula.weightedSqCumExtropy_cuadrasAuge`, `Copula.blestEta_cuadrasAuge`, `Copula.cumExtropy_sub_weightedSqCumExtropy_cuadrasAuge_le`, `Copula.cumExtropy_sub_weightedCumExtropy_cuadrasAuge_le`, `Copula.example5_5_cuadrasAuge_ne_printed`).

### 12. Section 6 (Definition 6.1, `paper-ss-modified.tex:1189–1235`): Resubstitution Estimator Normalization and Dataset Values

- **Compiled claims**: Definition 6.1 (lines 1194 and 1198) prints prefactor $\frac{1}{670 n^2}$ in $\hat{J}_C$ and $\hat{J}_{\bar{C}}$, while line 1229 reports $\hat{J}_{\bar{C}}(X, Y) = 0.05691$ and $\hat{J}_C(X, Y) = 0.07683$ on the 20-patient Kumar (2007) dataset (whose tabulated $X$ and $Y$ rows on lines 1213–1217 are sorted in ascending order rather than in original paired order).
- **Discrepancy**: Since $J_C = \frac{1}{4}\int_0^1\int_0^1 C(u, v)^2\,du\,dv$, the plug-in Riemann-sum prefactor is $\frac{1}{4 n^2}$ (`resubCumExtropy`, `resubSurvExtropy`) rather than $\frac{1}{670 n^2}$ (`printedResubCumExtropy`, `printedResubSurvExtropy`). On the comonotone sample `kumar2007Sample` (and for *every* permutation $\sigma \in S_{20}$ of the tabulated marginal rows), the $\frac{1}{4 n^2}$ sums are bounded above by $\frac{30983}{640000} \approx 0.04841$ and $\frac{22857}{640000} \approx 0.03571$ (while the $\frac{1}{670 n^2}$ prefactor yields $\frac{30983}{107200000} \approx 0.000289$ and $\frac{22857}{107200000} \approx 0.000213$, both strictly below $\frac{1}{36}$), so neither `0.07683` nor `0.05691` is attainable under either normalization from the tabulated margins.
- **Counterexamples & repairs**: Proved in [EmpiricalApplication.lean](Papers/arxiv_2311_08061/EmpiricalApplication.lean) (`resubCumExtropy_kumar2007Sample`, `resubSurvExtropy_kumar2007Sample`, `printedResubCumExtropy_kumar2007Sample`, `printedResubSurvExtropy_kumar2007Sample`, `kumar2007Sample_pqd`, `resubCumExtropy_kumar2007Sample_ge_prod`, `kumar2007Sample_max_of_perm`, `kumar2007Sample_prop5_bounds`).
