# Second Order Error Bounds for POD-ROM Methods Based on First Order Divided Differences (`arXiv:2306.03550v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete, `sorry`-free Lean 4 formalization proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) of Bosco García-Archilla, Volker John, and Julia Novo, *"Second order error bounds for POD-ROM methods based on first order divided differences"*, `arXiv:2306.03550v1` (`arXiv:2306.03550v1`, `temporal_POD_arxiv.tex`).

## Overview

The paper analyzes Proper Orthogonal Decomposition Reduced-Order Models (POD-ROM) for the semi-discrete finite element Galerkin approximation $u_h : [0, T] \to X_h^l$ of the parabolic heat equation on a bounded domain $\Omega \subset \mathbb{R}^d$, where the POD basis is constructed exclusively from first-order backward divided differences
$$y_h^0 = \sqrt{N}\,w_0, \qquad y_h^j = \tau \frac{u_h(t^j) - u_h(t^{j-1})}{\Delta t} \quad (j = 1, \dots, M, \; N = M + 1),$$
supplemented either by the initial snapshot $w_0 = u_h(t^0)$ ($\tilde{C} = 1$) or by the snapshot mean $w_0 = \overline{u}_h = \frac{1}{M+1}\sum_{j=0}^M u_h(t^j)$ ($\tilde{C} = 4$), and integrated in time with the two-step Backward Differentiation Formula ($\mathrm{BDF}2$, initialized with $\mathrm{BDF}1$ at $n = 1$). Both POD projection inner products $X = L^2(\Omega)$ and $X = H_0^1(\Omega)$ are formalized, yielding pointwise-in-time $O(\Delta t^2)$ error bounds in $L^2(\Omega)$ for $\Delta t \le T / 4$.

## Module Structure

All declarations live inside `namespace Papers.arxiv_2306_03550`:

- `Papers/arxiv_2306_03550/`: root barrel module re-exporting all formalization submodules.
- `Papers/arxiv_2306_03550/DifferenceOperators.lean`:
  - First- and second-order backward divided differences (`backwardDiff1`, `backwardDiff2`, `bdfStepDiff`), snapshot mean (`snapshotMean`), initial snapshot choices (`InitialSnapshotOption`, `initialSnapshot`, `tildeC`).
  - **Lemma 1**: `norm_sq_le_init_add_sum_backwardDiff1`, `norm_sq_le_mean_add_sum_backwardDiff1`, `norm_sq_le_initialSnapshot_add_sum_backwardDiff1`.
  - **Lemma 4**: `norm_deriv_sub_backwardDiff1_le`, `norm_deriv_sub_backwardDiff2_le`.
  - Discrete Gronwall inequality (Heywood–Rannacher Lemma 5.1) for $\Delta t \le T / 4$: `discrete_gronwall_le_exp`.
- `Papers/arxiv_2306_03550/PodSobolev.lean`:
  - Canonical $L^2(\Omega)$ value and gradient linear maps (`sobolevValueLM`, `sobolevGradLM`) on `TauCeti.W1p0 volume Omega 2`, bilinear forms (`l2Inner`, `l2Norm`, `h10Inner`, `gradNorm`), and the Poincaré inequality (, `IsPoincareConst`, `isPoincareConst_sobolev_of_subset_ball`).
- `Papers/arxiv_2306_03550/PodProjection.lean`:
  - Ambient POD inner products (`PodInnerSpace`, `podInner`, `podNorm`, `cSpace`), difference-quotient snapshot ensemble (`diffQuotSnapshots`), Sirovich correlation matrix (`podCorrelationMatrix`, `IsPodEigenSystem`, `exists_isPodEigenSystem`), POD modes and $X$-orthogonal projection (`podMode`, `podBasis`, `podSubspace`, `podProj`).
  - Exact POD snapshot projection residual identity: `pod_projection_residual_sum_eq`.
  - **Lemma 2**: `max_l2Norm_sub_podProj_sq_le`.
