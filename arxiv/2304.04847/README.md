# Existence of Traveling Waves in a Nicholson Blowflies Model with Delayed Diffusion Term (`arXiv:2304.04847v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Mathematical discrepancies identified in the compiled LaTeX source
`main.tex` (`arXiv:2304.04847v1`, submitted `2023-04-10`)
together with standard-Lean-axioms counterexample/disproof theorems in
`namespace Papers.arxiv_2304_04847`.

---

### 1. Lemma 3.7 (`main.tex:242–253`) — Sign and Strip-Isolation Discrepancies (Repaired)

### Source statements
- `main.tex:242–243`: *"The quadratic equation $\mu^2 - c\mu + p = 0$, which has two real roots $\mu_1 < 0 < \mu_2$ whenever $c > 2\sqrt{p}$."*
- `main.tex:249–250`: *"define an open strip $V \subset \mathbb{C}$ by $\{z \in \mathbb{C} : 0 < \Re z < \mu_2 + \varepsilon\}$. Then for sufficiently small $r_1, \varepsilon > 0$ such that $V \cap \{\mu_2\} = \emptyset$. Then Eq. `(CE1)` has a single root continuously dependent on $r_1$ in $V$, denoted as $\eta_2(r_1)$."*

### Discrepancies
1. Because $p > 0$ and $c > 2\sqrt{p} > 0$, Vieta's formulas give $\mu_1 \mu_2 = p > 0$ and $\mu_1 + \mu_2 = c > 0$, so **both** roots are strictly positive: $0 < \mu_1 < \mu_2$.
2. Since $\mu_2 > 0$ and $\varepsilon > 0$, we always have $\mu_2 \in V$ (so $V \cap \{\mu_2\} \neq \emptyset$).
3. Because both $\mu_1$ and $\mu_2$ lie in $(0, \mu_2 + \varepsilon) \subset V$, Eq. `(CE1)` ($\mu^2 - c\mu e^{r_1\mu} + p e^{r_1\mu} = 0$) has **two** distinct real roots inside $V$ for all sufficiently small $r_1 > 0$, contradicting uniqueness in $V$.

### Formalized disproofs & adjusted formulation
- `Papers.arxiv_2304_04847.ce1_roots_both_pos`: $0 < \mu_1 < \mu_2$ for $p > 0$, $c > 2\sqrt{p}$.
- `Papers.arxiv_2304_04847.lemma_3_7_disproof_nonempty_inter`: $\mu_2 \in V \cap \{\mu_2\}$ for all $\varepsilon > 0$.
- `Papers.arxiv_2304_04847.lemma_3_7_disproof_two_roots`: existence of two distinct real roots $x_1 < x_2$ of `(CE1)` in $V$ for all sufficiently small $r_1 > 0$.
- **Formalization**: `Papers.arxiv_2304_04847.lemma_3_7_repaired` and `Papers.arxiv_2304_04847.eta2_exists_pos_root` replace $V$ by `stripVRepaired c p ε = {z : ℂ | μ₁ + ε < z.re ∧ z.re < μ₂ + ε}` for $0 < \varepsilon < (\mu_2 - \mu_1)/2$, proving uniqueness, continuity on $[0, R_0)$, $\lim_{r_1 \to 0^+} \eta_2(r_1) = \mu_2$, $\mu_2 \le \eta_2(r_1)$, and $2p < c\,\eta_2(r_1)$.

---

### 2. Bridge Polynomial Matching & Bridge Claim (, `main.tex:332–350`)

### Source statements
- `main.tex:338`: *"$f(-T) = (1/4)e^{\eta_1 T}$, $f'(-T) = (-\eta_1/4)e^{\eta_1 T}$, $f'(T) = 0$, $f(T) = 1/2$."*
- `main.tex:341–344`: formula for $a$ and $b = \frac{-\eta_1 T e^{-\eta_1 T} + 6(e^{-\eta_1 T}/4 - 1/2)}{8 T^2}$.
- `main.tex:346–350`: *"`\lim_{T\to\infty} \sup_{-T \le t \le T} \max\{|f'(t)|, |f''(t)|\} = 0`."*

