# Formalization of `arXiv:2312.08310v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Quantum simulation of highly-oscillatory many-body Hamiltonians for near-term devices* by Guannan Chen, Mohammadali Foroozandeh, Chris Budd, and Pranav Singh (`arXiv:2312.08310v1`).

## Formalization Notes

All references below are to the compiled TeX source of `arXiv:2312.08310v1` (*Quantum simulation of highly-oscillatory many-body Hamiltonians for near-term devices*, Guannan Chen, Mohammadali Foroozandeh, Chris Budd, and Pranav Singh). Each discrepancy is verified by a compiling Lean counterexample on genuine multi-qubit Pauli carriers satisfying all standing and local assumptions of the preprint, paired with the corresponding sharp amended statement.

---

### 1. Lower product index in Theorem 5 / Eq. (81) (`n = 1` vs. `n = 0`)

- **Source location (`arXiv:2312.08310v1`)**: Section 4.1, Theorem 5, Eq. (81) (`4_trotterized_circuit.tex`, line 146).
- **Note**: The global error bound in Theorem 5 (Eq. (81)) is printed with the ordered product starting at $n = 1$,
  $$\left\| U(T, 0) - \prod_{n=1}^{N-1} \widetilde{\Upsilon}(t_n) \right\| \le c T \bigl[\rho^4 + M \gamma \rho (M \gamma + \rho^2) + \gamma \rho^3\bigr] h^4 \qquad (h \to 0,\; N h = T),$$
  omitting the initial time step $[0, h]$ (contrast Section 2.2, including Eq. (25), where the ordered product starts at $n = 0$). Dropping the $n = 0$ factor leaves an $O(h)$ error even for a constant single-spin Hamiltonian, violating any $O(h^4)$ bound as $h \to 0$.
- **Lean counterexample**: `Papers.arxiv_2312_08310.erratum1_thm5_lower_index_refutation` in [`Errata.lean`](Papers/arxiv_2312_08310/Errata.lean). On the $M = 1$ constant Hamiltonian $\mathcal{H}(t) \equiv X_1$ with $C_{\mathrm{in}} = 0$ (strictly pairwise, symmetric, isotropic, smooth; $T = 1$, $\rho = 1$, $\gamma = 0$), the $n = 1$ product differs from $U(1, 0) = e^{-i X_1}$ by $\|e^{-i h X_1} - I\| \ge h / 2$ for $N \ge 2$, exceeding $c h^4$ for arbitrarily small $h = 1/N$ and any constant $c \in \mathbb{R}$.
- **Formalized statement**: `global_error_bound_universal`, `global_error_bound_fixed_hamiltonian`, and `global_error_bound_isotropic` in [`TrotterCircuit.lean`](Papers/arxiv_2312_08310/TrotterCircuit.lean), using the full $N$-step left-ordered product over $n = 0, \dots, N - 1$.

---

### 2. Norm-scaling exponent in splitting error bounds: Eq. (48) and Theorem 5 / Eq. (81) (`k` vs. `k + 1` and `ρ⁴` vs. `ρ⁵`)

- **Source location (`arXiv:2312.08310v1`)**: Section 3.1, Eq. (48) (`3_approx_matrix_exp.tex`, line 70), and Section 4.1, Theorem 5 / Eq. (81) and its proof (`4_trotterized_circuit.tex`, lines 146 and 155).
- **Note**: Eq. (48) writes the single-step error of a $k$th-order splitting $\mathcal{S}_k$ of $e^{h(A + B + C)}$ as
  $$\left\| e^{h(A+B+C)} - \mathcal{S}_k \right\| \le \tilde{c}_k \bigl(\max\{\|A\|, \|B\|, \|C\|\}\bigr)^k h^{k+1},$$
  and Theorem 5 (Eq. (81)) propagates this exponent into the global splitting term $c T \rho^4 h^4$. Because $A, B, C$ and $h$ enter only through the dimensionless products $h A, h B, h C$, a single-step bound of order $h^{k+1}$ with a constant $\tilde{c}_k$ independent of $(A, B, C)$ requires norm exponent $k + 1$ (giving $O((\max\{\|A\|,\|B\|,\|C\|\} |h|)^{k+1})$ locally and $O(T \rho^5 h^4)$ globally for fourth-order Yoshida splitting). Rescaling $(A, B, C) \mapsto \lambda (A_0, B_0, C_0)$ and $h \mapsto h_0 / \lambda$ keeps the exact error fixed while sending $\lambda^k (h_0 / \lambda)^{k+1} = h_0^{k+1} / \lambda \to 0$ as $\lambda \to \infty$.
