# Deep Learning for Structure-Preserving Universal Stable Koopman-Inspired Embeddings for Nonlinear Canonical Hamiltonian Dynamics

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Pawan Goyal, Süleyman Yıldız, and Peter Benner, *Deep Learning for Structure-Preserving Universal Stable Koopman-Inspired Embeddings for Nonlinear Canonical Hamiltonian Dynamics* (`arXiv:2308.13835v1`), proved entirely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

The notes below record mathematical discrepancies and minor typographical issues observed between the compiled LaTeX source of Pawan Goyal, Süleyman Yıldız, and Peter Benner, *Deep Learning for Structure-Preserving Universal Stable Koopman-Inspired Embeddings for Nonlinear Canonical Hamiltonian Dynamics* (`arXiv:2308.13835v1`, `Canconical_Hamiltonian_Lifting_Stable.tex` and `numerics_section.tex`), and the formal statements verified in Lean 4.

### 1. Definition 1: Symplectic Lifting Dimension Condition (`Canconical_Hamiltonian_Lifting_Stable.tex:226`)

- **Source statement**: Definition 1 defines a symplectic transformation $\boldsymbol{\psi} : \mathbb{R}^{2n} \to \mathbb{R}^{2m}$ via $(\mathrm{d}\boldsymbol{\psi}_{\mathbf{x}})^\top \mathbf{J}_{2m} \mathrm{d}\boldsymbol{\psi}_{\mathbf{x}} = \mathbf{J}_{2n}$ (Eq. `(2.2)`) and adds: *"Furthermore, when $m \geq 0$, we refer to it as a symplectic lifting."*
- **Observed discrepancy**: The condition $m \geq 0$ is a typographical slip for $m \geq n$ (matching Section 3.1, line 272, where the paper explicitly writes *"for $m \geq n$"*).
- **Formalization & Lean verification**: `Papers.arxiv_2308_13835.IsSymplecticLifting` uses $n \leq m$, and `Papers.arxiv_2308_13835.IsSymplecticTransformation.dim_le` (together with `Papers.arxiv_2308_13835.isSymplecticLifting_iff_isSymplecticTransformation`) in `Papers/arxiv_2308_13835/Defs.lean` proves that $n \leq m$ is in fact automatic from Eq. `(2.2)` because $\operatorname{rank}(\mathbf{J}_{2n}) = 2n$.

### 2. Lemma 1: Proof Display Typo (`Canconical_Hamiltonian_Lifting_Stable.tex:392`)

- **Source statement**: In the proof of Lemma 1 (Section 3.2), line 392 prints an equality (`=`) where an inequality (`≥`) is intended in the quadratic lower-bound step relating $\mathbf{H}^{(\mathrm{C})}(\mathbf{y})$ to $\sigma_{\min}(\mathbf{Q}_1)\|\mathbf{V}\mathbf{y}_{\mathrm{aug}}\|_2^2$.
- **Observed discrepancy**: This is a minor proof display typo that does not affect the statement or validity of Lemma 1.
- **Lean verification**: The inequality chain and full Lemma 1 conclusions are proved in `Papers.arxiv_2308_13835.lemma_1_lower_bound`, `Papers.arxiv_2308_13835.lemma_1_semidefinite_quartic_stable`, and `Papers.arxiv_2308_13835.lemma_1_trajectory_bound` in `Papers/arxiv_2308_13835/SemidefiniteStability.lean`.

### 3. Section 4.2: Nonlinear Oscillator Hamiltonian (`numerics_section.tex:83`)

- **Source statement**: Section 4.2 prints the nonlinear oscillator Hamiltonian as $\mathcal{H}(q, p) = \frac{p^2}{2} + \frac{q^2}{2} + \frac{q^2}{4}$.
- **Formalization note**: Although a quartic term $\frac{q^4}{4}$ is standard for an anharmonic oscillator, the source LaTeX literally writes $\frac{q^2}{4}$. `Papers.arxiv_2308_13835.nonlinearOscillatorHamiltonian` in `Papers/arxiv_2308_13835/BenchmarkModels.lean` faithfully formalizes the literal printed expression (for which stability also holds, proved in `Papers.arxiv_2308_13835.nonlinearOscillator_stable`).

