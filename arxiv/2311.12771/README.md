# Mod2VQLS: Solving Systems of Linear Equations Modulo 2 (`arXiv:2311.12771v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical definitions, quantum circuit constructions, lemmas,
theorems, worked examples, and circuit diagrams in Willie Aboumrad and Dominic Widdows,
*"Mod2VQLS: a Variational Quantum Algorithm for Solving Systems of Linear Equations Modulo 2"*
(`arXiv:2311.12771v1`).

## Formalization Notes

The notes below record three statement discrepancies identified in the compiled LaTeX source
`linear_systems_mod_2.tex` of Willie Aboumrad and Dominic Widdows,
*"Mod2VQLS: a Variational Quantum Algorithm for Solving Systems of Linear Equations Modulo 2"*
(`arXiv:2311.12771v1`), together with their concrete counterexamples and repaired Lean 4 statements
in `namespace Papers.arxiv_2311_12771`.

### 1. Sign factor in the partial derivative of $\widehat{C}(\theta)$ (Theorem 3)

- **Source location**: Section 4.1, Theorem 3 (`\label{thm:cost grad}`,
  `linear_systems_mod_2.tex`, lines 448–455 of `arXiv:2311.12771v1`).
- **Printed statement**:
  $$\frac{\partial}{\partial \theta_j}\widehat{C}(\theta)
    = \sum_{x \in A^{-1}(b)} (-1)^{1 - x_j}\,\alpha_x(\theta)\,\alpha_{x \oplus e_j}(\theta).$$
- **Note**: In the proof (lines 457–463), the coordinate derivative of a single amplitude is
  computed accurately as
  $\frac{\partial}{\partial \theta_j}\alpha_x(\theta) = \frac{1}{2}(-1)^{1 - x_j}\alpha_{x \oplus e_j}(\theta)$
  (proved as `hasDerivAt_rotationsAmplitude`). Differentiating
  $\widehat{C}(\theta) = 1 - \sum_{x \in A^{-1}(b)} \alpha_x(\theta)^2$ introduces an outer minus
  sign that flips $(-1)^{1 - x_j}$ to $-(-1)^{1 - x_j} = (-1)^{x_j}$.
- **Counterexample & amended statement** (`Papers/arxiv_2311_12771/CostLandscape.lean`):
  - `thm_cost_grad_counterexample`: on the $1 \times 1$ consistent system $A = [1], b = [0]$ over
    $\mathbb{F}_2$ at $\theta_0 = \pi / 2$, the exact derivative of $\widehat{C}$ is $+1/2$, whereas
    the printed sum with $(-1)^{1 - x_0}$ evaluates to $-1/2$.
  - `hasDerivAt_rotationsCost` and `partialDeriv_rotationsCost`: establish the exact formula with
    sign factor $(-1)^{x_j}$ for all $A$, $b$, $\theta$, and $j$.

### 2. Positive-dimensional real critical loci vs. the $(4n)^n$ Bézout remark (Section 4.1)

- **Source location**: Section 4.1 prose following Theorem 3 (`linear_systems_mod_2.tex`,
  lines 467–470 of `arXiv:2311.12771v1`).
- **Printed remark**: Observing that $\nabla \widehat{C} = 0$ together with the $n$ Pythagorean
  identities $c_j^2 + s_j^2 = 1$ defines $2n$ polynomial equations of degrees $2n$ and $2$ in the
  $2n$ variables $(c_j, s_j) = (\cos(\theta_j/2), \sin(\theta_j/2))$, the text states that Bézout's
  theorem implies $\widehat{C}$ has at most $(2n)^n \cdot 2^n = (4n)^n$ real extrema.
- **Note**: Bézout's bound $(2n)^n \cdot 2^n$ counts isolated intersection points (or
  zero-dimensional components), whereas for $n \ge 2$ the critical variety can contain
  positive-dimensional real components of global extrema. Specifically, on the invertible $2 \times 2$
  system $A = I_2, b = 0$ over $\mathbb{F}_2$ (where $A^{-1}(0) = \{(0, 0)\}$ and
  $\widehat{C}(\theta) = 1 - c_0^2 c_1^2$), setting $\theta_0 = \pi$ gives $(c_0, s_0) = (0, 1)$, so
  $\widehat{C}(\pi, \theta_1) = 1$ is a global maximum for every $\theta_1 \in [-2\pi, 2\pi]$,
  tracing out the entire unit circle $c_1^2 + s_1^2 = 1$ of distinct `(c, s)` points. (This example
  also shows that global maxima of $\widehat{C}$ for $n \ge 2$ need not lie at $8n$-th roots of
  unity, cf. lines 471–472.)
