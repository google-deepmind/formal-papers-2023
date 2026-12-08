# Hegselmann–Krause and Cucker–Smale Type Models with Attractive–Repulsive Interaction

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of **Elisa Continelli and Cristina Pignotti**, *"Hegselmann-Krause and
Cucker-Smale type models with attractive-repulsive interaction"*, `arXiv:2311.13238v1`
(`namespace Papers.arxiv_2311_13238`).

## Formalization Notes

Source: Elisa Continelli and Cristina Pignotti, *"Hegselmann-Krause and Cucker-Smale type models
with attractive-repulsive interaction"*, `arXiv:2311.13238v1`
(https://arxiv.org/abs/2311.13238, DOI: https://doi.org/10.4310/CMS.250607103236), compiled from
`main.tex`.

Note on compiled numbering in `main.tex`: `\newtheorem{defn}{Definition}[section]` uses an
independent section counter from `\newtheorem{thm}{Theorem}[section]` (shared by `cor`, `lem`,
`prop`, and `oss`). Every item below refers to the exact compiled theorem, remark, and equation
numbers in `arXiv:2311.13238v1`, and is accompanied by both a compiling counterexample on
`EuclideanSpace ℝ (Fin d)` satisfying all standing assumptions of the section and a proved repair
in `namespace Papers.arxiv_2311_13238` under standard Lean axioms.

---

### 1. Remark 2.3 (Eq. (2.13), `main.tex` lines 147–157, `arXiv:2311.13238v1`)

#### Note

In Section 2, Remark 2.3 assumes
$$t_{2n+1} - t_{2n} > \frac{1}{K} \ln\!\left(1 + \frac{K}{\psi_0}\right), \quad \forall n \in \mathbb{N}_0,$$
and states two auxiliary observations:

1. Line 149 writes the strict inequality $\ln(1 + K/\psi_0) > \ln 2$. Because
   $\psi_0 = \min_{\|y\|, \|z\| \le M^0} \psi(y, z) \le \|\psi\|_\infty = K$, equality
   $\psi_0 = K$ occurs whenever $\psi$ is constant on the ball of radius $M^0$ (in particular, for
   any constant positive kernel $\psi \equiv c > 0$), giving $\ln(1 + K/\psi_0) = \ln 2$.
2. Line 155 argues that $\sum_{p=0}^\infty \ln(1 - e^{-K(t_{2p+1} - t_{2p})}) = -\infty$
   (Eq. (2.13)) holds automatically because one may assume $t_{2n+2} - t_{2n+1} \le T$ after
   splitting the intervals of positive interaction into subintervals of length at most $T$. Here the
   subscript $t_{2n+2} - t_{2n+1}$ refers to the repulsive intervals rather than the attractive
   intervals $t_{2n+1} - t_{2n}$: bounding only $t_{2n+2} - t_{2n+1} \le T$ permits
   $t_{2p+1} - t_{2p}$ to grow linearly in $p$, in which case $\sum_{p=0}^\infty \ln(1 -
   e^{-K(t_{2p+1} - t_{2p})})$ converges rather than diverging to $-\infty$.

#### Counterexamples and repairs in Lean

- **Counterexamples** (`Papers/arxiv_2311_13238/GeneralHKCounterexamples.lean`):
  - `counterexample_remark_2_3_strict_log`: exhibits $\psi \equiv 1$ on $\mathbb{R}^1 \times
    \mathbb{R}^1$ satisfying all standing hypotheses of Section 2 for which
    $\ln(1 + K/\psi_0) = \ln 2$.
  - `counterexample_remark_2_3_bad_interval_bound`: exhibits a positive bounded continuous kernel
    $\psi$ and an admissible switching sequence satisfying $t_{2n+2} - t_{2n+1} < \frac{\ln 2}{K}$,
    summable repulsive lengths (Eq. (2.8)), $t_{2n+2} - t_{2n+1} \le T$, and
    $t_{2n+1} - t_{2n} > \frac{1}{K}\ln(1 + K/\psi_0)$ for which the series in Eq. (2.13)
    converges to a finite real limit.
- **Repairs** (`Papers/arxiv_2311_13238/Defs.lean`, `Papers/arxiv_2311_13238/GeneralHKPrelim.lean`):
  - `log_two_le_log_one_add_div` proves the unconditional non-strict bound
    $\ln 2 \le \ln(1 + K/\psi_0)$ for $0 < \psi_0 \le K$, `log_two_lt_log_one_add_div` proves the
    strict inequality when $\psi_0 < K$, and `bad_sub_lt_good_sub_of_gt_log` verifies that
    $t_{2p+2} - t_{2p+1} < t_{2q+1} - t_{2q}$ still holds unconditionally via
    $t_{2p+2} - t_{2p+1} < \frac{\ln 2}{K} \le \frac{1}{K}\ln(1 + K/\psi_0) < t_{2q+1} - t_{2q}$.
  - `tendsto_sum_log_one_sub_exp_atBot` proves that Eq. (2.13) diverges to $-\infty$ under the
    intended attractive-interval upper bound $t_{2p+1} - t_{2p} \le T$.

---

### 2. Proposition 3.8 (Eqs. (3.13)–(3.14), `main.tex` lines 320–375, `arXiv:2311.13238v1`)

#### Statement and proof discrepancy

Proposition 3.8 states that if $\sum_{p=0}^\infty (t_{2p+2} - t_{2p+1}) < \infty$ (Eq. (2.12)),
then every solution of Eq. (2.1) satisfies the uniform norm bound
$$\max_{i=1,\dots,N} \|x_i(t)\| \le M^0 := e^{K \sum_{p=0}^\infty (t_{2p+2} - t_{2p+1})} M^0_0 \quad (\text{Eq. } (3.14))$$
and hence the global influence lower bound $\psi(x_i(t), x_j(t)) \ge \psi_0:=
\min_{\|y\|, \|z\| \le M^0} \psi(y, z)$ (Eq. (3.13)). In line 359 of the proof, on a repulsive
interval $(t_{2n+1}, t_{2n+2})$ with $m_{t_{2n+2}} := \min_l \langle x_l(t_{2n+2}), v \rangle$, the
derivation estimates
$$e^{K(t_{2n+2} - t_{2n+1})} \langle x_i(t_{2n+1}), v \rangle + m_{t_{2n+2}}\bigl(1 - e^{K(t_{2n+2} - t_{2n+1})}\bigr) \le e^{K(t_{2n+2} - t_{2n+1})} \langle x_i(t_{2n+1}), v \rangle.$$
Since $1 - e^{K(t_{2n+2} - t_{2n+1})} < 0$, dropping the second term requires $m_{t_{2n+2}} \ge 0$,
which fails on signed opinion configurations (for example $x_1(t_{2n+1}) = 1, x_2(t_{2n+1}) = -1$
with $N = 2$ and $\psi \equiv K$, where $\dot x_1 = 2 K x_1$ gives $x_1(t_{2n+2}) =
e^{2K(t_{2n+2} - t_{2n+1})}$).

#### Counterexample, repair, and preservation of Theorems 2.1 and 4.1

- **Counterexample** (`Papers/arxiv_2311_13238/GeneralHKCounterexamples.lean`):
  - `counterexample_hk_prop_3_8_single_K`: constructs an explicit two-agent trajectory on
    $\mathbb{R}^1$ with a positive bounded continuous radially decreasing kernel $\psi$ satisfying
    every hypothesis of Theorem 2.1 (including Eqs. (2.6), (2.8), and (2.9)) on which both
    $\|x_0(t_2)\| \le M^0$ (Eq. (3.14)) and $\psi(x_0(t_2), x_1(t_2)) \ge \psi_0$ (Eq. (3.13))
    fail simultaneously.
- **Adjusted formulation and downstream impact** (`Papers/arxiv_2311_13238/GeneralHKPrelim.lean`,
  `Papers/arxiv_2311_13238/GeneralHKConsensus.lean`):
  - Replacing $K$ by $2K$ in the radius $M^0_{2K}:= e^{2K \sum_{p=0}^\infty (t_{2p+2} - t_{2p+1})}
    M^0_0$ (`hkRadiusBound (2 * K) t x₀`) restores both the uniform trajectory norm bound
    (`hk_uniform_norm_bound_repaired`) and the global influence lower bound
    (`hk_psi_lower_bound_repaired`, `hk_psi_lower_bound_repaired_of_summable_log`) unconditionally
    for all signed configurations in $\mathbb{R}^d$.
  - Crucially, **both main general-kernel theorems (Theorem 2.1 and Theorem 4.1) hold verbatim
    with the paper's literal single-$K$ constant $\psi_0$**:
    divergence of Eq. (2.9) to $-\infty$ is equivalent for all constants $\psi_1 \in (0, K]$
    (`tendsto_sum_log_hkContractionFactor_iff` in `Defs.lean`, `hk_converges_to_consensus` in
    `GeneralHKConsensus.lean`), and the cycle-supremum hypothesis Eq. (4.1) in Theorem 4.1
    uniformly bounds $1 - e^{-K(t_{2n+1} - t_{2n})} \ge 1 - c > 0$ and $t_{2n+1} - t_{2n} \le
    \frac{1}{K}\ln\frac{1}{1-c}$, yielding exponential consensus under both the literal $\psi_0$
    (`hk_exponential_consensus`, `hk_exponential_consensus_uniform_N`) and the $2K$-radius lower
    bound (`hk_exponential_consensus_repaired_2K`).

---

### 3. Section 6 Cucker–Smale Velocity Equation (Eq. (6.18), `main.tex` line 720, `arXiv:2311.13238v1`)

#### Note

In Section 6, Eq. (6.18) (line 720) writes the second equation of the Cucker–Smale system as
$$\frac{d}{dt} v_i(t) = \sum_{j : j \ne i} \alpha(t) a_{ij}(t) \bigl(x_j(t) - x_i(t)\bigr)$$
with position differences $x_j(t) - x_i(t)$, whereas Cucker–Smale dynamics and every step of
Section 7 (for instance line 910 in the proof of Proposition 7.13) use the velocity-alignment
differences $v_j(t) - v_i(t)$.

#### Counterexample and repair in Lean

- **Counterexample** (`Papers/arxiv_2311_13238/CuckerSmaleCounterexamples.lean`):
  - `counterexample_cs_onoffcs_literal_typo`: under $\tilde\psi \equiv 1$, $N = 2$, $d = 1$, and an
    admissible switching sequence satisfying all hypotheses of Theorem 6.1, exhibits an explicit
    harmonic-oscillator solution of the literal position-difference system `IsLiteralTypoCSSolution`
    whose velocity diameter oscillates periodically and does not converge to $0$.
- **Repair** (`Papers/arxiv_2311_13238/Defs.lean`, `Papers/arxiv_2311_13238/CuckerSmaleFlocking.lean`):
  - `IsCSSolution` formalizes the Cucker–Smale velocity-alignment system with $v_j(t) - v_i(t)$, for
    which Theorem 6.1 (`cs_asymptotic_flocking`) holds in full generality.

---

### 4. Lemma 7.8 (Eqs. (7.8)–(7.9), `main.tex` lines 805–814, `arXiv:2311.13238v1`)

#### Note

Lemma 7.8 states the Section 7 counterpart of Eq. (3.14) for Cucker–Smale velocities:
$$\max_{i=1,\dots,N} \|v_i(t)\| \le \tilde M^0 := e^{\tilde K \sum_{p=0}^\infty (t_{2p+2} - t_{2p+1})} \tilde M^0_0.$$
For the same signed-configuration reason as in Proposition 3.8, repulsive velocity alignment on
$[t_{2n+1}, t_{2n+2}]$ can amplify $\max_i \|v_i\|$ by up to $e^{2\tilde K(t_{2n+2} - t_{2n+1})}$.

#### Counterexample and repair in Lean

- **Counterexample** (`Papers/arxiv_2311_13238/CuckerSmaleCounterexamples.lean`):
  - `counterexample_cs_lemma_7_8_single_K`: constructs a two-agent Cucker–Smale solution
    (`IsCSSolution`) satisfying every hypothesis of Theorem 6.1 for which
    $\max_i \|v_i(t_2)\| > \tilde M^0$.
- **Repair** (`Papers/arxiv_2311_13238/CuckerSmalePrelim.lean`):
  - `cs_uniform_vel_norm_bound_repaired` proves the unconditional bound with exponent $2\tilde K$
    (`hkRadiusBound (2 * influenceSupNorm ψ) t v₀`). Downstream results (Proposition 7.11 and
    Theorem 6.1) depend only on the translation-invariant velocity diameter bound
    `cs_vel_diam_le_distDiamBound` (Eq. (7.12)) and require no modification.

---

### 5. Proposition 7.9 (Eq. (7.10), `main.tex` lines 816–822, `arXiv:2311.13238v1`)

#### Note

Proposition 7.9 states that for all $i, j \in \{1, \dots, N\}$, unit vectors $v \in \mathbb{R}^d$,
and $t_{2n} \le \bar t \le t < t_{2n+1}$,
$$\langle v_i(t) - v_j(t), v \rangle \le e^{-\tilde K(t - \bar t)} \langle v_i(\bar t) - x_j(\bar t), v \rangle + \bigl(1 - e^{-\tilde K(t - \bar t)}\bigr) d_V(t_{2n}),$$
printing $x_j(\bar t)$ in place of $v_j(\bar t)$ on the right-hand side.

#### Counterexample and repair in Lean

- **Counterexample** (`Papers/arxiv_2311_13238/CuckerSmaleCounterexamples.lean`):
  - `counterexample_cs_prop_7_9_literal`: exhibits a stationary two-agent Cucker–Smale solution
    ($v \equiv 0$, nonzero constant positions) satisfying all hypotheses of Theorem 6.1 on which
    the literal right-hand side with $x_j(\bar t)$ is strictly negative while the left-hand side
    is $0$.
- **Repair** (`Papers/arxiv_2311_13238/CuckerSmalePrelim.lean`):
  - `cs_good_vel_inner_sub_decay` proves the velocity-difference inequality with
    $\langle v_i(\bar t) - v_j(\bar t), v \rangle$ (covering the closed interval
    $t_{2n} \le \bar t \le t \le t_{2n+1}$), which directly feeds Proposition 7.13
    (`cs_good_vel_diam_contraction`).

## Source & Attribution

- **Title**: *Hegselmann-Krause and Cucker-Smale type models with attractive-repulsive interaction*
- **Author(s)**: Elisa Continelli, Cristina Pignotti
- **Copyright**: Copyright © 2023 Elisa Continelli, Cristina Pignotti (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.13238 (`arXiv:2311.13238v1`); DOI: https://doi.org/10.4310/CMS.250607103236; *Communications in Mathematical Sciences* (International Press)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint (`arXiv:2311.13238v1`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

Every definition, remark, lemma, proposition, and main theorem in Sections 2–7 of
`arXiv:2311.13238v1` is formalized inside `namespace Papers.arxiv_2311_13238` on standard
Euclidean spaces `EuclideanSpace ℝ (Fin d)` (`Mathlib.Analysis.InnerProductSpace.PiL2`) using
`HasDerivAt`, Bochner/interval integrals (`intervalIntegral`), and Lebesgue integrals (`lintegral`),
together with `TauCeti.Analysis.ODE.Gronwall.Interior`.

All declarations depend solely on **standard Lean axioms** (`propext`, `Classical.choice`,
`Quot.sound`), with zero external megatheorems and zero unproved conjecture hypotheses.

## Headline Results

| Source result (`arXiv:2311.13238v1`) | Lean declaration(s) | Module |
|:--- |:--- |:--- |
| Definition 2.1: consensus | `ConvergesToConsensus` | `Defs.lean` |
| Theorem 2.1: general-kernel HK asymptotic consensus | `hk_converges_to_consensus`, `hk_tendsto_sum_log_contraction_iff` | `GeneralHKConsensus.lean` |
| Theorem 4.1: general-kernel HK exponential consensus | `hk_exponential_consensus`, `hk_exponential_consensus_uniform_N`, `hk_exponential_consensus_repaired_2K` | `GeneralHKConsensus.lean` |
| Theorem 5.1: distance-kernel HK asymptotic consensus | `distHK_converges_to_consensus`, `distHK_tendsto_sum_log_contraction_iff` | `DistanceHK.lean` |
| Theorem 5.2 (Eq. (5.17)): distance-kernel HK exponential consensus | `distHK_exponential_consensus`, `distHK_exponential_consensus_uniform_N` | `DistanceHK.lean` |
| Definition 6.1: unconditional asymptotic flocking | `ExhibitsAsymptoticFlocking` | `Defs.lean` |
| Theorem 6.1: Cucker–Smale unconditional asymptotic flocking | `cs_asymptotic_flocking`, `tendsto_integral_sInf_atTop_iff_lintegral_eq_top` | `CuckerSmaleFlocking.lean` |

Non-degenerate planar three-agent (`N = 3`, `d = 2`) intended-domain witnesses jointly inhabiting
the hypotheses of the main theorems are proved in `hk_main_theorems_nonvacuous`
(`GeneralHKConsensus.lean`, asymmetric non-translation-invariant kernel),
`distHK_main_theorems_nonvacuous` (`DistanceHK.lean`, decaying kernel
$\tilde\psi(r) = (\max(1, |r|))^{-1} \to 0$), and `cs_asymptotic_flocking_nonvacuous`
(`CuckerSmaleFlocking.lean`, heavy-tailed decaying kernel).

## Module Map

- `Papers/arxiv_2311_13238/` — Top-level umbrella module exporting all leaf modules below.
- `Papers/arxiv_2311_13238/Defs.lean` — Switching sequences (`IsSwitchingSeq`, `switchingWeight`),
  influence supremum norm (`influenceSupNorm`), ensemble maximum norm and diameter
  (`ensembleMaxNorm`, `ensembleDiam`), Carathéodory solution predicates and integral
  characterization (`IsHKSolution`, `isHKSolution_iff_integral`, `IsDistHKSolution`, `IsCSSolution`,
  `IsLiteralTypoCSSolution`), consensus and flocking predicates (`ConvergesToConsensus`,
  `ExhibitsAsymptoticFlocking`), model constants (`hkStepMaxNorm`, `badGrowthFactor`,
  `hkRadiusBound`, `hkPsiMin`, `hkContractionFactor`, `distDiamBound`, `distPsiMin`,
  `csRunningMaxDiam`, `csMinPsi`, `csPhi`), and series equivalences for Remarks 2.2, 2.3, and 4.2.
- `Papers/arxiv_2311_13238/IntervalBounds.lean` — Abstract attractive (`IsPosAlignmentOn`) and
  repulsive (`IsNegAlignmentOn`) interval differential-inequality theory on $[a, b]$, time-reversal
  duality (`isPosAlignmentOn_timeReverse_iff`), scalar integrating-factor Grönwall lemmas,
  directional projection bounds, diameter contraction, and repulsive growth bounds shared across
  Sections 3, 5, and 7.
- `Papers/arxiv_2311_13238/GeneralHKPrelim.lean` — Section 3 preliminary estimates for the general
  Hegselmann–Krause model: Lemmas 3.1, 3.2, 3.4, 3.5, 3.7, and 3.12; Remarks 2.3 (interval
  comparison), 3.3, 3.6, and 3.9; repaired $2K$ Proposition 3.8 (`hk_uniform_norm_bound_repaired`,
  `hk_psi_lower_bound_repaired`); and Propositions 3.10 and 3.11 (`hk_good_inner_sub_decay`,
  `hk_good_diam_contraction`).
- `Papers/arxiv_2311_13238/GeneralHKCounterexamples.lean` — Explicit counterexample trajectories
  and switching sequences for the single-$K$ bound in Proposition 3.8
  (`counterexample_hk_prop_3_8_single_K`) and the two auxiliary claims in Remark 2.3
  (`counterexample_remark_2_3_strict_log`, `counterexample_remark_2_3_bad_interval_bound`).
- `Papers/arxiv_2311_13238/GeneralHKConsensus.lean` — Section 2 and Section 4 consensus proofs:
  Theorem 2.1 (`hk_converges_to_consensus`), Remark 4.2 (`hk_tendsto_sum_log_cycle_factor_atBot`),
  Theorem 4.1 (`hk_exponential_consensus`, `hk_exponential_consensus_uniform_N`,
  `hk_exponential_consensus_repaired_2K`), and `hk_main_theorems_nonvacuous`.
- `Papers/arxiv_2311_13238/DistanceHK.lean` — Section 5 distance-dependent Hegselmann–Krause
  specialization: translation-invariant diameter bound (`distHK_diam_le_distDiamBound`), compact
  kernel lower bound (`distHK_psi_ge_distPsiMin`), Theorem 5.1 (`distHK_converges_to_consensus`),
  Theorem 5.2 (`distHK_exponential_consensus`, `distHK_exponential_consensus_uniform_N`), and
  `distHK_main_theorems_nonvacuous`.
- `Papers/arxiv_2311_13238/CuckerSmalePrelim.lean` — Section 7 velocity preliminaries: Lemmas 7.1,
  7.2, 7.4, 7.5, 7.7, repaired $2\tilde K$ Lemma 7.8 (`cs_uniform_vel_norm_bound_repaired`), and
  Lemma 7.10; Remarks 7.3 and 7.6; amended Proposition 7.9 (`cs_good_vel_inner_sub_decay`); and
  Proposition 7.11 (`cs_vel_diam_le_distDiamBound`).
- `Papers/arxiv_2311_13238/CuckerSmaleCounterexamples.lean` — Explicit counterexamples under all
  standing flocking hypotheses for the literal position-difference velocity equation in Eq. (6.18)
  (`counterexample_cs_onoffcs_literal_typo`), the single-$\tilde K$ bound in Lemma 7.8
  (`counterexample_cs_lemma_7_8_single_K`), and the mixed velocity-position inner product in
  Proposition 7.9 (`counterexample_cs_prop_7_9_literal`).
- `Papers/arxiv_2311_13238/CuckerSmaleLyapunov.lean` — Definition 7.1, Remark 7.12, Proposition 7.13
  (`cs_good_vel_diam_contraction`), Remark 7.14 (`cs_integral_csPhi_mem_Ioo`,
  `cs_one_sub_integral_csPhi_mem_Ioo`), and the piecewise-continuous Ha–Liu-type Lyapunov
  functionals $\mathcal{D}(t)$ and $\mathcal{L}(t)$ (`csLyapunovD`, `csLyapunovL`,
  `csLyapunovL_bounded`).
- `Papers/arxiv_2311_13238/CuckerSmaleFlocking.lean` — Improper-integral characterizations for
  Eq. (6.22), Theorem 6.1 (`cs_asymptotic_flocking`, proved directly from the stated hypotheses by
  partitioning long attractive intervals internally), and `cs_asymptotic_flocking_nonvacuous`.

## Formalization & Notation Notes

- **Carathéodory / piecewise-differentiable trajectories**: Because the switching weight
  $\alpha : [0, \infty) \to \{-1, 1\}$ jumps between $+1$ and $-1$ at each switching instant $t_n$,
  trajectories are formalized as continuous curves on $[0, \infty)$ satisfying `HasDerivAt` on each
  open switching interval $(t_n, t_{n+1})$ (`IsHKSolution`, `IsDistHKSolution`, `IsCSSolution`),
  which is proved equivalent to the global integral equation
  $x_i(t) = x_i(0) + \int_0^t F_i(s)\,ds$ for all $t \ge 0$ (`isHKSolution_iff_integral`).
- **Compiled numbering and minor typographical conventions**: In `main.tex`, `defn` uses an
  independent section counter from `thm`/`lem`/`prop`/`oss` (so Theorem 2.1 follows Definition 2.1,
  Theorem 6.1 follows Definition 6.1, and Remark 7.12 follows Definition 7.1), and
  `\setcounter{equation}{0}` is omitted in Sections 5 and 6. Harmless typographical slips resolved
  directly from surrounding equations include `M^0` for `\tilde M^0` in Eq. (5.11) (line 672),
  dummy index $n$ for $p$ inside $\sum_{p=0}^\infty$ in Eq. (5.12) and Eq. (7.13) (lines 676 and
  837), and $\tilde\psi: \mathbb{R}^d \times \mathbb{R}^d \to \mathbb{R}$ for
  $\tilde\psi : \mathbb{R} \to \mathbb{R}$ in line 749.
- **Formalization notes and repairs**: See `## Formalization Notes` for details on the five
  statement/proof discrepancies accompanied by formal counterexamples and repairs (Remark 2.3,
  Proposition 3.8, Eq. (6.18), Lemma 7.8, and Proposition 7.9).