### Discrepancies
1. **Boundary and sign mismatch in $b$**: For $f(t) = a(t - T)^3 + b(t - T)^2 + \frac{1}{2}$ to match $\frac{1}{4}e^{\eta_1 t}$ in $C^1$ at $t = -T$, the boundary values must be $f(-T) = \frac{1}{4}e^{-\eta_1 T}$ and $f'(-T) = \frac{\eta_1}{4}e^{-\eta_1 T}$ (rather than $e^{\eta_1 T}$ and $-\eta_1/4$), and the coefficient $b$ must have $+\eta_1 T e^{-\eta_1 T}$ instead of $-\eta_1 T e^{-\eta_1 T}$. With the literal `bridgeBLit`, `underlinePhiLit` fails differentiability at $t = -T$ (`Papers.arxiv_2304_04847.bridgePolyLit_c1_mismatch`).
2. **Sign of $\eta_1$**: Lemma 3.3 (`main.tex:224`) denotes by $\eta_1(r_1) < 0$ the **negative** root in $U$, whereas Claim 7 (`main.tex:353`) explicitly selects *"$\eta_1$ to be the positive root of Eq. `(CE)`."* For $\eta_1 < 0$, the uniform decay statement Eq. `(bridge2)` fails because $|f'(-T)|$ diverges exponentially as $T \to \infty$ (`Papers.arxiv_2304_04847.bridge_claim_neg_eta_diverges`).

### Formalized disproofs & repair
- `Papers.arxiv_2304_04847.bridgePolyLit_c1_mismatch`: literal `bridgeBLit` gives $f'(-T) = \frac{5\eta_1}{4}e^{-\eta_1 T} \neq \frac{\eta_1}{4}e^{-\eta_1 T}$ and `underlinePhiLit` is not differentiable at $-T$.
- `Papers.arxiv_2304_04847.bridgePolyCorr_match_negT`: corrected coefficient `bridgeBCorr` satisfies exact $C^1$ matching at $-T$ and $T$.
- `Papers.arxiv_2304_04847.bridge_claim_neg_eta_diverges`: Eq. `(bridge2)` fails for $\eta_1 < 0$ (both literal and corrected $b$).
- `Papers.arxiv_2304_04847.bridge_claim_pos_eta`: Eq. `(bridge2)` holds uniformly on $[-T, T]$ for $\eta_1 > 0$ (both literal and corrected $b$).

---

### 3. Claim 7 (, `main.tex:352–387`) — Refuted in Literal and $C^1$-Amended Forms

### Source statement
- `main.tex:352–359`: *"For sufficiently small $r_1$ and $c > 2\sqrt{\delta}$, and $\eta_1$ to be the positive root of Eq. `(CE)`, then the function $\underline{\varphi}(t) = \frac{e^{\eta_1 t}}{4}$ ($t < -T$), $f(t)$ ($-T \le t \le T$), $\frac{1}{2}$ ($t > T$) is a quasi-upper solution of `(Wave1)`."*