- **Lean counterexamples**:
  - `erratum2_splitting_error_trotter_refutation` ($k = 1$), `erratum2_splitting_error_strang_refutation` ($k = 2$), and `erratum2_splitting_error_yoshida_refutation` ($k = 4$) in [`Errata.lean`](Papers/arxiv_2312_08310/Errata.lean), using the skew-Hermitian $M = 1$ Pauli generators $(-i\lambda X_1, 0, -i\lambda Y_1)$.
  - `erratum2_thm5_rho4_scaling_refutation` in [`Errata.lean`](Papers/arxiv_2312_08310/Errata.lean), showing that even with the repaired $n = 0$ lower index, no universal constant $c \in \mathbb{R}$ satisfies the $\rho^4 h^4$ bound on the constant family $\mathcal{H}_\lambda(t) \equiv \lambda (X_1 + Y_1)$ ($M = 1$, $C_{\mathrm{in}} = 0$, $\gamma = 0$, $\rho = \sqrt{2}\lambda$) as $h = T = h_0 / \lambda \to 0$.
- **Amended statements**:
  - `NumericalAnalysis.norm_exp_sub_trotterThreeStep_le_of_skew`, `NumericalAnalysis.norm_exp_sub_strangThreeStep_le_of_skew`, and `NumericalAnalysis.norm_exp_sub_yoshidaThreeStep_le_of_skew` in `PaperLib/NumericalAnalysis/TimeIntegration/YoshidaSplitting.lean` with exponent $k + 1$.
  - `global_error_bound_universal` (with $\rho^5$) and `global_error_bound_fixed_hamiltonian` (allowing $c$ to depend on the fixed Hamiltonian) in [`TrotterCircuit.lean`](Papers/arxiv_2312_08310/TrotterCircuit.lean).

---

### 3. Second-derivative control (`γ₂`) in universal fourth-order Magnus (Eq. (25)) and Theorem 5 / Eq. (81) bounds

- **Source location (`arXiv:2312.08310v1`)**: Section 2.2, Eq. (25) ($k = 2$; `2_theory.tex`, line 247), and Section 4.1, Theorem 5 / Eq. (81) (`4_trotterized_circuit.tex`, line 146).
- **Note**: Both the fourth-order Magnus propagator bound $c_2 T \gamma \rho^3 h^4$ in Eq. (25) and the global bound in Theorem 5 (Eq. (81)) express the error exclusively in terms of $\rho = \max_{t \in [0, T]} \|\mathcal{H}(t)\|$ and the first-derivative bound $\gamma = \max_{t \in [0, T]} \|\mathbf{e}'(t)\|_\infty$. While a Hamiltonian-dependent constant $c(\mathcal{H})$ exists for any fixed $C^2$ Hamiltonian, no universal constant independent of $\mathcal{H}$ can bound either the fourth-order Magnus error or the modified Yoshida error solely in terms of $(T, M, \rho, \gamma, h)$: the third Magnus remainder scales with the second time derivative $\gamma_2 = \max_{t \in [0, T]} \|\mathbf{e}''(t)\|_\infty$.
- **Lean counterexamples**: `erratum3_magnus4_universal_const_refutation` and `erratum3_thm5_universal_const_refutation` in [`Errata.lean`](Papers/arxiv_2312_08310/Errata.lean). On the fixed interval $[0, 1]$ with $M = 1$, $C_{\mathrm{in}} = 0$, and the smooth family $\mathcal{H}_\omega(t) = \omega^{-1} \cos(\omega t) X_1 + Z_1$ at $\omega = 2\pi N$ and step size $h = 1/N$ ($N \ge 2$), the uniform bounds $\rho = 2$ and $\gamma = 1$ hold independently of $N$ while $\gamma_2 = \omega = 2\pi N$; on every subinterval $[n h, (n+1) h]$ both $\Theta_2$ and $\widetilde{\Upsilon}$ reduce exactly to $e^{-i h Z_1}$, whereas the exact propagator satisfies $\|U_\omega(1, 0) - e^{-i Z_1}\| > 2 / \omega^3 = (4\pi^3)^{-1} h^3$, exceeding any $O(h^4)$ universal bound as $h = 1/N \to 0$.
- **Amended statements**: `NumericalAnalysis.norm_linearPropagator_sub_leftOrderedProd_magnusOrder4_le` in `PaperLib/NumericalAnalysis/TimeIntegration/MagnusExpansion.lean`, and `global_error_bound_universal`, `global_error_bound_fixed_hamiltonian`, and `global_error_bound_isotropic` in [`TrotterCircuit.lean`](Papers/arxiv_2312_08310/TrotterCircuit.lean), incorporating the explicit $M \gamma_2 \rho^2 h^4$ term.

