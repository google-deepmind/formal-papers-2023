# Limiting Problems for Two Fractional $p$-Laplacian Eigenvalue Systems (`arXiv:2304.00315v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of:

- **Title:** On the limiting problems for two eigenvalue systems and variations
- **Authors:** Hamilton P. Bueno and Aldo H. S. Medeiros
- **Source:** `arXiv:2304.00315v1` (`https://arxiv.org/abs/2304.00315`)
- **MSC 2020:** `35R11`, `35A15`, `35D40`

## Overview & Module Structure

The root entry point [`Papers/arxiv_2304_00315/`](Papers/arxiv_2304_00315/) re-exports 15 modules in `namespace Papers.arxiv_2304_00315`:

| Module | Role |
| :--- | :--- |
| [`Defs.lean`](Papers/arxiv_2304_00315/Defs.lean) | Ambient spaces, $W_0^{r,p}(\Omega)$, $C_0^{0,\sigma}(\overline{\Omega})$, Rayleigh quotients, weak & viscosity operators for $(P^1_p)$, $(P^1_\infty)$, and $(P^2_p)$ |
| [`Geometry.lean`](Papers/arxiv_2304_00315/Geometry.lean) | Boundary distance, inradius $R$, $1$-Lipschitz/Hölder barrier cones, and $\lambda_1(\sigma, \infty) = R^{-\sigma}$ |
| [`Morrey.lean`](Papers/arxiv_2304_00315/Morrey.lean) | Fractional Morrey embedding $W_0^{r,p}(\Omega) \hookrightarrow C_0^{0, r - N/p}(\overline{\Omega})$ ($p > N/r$) with $p$-uniform constants and Arzelà–Ascoli compactness |
| [`Asymptotics.lean`](Papers/arxiv_2304_00315/Asymptotics.lean) | Norm/Gagliardo asymptotics as $p \to \infty$ (Lemma `lemmaasymp`) |
| [`ViscosityOps.lean`](Papers/arxiv_2304_00315/ViscosityOps.lean) | Pointwise $\mathcal{L}_{\sigma,p}$ well-definedness for $p > 1/(1-\sigma)$, $C_0^1$ weak-to-viscosity identity, and stability |
| [`ViscosityLimit.lean`](Papers/arxiv_2304_00315/ViscosityLimit.lean) | Convergence of $(\mathcal{L}_{\sigma,p_n}\Psi_n)(z_n)$ to $\mathcal{L}^\pm_{\sigma,\infty}\varphi(z_0)$ |
| [`Gateaux.lean`](Papers/arxiv_2304_00315/Gateaux.lean) | Gâteaux derivatives of $\frac{1}{p}[u]_{r,p}^p$, $\|u\|_{L^\alpha(\Omega)}^\alpha$, and point evaluations |
| [`StrongMinPrinciple.lean`](Papers/arxiv_2304_00315/StrongMinPrinciple.lean) | Fractional $(s,p)$-Laplacian comparison and strong minimum principle ($w \ge 0, w \not\equiv 0 \implies w > 0$ in connected $\Omega$) |
| [`GammaConv.lean`](Papers/arxiv_2304_00315/GammaConv.lean) | $\Gamma$-convergence of $F_p \to F_\infty$ (Theorem `thm2` and its $(P^2_p)$ analogue) and Lemma `prop1` |
| [`SystemP1.lean`](Papers/arxiv_2304_00315/SystemP1.lean) | Positivity of $\Lambda_1(p)$, minimizer existence, positivity, and Euler–Lagrange weak system for $(P^1_p)$ (Theorem `thm1`) |
| [`SystemP1Limit.lean`](Papers/arxiv_2304_00315/SystemP1Limit.lean) | Uniform convergence, $\Lambda_1(p_n)^{1/p_n}$ limit, viscosity Proposition `visc`, and limit PDE system for $(P^1_p)$ (Theorems `thm3` & `thm4`) |
| [`Variation.lean`](Papers/arxiv_2304_00315/Variation.lean) | Free-maximum variation $(P^1_\infty)$: existence, $\Gamma$-convergence, eigenvalue/eigenfunction limit, and viscosity PDE system (Remark `variation`) |
| [`SystemP2.lean`](Papers/arxiv_2304_00315/SystemP2.lean) | Functional system $(P^2_p)$: positivity of $\Lambda_1(p)$, minimizer existence, positivity, and weak Euler–Lagrange system (Theorem `thm12`) |
| [`SystemP2Limit.lean`](Papers/arxiv_2304_00315/SystemP2Limit.lean) | Asymptotics of $(P^2_p)$ as $p \to \infty$, convergence of maxima, barrier estimates, and decoupled viscosity system (Theorems `thm32` & Final Theorem) |
| [`Errata.lean`](Papers/arxiv_2304_00315/Errata.lean) | Non-vacuity witness for standing hypotheses (`standing_hypotheses_nonvacuous`) and counterexample disproofs for literal source discrepancies |