### 4. Example 1: Finite-Time Blow-Up vs. Infinite-Time Asymptotics (`Canconical_Hamiltonian_Lifting_Stable.tex:441`)

- **Source statement**: For the cubic oscillator Hamiltonian $\mathcal{H}(q, p) = \frac{p^2}{2} + \frac{q^2}{2} + \frac{q^3}{3}$ (Appendix A, Example 1), line 441 states: *"For large negative values for $q$ and $p$, it can be observed that $p \rightarrow -\infty$ and $q \rightarrow -\infty$ as $t\rightarrow \infty$, despite $\mathcal{H}(q,p)$ being constant."*
- **Observed discrepancy**: Because the potential has cubic growth $\frac{q^3}{3}$ for $q < 0$, trajectories escaping toward $(-\infty, -\infty)$ from arbitrarily large negative initial values blow up in finite time $T < \infty$ rather than persisting for all $t \in [0, \infty)$. Specifically, on the energy level $\mathcal{H}(q, p) = \frac{1}{6}$, time-shifting the explicit separatrix trajectory
  $$q_0(s) = \frac{1 - w(s)^2}{2}, \quad
    p_0(s) = -\frac{w(s)(w(s)^2 - 3)}{2\sqrt{3}}, \quad
    w(s) = \sqrt{3}\frac{1 + e^{s - 1}}{1 - e^{s - 1}}$$
  yields, for every threshold $M \in \mathbb{R}$, a finite horizon $T > 0$ and a solution $(q(t), p(t))$ of Eq. `(A.1)` ($\dot{q} = p$, $\dot{p} = -q - q^2$) on $(-\infty, T)$ with $q(0) < M$, $p(0) < M$, and $\mathcal{H}(q(t), p(t)) = \frac{1}{6}$ that diverges to $(-\infty, -\infty)$ as $t \to T^-$.
- **Lean verification**: `Papers.arxiv_2308_13835.paperHamiltonianVectorField_cubicOscillator`, `Papers.arxiv_2308_13835.cubicOscillator_not_bddBelow`, `Papers.arxiv_2308_13835.cubicOscillator_conserves_energy`, and `Papers.arxiv_2308_13835.cubicOscillator_finite_time_blowup_witness` in `Papers/arxiv_2308_13835/AppendixExamples.lean`.

### 5. Example 2: Matrix Entries, Norm Square, and Transpose Order (`Canconical_Hamiltonian_Lifting_Stable.tex:446–456`)

- **Source statement**: For $\mathcal{H}(p, q) = p^2 + q^4$ (Appendix A, Example 2) with $\mathbf{z}_{\mathrm{ext}} = [q, p, q^2, qp, pq, p^2]^\top \in \mathbb{R}^6$, Eqs. `(A.2)`–`(A.3)` and lines 453–456 write
  $$\mathbf{Q} = \mathrm{diag}(0, 0, 1, 0, 0, 1), \quad
    \mathbf{V} = \begin{bmatrix}
      0 & 0 & 1 & 0 & 0 & 0 \\
      0 & 0 & 0 & 0 & 0 & 1 \\
      1 & 0 & 0 & 0 & 0 & 0 \\
      0 & 1 & 0 & 0 & 0 & 0 \\
      0 & 0 & 0 & 1 & 0 & 0 \\
      0 & 0 & 0 & 0 & 1 & 0
    \end{bmatrix},$$
  and state $\mathbf{V}^\top \mathbf{Q} \mathbf{V} = \mathrm{diag}(\mathbf{I}_2, \mathbf{0})$ (line 453) and $\left\|\mathbf{V}\begin{bmatrix}\mathbf{z} \\ \mathbf{z} \otimes \mathbf{z}\end{bmatrix}\right\|_2 = q^4 + p^2$ (line 456).