---

### 4. $R_{yy}(\theta)$ gate decomposition in Figure 2 and single-qubit gate counts in Table 1(ii)

- **Source location (`arXiv:2312.08310v1`)**: Section 4.2, Figure 2 (middle diagram; `4_trotterized_circuit.tex`, lines 54–66) and Table 1, subtables (a)(ii) and (b)(ii) (`4_trotterized_circuit.tex`, lines 214–216, 227).
- **Note**: The printed decomposition of the two-qubit Ising gate $R_{yy}(\theta) = e^{-i (\theta/2) Y_j Y_k}$ applies the phase gate $P(\pi/2) = \mathrm{diag}(1, i)$ only on qubit $k$ on both sides of $\mathrm{CNOT}_{j,k} R_x(\theta)_j \mathrm{CNOT}_{j,k}$. At $\theta = 0$, the central block reduces to the identity and the printed circuit evaluates to $P(\pi/2)_k^2 = Z_k \neq I = R_{yy}(0)$. Even with inverse phase on one side, conjugating $X_j X_k$ on qubit $k$ alone maps $X_j X_k$ to $X_j Y_k$ rather than $Y_j Y_k$.
- **Lean counterexample**: `fig2PrintedRyyCircuit_zero_ne_isingGate_zero` in [`CircuitComplexity.lean`](Papers/arxiv_2312_08310/CircuitComplexity.lean) and its two-qubit instantiation `erratum4_fig2_ryy_two_qubit_counterexample` in [`Errata.lean`](Papers/arxiv_2312_08310/Errata.lean).
- **Formalized statement**: `isingGate_YY_eq_repaired_circuit` in [`CircuitComplexity.lean`](Papers/arxiv_2312_08310/CircuitComplexity.lean) proves the exact identity
  $$R_{yy}(\theta) = \bigl(P(\tfrac{\pi}{2})_j P(\tfrac{\pi}{2})_k\bigr)\, \mathrm{CNOT}_{j,k}\, R_x(\theta)_j\, \mathrm{CNOT}_{j,k}\, \bigl(P(-\tfrac{\pi}{2})_j P(-\tfrac{\pi}{2})_k\bigr).$$
  Because the two outer phase gates act in parallel on qubits $j$ and $k$, the $R_{yy}$ circuit depth remains $5$ (leaving all entries of Table 2 unchanged), while the single-qubit gate count per $R_{yy}$ gate increases from $3$ to $5$. Both the printed and repaired Table 1(ii) single-qubit gate counts are formalized in [`CircuitComplexity.lean`](Papers/arxiv_2312_08310/CircuitComplexity.lean) (`table1_a_ii_*_printed`, `table1_b_ii_modYoshida_printed`, `table1_a_ii_*_repaired`, `table1_b_ii_modYoshida_repaired`).

---

### 5. Entry-count upper bound `|C_in| ≤ (9/2) M (M - 1)` in Section 2.1 (Eq. (11))

- **Source location (`arXiv:2312.08310v1`)**: Section 2.1, Eq. (11) and following text (`2_theory.tex`, lines 143–146).
- **Note**: Line 146 writes $|\mathcal{C}_{\mathrm{in}}| \le (9/2) M (M - 1)$ for the number of nonzero entries in the $3 \times 3$ block interaction tensor of zero-diagonal $M \times M$ matrices, whereas `3_approx_matrix_exp.tex`, line 157 and `4_trotterized_circuit.tex`, line 273 give $|\mathcal{C}_{\mathrm{in}}| \le 9 M (M - 1)$. Counting all nonzero ordered entries yields up to $9 M (M - 1)$ entries (strictly exceeding $(9/2) M (M - 1)$ when dense), while restricting $|\mathcal{C}_{\mathrm{in}}|$ to unordered pairs would invalidate the factor $\frac{1}{2}$ in the norm bound $\rho \le 3 M \max_t \|\mathbf{e}(t)\|_\infty + \frac{1}{2} |\mathcal{C}_{\mathrm{in}}| \|\mathcal{C}_{\mathrm{in}}\|_{\max}$ in Eq. (11).
- **Lean counterexamples**: `erratum5_nnzCoupling_exceeds_half_bound` (for $M = 2$, the strictly pairwise symmetric all-ones off-diagonal tensor has `nnzCoupling = 18 > 9`) and `erratum5_single_zz_pair_norm_exceeds_half_unordered` (for $M = 2$ with $C^{Z,Z}_{0,1} = C^{Z,Z}_{1,0} = 1$, $\|\mathcal{H}\| = 1 > \frac{1}{2} \cdot 1 \cdot 1$) in [`Errata.lean`](Papers/arxiv_2312_08310/Errata.lean).
- **Formalized statement**: `nnzCoupling_le` (`nnzCoupling C ≤ 9 * M * (M - 1)`) and `norm_fullHam_le` in [`Defs.lean`](Papers/arxiv_2312_08310/Defs.lean), together with `norm_fullHam_le_dense` in [`SpinExamples.lean`](Papers/arxiv_2312_08310/SpinExamples.lean).