## Source-to-Lean Fidelity Mapping

| # | Paper Item | Source Location | Lean Declaration (`Papers.arxiv_2304_00315.*`) | Module | Status | Notes |
| :-: | :--- | :--- | :--- | :--- | :--- | :--- |
| 1 | Definition 1 (`defi1`) | `main.tex:241-248` | `IsWeakSolP1` | `Defs.lean` | Formalized | Restores missing $\int_\Omega$ on first RHS term (cf. `main.tex:75, 237`) |
| 2 | Theorem 1 (`thm1`) | `main.tex:256-264` | `lambda1_pos`, `thm1` | `SystemP1.lean` | Formalized | $\Lambda_1(p) > 0$, minimizer $(u_p, v_p) \in S_p$, $u_p, v_p > 0$ in $\Omega$, weak solution |
| 3 | Theorem 2 (`thm2`) | `main.tex:298-307` | `thm2_liminf`, `thm2_limsup` | `GammaConv.lean` | Formalized | $\Gamma$-$\liminf$ and $\Gamma$-$\limsup$ recovery sequence in $X_0(\Omega)$ |
| 4 | Theorem 3 (`thm3`) | `main.tex:319-326` | `thm3_repaired`, `thm3_of_incenter`, `thm3_exists` | `SystemP1Limit.lean` | Repaired + Disproved | Repaired limit $R^{-s\theta} d(x_0, \Omega^c)^{-(1-\theta)t}$; counterexamples `thm3_literal_false`, `thm3_limit_literal_false` |
| 5 | Definition 2 | `main.tex:356-372` | `IsViscSupersol`, `IsViscSubsol`, `IsViscSol` | `Defs.lean` | Repaired + Disproved | Restores standard $\varphi(y) - \varphi(x)$ increment sign; counterexample `visc_literal_def_false` |
| 6 | Theorem 4 (`thm4`) | `main.tex:375-386` | `thm4_repaired`, `isViscSol_limP1_abs_iff_nonneg` | `SystemP1Limit.lean` | Repaired + Disproved | Fixes $0 < s \le t < 1$ and `+` sign in second max branch; counterexamples `thm4_literal_minus_false`, `thm4_literal_minus_exists_false` |
| 7 | Lemma 5 (`prop1`) | `main.tex:462-466` | `lemma_prop1` | `GammaConv.lean` | Repaired + Disproved | Repaired infimum $R^{-s\theta} d(x_0, \Omega^c)^{-(1-\theta)t}$; counterexample `prop1_literal_false` |
| 8 | Lemma 6 (`lemmaasymp`) | `main.tex:500-504` | `lemma_asymp` | `Asymptotics.lean` | Formalized | $\lim_{p \to \infty} [u]_{\sigma,p} = \lvert u \rvert_\sigma$ |
| 9 | Proposition 7 (`visc`) | `main.tex:597-613` | `prop_visc_repaired` | `SystemP1Limit.lean` | Repaired + Disproved | Restores $\lvert v(x_0)\rvert^{\beta(p)}$ and $p > 1/(1-t)$; counterexamples `prop_visc_literal_false`, `prop_visc_literal_rhs_weak_false`, `prop_visc_literal_rhs_weak_exists_false` |
| 10 | Remark 8 (`variation`, $P^1_\infty$) | `main.tex:725-735` | `variation_thm1`, `variation_thm3`, `variation_thm4`, `variation_thm4_exists` | `Variation.lean` | Formalized | Unconditional limit $R^{-(s\theta + (1-\theta)t)}$ for free maximum $x_v$ |
| 11 | Definition 3 (`defisolp2`) | `main.tex:748-755` | `IsWeakSolP2` | `Defs.lean` | Formalized | Restores $t$-fractional $p$-Laplacian in second LHS term (cf. `main.tex:105, 741`) |
| 12 | Theorem 9 (`thm12`) | `main.tex:758-766` | `lambda1_2_pos`, `thm12` | `SystemP2.lean` | Formalized | Principal eigenvalue and positive minimizer for $(P^2_p)$ |
| 13 | Theorem 10 (`thm32`) | `main.tex:777-785` | `thm32_repaired`, `thm32_of_incenters`, `thm32_exists` | `SystemP2Limit.lean` | Repaired + Disproved | Repaired limit & barrier with $d_1 = d(x_1, \Omega^c), d_2 = d(x_2, \Omega^c)$; counterexamples `thm32_literal_false`, `thm32_limit_literal_false` |
| 14 | Theorem 11 (Final Theorem) | `main.tex:789-803` | `prop_visc_P2_repaired`, `thm42`, `thm42_exists` | `SystemP2Limit.lean` | Formalized | Decoupled $\mathcal{L}_{s,\infty} u = 0$ in $\Omega \setminus \{x_1\}$ and $\mathcal{L}_{t,\infty} v = 0$ in $\Omega \setminus \{x_2\}$ |