### Discrepancies and irrevocability of the cubic-bridge ansatz
1. **Literal statement (`underlinePhiLit`, `underlinePhiLitScaled`)**: The literal text writes `"quasi-upper solution"` instead of quasi-lower solution, omits the $U_e$ scaling factor, and inherits `bridgeBLit` (failing $C^1$ regularity at $-T$). Even when scaled by $U_e$, `underlinePhiLitScaled` violates the quasi-upper differential inequality for every `P : Params` and every $T \in \mathbb{R}$.
2. **Even after all charitable repairs (`underlinePhiCorr`)**: Scaling by $U_e$, correcting $b$ to `bridgeBCorr` so `underlinePhiCorr ∈ C¹`, and taking the positive `(CE)` root $\eta_1 = \mathrm{eta1Pos}(c, \delta, r_1) > 0$, the piecewise cubic-bridge profile **still fails to be a quasi-lower solution** for all sufficiently large $T$ under every valid parameter choice with $c > 2\sqrt{\delta}$ and $1 < p/\delta \le e$! Specifically, near $t_0(T) = -T + \frac{c}{p-\delta} - r_1 \in (-T, T)$,
   $$
   T^2 \Bigl(f''(t_0(T)) - c f'(t_0(T) + r_1) + (p - \delta) f(t_0(T) + r_1)\Bigr) \xrightarrow{T \to \infty} \frac{3}{8}\left(2 - \frac{c^2}{p - \delta}\right) < 0,
   $$
   because $c^2 > 4\delta$ and $p < e\delta < 3\delta$ force $p - \delta < 2\delta < \frac{c^2}{2}$, making the wave operator strictly negative on a subinterval of $(-T, T)$.
3. Furthermore, on the concrete non-degenerate parameter instance `sampleParams` ($p = 2, \delta = 1, a = \ln 2, c = 3, \tau_1 = \tau_2 = 1/300$), `underlinePhiCorr` fails to be a quasi-lower solution for **every** $T > 0$ (not only asymptotically as $T \to \infty$).

### Formalized disproofs & downstream impact
- `Papers.arxiv_2304_04847.claim_7_disproof_literal_small_delay`, `Papers.arxiv_2304_04847.claim_7_disproof_literalScaled`, `Papers.arxiv_2304_04847.underlinePhiLit_waveEval_pos_left`: refutations of the literal and $U_e$-scaled literal Claim 7 under standard Lean axioms.
- `Papers.arxiv_2304_04847.claim_7_disproof_repaired`: standard-Lean-axioms refutation of the $C^1$-repaired, $U_e$-scaled quasi-lower version under all standing and local hypotheses (`p > 0`, `δ > 0`, `a > 0`, `1 < p/δ ≤ exp 1`, `c > 2√δ`, small `r₁ = cτ₁ > 0`) for all $T \ge T_0$.
- `Papers.arxiv_2304_04847.claim_7_disproof_sampleParams_all_T`: standard-Lean-axioms refutation of `underlinePhiCorr` on `sampleParams` for **every** $T > 0$.
- `Papers.arxiv_2304_04847.claim_7_standing_nonvacuity`: concrete non-vacuity witness confirming all standing and local hypotheses of Claim 6, Claim 7, and Corollary 3.11 hold simultaneously on `sampleParams`.
- **Corollary 3.11 (`main.tex:388–390`) remains true and is proved in full (no unformalized downstream results depend on Claim 7)**: Rather than relying on the refuted cubic-bridge profile of Claim 7, `TravelingWaveExistence.lean` constructs a valid $C^1$ monotone exponential quasi-lower solution `Papers.arxiv_2304_04847.altQuasiLower` using the full delayed characteristic root `Papers.arxiv_2304_04847.etaNu1` and pairs it with `quasiUpperPhi P.Uₑ (etaNu1 ...)` via Theorem 3.5 (`theorem_3_5_quasi`), proving `Papers.arxiv_2304_04847.corollary_3_11` (for $c > 2\sqrt{p}$) and `Papers.arxiv_2304_04847.travelingWave_existence_above_threshold` (down to $c > 2\sqrt{p - \delta}$) unconditionally under standard Lean axioms.

## Source & Attribution

- **Title**: *Existence of Traveling in a Nicholson Blowfies Model with Delayed Diffusion Term*
- **Author(s)**: William Barker
- **Copyright**: Copyright © 2023 William Barker (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.04847 (`arXiv:2304.04847v1`, submitted `2023-04-10`); arXiv math.AP
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

*(Note: the manuscript title inside `main.tex` reads "Existence of Traveling Waves in a Nicholson Blowflies Model with Delayed Diffusion Term", while the source metadata carries the spelling recorded above.)*

---

## Formalization Scope

All Lean 4 proofs are **zero-`sorry`** and depend strictly on **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) — no custom axioms or external axiomatic pillars are used; all characteristic root perturbations, Cauchy contour-shift estimates, Fourier inversion at $r_1 = 0$, Green's kernel positivity, Perron operator inversion, monotone iteration, and traveling-wave existence are proved directly in Lean 4.

Every formalizable definition, lemma, proposition, theorem, corollary, and PDE verification from `main.tex` (`arXiv:2304.04847v1`) is formalized inside `namespace Papers.arxiv_2304_04847` (`Papers/arxiv_2304_04847/`):

- **Amended claims**: Literal `Lemma 3.7` (`main.tex:242–253`) and the `Bridge Claim` (`main.tex:332–350`) have counterexamples formalized in their literal forms and proved in amended forms (`lemma_3_7_repaired`, `bridge_claim_pos_eta`).
- **Disproved `Claim 7` & independent replacement for `Corollary 3.11`**: `Claim 7` (`main.tex:352–387`) has a counterexample formalized in both literal and $C^1$-amended forms (see `## Formalization Notes`), while **Corollary 3.11** (`main.tex:388–390`) is proved in full under standard Lean axioms (`corollary_3_11` and generalized `travelingWave_existence_above_threshold`) via an alternative valid $C^1$ monotone exponential quasi-lower profile `altQuasiLower` and the full delayed characteristic branch `etaNu1`.

---

## Repaired Discrepancies

- **Literal Lemma 3.7 (`main.tex:242–253`, `arXiv:2304.04847v1`)** — Counterexamples proved by `Papers.arxiv_2304_04847.ce1_roots_both_pos`, `Papers.arxiv_2304_04847.lemma_3_7_disproof_nonempty_inter`, and `Papers.arxiv_2304_04847.lemma_3_7_disproof_two_roots`, and amended by `Papers.arxiv_2304_04847.lemma_3_7_repaired` (see [Formalization Notes](#formalization-notes)).
- **Bridge Claim (, `main.tex:332–350`, `arXiv:2304.04847v1`) for literal `b` and $\eta_1 < 0$** — Counterexamples proved by `Papers.arxiv_2304_04847.bridgePolyLit_c1_mismatch` and `Papers.arxiv_2304_04847.bridge_claim_neg_eta_diverges`; proved for $\eta_1 > 0$ by `Papers.arxiv_2304_04847.bridge_claim_pos_eta` (see [Formalization Notes](#formalization-notes)).

---

## Module Architecture

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2304_04847/` | Root umbrella re-exporting all 11 modules |
| `Defs.lean` | Standing parameters `Params`, `sampleParams`, `BC²` (`IsBC2`), `HasWeakSecondDeriv`, `nicholsonF`, `(H1)`–`(H2)`, upper/lower & quasi-solutions, `IsTravelingWave`, `GammaProfile` |
| `CharacteristicRoots.lean` | `(CE)` / Lemma 3.3 (`eta1`, `eta1Pos`), `(CE1)` / Lemma 3.7 disproof & repair (`stripVRepaired`, `eta2`), full delayed characteristic root `etaNu1` |
| `BridgeClaim.lean` | Cubic bridge polynomials (`bridgePolyLit`, `bridgePolyCorr`), `bridge2`, negative-evaluation machinery for Claim 7 disproofs |
| `QuasiUpperAndClaim7.lean` | `quasiUpperPhi`, Claim 6 (`eta2`), generalized quasi-upper solution (`etaNu1`), Claim 7 disproofs and `claim_7_standing_nonvacuity` |
| `GreenZero.lean` | Fourier Green's kernel Eq. `(Green)` (`greenKernel`), undelayed kernel `greenZeroKernel`, Fourier inversion at $r_1 = 0$, undelayed ODE & IBP identities |
| `GreenBounds.lean` | Complex strip estimates, Cauchy contour shifts, uniform exponential decay, `O(r₁)` convergence to `G₀`, Lemma 4.1 (`lemma_4_1`, `lemma_4_1_greenKernel`) |
| `GreenPositivity.lean` | Strict global positivity `0 < greenKernel` for small `r₁ ≥ 0` |
| `GreenFunction.lean` | Difference decomposition `greenDiff`, `greenDiffDeriv`, `greenRem`, `greenRemDeriv`, parametric differentiation & decay |
| `PerronInversion.lean` | Eq. `(Solution)` (`perronOp`), forward `BC²` ODE inversion, weak second-derivative IBP identity, kernel mass `∫ G = d⁻¹`, uniqueness |
| `MonotoneIteration.lean` | `nicholsonPerron`, `[0, Uₑ]` and `GammaProfile` invariance, Lemma 3.4, Theorem 3.5 |
| `TravelingWaveExistence.lean` | Valid $C^1$ monotone quasi-lower profile `altQuasiLower`, PDE Eq. `(NDE1)` (`SolvesNDE1`), `travelingWave_existence_above_threshold`, Corollary 3.11 |

---

## Source Correspondence

| Source Reference (`main.tex`) | Lean 4 Declaration(s) | Status |
|:--- |:--- |:--- |
| Sec. 2 (`L135–141`): $BC$, $BC^k$, $\le$, $<$ | `BoundedContinuousFunction ℝ ℝ`, `IsBC2`, `bcLe`, `bcStrongLt` | Formalized |
| Sec. 3 (`L144–167`): Eq. `(NDE1)`, $U_0, U_e$, Eq. `(WaveA)` | `Params`, `Params.Uₑ`, `Params.reaction_at_Uₑ`, `SolvesNDE1`, `nicholsonWaveEval` | Formalized |
| `(H1)`–`(H2)` (`L171–178`), Eq. `(Wave1)` (`L180–183`) | `SatisfiesH1`, `SatisfiesH2`, `nicholsonF_satisfiesH1`, `nicholsonF_satisfiesH2`, `nicholsonH` | Formalized |
| Def. 3.1–3.2 (`L188–210`): Upper/lower & quasi-solutions | `IsUpperSolution`, `IsLowerSolution`, `IsQuasiUpperSolution`, `IsQuasiLowerSolution` (+ `IsWave*`) | Formalized |
| Lemma 3.3 (`L216–226`): `(CE)` roots & strip $U$ | `lemma_3_3`, `ce_no_imag_roots`, `ce_strip_roots`, `eta1`, `eta1Pos` | Formalized |
| Eq. `(Solution)` & decay (`L228–233`) | `perronOp`, `greenKernel`, `greenKernel_exp_decay`, `perronOp_isBC2_and_ode`, `perronOp_unique_bounded` | Formalized |
| Lemma 3.4 (`L234–236`) | `lemma_3_4`, `lemma_3_4_quasiUpper_of_kernel`, `lemma_3_4_quasiLower_of_kernel` | Formalized |
| Theorem 3.5 (`L237–241`) | `theorem_3_5`, `theorem_3_5_quasi`, `theorem_3_5_of_kernel` | Formalized |
| Lemma 3.7 (`L242–253`): `(CE1)` roots & strip $V$ | `ce1_roots_both_pos`, `lemma_3_7_disproof_*`, `lemma_3_7_repaired`, `eta2_exists_pos_root` | Literal disproved; repaired |
| Claim 6 (`L255–329`): Quasi-upper profile $\varphi_1$ | `quasiUpperPhi`, `claim_6`, `quasiUpperPhi_isWaveQuasiUpper_of_etaNu1` | Formalized (`t₀ = 0`) |
| Bridge Claim (`L332–350`, ) | `bridgePolyCorr_match_negT`, `bridgePolyLit_c1_mismatch`, `bridge_claim_pos_eta`, `bridge_claim_neg_eta_diverges` | Disproved for literal `b` / `η₁ < 0`; proved for `η₁ > 0` |
| Claim 7 (`L352–387`, ) | `claim_7_disproof_repaired`, `claim_7_disproof_literal_small_delay`, `claim_7_disproof_sampleParams_all_T`, `claim_7_standing_nonvacuity` | **Refuted** (see `## Formalization Notes`) |
| Corollary 3.11 (`L388–390`) | `altQuasiLower`, `corollary_3_11`, `travelingWave_existence_above_threshold`, `isTravelingWave_solvesNDE1` | Formalized via `altQuasiLower` & `etaNu1` |
| Sec. 4 Eq. `(Green)` & Lemma 4.1 (`L394–418`) | `greenKernel`, `greenKernel_exp_decay`, `greenKernel_pos`, `lemma_4_1`, `lemma_4_1_greenKernel` | Formalized |
| Sec. 4 Simpson table & Figs. `QUS.JPG`, `QLS.JPG` (`L419–465`) | Empirical MATLAB / Maple illustrations; analytical bounds captured by `greenKernel_exp_decay` and `lemma_4_1` | Inspected; non-theorem numerical remarks |

---

## Verification Notes

- All modules verify cleanly under `lake build`, `lake exe runLinter --no-build`, `lake exe module-system 'Papers.arxiv_2304_04847'`, and `lake exe axioms --module 'Papers.arxiv_2304_04847'`.
- Minor typographical fixes applied seamlessly in definitions/proofs (and not counted as formalization notes): `\hat K` for `\hat U_e` in `(H1)`, `\varphi \le \phi` for `0 \le \psi \le \varphi \le U_e` in `(H2)`, `D = 1` in Defs 3.1–3.2, `t₀ = 0` forced by $C^1$ continuity in Claim 6 (and proof-display typos `-c\mu_1 = -p`, `\eta_2 \to \mu_1` at `main.tex:322–323`), and explicit small-delay hypothesis in Lemma 3.4 / Theorem 3.5 for positivity and exponential decay of `G(·, r₁)`.