- **Observed discrepancies**:
  1. The 6th coordinate of $\mathbf{z}_{\mathrm{ext}}$ is $p^2$ (not $p$), so $\mathbf{z}_{\mathrm{ext}}^\top \mathrm{diag}(0, 0, 1, 0, 0, 1) \mathbf{z}_{\mathrm{ext}} = q^4 + p^4$ rather than $p^2 + q^4$ (for $(q, p) = (1, 2)$, this evaluates to $17 \neq 5$). The matrix representing $p^2 + q^4$ on $\mathbf{z}_{\mathrm{ext}}$ is $\mathbf{Q}_{\mathrm{rep}} = \mathrm{diag}(0, 1, 1, 0, 0, 0)$.
  2. Because $\mathbf{V}$ is a $6 \times 6$ permutation matrix, $\|\mathbf{V}\mathbf{z}_{\mathrm{ext}}\|_2^2 = \|\mathbf{z}_{\mathrm{ext}}\|_2^2 = q^4 + p^4 + q^2 + p^2 + 2q^2 p^2 \neq q^4 + p^2$ (and line 456 also omits the square on $\|\cdot\|_2$).
  3. With the printed $\mathbf{V}$ and $\mathbf{Q}$, $\mathbf{V}\mathbf{Q}\mathbf{V}^\top = \mathrm{diag}(1, 1, 0, 0, 0, 0)$, whereas $\mathbf{V}^\top\mathbf{Q}\mathbf{V} = \mathrm{diag}(0, 0, 1, 0, 0, 1) \neq \mathrm{diag}(1, 1, 0, 0, 0, 0)$.
- **Amended formulation & Lean verification**: Defining $\mathbf{Q}_{\mathrm{rep}} = \mathrm{diag}(0, 1, 1, 0, 0, 0)$ and the $2 \times 6$ projection $\mathbf{V}_{\mathrm{rep}} = \begin{bmatrix} 0 & 1 & 0 & 0 & 0 & 0 \\ 0 & 0 & 1 & 0 & 0 & 0 \end{bmatrix}$ (embedded at $w = 0$ into $\mathbb{R}^{7 \times 7}$ and $\mathbb{R}^{2 \times 7}$) gives $\mathbf{z}_{\mathrm{ext}}^\top \mathbf{Q}_{\mathrm{rep}} \mathbf{z}_{\mathrm{ext}} = p^2 + q^4$ and $\mathbf{Q}_{\mathrm{rep}} = \mathbf{V}_{\mathrm{rep}}^\top \mathbf{I}_2 \mathbf{V}_{\mathrm{rep}} \succeq 0$, from which Lemma 1 (`lemma_1_semidefinite_quartic_stable`) yields coercivity and Lagrange trajectory boundedness. Both the counterexample and amended Lemma 1 instantiation are formalized in `Papers.arxiv_2308_13835.paperExample2_discrepancy_counterexample`, `repairedExample2_exact`, `repairedExample2_factorization`, `repairedExample2_posSemidef`, and `repairedExample2_stable` in `Papers/arxiv_2308_13835/AppendixExamples.lean`.

## Source & Attribution