## Formalization Notes

All discrepancies encountered in `arXiv:2304.00315v1` (`main.tex`) are repairable: for each item, [`Errata.lean`](Papers/arxiv_2304_00315/Errata.lean) proves a zero-`sorry`, standard-Lean-axioms counterexample theorem refuting the literal formulation, while the corresponding development modules prove the sharp repaired statements together with existence witnesses under the standing hypotheses ([`Papers.arxiv_2304_00315.standing_hypotheses_nonvacuous`](Papers/arxiv_2304_00315/Errata.lean)):

1. **Asymptotic eigenvalue constant in Lemma 5 (`prop1`, `main.tex:462-466`) and Theorem 3 (`thm3`, `main.tex:319-326`):**
   - *Counterexamples:* [`Papers.arxiv_2304_00315.prop1_literal_false`](Papers/arxiv_2304_00315/Errata.lean), [`Papers.arxiv_2304_00315.thm3_literal_false`](Papers/arxiv_2304_00315/Errata.lean), and [`Papers.arxiv_2304_00315.thm3_limit_literal_false`](Papers/arxiv_2304_00315/Errata.lean). Whenever the fixed point $x_0 \in \Omega$ is not an incenter ($d(x_0) := \mathrm{dist}(x_0, \mathbb{R}^N \setminus \Omega) < R$), the cone test function $\psi_R$ supported on $B_R(x_0)$ does not vanish outside $\Omega$, while every $v \in C_0^{0,t}(\overline{\Omega})$ satisfies $\lvert v(x_0)\rvert \le \lvert v\rvert_t\, d(x_0)^t$.
   - *Sharp repair:* The sharp infimum and eigenvalue limit equal $R^{-s\theta}\, d(x_0)^{-(1-\theta)t}$ ([`Papers.arxiv_2304_00315.lemma_prop1`](Papers/arxiv_2304_00315/GammaConv.lean), [`Papers.arxiv_2304_00315.thm3_repaired`](Papers/arxiv_2304_00315/SystemP1Limit.lean), [`Papers.arxiv_2304_00315.thm3_exists`](Papers/arxiv_2304_00315/SystemP1Limit.lean)). When $d(x_0) = R$ ([`Papers.arxiv_2304_00315.thm3_of_incenter`](Papers/arxiv_2304_00315/SystemP1Limit.lean)) or when $x_0 = x_v$ is a free maximum point as in Remark 8 ([`Papers.arxiv_2304_00315.variation_thm3`](Papers/arxiv_2304_00315/Variation.lean)), this reduces to $R^{-(s\theta + (1-\theta)t)}$.