## Source & Attribution

- **Title**: *Quantum simulation of highly-oscillatory many-body Hamiltonians for near-term devices*
- **Author(s)**: Guannan Chen, Mohammadali Foroozandeh, Chris Budd, Pranav Singh
- **Copyright**: Copyright © 2023 Guannan Chen, Mohammadali Foroozandeh, Chris Budd, Pranav Singh (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.08310 (`arXiv:2312.08310v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All proofs are verified **under standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with no additional axioms or external postulates.

- **Formalized**: All original mathematical definitions, algebraic identities, lemmas, theorems, circuit decompositions, parallel-layer scheduling, gate-count and circuit-depth formulas, and three-spin NMR benchmark systems in Sections 2.1–2.4, 3.1–3.4, 4, 5.1–5.2, and Appendices A–D of `arXiv:2312.08310v1`, together with five statement-discrepancy counterexamples and amended statements documented in `## Formalization Notes`.
- **Out of scope**: Expository background review of 1D/2D Gauss–Legendre quadrature (Section 2.5), cited Low–Chuang qubitization query-complexity asymptotics (Section 3.2, beyond the exact LCU decomposition of the effective Hamiltonian), external literature comparison baselines (`CF42` and autonomized Yoshida splitting in Section 3.5), and the classical numerical simulations (`scipy` quadrature comparisons, error-vs-depth curves, and compression-ratio benchmarks) in Section 5.3.
- **Notation note on Table 1**: In Section 4.2, Table 1 (`4_trotterized_circuit.tex`), $|C_{\mathrm{in}}|$ is used in the table entries for the number of coupling gates per axis component ($c = \frac{1}{2}|C^{\alpha,\alpha}|$ for symmetric couplings); `CircuitComplexity.lean` parameterizes the exact table formulas explicitly by `c : ℕ`.

## Module Overview

### Paper Modules (`namespace Papers.arxiv_2312_08310`)

| Module | Source sections & items (`arXiv:2312.08310v1`) | Main results |
|:--- |:--- |:--- |
| [`Defs.lean`](Papers/arxiv_2312_08310/Defs.lean) | Sec. 2.1, 2.4, 3.1; App. A–B (Definition 1, Lemma 1, Lemmas 3–4, Eq. (11)) | Multi-qubit Pauli algebra on `QubitMat M`, spin Hamiltonians `fullHam` / `commonStructure` / `axisComponent`, wedge & cross products, Pauli commutation lemmas, Hermiticity, tracelessness, upper spectral bound `norm_fullHam_le`, exact single-spin norm `norm_singleSpinTerm_eq_sum_siteNorm`, time-reversal decoupling `norm_singleSpinTerm_le_norm_fullHam`, and diagonal-pinching axis bounds `norm_axisHam_le_norm_fullHam` / `norm_axisComponent_le_norm_commonStructure`. |
| [`MagnusFormula.lean`](Papers/arxiv_2312_08310/MagnusFormula.lean) | Sec. 2.3–2.4, 3.4; App. A, D (Theorem 1, Lemma 2, Theorem 4) | Second-order Magnus expansion `theta1_eq_commonStructure`, fourth-order Magnus expansion **Theorem 1** (`theta2_eq`), skew-Hermiticity and unitarity of $e^{\Theta_2}$, uniform-spin/isotropic commutation **Lemma 2** (`comm_ones_axis_isotropic_eq_zero`), and commutator-free reduction for isotropic Hamiltonians with identical controls **Theorem 4** (`theta2_isotropic_eq`). |
| [`SingleSpinEuler.lean`](Papers/arxiv_2312_08310/SingleSpinEuler.lean) | Sec. 3.3, 4; App. C (Theorem 3, single-spin Euler factorization) | Exact single-qubit Pauli exponentials, tensor-product factorization, nonlinear Euler parameter map (`eulerParam`), forward factorization (`single_spin_euler_factorization`), universal $\mathrm{SU}(2)$ surjectivity (`exists_single_spin_euler_factorization`), sharp non-antipodal inversion (`exists_single_spin_euler_params`), and reversed-order inverse layer identity (`exp_neg_singleSpinTerm_euler`) (**Theorem 3**). |
| [`CommutatorElimination.lean`](Papers/arxiv_2312_08310/CommutatorElimination.lean) | Sec. 3.3 (Theorem 2, commutator elimination) | Single-spin eliminator $E(t_n)$ (`eliminatorOp`), modified generator $W(t_n)$ (`eliminatedOp`), unitarity, exact algebraic cancellation (`eliminatedOp_sub_comm_eliminatorOp_sub_theta2`), exact second-order conjugation remainder (`exp_neg_mul_mul_exp_sub_sub_comm`), and unconditional explicit **Theorem 2** bound (`commutator_elimination_error_bound`). |
| [`CircuitComplexity.lean`](Papers/arxiv_2312_08310/CircuitComplexity.lean) | Sec. 3.1, 4.2 (Figure 2, Tables 1–2, rotation/coupling/Trotter circuit diagrams) | Exact axis-component exponential products (`exp_smul_axisComponent_eq_prod`, `exp_smul_axisComponent_eq_prod_symm`), CNOT/rotation/phase decompositions of $R_{xx}$, $R_{zz}$, and repaired $R_{yy}$ (with counterexample to printed Figure 2), distance-grouped parallel coupling schedule (`distanceScheduleLayer_disjoint`, `distanceScheduleLayer_surjective`, `exp_smul_axisComponent_eq_distanceSchedule_prod`), and exact Table 1–2 gate-count and circuit-depth formulas. |
| [`TrotterCircuit.lean`](Papers/arxiv_2312_08310/TrotterCircuit.lean) | Sec. 4, 4.1 (Theorem 5 / Eq. (81), modified Yoshida circuit) | Fourth-order Yoshida circuit $\Upsilon$ (`yoshidaOmegaStep`), merged Euler-factored modified Yoshida circuit $\widetilde{\Upsilon}$ (`modifiedYoshidaStep`, `modifiedYoshidaCircuit`, `exists_euler_modifiedYoshidaCircuit`), and **Theorem 5** global fourth-order propagator bounds in universal explicit-constant (`global_error_bound_universal`), fixed-Hamiltonian (`global_error_bound_fixed_hamiltonian`), and isotropic (`global_error_bound_isotropic`) forms. |
| [`SpinExamples.lean`](Papers/arxiv_2312_08310/SpinExamples.lean) | Sec. 3.2, 4.3, 5.1–5.2 (Examples 1–2, Tables 3–4) | LCU effective Hamiltonian (`effectiveHam_eq_lcu`), dense $O(M^2)$ and sparse $O(M)$ spectral bounds, $C^\infty$ chirped and Gaussian pulses, and concrete three-spin isotropic and non-isotropic NMR benchmark systems jointly instantiating Theorems 1–5. |
| [`Errata.lean`](Papers/arxiv_2312_08310/Errata.lean) | Sec. 2.1, 2.2, 3.1, 4, 4.1 (Formalization Notes counterexamples) | Compiling counterexamples on genuine multi-qubit Pauli carriers verifying all five statement discrepancies in `## Formalization Notes`. |
| [`Papers/arxiv_2312_08310/`](Papers/arxiv_2312_08310/) | Top-level paper export | Re-exports all eight paper modules. |

### Shared Library Prerequisites Built in `PaperLib`

- `PaperLib.NumericalAnalysis.TimeIntegration.YoshidaSplitting`: unitary $C^*$-algebra perturbation utilities, three-operator Lie–Trotter, Strang–Marchuk, and fourth-order Yoshida splitting schemes, time-reversibility, and unconditional explicit local error bounds of orders $O((M|h|)^2)$, $O((M|h|)^3)$, and $O((M|h|)^5)$.
- `PaperLib.NumericalAnalysis.TimeIntegration.MagnusExpansion`: second- and fourth-order Magnus truncations in real Banach $C^*$-algebras, left Dyson iterated integrals and exact Dyson–Magnus identities, and unconditional explicit local ($O(h^3)$, $O(h^5)$) and global ($O((T/N)^2)$, $O((T/N)^4)$) propagator error bounds.

## Verification

```bash
lake build
lake exe axioms --module Papers.arxiv_2312_08310
```