- **Title**: *Deep Learning for Structure-Preserving Universal Stable Koopman-Inspired Embeddings for Nonlinear Canonical Hamiltonian Dynamics*
- **Author(s)**: Pawan Goyal, Süleyman Yıldız, Peter Benner
- **Copyright**: Copyright © 2023 Pawan Goyal, Süleyman Yıldız, Peter Benner (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.13835 (`arXiv:2308.13835v1`, submitted 2023-08-26; arXiv cs.LG (2023); compiled LaTeX entrypoint `Canconical_Hamiltonian_Lifting_Stable.tex` with `\input{numerics_section}`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules (`Papers/arxiv_2308_13835/` and `Papers/arxiv_2308_13835/*.lean`) and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Mathematical scope**: Covers all formalizable definitions, lemma, theorems, remark, analytical examples, benchmark Hamiltonian definitions/ODEs, cotangent-lifting symplecticity, and quadratic/CNN quad-extension decoder formulas in the compiled paper (`Section 2`, `Section 3`, `Section 4`, `Section 5`, `Appendix A`, and `Appendix C`). Empirical neural-network training experiments and numerical PDE solver plots in Sections 4–5 are outside the scope of deductive theorem proving.
- **Canonical carriers**: Built directly on `Mathlib` (`Matrix`, `Matrix.J`, `Matrix.PosDef`, `Matrix.PosSemidef`, `EuclideanSpace`, `fderiv`, `gradient`, `HasDerivAt`, `BddBelow`, `BddAbove`), `TauCeti` (`TauCeti.stdSymplecticForm`, `TauCeti.SymplecticForm.hamiltonianVectorField`), and `PaperLib` (`ODE.IsRadiallyUnbounded`, `Matrix.singularValue`).

## Module Map

| Paper Section / Result | Lean Module | Key Declarations in `Papers.arxiv_2308_13835` |
|:--- |:--- |:--- |
| Section 2 (Eq. (2.1) & Def. 1): Canonical Hamiltonian systems & symplectic liftings | `Papers/arxiv_2308_13835/Defs.lean` | `paperSymplecticMatrix`, `paperHamiltonianVectorField`, `splitPhaseSpace_paperHamiltonianVectorField_eq_stdSymplecticForm`, `energy_const_along_canonical_trajectory`, `IsSymplecticTransformation`, `IsSymplecticLifting`, `IsSymplecticTransformation.dim_le` |
| Section 3.1 (Eqs. (3.3)–(3.9)): Embedding losses & bounded stability sufficiency | `Papers/arxiv_2308_13835/Defs.lean` | `autoencoderLoss`, `derivativeLoss`, `symplecticLoss`, `totalEmbeddingLoss`, `totalEmbeddingLoss_eq_zero_iff`, `IsCoerciveHamiltonian`, `IsLagrangeStableHamiltonian`, `trajectory_norm_bdd_of_radiallyUnbounded` |
| Section 3.1 (Theorem 1): Quadratic SOS Hamiltonian stability | `Papers/arxiv_2308_13835/QuadraticStability.lean` | `quadAugmentedVector`, `quadraticHamiltonian`, `sosQuadraticHamiltonian`, `sosQuadraticHamiltonian_eq_quadraticHamiltonian`, `theorem_1a_bddBelow`, `theorem_1b_radiallyUnbounded`, `theorem_1c_trajectory_norm_sq_bound`, `theorem_1_stable_ham_linear` |
| Section 3.2 (Theorem 2): Quartic SOS Hamiltonian stability | `Papers/arxiv_2308_13835/QuarticStability.lean` | `kroneckerSelf`, `quarticAugmentedVector`, `quarticPolynomialHamiltonian`, `sosQuarticHamiltonian`, `sosQuarticHamiltonian_eq_quarticPolynomialHamiltonian`, `theorem_2a_bddBelow`, `theorem_2b_radiallyUnbounded`, `theorem_2c_trajectory_norm_bound`, `theorem_2_stable_ham` |
| Section 3.2 (Lemma 1 & Remark 1): Semidefinite & Hadamard quartic stability | `Papers/arxiv_2308_13835/SemidefiniteStability.lean` | `lemma_1_lower_bound`, `lemma_1_bddBelow`, `lemma_1_radiallyUnbounded`, `lemma_1_semidefinite_quartic_stable`, `lemma_1_trajectory_bound`, `hadamardSelf`, `sosHadamardQuarticHamiltonian`, `remark_1_hadamard_quartic_stable`, `remark_1_hadamard_semidefinite_stable` |
| Appendix A (Examples 1–2): Cubic blow-up & quartic matrix factorization | `Papers/arxiv_2308_13835/AppendixExamples.lean` | `paperHamiltonianVectorField_cubicOscillator`, `cubicOscillator_not_bddBelow`, `cubicOscillator_finite_time_blowup_witness`, `paperExample2_discrepancy_counterexample`, `repairedExample2_factorization`, `repairedExample2_stable` |
| Sections 4–5 & Appendix C: Benchmark Hamiltonians, cotangent lift & decoders | `Papers/arxiv_2308_13835/BenchmarkModels.lean` | `paperHamiltonianVectorField_pendulum`, `nonlinearOscillator_stable`, `lotkaVolterra_bddAbove`, `cotangentLiftMatrix_isSymplecticLifting`, `strict_cotangentLift_witness`, `discreteNLSHamiltonian`, `waveDiscretizedMatrix_eq_hamiltonianVectorField`, `quadraticManifoldDecoder_zero_quad`, `norm_sq_cnnQuadExtension` |