2. **Asymptotic constant and barrier estimates in Theorem 10 (`thm32`, `main.tex:777-785`):**
   - *Counterexamples:* [`Papers.arxiv_2304_00315.thm32_literal_false`](Papers/arxiv_2304_00315/Errata.lean) and [`Papers.arxiv_2304_00315.thm32_limit_literal_false`](Papers/arxiv_2304_00315/Errata.lean). For arbitrary fixed $x_1 \neq x_2$ in $\Omega = B_1(0) \subset \mathbb{R}^N$ (which cannot both equal the unique incenter $0$), both parts (ii)–(iii) with $R^{-(s\theta+(1-\theta)t)}$ and the pointwise barrier bound $u_\infty(x), v_\infty(x) \le (\mathrm{dist}(x, \mathbb{R}^N \setminus \Omega)/R)^s$ in (iv) fail. In addition, `main.tex:778` misprints $C_0^{0,s}(\overline{\Omega}) \times C_0^{0,s}(\overline{\Omega})$ for $C_0^{0,s}(\overline{\Omega}) \times C_0^{0,t}(\overline{\Omega})$, and `main.tex:772` writes $X_{s,t,p}$ for $X_{s,t,\infty}$.
   - *Sharp repair:* Setting $d_1 = \mathrm{dist}(x_1, \mathbb{R}^N \setminus \Omega)$ and $d_2 = \mathrm{dist}(x_2, \mathbb{R}^N \setminus \Omega)$, the sharp eigenvalue limit and Hölder semi-norm max equal $d_1^{-s\theta} d_2^{-(1-\theta)t}$, and for $s = t$ the sharp barrier denominator is $d_1^{s\theta} d_2^{s(1-\theta)}$ ([`Papers.arxiv_2304_00315.thm32_repaired`](Papers/arxiv_2304_00315/SystemP2Limit.lean), [`Papers.arxiv_2304_00315.thm32_exists`](Papers/arxiv_2304_00315/SystemP2Limit.lean)), matching the literal $R$ expressions whenever $d_1 = d_2 = R$ ([`Papers.arxiv_2304_00315.thm32_of_incenters`](Papers/arxiv_2304_00315/SystemP2Limit.lean)).

3. **Viscosity sign convention in Definition 2 (`main.tex:356-372`) and hypotheses/RHS in Proposition 7 (`visc`, `main.tex:597-613`):**
   - *Counterexamples:*
     - [`Papers.arxiv_2304_00315.visc_literal_def_false`](Papers/arxiv_2304_00315/Errata.lean): with $\mathcal{L}_{\sigma,p}$ defined via $\varphi(x) - \varphi(y)$ (`main.tex:329, 344`), requiring $(\mathcal{L}_{\sigma,p}\varphi)(x_0) \le 0$ for test functions $\varphi \le u$ touching $u$ from below reverses ellipticity, so even $u \equiv 0$ fails to be a viscosity supersolution.
     - [`Papers.arxiv_2304_00315.prop_visc_literal_rhs_weak_false`](Papers/arxiv_2304_00315/Errata.lean) and [`Papers.arxiv_2304_00315.prop_visc_literal_rhs_weak_exists_false`](Papers/arxiv_2304_00315/Errata.lean): `main.tex:601` omits the exponent $\beta(p)$ on $\lvert v(x_0)\rvert$ (writing $\lvert v(x_0)\rvert$ instead of $\lvert v_p(x_0)\rvert^{\beta(p)}$, cf. `main.tex:713`).
     - [`Papers.arxiv_2304_00315.prop_visc_literal_false`](Papers/arxiv_2304_00315/Errata.lean): for $N = 1$, $\sigma = 3/4$, and $p = 2 > 4/3 = N/\sigma$, the pointwise Lebesgue integral defining $(\mathcal{L}_{\sigma,p}\varphi)(x)$ (`main.tex:329`) fails to be integrable for smooth $\varphi \in C_0^1(\mathbb{R}^N)$ with $\varphi'(x) \neq 0$, because $p \le 1/(1-\sigma) = 4$.
   - *Sharp repair:* Defining $\mathcal{L}_{\sigma,p}$ and $\mathcal{L}^\pm_{\sigma,\infty}$ with the Lindgren–Lindqvist increment $\varphi(y) - \varphi(x)$ ([`Papers.arxiv_2304_00315.LSp`](Papers/arxiv_2304_00315/Defs.lean), [`Papers.arxiv_2304_00315.LInf`](Papers/arxiv_2304_00315/Defs.lean)), restoring the factor $\lvert v_p(x_0)\rvert^{\beta(p)}$, and assuming $p > 1/(1-t)$ yields the sharp weak-to-viscosity equivalence ([`Papers.arxiv_2304_00315.prop_visc_repaired`](Papers/arxiv_2304_00315/SystemP1Limit.lean), [`Papers.arxiv_2304_00315.prop_visc_P2_repaired`](Papers/arxiv_2304_00315/SystemP2Limit.lean)); since $p_n \to \infty$, $p_n > 1/(1-t)$ holds eventually for all limit theorems.