- `Papers/arxiv_2306_03550/PodStiffness.lean`:
  - POD stiffness matrix (`podStiffnessMatrix`), Kunisch–Volkwein inverse inequality (, `gradNorm_linearComb_le_sqrt_opNorm_stiffness`, `gradNorm_le_sqrt_opNorm_stiffness`), and **Lemma 5** (, `nu_sum_dt_gradNorm_eta_sq_le`).
- `Papers/arxiv_2306_03550/StabilityLemma.lean`:
  - Semi-discrete Galerkin FOM (`IsGalerkinFOM`), spatial convergence assumption (, `HasGalerkinErrorBound`), POD-ROM $\mathrm{BDF}2$ scheme (`IsPodRomBdf2`), Dahlquist $G$-stability energy identity (`bdf2_inner_self_ge`), and **Lemma 3** (, , `pod_bdf2_stability_estimate`).
- `Papers/arxiv_2306_03550/ErrorBounds.lean`:
  - Discrete POD-ROM error equations ( in `l2_error_equation` and  in `h10_error_equation`).
  - **Theorem 1**: `l2_pod_bdf2_error_bound` and `l2_pod_bdf2_error_bound_sobolev` (exact constants matching the paper).
  - **Theorem 2**: `h10_pod_bdf2_error_bound_sharp` and `h10_pod_bdf2_error_bound_sobolev` (exact unconditional bound produced by the paper's proof), plus `h10_pod_bdf2_error_bound` (exact printed constant $C_1$ in the regime where $3 C_1 (T/\tau)^2$ dominates and $T \le 1$).
- `Papers/arxiv_2306_03550/WitnessAndErrata.lean`:
  - Concrete non-degenerate intended-domain witness (`exists_nondegenerate_sobolev_pod_rom_witness`) on $\Omega = B(0, 1) \subset \mathbb{R}^2$ (`TauCeti.W1p0 volume unitBall2D 2`), plus formal counterexamples (`theorem2_printed_coeff_lt_proved_at_tau_eq_T`, `theorem2_printed_coeff_lt_proved_at_tau_gt_T`) documenting the constant discrepancies in Theorem 2 (see `## Formalization Notes`).

## Formalization Notes

The notes below record minor typographical and arithmetic discrepancies identified in `temporal_POD_arxiv.tex` (`arXiv:2306.03550v1`, Bosco García-Archilla, Volker John, and Julia Novo, *"Second order error bounds for POD-ROM methods based on first order divided differences"*) during formalization.

### 1. Constant Discrepancies in Theorem 2

In `temporal_POD_arxiv.tex` lines 648–655, Theorem 2 states for $X = H_0^1(\Omega)$ and $\Delta t \le T / 4$:
$$\max_{1 \le n \le M} \|u_r^n - u^n\|_0^2 \le 60 e^4 \left(\|e_r^0\|_0^2 + (\Delta t)^4 \max_{0 \le s \le \Delta t}\|\partial_{tt} u_h(s)\|_0^2 + 2(\Delta t)^4 \int_0^T \|\partial_{ttt} u_h(t)\|_0^2 \, dt\right) + 3 C_1 C_p^2 \left(\frac{T}{\tau}\right)^2 \sum_{k=r+1}^d \lambda_k + 3 C^2(u) h^{2(l+1)},$$
with $C_1 = 4 e^4 (10 + \Delta t / T) + 2 + 4 \tilde{C}$. Two small arithmetic slips occur when assembling this constant from the steps in the proof:

1. **Omitted factor of $28$ on $\Delta t / T$ (`temporal_POD_arxiv.tex` lines 670 and 706)**:
   - Line 645 (`\eqref{eq:H100}`) multiplies $(\Delta t)^2 \|\tau_1^1\|_0^2$ by $28 e^4$, and line 670 bounds the POD remainder of $(\Delta t)^2 \|\tau_1^1\|_0^2$ by $\frac{4T}{\tau^2} C_p^2 \Delta t \sum_{k=r+1}^d \lambda_k = 4 \frac{\Delta t}{T} C_p^2 \frac{T^2}{\tau^2} \sum_{k=r+1}^d \lambda_k$.
   - Multiplying by $28$ yields $112 \frac{\Delta t}{T} C_p^2 \frac{T^2}{\tau^2} \sum_{k=r+1}^d \lambda_k$, whereas line 706 writes $4 (10 + \frac{\Delta t}{T}) C_p^2 \frac{T^2}{\tau^2} \sum_{k=r+1}^d \lambda_k$ (omitting the factor of $28$ on $\Delta t / T$; meanwhile in lines 683–692, applying $(x+y)^2 \le 2x^2 + 2y^2$ to $2\|(I-P^r)D^2 u_h^n\|_0^2$ gives $9\|(I-P^r)D^1 u_h^n\|_0^2 + \|(I-P^r)D^1 u_h^{n-1}\|_0^2$, whose sum with $2 T \sum \Delta t$ yields $40 C_p^2 (T/\tau)^2 \sum \lambda_k$, matching the $40$ in line 706).
   - **Formal verification**: `Papers.arxiv_2306_03550.theorem2_printed_coeff_lt_proved_at_tau_eq_T` (`Papers/arxiv_2306_03550/WitnessAndErrata.lean`) proves that even at $\tau = T$ (where $(T/\tau)^2 = 1$), the printed coefficient $3 C_1 (T/\tau)^2$ is strictly smaller than the proved coefficient $(120 e^4 + 336 e^4 (\Delta t / T) + 12 \tilde{C}) + 6$ by $324 e^4 (\Delta t / T) > 0$.

2. **Factoring $(T/\tau)^2$ outside the constant term $2$ of Lemma 2 (`temporal_POD_arxiv.tex` lines 386 and 650–654)**:
   - In Lemma 2 (`\eqref{max_dif}`), $3 \|\eta_h^n\|_0^2 \le 3 (2 + 4 \tilde{C} \frac{T^2}{\tau^2}) C_p^2 \sum_{k=r+1}^d \lambda_k = (6 + 12 \tilde{C} (T/\tau)^2) C_p^2 \sum_{k=r+1}^d \lambda_k$.
   - Factoring $(T/\tau)^2$ outside $C_1$ in `\eqref{cota_u2_l2}` replaces $6$ by $6 (T/\tau)^2$, which is valid when $\tau \le T$ ($6 \le 6 (T/\tau)^2$) but underestimates the constant term when $\tau > T$.
   - **Formal verification**: `Papers.arxiv_2306_03550.theorem2_printed_coeff_lt_proved_at_tau_gt_T` (`Papers/arxiv_2306_03550/WitnessAndErrata.lean`) proves that for $\tau = 2 T$, $\Delta t = T / 4$, and $w_0 = u_h^0$ ($\tilde{C} = 1$), the printed coefficient $\frac{123}{4} e^4 + \frac{9}{2}$ underestimates the proved coefficient $51 e^4 + 9$ by $\frac{81}{4} e^4 + \frac{9}{2} > 0$.

3. **Omitted factor of $T$ on the $\partial_{ttt} u_h$ integral (`temporal_POD_arxiv.tex` lines 653, 689, and 706)**:
   - Integrating the BDF2 truncation bound (`\eqref{trun_BDF2}`) over $j = 2, \dots, n$ with the $2 T \sum_{j=2}^n \Delta t$ weight from Lemma 3 (`\eqref{eq:cgen2}`, line 689) yields $2 T \sum_{j=2}^n \Delta t \cdot 10 (\Delta t)^3 \int_{t_{j-2}}^{t_j} \|\partial_{ttt} u_h(t)\|_0^2 \, dt \le 40 T (\Delta t)^4 \int_0^T \|\partial_{ttt} u_h(t)\|_0^2 \, dt$, carrying a factor of $T$ just as in Theorem 1 (`\eqref{cota_u2_l2_d2}`).
   - When collecting terms in line 706 and stating `\eqref{cota_u2_l2}` (line 653), the factor $T$ is omitted, yielding $60 e^4 (\dots + 2 (\Delta t)^4 \int_0^T \|\partial_{ttt} u_h(t)\|_0^2 \, dt)$ (which holds as printed when $T \le 1$).

4. **Resolution in the formalization**:
   - `Papers.arxiv_2306_03550.h10_pod_bdf2_error_bound_sharp` and `Papers.arxiv_2306_03550.h10_pod_bdf2_error_bound_sobolev` (`Papers/arxiv_2306_03550/ErrorBounds.lean`) establish the exact unconditional bound produced by the proof, retaining $2 T (\Delta t)^4 \int_0^T \|\partial_{ttt} u_h(t)\|_0^2 \, dt$ and replacing $3 C_1 (T/\tau)^2$ with $(120 e^4 + 336 e^4 (\Delta t / T) + 12 \tilde{C})(T/\tau)^2 + 6$.
   - `Papers.arxiv_2306_03550.h10_pod_bdf2_error_bound` establishes the exact printed formula `\eqref{cota_u2_l2}` with $C_1 = 4 e^4 (10 + \Delta t / T) + 2 + 4 \tilde{C}$ under the explicit parameter regime $324 e^4 (\Delta t / T)(T/\tau)^2 + 6 \le 6 (T/\tau)^2$ and $T \le 1$.

### 2. Inner-Product Subscript in the POD Stiffness Matrix (`temporal_POD_arxiv.tex` line 223)

- Line 223 defines the POD stiffness matrix entries as $s_{i,j} = (\nabla \varphi_i, \nabla \varphi_j)_X$, whereas the Kunisch–Volkwein inverse inequality `\eqref{inv_POD}` (line 226, citing `\cite[Lemma~2]{Ku-Vol}`) is stated for $X = L^2(\Omega)$ and uses the $L^2(\Omega)$ gradient inner product $(\nabla \varphi_i, \nabla \varphi_j)_0$.
- `Papers.arxiv_2306_03550.podStiffnessMatrix` (`Papers/arxiv_2306_03550/PodStiffness.lean`) defines $S_{i,j} = (\nabla \varphi_i, \nabla \varphi_j)_0$ (`h10Inner gradMap (φ i) (φ j)`), matching `\eqref{inv_POD}` and Lemma 5 (`\eqref{eta_u2}`).

### 3. Summation Index and Step-Size Factor in Lemma 3 (`temporal_POD_arxiv.tex` lines 419–420)

- In the statement of Lemma 3 (`\eqref{eq:cgen2}`), the right-hand side is printed with $2 \Delta t T \sum_{j=2}^N \|\tau_1^n\|_0^2$ and $2 \nu \Delta t \sum_{j=2}^N \|\nabla \tau_2^n\|_0^2$ (using dummy index $n$ instead of $j$ and placing $\Delta t$ outside the sum without an explicit index on the summand), whereas lines 469 and 471 in the proof write $2 T \sum_{j=2}^n \Delta t \|\tau_1^j\|_0^2$ and $2 \nu \sum_{j=1}^n \Delta t \|\nabla \tau_2^j\|_0^2$.
- `Papers.arxiv_2306_03550.pod_bdf2_stability_estimate` (`Papers/arxiv_2306_03550/StabilityLemma.lean`) states the exact proved bound with $\sum_{j=2}^n \Delta t \|\tau_1^j\|_0^2$ and $\sum_{j=2}^n \Delta t \|\nabla \tau_2^j\|_0^2$.

## Source & Attribution

- **Source paper**: Bosco García-Archilla, Volker John, and Julia Novo, *"Second order error bounds for POD-ROM methods based on first order divided differences"*, `arXiv:2306.03550v1` (`arXiv:2306.03550v1`), <https://arxiv.org/abs/2306.03550>.
- **Original copyright & license**: Copyright (c) 2023 Bosco García-Archilla, Volker John, and Julia Novo, licensed under the Creative Commons Attribution 4.0 International License (CC BY 4.0), <https://creativecommons.org/licenses/by/4.0/> (legal code: <https://creativecommons.org/licenses/by/4.0/legalcode>), provided without warranties.
- **Modifications**: Mathematical definitions, lemmas, theorems, and proofs from `temporal_POD_arxiv.tex` were translated and formalized in Lean 4; no endorsement by the original authors is implied.
