# Synchronization of Morris–Lecar Mathematical Models of Neural Activity (`arXiv:2311.06955v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of A. V. Rybalko, D. M. Semenov, and A. L. Fradkov, *Synchronization of Morris-Lecar mathematical models of neural activity* (*Синхронизация математических моделей нейронной активности Моррис-Лекара*), `arXiv:2311.06955v1`.

## Formalization Notes

Factual record of statement discrepancies identified in A. V. Rybalko, D. M. Semenov, and A. L. Fradkov, *Synchronization of Morris-Lecar mathematical models of neural activity* (`arXiv:2311.06955v1`), together with compiling Lean 4 counterexamples on physical Morris–Lecar trajectories satisfying all standing assumptions of the paper and sharp amended statements.

---

### 1. Eventual Sign of the Goal Derivative $\dot{Q}(e(t))$ (Section *Построение алгоритма синхронизации*, eq. (4)–(6), `arXiv:2311.06955v1`)

* **Source location**: Section *Построение алгоритма синхронизации*, paragraph following eq. (5) (`arXiv:2311.06955v1`).
* **Note**: In motivating the quadratic goal function $Q(e(t)) = \frac{1}{2}(e_V^2 + e_N^2)$, the text states that $Q(e(t))$ serves directly as a Lyapunov function for the error system eq. (4) whose time derivative $\dot{Q}(e(t))$ along the system is nonpositive starting from some finite time $T$ whenever $Q(e(t)) \to 0$ as $t \to +\infty$ (*«производная данной функции Ляпунова в силу системы (4) будет неположительной, начиная с некоторого момента времени, как раз когда $Q(e(t)) \to 0$ при $t \to \infty$, то есть убывает»*).
  In Fradkov's speed-gradient theory (cited in refs. [4, 5]), nonpositivity of the derivative holds for the **augmented speed-gradient Lyapunov storage functional**
  $$V(e, \sigma) = Q(e) + \frac{(\sigma - \sigma_*)^2}{2\gamma}$$
  (once $\sigma_* > 0$ is chosen above the virtual high-gain threshold), rather than for $Q(e(t))$ itself. Because the potassium gating variable $N$ is unactuated and the coupled Morris–Lecar Jacobian has strongly non-symmetric off-diagonal terms ($-g_K(V - V_K)/C$ vs. $\lambda n'(V)/\tau(V)$), trajectories synchronizing toward an exponentially stable spiral equilibrium with moderate asymptotic coupling $\sigma_\infty < \sigma_*$ satisfy $Q(e(t)) \to 0$ while crossing open sectors on which $\dot{Q}(e(t)) > 0$ at arbitrarily large times $t$.
* **Compiling Lean counterexample**:
  * [`Papers.arxiv_2311_06955.spiralMorrisLecarParams`](Papers/arxiv_2311_06955/Synchronization.lean) (proved biophysically admissible in [`Papers.arxiv_2311_06955.spiralMorrisLecarParams_isPhysical`](Papers/arxiv_2311_06955/Synchronization.lean)) and [`Papers.arxiv_2311_06955.exists_physical_adaptiveSyncSol_lyapunov_deriv_pos_frequently`](Papers/arxiv_2311_06955/Synchronization.lean) in [`Synchronization.lean`](Papers/arxiv_2311_06955/Synchronization.lean): constructs a global trajectory `(V₁, N₁, V₂, N₂, σ)` of the 5D adaptive closed-loop system eq. (9) on $[0, \infty)$ with gain $\gamma = 1 > 0$, positive initial coupling $\sigma(0) = 1 > 0$, uniform state bounds $|V_1(t)|, |V_2(t)|, |N_1(t)|, |N_2(t)| \le M$ for all $t \ge 0$, and asymptotic synchronization $Q(e(t)) \to 0$ as $t \to +\infty$, for which
    $$\forall T \in \mathbb{R},\; \exists t \ge T,\; \dot{Q}(e(t)) = \omega(e(t), \sigma(t), t) > 0,$$
    so $Q(e(t))$ is neither eventually antitone nor eventually nonpositively differentiated on $[T, \infty)$ for any $T \in \mathbb{R}$.
  * Complementarily, [`ODE.exists_adaptive_coupled_planar_destabilizing_init_witness`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/ODE/SpeedGradient.lean) shows that for negative initial coupling $\sigma(0) = -1 < 0$ (as in eq. (11)), $\dot{Q}(e(0)) > 0$ initially even while the augmented storage functional $V$ is antitone on $[0, \infty)$.
* **Sharp amended statements**:
  * [`ODE.antitoneOn_speedGradientLyapunov`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/ODE/SpeedGradient.lean) and [`ODE.tendsto_zero_of_speedGradient_dissipation`](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/Analysis/ODE/SpeedGradient.lean): the augmented storage functional $t \mapsto Q(t) + (\sigma(t) - \sigma_*)^2 / (2\gamma)$ is antitone on $[t_0, \infty)$ and yields $Q(t) \in L^1([t_0, \infty))$ and $Q(t) \to 0$ by Barbalat's lemma.
  * [`Papers.arxiv_2311_06955.MorrisLecarParams.tendsto_sync_of_isAdaptiveSyncSolOn_bounded`](Papers/arxiv_2311_06955/Synchronization.lean) and [`Papers.arxiv_2311_06955.MorrisLecarParams.tendsto_sync_of_isAdaptiveSyncSolOn`](Papers/arxiv_2311_06955/MainTheorems.lean): under `IsPhysical` and $\gamma > 0$, every global solution of eq. (9) satisfies $V_1(t) - V_2(t) \to 0$, $N_1(t) - N_2(t) \to 0$, and $Q(e(t)) \to 0$ as $t \to +\infty$, with $\sigma(t)$ converging monotonically to a finite limit $\sigma_\infty$.

---

### 2. Finite-Time vs. Asymptotic Achievement of Synchronization (Section *Результаты компьютерного моделирования*, `arXiv:2311.06955v1`)

* **Source location**: Section *Результаты компьютерного моделирования*, paragraph following Figures 5–6 (`arXiv:2311.06955v1`).
* **Note**: Commenting on the numerical simulation of eq. (9) under eq. (11), the concluding paragraph of Section *Результаты компьютерного моделирования* states that the control goal is achieved in finite time, synchronizing the neurons in the sense defined earlier (*«достигается цель управления за конечное время, иными словами, поведение нейронов очень быстро синхронизируется в опредлённом выше смысле»*).
  Because the Morris–Lecar vector field (`singleField` and `adaptiveField`) is $C^\infty$-smooth and hence locally Lipschitz, backward uniqueness for bidirectionally diffusively coupled ODEs implies that if $(V_1(T), N_1(T)) = (V_2(T), N_2(T))$ at any finite time $T \ge 0$, then $(V_1(t), N_1(t)) = (V_2(t), N_2(t))$ for all $t \in [0, T]$, forcing $(V_1(0), N_1(0)) = (V_2(0), N_2(0))$. From any distinct initial conditions—including eq. (11), where $(V_{10}, N_{10}) = (-35, 0.9) \ne (10, 3) = (V_{20}, N_{20})$—exact equality $(V_1(t), N_1(t)) = (V_2(t), N_2(t))$ (and $Q(e(t)) = 0$) is never reached at any finite $t \ge 0$; only practical ($\varepsilon$-neighborhood) convergence occurs in finite time, while exact coordinate synchronization holds asymptotically as $t \to +\infty$ as formulated in eqs. (4)–(5).
* **Compiling Lean counterexamples**:
  * [`Papers.arxiv_2311_06955.MorrisLecarParams.ne_of_isAdaptiveSyncSolOn_of_ne`](Papers/arxiv_2311_06955/Synchronization.lean) and [`Papers.arxiv_2311_06955.MorrisLecarParams.not_eventually_eq_of_isAdaptiveSyncSolOn_of_ne`](Papers/arxiv_2311_06955/Synchronization.lean): for every `p : MorrisLecarParams`, $\gamma \in \mathbb{R}$, and global trajectory on $[0, \infty)$ with $(V_1(0), N_1(0)) \ne (V_2(0), N_2(0))$, one has $(V_1(t), N_1(t)) \ne (V_2(t), N_2(t))$ and $Q(e(t)) > 0$ for all $t \ge 0$.
  * [`Papers.arxiv_2311_06955.benchmark_init2_never_exact_sync`](Papers/arxiv_2311_06955/Synchronization.lean): proves specifically for the paper's benchmark configuration eq. (11) (`benchmarkMorrisLecarParams`, `init2AdaptiveState`, `init2Gamma`) that $(V_1(t), N_1(t)) \ne (V_2(t), N_2(t))$ and $Q(e(t)) > 0$ at every finite time $t \ge 0$.
* **Sharp amended statements**:
  * [`Papers.arxiv_2311_06955.existsUnique_benchmark_init2_full_dynamics`](Papers/arxiv_2311_06955/MainTheorems.lean) and [`Papers.arxiv_2311_06955.MorrisLecarParams.existsUnique_adaptiveSyncSol_and_tendsto_sync`](Papers/arxiv_2311_06955/MainTheorems.lean): establish unique global existence on $[0, \infty)$, asymptotic coordinate synchronization $\lim_{t \to +\infty} (V_1(t) - V_2(t)) = 0$ and $\lim_{t \to +\infty} (N_1(t) - N_2(t)) = 0$ (whereby for every tolerance $\varepsilon > 0$ there exists a finite time $T_\varepsilon \ge 0$ with $Q(e(t)) < \varepsilon$ for all $t \ge T_\varepsilon$), together with strict non-coincidence $(V_1(t), N_1(t)) \ne (V_2(t), N_2(t))$ at all finite times $t \ge 0$ whenever $(V_1(0), N_1(0)) \ne (V_2(0), N_2(0))$.

## Source & Attribution

* **Title**: Synchronization of Morris-Lecar mathematical models of neural activity (*Синхронизация математических моделей нейронной активности Моррис-Лекара*)
* **Authors**: A. V. Rybalko (А. В. Рыбалко), D. M. Semenov (Д. М. Семёнов), and A. L. Fradkov (А. Л. Фрадков) — Theoretical Cybernetics Department, Saint Petersburg State University, and Institute for Problems in Mechanical Engineering, Russian Academy of Sciences
* **Copyright**: Copyright © 2023 A. V. Rybalko, D. M. Semenov, A. L. Fradkov (retained under the Creative Commons Attribution 4.0 International license)
* **Source**: https://arxiv.org/abs/2311.06955 (`arXiv:2311.06955v1`, `math.OC`, submitted 2023-11-12)
* **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — https://creativecommons.org/licenses/by/4.0/ (legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
* **Disclaimer of Warranties**: The original preprint is provided "as-is" and without warranties of any kind, as set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
* **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2311_06955/` and `Papers/arxiv-2311.06955/*.lean`) together with `README.md` constitute an AI-generated formalization adapted from `arXiv:2311.06955v1`, translating the paper's differential equations, speed-gradient control synthesis, synchronization claims, and benchmark configurations into machine-checked definitions and proofs. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, differential equations, speed-gradient adaptation laws, well-posedness and absorbing-bound theorems, asymptotic synchronization results, and benchmark instantiations are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s, zero imported `megatheorem`s, and zero open-conjecture hypotheses.

Whereas the paper illustrates closed-loop convergence numerically via MATLAB trajectory plots (Figures 1–6), this formalization proves global forward existence and uniqueness on $[0, \infty)$, gating-slab invariance, uniform and absorbing bounds, and asymptotic synchronization analytically for all biophysically admissible parameters and initial conditions, and records the two statement-level discrepancies in [Formalization Notes](#formalization-notes).

## Section-to-Module Mapping

| Module | Compiled paper scope | Principal Lean declarations (`Papers.arxiv_2311_06955.*`) |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2311_06955/Defs.lean) | Single-neuron Morris–Lecar ODE (eq. (1)), synchronization definitions (Section *Построение алгоритма синхронизации*, eq. (5)), coupled pair & error system (eqs. (2)–(4)), speed-gradient synthesis & 5D closed-loop system (eqs. (6)–(9)), benchmark sets (eqs. (10)–(11)) | `MorrisLecarParams`, `MorrisLecarParams.IsPhysical`, `mInf`, `nInf`, `tauN`, `voltageRate`, `gateRate`, `singleField`, `IsSingleNeuronSolOn`, `IsShiftSynchronized`, `IsCoordShiftSynchronized`, `IsAsymptoticallyCoordSynchronized`, `IsCoupledSolOn`, `hasDerivWithinAt_error_of_isCoupledSolOn`, `morrisLecarGoal`, `morrisLecarOmega`, `hasDerivWithinAt_morrisLecarGoal_of_isCoupledSolOn`, `hasDerivAt_morrisLecarOmega_sigma`, `morrisLecarSigmaRate`, `adaptiveField`, `IsAdaptiveSyncSolOn`, `benchmarkMorrisLecarParams`, `init1SingleState`, `init2AdaptiveState`, `init2Gamma` |
| [`WellPosedness.lean`](Papers/arxiv_2311_06955/WellPosedness.lean) | Gating-variable invariance on $[0, 1]$ and $(0, 1)$, global forward existence & uniqueness for eq. (1) and eq. (9), unconditional discharge of eventual state boundedness (Section *Построение алгоритма синхронизации*), benchmark well-posedness (eqs. (10)–(11)) | `MorrisLecarParams.existsUnique_singleNeuronSol`, `MorrisLecarParams.singleNeuronSol_absorbing`, `MorrisLecarParams.existsUnique_adaptiveSyncSol`, `MorrisLecarParams.adaptiveSyncSol_bounded`, `MorrisLecarParams.adaptiveSyncSol_eventually_bounded`, `existsUnique_benchmark_singleNeuronSol`, `existsUnique_benchmark_adaptiveSyncSol` |
| [`Synchronization.lean`](Papers/arxiv_2311_06955/Synchronization.lean) | Error Lipschitz and potassium-damping bounds (eq. (4)), Fradkov speed-gradient Lyapunov & Barbalat synchronization proof (eqs. (5)–(9)), backward Grönwall exclusion of finite-time exact synchronization (Section *Построение алгоритма синхронизации* & Section *Результаты компьютерного моделирования*), spiral counterexample witness | `MorrisLecarParams.abs_voltageDiff_le`, `MorrisLecarParams.abs_gateDiff_le`, `MorrisLecarParams.gateDiff_mul_sub_le`, `MorrisLecarParams.tendsto_sync_of_isAdaptiveSyncSolOn_bounded`, `MorrisLecarParams.eq_of_isAdaptiveSyncSolOn_eq_at`, `MorrisLecarParams.ne_of_isAdaptiveSyncSolOn_of_ne`, `benchmark_init2_never_exact_sync`, `spiralMorrisLecarParams`, `exists_physical_adaptiveSyncSol_lyapunov_deriv_pos_frequently` |
| [`MainTheorems.lean`](Papers/arxiv_2311_06955/MainTheorems.lean) | Unconditional end-to-end well-posedness and asymptotic synchronization for eq. (9) and benchmark eq. (11) | `MorrisLecarParams.tendsto_sync_of_isAdaptiveSyncSolOn`, `MorrisLecarParams.existsUnique_adaptiveSyncSol_and_tendsto_sync`, `existsUnique_benchmark_init2_full_dynamics` |

Reusable continuous-time Fradkov speed-gradient dissipation, partial-state coupled planar synchronization, and backward uniqueness infrastructure is developed in `PaperLib.Analysis.ODE.SpeedGradient` (`ODE.speedGradientLyapunov`, `ODE.tendsto_zero_of_speedGradient_dissipation`, `ODE.tendsto_zero_of_adaptive_coupled_planar`, `ODE.ne_of_coupled_locallyLipschitz_of_ne_Ici`).

## Verification

```bash
lake build --no-ansi -q PaperLib.Analysis.ODE.SpeedGradient 'Papers.arxiv_2311_06955'
lake exe runLinter --no-build PaperLib.Analysis.ODE.SpeedGradient 'Papers.arxiv_2311_06955'
lake exe axioms --module 'Papers.arxiv_2311_06955'
```