4. **Exponent range and sign in Theorem 4 (`thm4`, `main.tex:375-386`):**
   - *Counterexamples:* [`Papers.arxiv_2304_00315.thm4_literal_minus_false`](Papers/arxiv_2304_00315/Errata.lean) and [`Papers.arxiv_2304_00315.thm4_literal_minus_exists_false`](Papers/arxiv_2304_00315/Errata.lean). `main.tex:376` misprints $1 < s \le t < 1$ (instead of $0 < s \le t < 1$), and `main.tex:379, 721` misprint a minus sign in the second branch of the maximum ($\mathcal{L}^-_{s,\infty} u - \Lambda_{1,\infty}\lvert u(x)\rvert^\theta \lvert v_\infty(x_0)\rvert^{1-\theta}$), whereas `main.tex:680` derives $+$.
   - *Sharp repair:* Restoring $0 < s \le t < 1$ and the `+` sign yields [`Papers.arxiv_2304_00315.thm4_repaired`](Papers/arxiv_2304_00315/SystemP1Limit.lean), as well as [`Papers.arxiv_2304_00315.variation_thm4`](Papers/arxiv_2304_00315/Variation.lean) and [`Papers.arxiv_2304_00315.variation_thm4_exists`](Papers/arxiv_2304_00315/Variation.lean) for the free-maximum variation.

5. **Minor typographical omissions in weak solution definitions (`main.tex:244, 751`):**
   - `main.tex:244` omits $\int_\Omega$ before $\lvert u\rvert^{\alpha(p)-2} u(x)\lvert v(x_0)\rvert^{\beta(p)}\varphi(x)$ (present in `main.tex:75, 237`), and `main.tex:751` prints $(-\Delta_p)^s v$ in place of $(-\Delta_p)^t v$ (cf. `main.tex:105, 741`). Both are corrected in [`Papers.arxiv_2304_00315.IsWeakSolP1`](Papers/arxiv_2304_00315/Defs.lean) and [`Papers.arxiv_2304_00315.IsWeakSolP2`](Papers/arxiv_2304_00315/Defs.lean).

## Source & Attribution

- **Source Paper:** Hamilton P Bueno, Aldo H S Medeiros, *"On the limiting problems for two eigenvalue systems and variations"*, `arXiv:2304.00315v1` (`https://arxiv.org/abs/2304.00315`).
- **Original Copyright & License:** Copyright (c) 2023 the author(s). Licensed under the Creative Commons Attribution 4.0 International License (`CC BY 4.0`, `https://creativecommons.org/licenses/by/4.0/`, legalcode: `https://creativecommons.org/licenses/by/4.0/legalcode`).
- **Warranty Disclaimer (CC BY 4.0 §5):** The source work is provided without warranties of any kind.
- **Adaptation Notice:** This repository directory contains an AI-generated Lean 4 formalization adapting and translating the mathematical statements and proofs of the source paper into Lean 4. No endorsement by the original authors is implied.
