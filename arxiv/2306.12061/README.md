# Formalization of `arXiv:2306.12061v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

**Title**: *On the accumulation points of non-periodic orbits of a difference equation of fourth order*  
**Authors**: Antonio Linero Bas, Víctor Mañosa, and Daniel Nieves Roldán  
**Source**: `LinManNiev-2023.tex`  
**Package modules**: `Papers/arxiv_2306_12061/` (`'Papers.arxiv_2306_12061'`)

## Source & Attribution

- **Title**: *On the accumulation points of non-periodic orbits of a difference equation of fourth order*
- **Author(s)**: Antonio Linero Bas, Víctor Mañosa, Daniel Nieves Roldán
- **Copyright**: Copyright © 2023 Antonio Linero Bas, Víctor Mañosa, Daniel Nieves Roldán (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.12061 (`arXiv:2306.12061v1`); DOI: https://doi.org/10.1016/j.jmaa.2023.127895; J. Math. Anal. & Appl 531 (2024) 127895 (21 pages)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview

This directory contains a complete, `sorry`-free Lean 4 (`v4.36.0`, `module` system) formalization of `arXiv:2306.12061v1`, determining the exact accumulation point sets of all non-periodic real solutions of the fourth-order max-type difference equation

$$x_{n+4} = \max\{x_{n+3}, x_{n+2}, x_{n+1}, 0\} - x_n$$

on `EuclideanSpace ℝ (Fin 4)` together with its global invariants, periodic approximations, route dynamics, and first-integral theory. All paper declarations live inside `namespace Papers.arxiv_2306_12061` and reuse canonical `Mathlib` and `PaperLib` foundations (`PaperLib.Dynamics.MaxDifference.Golomb`, `PaperLib.Dynamics.Topological.Embedding`, `PaperLib.Dynamics.Torus.KroneckerApprox`, and `PaperLib.Dynamics.AutonomousIntegrability.Defs`).

## Module Structure

- `Basic.lean`: General order-$(k + 1)$ max-type recurrences and global $5$- and $8$-periodicity for orders $2$ and $3$, the fourth-order evolution homeomorphism `Papers.arxiv_2306_12061.maxDiff4Homeomorph` on `EuclideanSpace ℝ (Fin 4)`, forward and bilateral orbits (`Papers.arxiv_2306_12061.maxDiff4Orbit`, `Papers.arxiv_2306_12061.maxDiff4BiOrbit`) with existence and uniqueness, Golomb's $11$-periodicity for monotonic tuples, periodicity and shift equivalence (`Papers.arxiv_2306_12061.MaxDiff4Equiv`), scalar accumulation point sets (`Papers.arxiv_2306_12061.maxDiff4AccPts`) and $\omega$-limit projection, the Barbeau–Tanny invariant `Papers.arxiv_2306_12061.maxDiff4V1` (bridged to `Dynamics.maxDiffLyapunov`), Csörnyei–Laczkovich $12$-step global boundedness, and canonical maximum reduction.
- `Diophantine.lean`: Dirichlet's Diophantine approximation theorem (both real cutoff $N > 1$ and infinitely many reduced rational approximations $|\alpha - p/q| < 1/q^2$), Kronecker's theorem on $[0, 1]$ and shifted fractional-part orbit density, affine-lattice interval density, and `Filter.atTop` cluster-point identification (`Papers.arxiv_2306_12061.mapClusterPt_eq_Icc_of_mem_of_dense`).
- `Cases.lean`: Canonical non-negative configurations `Papers.arxiv_2306_12061.IsCaseC1`–`Papers.arxiv_2306_12061.IsCaseC5`, case exhaustiveness, exact $10$- and $11$-step block evolutions and intermediate orbit signs, finite loop exits $C_3^* \to C_2$ and $C_1^* \to C_4$, the concrete $(3, 1, \sqrt{2}, 2)$ trajectory benchmark, and finite-time arrival and infinite recurrence to `IsCaseC4` for non-periodic orbits.
- `Routes.lean`: Single-route and multi-route $C_4 \to C_4$ evolution, cumulative time and subtraction streams (`Papers.arxiv_2306_12061.c4RouteTime`, `Papers.arxiv_2306_12061.c4RouteCumSub`), rational-parameter period $10p + 11q$ (`Papers.arxiv_2306_12061.periodic_maxDiff4Orbit_ten_mul_add_eleven_mul_of_isCaseC4`), Lemma 1 (`\label{Claim}`, `Papers.arxiv_2306_12061.exists_nat_le_linear_comb_mem_orbit_of_isCaseC4`), Lemma 2 (`\label{L:claim2}`, `Papers.arxiv_2306_12061.nonpos_orbit_mem_Icc_min_sub_of_isCaseC4`), and the $C_1$ and $C_3$ negative-branch affine-lattice partition theorems.
- `FirstIntegrals.lean`: First integrals (`Papers.arxiv_2306_12061.IsFirstIntegralOn`, `Papers.arxiv_2306_12061.IsFirstIntegral`), Olver functional dependence and independence (`Papers.arxiv_2306_12061.IsFunctionallyDependentOn`, `Papers.arxiv_2306_12061.IsFunctionallyIndependentOn`, plus arbitrary-relation non-existence and differential independence `Dynamics.IsFunctionallyIndependentOn`), complete integrability (`Papers.arxiv_2306_12061.IsCompletelyIntegrableOn`), the second piecewise-linear invariant `Papers.arxiv_2306_12061.maxDiff4V2`, and Proposition 4 (`\label{p:V2}`, `Papers.arxiv_2306_12061.isFirstIntegral_maxDiff4V2`, `Papers.arxiv_2306_12061.isFunctionallyIndependentOn_V1_V2_strictCaseC4Open`, and `Papers.arxiv_2306_12061.exists_open_nonempty_isFunctionallyIndependentOn_V1_V2` on `Papers.arxiv_2306_12061.strictCaseC4Open`).
- `Periodicity.lean`: Proposition 1 (`\label{P:noper}`, `Papers.arxiv_2306_12061.isNonPeriodicMaxDiff4_iff_irrational_of_isCaseC4`), periodic orbits of arbitrarily large exact least period (`Dynamics.HasLeastPeriod`) in every neighborhood of a non-periodic initial condition (`Papers.arxiv_2306_12061.exists_mem_nhds_hasLeastPeriod_ge`), compiling `strictCaseC4Open` counterexamples for the two minor source omissions, and the sharp repaired Proposition 3 (`\label{P:claimC3C1}`, `Papers.arxiv_2306_12061.frequently_isCaseC1_and_isCaseC3_of_isCaseC4_of_isNonPeriodicMaxDiff4`, `Papers.arxiv_2306_12061.frequently_all_cases_of_isCaseC4_of_isNonPeriodicMaxDiff4`, `Papers.arxiv_2306_12061.IsNonPeriodicMaxDiff4.frequently_all_cases`).
- `MainTheorem.lean`: Positive-branch density in $[0, x]$, negative-branch density in $[w - x, 0]$, $[-z, 0]$, and $[\min\{w - x, -z\}, 0]$, Theorem A (`\label{t:teoprincipal}`, `Papers.arxiv_2306_12061.exists_equiv_isCaseC4_and_maxDiff4AccPts_eq_Icc` and `Papers.arxiv_2306_12061.exists_lt_maxDiff4AccPts_eq_Icc`), $\omega$-limit coordinate-projection corollaries, both Section 5 numerical benchmark orbits $(2\sqrt{2}, 2, 0, 1)$ and $(\sqrt{2} + 10\sqrt{3}, 1, 2, 0)$ (`Papers.arxiv_2306_12061.maxDiff4AccPts_example1`, `Papers.arxiv_2306_12061.maxDiff4AccPts_example2`), and the joint intended-domain non-vacuity witness `Papers.arxiv_2306_12061.joint_nonvacuity_example2_reduced`.

## Formalization Notes

Two minor omissions in Proposition 3 and Remarks 1–2 are documented with compiling `strictCaseC4Open` counterexample disproofs (`Papers.arxiv_2306_12061.exists_strictCaseC4Open_forall_not_isCaseC1`, `Papers.arxiv_2306_12061.exists_strictCaseC4Open_forall_not_isCaseC3`, `Papers.arxiv_2306_12061.not_forall_isCaseC4_frequently_isCaseC1_and_isCaseC3`, `Papers.arxiv_2306_12061.exists_strictCaseC4Open_nonPeriodic_c4RouteSub_term_neg`, `Papers.arxiv_2306_12061.exists_strictCaseC4Open_c4RouteSub_term_neg`) and sharp repaired theorems in [Formalization Notes](#formalization-notes).

Paper: A. Linero Bas, V. Mañosa, and D. Nieves Roldán, *On the accumulation points of non-periodic orbits of a difference equation of fourth order* (`LinManNiev-2023.tex`, `arXiv:2306.12061v1`).

### Erratum 1 — Missing Non-Periodicity Hypothesis in Proposition 3

1. **Exact source location**: Section 4.2.1, Proposition 3 (`\label{P:claimC3C1}`, `LinManNiev-2023.tex`, lines 376–378):
   > *Assume that the tuple of initial conditions $(x, y, z, w)$ verifies the conditions of Case $C_4$. Then, the orbit must verify the cases $C_1$ and $C_3$ infinitely many times.*

   Although Section 4.2.1 is titled *Evolution of a non-periodic orbit through the cases $C_i$* (line 368), its proof explicitly invokes non-periodicity to deduce $(w - z) / x \notin \mathbb{Q}$ (lines 404 and 442), and its concluding summary explicitly restricts to non-periodic solutions (line 448), the formal proposition statement omits the non-periodicity hypothesis.

2. **Mathematical counterexamples**:
   - **Never visiting $C_1$**: Take $p = (12, 7, 2, 8)$ in the strict interior cone $x > w > y > z > 0$ (`Papers.arxiv_2306_12061.strictCaseC4Open`, hence satisfying `Papers.arxiv_2306_12061.IsCaseC4 p` and $x = \max_{n \ge 1} x_n$). Since $x = 2(w - z)$ and $w - z < y < w$, $p$ traverses a single Route $R_4$ ($C_4 \xrightarrow{11} C_5 \xrightarrow{11} C_3 \xrightarrow{11} C_2 \xrightarrow{10} C_4$) and returns to $(12, 7, 2, 8)$ after $43$ iterations, with `Papers.arxiv_2306_12061.IsCaseC1` failing at every forward iterate $n \in \mathbb{N}$.
   - **Never visiting $C_3$**: Take $p = (12, 5, 2, 8)$ in `Papers.arxiv_2306_12061.strictCaseC4Open`. Since $x = 2(w - z)$ and $y < w - z$, $p$ traverses a single Route $R_1$ ($C_4 \xrightarrow{11} C_5 \xrightarrow{11} C_2 \xrightarrow{10} C_1 \xrightarrow{11} C_4$) and returns to $(12, 5, 2, 8)$ after $43$ iterations, with `Papers.arxiv_2306_12061.IsCaseC3` failing at every forward iterate $n \in \mathbb{N}$.

3. **Compiling Lean disproofs** (`Papers/arxiv_2306_12061/Periodicity.lean`):
   - `Papers.arxiv_2306_12061.exists_strictCaseC4Open_forall_not_isCaseC1`
   - `Papers.arxiv_2306_12061.exists_strictCaseC4Open_forall_not_isCaseC3`
   - `Papers.arxiv_2306_12061.not_forall_isCaseC4_frequently_isCaseC1_and_isCaseC3`

4. **Sharp repaired theorems** (`Papers/arxiv_2306_12061/Periodicity.lean`):
   Adding `Papers.arxiv_2306_12061.IsNonPeriodicMaxDiff4 p` restores full mathematical truth across all of `IsCaseC4` (including the boundary regimes $p_3 = p_0$, where route-level $C_1$ loop counts vanish but intermediate $2$-step shifts from $C_3$ enter `IsCaseC1`, and $p_2 = 0$, where route-level $C_3$ loop counts vanish after the first route but intermediate $8$-step shifts from $C_2$ enter `IsCaseC3`):
   - `Papers.arxiv_2306_12061.frequently_isCaseC1_of_isCaseC4_of_isNonPeriodicMaxDiff4`
   - `Papers.arxiv_2306_12061.frequently_isCaseC3_of_isCaseC4_of_isNonPeriodicMaxDiff4`
   - `Papers.arxiv_2306_12061.frequently_isCaseC1_and_isCaseC3_of_isCaseC4_of_isNonPeriodicMaxDiff4`
   - `Papers.arxiv_2306_12061.frequently_all_cases_of_isCaseC4_of_isNonPeriodicMaxDiff4` (all five cases $C_1, \dots, C_5$, line 448)
   - `Papers.arxiv_2306_12061.IsNonPeriodicMaxDiff4.frequently_all_cases` (for arbitrary non-periodic $p \in \mathbb{R}^4$)

### Erratum 2 — Intermediate Sign Claim in Remarks 1 and 2

1. **Exact source location**: Section 3.1, Remark 1 (`\label{Remark1}`, `LinManNiev-2023.tex`, lines 269–271) and Section 3.2, Remark 2 (`\label{Remark2}`, lines 304–306):
   > *Notice that, independently of the route $R_i$, the initial conditions $(x,y,z,w)$ have evolved to $(x, x + y - n(w - z), z, w)$, where $n \in \mathbb{N}$ and $x + y - n(w - z) \ge 0$. Moreover, in the middle of the process we have obtained the non-negative terms $y - j(w - z)$ with $j = 1, \ldots, n - 1$.* (Analogously $tx + y - (s + j)(w - z) \ge 0$ in Remark 2.)

2. **Mathematical counterexample**:
   The expressions $tx + y - (s + j)(w - z)$ are non-negative for all $1 \le j \le n - 1$ only along Route $R_4$ (`c4RouteC1Visits = 0`, where $n = m_3 + 2$). Whenever the route enters $C_1$ (`c4RouteC1Visits > 0`, Routes $R_1$ and $R_3$), for indices $j > m_3$ the term $tx + y - (s + j)(w - z)$ is non-positive (as displayed in bold on lines 250 and 280 of the paper itself), whereas the corresponding non-negative orbit term carries coefficient $t + 1$ on $x$, namely $(t + 1)x + y - (s + j)(w - z) \ge 0$. Concretely, even for the non-periodic tuple $p = (10\sqrt{2}, 5, 2, 8) \in \text{strictCaseC4Open}$ (as well as for $p = (12, 5, 2, 8)$), the single route has subtraction count $n \ge 2$, and for $j = 1 \le n - 1$ we have $y - 1 \cdot (w - z) = 5 - 6 = -1 < 0$, while $x + y - 1 \cdot (w - z) \ge 0$ belongs to the orbit.

3. **Compiling Lean disproofs** (`Papers/arxiv_2306_12061/Periodicity.lean`):
   - `Papers.arxiv_2306_12061.exists_strictCaseC4Open_nonPeriodic_c4RouteSub_term_neg`
   - `Papers.arxiv_2306_12061.exists_strictCaseC4Open_c4RouteSub_term_neg`

4. **Sharp repaired theorems** (`Papers/arxiv_2306_12061/Routes.lean`):
   - `Papers.arxiv_2306_12061.IsCaseC4.c3_nonneg_mem_orbit` (for $0 \le j \le m_3$, $tx + y - (s + j)(w - z) \in [0, w]$ belongs to the orbit)
   - `Papers.arxiv_2306_12061.IsCaseC4.c1_nonneg_mem_orbit` (for $C_1$-loop steps, $(t + 1)x + y - (s + j)(w - z) \in [0, x]$ belongs to the orbit)
   - `Papers.arxiv_2306_12061.exists_nat_le_linear_comb_mem_orbit_of_isCaseC4` (Lemma 1, lines 314–316, which holds unconditionally as stated in the paper)

### Typographical Note (Non-Erratum Clarification)

- In Section 5 (`LinManNiev-2023.tex`, line 579), the prose definition of functional dependence of $V_1, \dots, V_k : \mathcal{U} \to \mathbb{R}$ writes $R : \mathcal{U} \to \mathbb{R}$ for the relation satisfying $R(V_1(\mathbf{x}), \dots, V_k(\mathbf{x})) = 0$, citing Olver (`\cite[pp. 84--85]{Ol}`). Following Olver's definition, `Papers.arxiv_2306_12061.IsFunctionallyDependentOn` (`Papers/arxiv_2306_12061/FirstIntegrals.lean`) types the relation on $\mathbb{R}^k$ (`(Fin k → ℝ) → ℝ`) as a continuous function vanishing on $(V_1, \dots, V_k)(\mathcal{U})$ that is not identically zero on any open neighborhood $W \supseteq (V_1, \dots, V_k)(\mathcal{U})$ (equivalently whose topological support meets the image, `Papers.arxiv_2306_12061.isFunctionallyDependentOn_iff_exists_mem_tsupport`), and `Papers.arxiv_2306_12061.not_exists_relation_V1_V2_strictCaseC4Open` further rules out any discontinuous relation $R : \mathbb{R}^2 \to \mathbb{R}$ while `Papers.arxiv_2306_12061.dynamics_isFunctionallyIndependentOn_V1_V2_strictCaseC4Open` establishes full-rank differential functional independence (`Dynamics.IsFunctionallyIndependentOn`). Under this standard definition, Proposition 4 (`\label{p:V2}`, lines 594–601) holds unconditionally with zero added hypotheses.