- **Counterexample & algebraic representation** (`Papers/arxiv_2311_12771/CostLandscape.lean`):
  - `eval_and_degree_gradEntryMvPoly` and `isLocalExtr_eval_gradEntryMvPoly_eq_zero`: formalize the
    $2n$-polynomial algebraic system (`gradEntryMvPoly` of total degree $\le 2n$ and
    `pythagoreanMvPoly` of degree $2$) and prove via Fermat's theorem that every local extremum maps
    into its common real zero locus.
  - `bezout_extrema_counterexample`: proves that on $A = I_2, b = 0$, the set of `(c, s)` vectors
    arising from global maxima $\theta \in [-2\pi, 2\pi]^2$ of `rotationsCost` is `Set.Infinite`
    (in particular exceeding $(4 \cdot 2)^2 = 64$).

### 3. Consistency hypothesis in the rank formula for uniform odd parameters (Theorem 5)

- **Source location**: Section 4.1, Theorem 5, second paragraph (`\label{thm:optimal params}`,
  `linear_systems_mod_2.tex`, lines 514–515 and proof line 551 of `arXiv:2311.12771v1`).
- **Printed statement**: For $\theta = \frac{\pi}{2n} p$ with $p_1 = \cdots = p_n = kn$ and $k$ an
  odd integer, $\widehat{C}(\theta) = 1 - 2^{-\mathrm{rk}(A)}$.
- **Note**: The proof accurately derives the unconditional formula
  $\widehat{C}(\theta) = 1 - |A^{-1}(b)| / 2^n$ (lines 542–548), and in line 551 identifies
  $A^{-1}(b)$ with an affine coset of $\ker A$ of cardinality $2^{\mathrm{null}(A)} = 2^{n - \mathrm{rk}(A)}$.
  That affine-space identification requires the system $Ax = b$ to be consistent
  ($A^{-1}(b) \ne \emptyset$); when $Ax = b$ has no solution in $\mathbb{F}_2^n$, $A^{-1}(b) = \emptyset$
  and $\widehat{C}(\theta) = 1 \ne 1 - 2^{-\mathrm{rk}(A)}$.
- **Counterexample & amended statements** (`Papers/arxiv_2311_12771/OptimalParameters.lean`):
  - `thm_optimal_params_inconsistent_counterexample`: for the $2 \times 2$ matrix
    $A = \begin{bmatrix} 1 & 0 \\ 1 & 0 \end{bmatrix}$ and $b = (1, 0)^\top$ over $\mathbb{F}_2$ at
    $k = 1$ ($p_1 = p_2 = 2$), proves $\mathrm{rk}(A) = 1$, $A^{-1}(b) = \emptyset$, and
    $\widehat{C}(\theta) = 1 \ne 1 - 2^{-\mathrm{rk}(A)} = 1/2$.
  - `optimalParams_uniform_odd_card`: proves $\widehat{C}(\theta) = 1 - |A^{-1}(b)| / 2^n$
    unconditionally for all $A$ and $b$.
  - `optimalParams_uniform_odd_rank`: proves $\widehat{C}(\theta) = 1 - 2^{-\mathrm{rk}(A)}$ under
    explicit consistency `∃ x₀, A.mulVec x₀ = b`.
  - `optimalParams_uniform_odd_dichotomy`: proves the full unconditional evaluation
    `if (∃ x₀, A.mulVec x₀ = b) then 1 - 2 ^ (-(A.rank : ℤ)) else 1`.

## Source & Attribution

- **Title**: *Mod2VQLS: a Variational Quantum Algorithm for Solving Systems of Linear Equations Modulo 2*
- **Author(s)**: Willie Aboumrad, Dominic Widdows
- **Copyright**: Copyright © 2023 Willie Aboumrad, Dominic Widdows (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.12771 (`arXiv:2311.12771v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Source version**: `arXiv:2311.12771v1` (`linear_systems_mod_2.tex`).
- **Empirical / prose sections without mathematical theorems**: Section 5 (`\label{sec:results}`,
  Qiskit/COBYLA numerical benchmarks on random small-dimensional binary systems in Table 1 and
  Figure 7) and Section 6 (`\label{sec:related}`, qualitative complexity and algorithmic comparisons
  with classical block Wiedemann, real/complex VQLS, and HHL) report empirical observations and
  qualitative discussion rather than mathematical propositions or proofs.
- **Shared mathematical carriers**:
  - Multi-qubit Hilbert spaces `QuantumInformation.QubitSpace k` (`EuclideanSpace ℂ (Fin k → Bool)`),
    computational basis states `ket`, `IsNormalizedState`, `diagBasisOp`, `bitFlip`, `pauliXOp`,
    `pauliYMat`, `singleQubitSpaceEquiv`, and `twoQubitIndexEquiv` from
    `PaperLib.LinearAlgebra.QuantumInformation.{Defs,PauliGroup,MultiQubitPauli}`.
  - Symmetric quantum integers `TauCeti.quantumInteger` from
    `TauCeti.QuantumGroups.QuantumInteger.Basic`.
  - Finite-field linear algebra over `ZMod 2` (`Matrix`, `Matrix.mulVec`, `Matrix.rank`),
    finite-dimensional operator traces (`LinearMap.trace`), multivariate polynomials
    (`MvPolynomial`), real calculus (`HasDerivAt`, `ContDiff`, `IsLocalExtr`), and complex roots of
    unity (`IsPrimitiveRoot`) from `Mathlib`.

## Module Map & Source Correspondence

All declarations reside in `namespace Papers.arxiv_2311_12771` and are re-exported by
`Papers/arxiv_2311_12771/`:

| Module | Source Coverage (`arXiv:2311.12771v1`) | Key Declarations |
|:--- |:--- |:--- |
| `Register.lean` | Sections 1–2: $\mathbb{F}_2^n$ register encoding, two-register concatenation $\|x\rangle\|y\rangle$, left-register lifting $U \otimes I_m$, Pauli-$X$ state preparation | `zmodEquivBool`, `vecEquivBits`, `ketF2`, `ketAppend`, `liftLeftOp`, `statePrepX`, `statePrepX_ket_zero`, `statePrepXGateCount_le` |
| `Gates.lean` | Section 2, Figures 1–2, Relation (1): single-qubit $H$ and $R_Y(\theta)$ gates, two-qubit $\mathrm{CNOT}$ and $\mathrm{CZ}$ gates, canonical $2 \times 2$ / $4 \times 4$ matrix bridges, involutivity, unitarity, $\mathrm{CNOT}\|y, z\rangle = \|y, y \oplus z\rangle$ | `hadamardMat`, `hadamardOp`, `hadamardLayer_ket_zero`, `ryMat`, `ryOp`, `cnotMat`, `cnotOp`, `cnotOp_twoQubit_ketF2`, `czMat`, `czOp`, `czOp_comm_indices` |
| `MatVecCircuit.lean` | Section 3, Relation (2), Theorem 1, Example 1 (`\label{ex:linear_system}`, Figure 3), Figure 4 | `matVecColCircuit`, `matVecCircuit`, `matVecCircuit_perm`, `matVecGateCount_eq_nnz`, `matVecCircuit_ket_zero`, `exampleMatrix_circuit_action`, `adderCircuitState`, `adderCircuit_prob_one` |
| `VariationalAnsatz.lean` | Section 4, Relations (3)–(5), Theorem 2 (Section 4.1), Brickwork ansatz (Section 4.2, Figures 5–6) | `targetProjector`, `mod2Cost`, `mod2Cost_eq_one_sub_sum_normSq`, `rotationsAnsatz`, `rotationsAmplitude`, `rotationsVariationalState_eq`, `rotationsCost_eq`, `brickworkAnsatz`, `brickworkCost_bounds` |
| `CostLandscape.lean` | Section 4.1, Theorem 3, critical-point polynomial system and Bézout remark (lines 467–470) | `hasDerivAt_rotationsAmplitude`, `hasDerivAt_rotationsCost`, `partialDeriv_rotationsCost`, `contDiff_rotationsCost`, `thm_cost_grad_counterexample`, `gradEntryMvPoly`, `pythagoreanMvPoly`, `eval_and_degree_gradEntryMvPoly`, `isLocalExtr_eval_gradEntryMvPoly_eq_zero`, `bezout_extrema_counterexample` |
| `OptimalParameters.lean` | Section 4.1, Definition 1, Lemma 4, Relation (6), Theorem 5, Example 1 instantiation | `primitiveRoot8n`, `isPrimitiveRoot_primitiveRoot8n`, `quantumInteger_primitiveRoot8n_natCast_eq_sum`, `rotationsAmplitude_eq_quantumInteger`, `lem_q_int_rels`, `quantumInteger_four_mul_add_primitiveRoot8n`, `optimalParams_basis_state_eq`, `optimalParams_basis_solution`, `optimalParams_basis_nonsolution`, `optimalParams_uniform_odd_card`, `optimalParams_uniform_odd_rank`, `optimalParams_uniform_odd_dichotomy`, `thm_optimal_params_inconsistent_counterexample`, `exampleMatrix_rank` |
