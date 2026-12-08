# Symplectic Geometry and Circuit Quantization (`arXiv:2304.08531v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Symplectic geometry and circuit quantization* by Andrew Osborne, Trevyn Larson, Sarah Jones, Ray W. Simmonds, András Gyenis, and Andrew Lucas (`arXiv:2304.08531v1`).

## Formalization Notes

The notes below record six minor mathematical discrepancies identified in the compiled text of Andrew Osborne, Trevyn Larson, Sarah Jones, Ray W. Simmonds, András Gyenis, and Andrew Lucas, *Symplectic geometry and circuit quantization* (`arXiv:2304.08531v1`, staged file `main-long.tex`, up to `\end{document}` at line 1356), together with compiling Lean 4 counterexamples on genuine carriers and amended statements in `Papers/arxiv-2304.08531/`.

Throughout the source paper, a circuit consists of a finite connected directed multigraph $(\mathcal{V}, \mathcal{E}, A)$ partitioned into capacitive branches $\mathcal{C} \subseteq \mathcal{E}$ and inductive branches $\mathcal{I} = \mathcal{E} \setminus \mathcal{C}$ (`main-long.tex`, Section 2.2, lines 272–302). All counterexamples below satisfy all standing assumptions of the paper.

### 1. Sign and Transpose Convention in the Block Symplectic Matrix and Inverse Poisson Bracket (Section 2.3, Eqs. (2.25)–(2.29) & Section 2.5, Eq. (2.40))

- **Source location and statement (`main-long.tex`, lines 351–393 and line 452)**:
  For the first-order Lagrangian $L = -H(x^i, p^i) + \sum_{i,j=1}^N p^i M_{ij} \dot{x}^j$ (Eq. (2.22)), Eq. (2.25) defines the Poisson bracket
  $$\{f, g\} = \sum_{i,j=1}^N M^{ij}\left(\frac{\partial f}{\partial x^i}\frac{\partial g}{\partial p^j} - \frac{\partial g}{\partial x^i}\frac{\partial f}{\partial p^j}\right),$$
  where $M^{ij} = (M^{-1})_{ij}$, giving $\{x^i, p^j\} = (M^{-1})_{ij}$ and $\dot{f} = \{f, H\}$ (Eq. (2.26)). Equations (2.27)–(2.29) then collect $\xi^I = (x^1, \dots, x^N, p^1, \dots, p^N)$ and write
  $$\omega_{IJ} = \begin{pmatrix} 0 & M_{ij} \\ -M_{ji} & 0 \end{pmatrix}, \qquad \sum_{J=1}^{2N} \omega^{IJ} \omega_{JK} = \delta^I_K, \qquad \{f, g\} = \sum_{I,J=1}^{2N} \frac{\partial f}{\partial \xi^I} \omega^{IJ} \frac{\partial g}{\partial \xi^J},$$
  while line 393 writes $\{\phi_i, q_j\} = \tilde{\Omega}_{ji}^{-1}$ and Section 2.5, Eq. (2.40) (`line 452`) writes $\{\phi_j, q_i\} = \tilde{\Omega}_{ij}^{-1}$ for $L = -H(q_i, \phi_j) + \sum_{i,j} q_i \tilde{\Omega}_{ij} \dot{\phi}_j$.
- **Note**:
  The inverse of $\omega_{IJ} = \begin{pmatrix} 0 & M \\ -M^{\mathrm{T}} & 0 \end{pmatrix}$ in Eq. (2.27) is $\omega^{IJ} = \begin{pmatrix} 0 & -(M^{-1})^{\mathrm{T}} \\ M^{-1} & 0 \end{pmatrix}$, so evaluating Eq. (2.29) on $(x^i, p^j)$ gives $\{x^i, p^j\} = -(M^{-1})_{ji}$ rather than $(M^{-1})_{ij}$ — differing in sign even for $M = I$ and in transpose when $M$ is non-symmetric. Matching Hamilton's equations (Eqs. (2.24a)–(2.24b)) and Eq. (2.25) under $\iota_{X_H}\omega = \mathrm{d}H$ corresponds to $\omega((x_1, p_1), (x_2, p_2)) = p_2^{\mathrm{T}} M x_1 - p_1^{\mathrm{T}} M x_2$, whose block matrix in $(x, p)$ ordering is $\begin{pmatrix} 0 & M^{\mathrm{T}} \\ -M & 0 \end{pmatrix} = \omega(M^{\mathrm{T}}) = -\omega(M)^{\mathrm{T}}$ with inverse $\begin{pmatrix} 0 & M^{-1} \\ -(M^{-1})^{\mathrm{T}} & 0 \end{pmatrix}$ (satisfying $X_H = (\omega(M^{\mathrm{T}}))^{-1} \nabla H$ and $\{f, g\} = \nabla f^{\mathrm{T}} (\omega(M^{\mathrm{T}}))^{-1} \nabla g$); similarly, for $L = -H + \sum_{i,j} q_i \tilde{\Omega}_{ij} \dot{\phi}_j$ (identifying $p = q$, $x = \phi$, $M = \tilde{\Omega}$), Eq. (2.25) gives $\{\phi_i, q_j\} = (\tilde{\Omega}^{-1})_{ij}$ (equivalently $\{\phi_j, q_i\} = (\tilde{\Omega}^{-1})_{ji}$), whereas both line 393 ($\{\phi_i, q_j\} = \tilde{\Omega}_{ji}^{-1}$) and Eq. (2.40) ($\{\phi_j, q_i\} = \tilde{\Omega}_{ij}^{-1}$) use the transposed matrix indices relative to Eq. (2.25).
- **Compiling counterexample and repaired formalization**:
  - [`noncanonicalSymplecticMatrix_mul_inv`](Papers/arxiv_2304_08531/SymplecticMechanics.lean) and [`noncanonicalSymplecticMatrix_poisson_sign_erratum`](Papers/arxiv_2304_08531/SymplecticMechanics.lean) prove the exact inverse formula for [`noncanonicalSymplecticMatrix`](Papers/arxiv_2304_08531/SymplecticMechanics.lean) and exhibit the concrete invertible $2 \times 2$ matrix $M = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ on which Eq. (2.29) with $\omega^{-1}$ yields $\{x_0, p_0\} = -1$ and $\{x_0, p_1\} = 0$, whereas Eq. (2.25) gives $+1$ and $-1$.
  - [`noncanonicalSymplecticForm`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`noncanonicalSymplecticForm_eq_transpose_matrix`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), and [`poissonBracket_coord_noncanonical`](Papers/arxiv_2304_08531/SymplecticMechanics.lean) define the symplectic form matching Hamilton's equations (Eqs. (2.24a)–(2.24b)) and Eq. (2.25), explicitly relate it to `noncanonicalSymplecticMatrix (Mᵀ)`, and prove $\{x_i, p_j\} = (M^{-1})_{ij}$.

### 2. Cycle Rank vs. Total Cycle Set Cardinality in the Cyclomatic Identity (Appendix A.1, Corollary 9)

- **Source location and statement (`main-long.tex`, lines 1051–1063, Eqs. (A13)–(A14))**:
  Corollary 9 states that for a circuit $(\mathcal{V}, \mathcal{E}, A, \mathcal{C})$ with $g = |\mathcal{C}| - |\mathcal{V}| + 1$,
  $$g - 1 = |\Delta_C| - |\Gamma_I|,$$
  and its proof states that $|\mathcal{E}| - |\Delta_C|$ counts the column rank of $\Omega$.
- **Note**:
  Earlier in Definition 5 (`main-long.tex`, line 953), $\Delta_C$ is defined as the set of *all* simple cycles in the capacitive subgraph, whereas the rank-nullity identity for the $|\mathcal{C}| \times |\mathcal{V}|$ matrix $\Omega$ involves the cycle rank $b_1(C) = \dim_{\mathbb{R}} \ker(\Omega^{\mathrm{T}}) = |\mathcal{C}| - |\mathcal{V}| + |\Gamma_I|$ (the cardinality of a fundamental cycle basis, not the total number of cycles $|\Delta_C|$, which exceeds $b_1(C)$ whenever two cycles overlap, e.g. $7 \neq 3$ on $K_4$). Similarly, $|\mathcal{E}|$ in the proof refers to the number of capacitive branches $|\mathcal{C}|$.
- **Compiling counterexample and repaired formalization**:
  - [`tripleCapIndCircuit`](Papers/arxiv_2304_08531/Examples.lean) and [`tripleCapIndCircuit_cycles_erratum`](Papers/arxiv_2304_08531/Examples.lean) construct an explicit finite connected circuit satisfying all standing hypotheses (`|V| = 2`, `|C| = 3`, `|Γ_I| = 1`, `g = 2`, `b_1(C) = 2`) where `capCycleChainSet` is finite with at least `3` distinct cycle chains (`{0,1}`, `{0,2}`, `{1,2}`), proving $g - 1 \neq |\Delta_C| - |\Gamma_I|$.
  - [`Circuit.cyclomatic_identity`](Papers/arxiv_2304_08531/CircuitGraph.lean) states and proves $g - 1 = b_1(C) - |\Gamma_I|$ using the capacitive cycle rank [`Circuit.capCycleRank`](Papers/arxiv_2304_08531/CircuitGraph.lean) $= |\mathcal{C}| - \mathrm{rank}(\Omega)$ (proved equal to $|\mathcal{C}| - |\mathcal{V}| + |\Gamma_I|$ in [`Circuit.capCycleRank_eq`](Papers/arxiv_2304_08531/CircuitGraph.lean)).

### 3. Off-Diagonal Sign in Single-Edge Exchange Factorization (Appendix A.2, Theorem 10, Eq. (A27))

- **Source location and statement (`main-long.tex`, lines 1139–1150, Eq. (A27))**:
  For two spanning trees $\mathcal{T} = \{f_0\} \cup \mathcal{A}$ and $\mathcal{T}' = \{f_1\} \cup \mathcal{A}$ differing by a single edge exchange, Eq. (A27) writes
  $$\Sigma_{ff'} = \begin{pmatrix} \mathbb{I}_{|\mathcal{T} \cap \mathcal{T}'|} & 0 \\ 0 & K_{f_1 f_0}(\mathcal{T}) \end{pmatrix} \begin{pmatrix} \mathbb{I}_{|\mathcal{T} \cap \mathcal{T}'|} & 0 \\ K_{f_1 f}(\mathcal{T}) & 1 \end{pmatrix}.$$
- **Note**:
  From Eq. (A26), $K_{f_1 f_0}(\mathcal{T})\phi_{f_0} = \phi_{f_1} - \sum_{f \neq f_0 \in \mathcal{T}} K_{f_1 f}(\mathcal{T})\phi_f$, solving for $\phi_{f_0}$ yields
  $$\phi_{f_0} = K_{f_1 f_0}(\mathcal{T})\left(\phi_{f_1} - \sum_{f \in \mathcal{A}} K_{f_1 f}(\mathcal{T})\phi_f\right)$$
  (using $K_{f_1 f_0}(\mathcal{T}) \in \{-1, 1\}$), so the off-diagonal bottom-left entries of $\mathbb{I} + \mathbf{N}$ carry a minus sign $-K_{f_1 f}(\mathcal{T})$ rather than $+K_{f_1 f}(\mathcal{T})$ whenever $K_{f_1 f}(\mathcal{T}) \neq 0$.
- **Compiling counterexamples and repaired formalization**:
  - [`forestTransitionMatrix_singleEdge_factorization`](Papers/arxiv_2304_08531/ForestTransition.lean) proves the exact factorization $\Sigma(F, F') = D \cdot (I + N)$ with off-diagonal pivot row entries $-K_{f_1 f}(F)$.
  - [`triangleSingleEdgeWitness`](Papers/arxiv_2304_08531/ForestTransition.lean) and [`cpbCircuit_singleEdge_exchange_witness`](Papers/arxiv_2304_08531/Benchmarks.lean) verify this factorization explicitly on the three-node triangle circuit and the Cooper-pair box circuit (`cpbCircuit`), where $K_{f_1 f}(\mathcal{T}) \neq 0$ and the $+K_{f_1 f}(\mathcal{T})$ sign disagrees with $\Sigma(F, F')$.

### 4. Sign of the Capacitive Energy Term in the Fluxonium Lagrangian (Section 4.4, Eqs. (4.33)–(4.34))

- **Source location and statement (`main-long.tex`, lines 765–771, Eqs. (4.33)–(4.34))**:
  Eqs. (4.33)–(4.34) write the fluxonium Lagrangian as
  $$L = q_{e_1}(\dot\phi_{v_2} - \dot\phi_{v_1}) + \frac{q_{e_1}^2}{2C} + E_J \cos\!\left(2\pi\frac{\phi_{v_2} - \phi_{v_1}}{\phi_0}\right) - \frac{1}{2L}(\phi_{v_2} - \phi_{v_1})^2 - M I_s(\phi_{v_2} - \phi_{v_1})$$
  and $L = Q\dot\Phi + \frac{Q^2}{2C} + E_J \cos(2\pi\Phi/\phi_0) - \frac{1}{2L}(\Phi - \phi_{\mathrm{ext}})^2$.
- **Note**:
  Under the paper's Lagrangian convention $L = -E_{\mathrm{tot}} + q \Omega \dot\phi$ (`main-long.tex`, Eq. (2.18), line 330), the capacitive charging energy $+Q^2/(2C)$ in $E_{\mathrm{tot}}$ enters $L$ with a minus sign $-Q^2/(2C)$ (matching the Hamiltonian $H = \frac{Q^2}{2C} - E_J \cos(2\pi\Phi/\phi_0) + \frac{1}{2L}(\Phi - \phi_{\mathrm{ext}})^2$ in Eq. (4.35)).
- **Compiling counterexample and repaired formalization**:
  - [`fluxonium_lagrangian_cap_sign_erratum`](Papers/arxiv_2304_08531/Benchmarks.lean) identifies the true Lagrangian directly with [`circuitLagrangian`](Papers/arxiv_2304_08531/SymplecticMechanics.lean) (up to the dropped constant $(L M I_s)^2/(2L)$) and proves that for all $C \neq 0$, $L \neq 0$, and $Q \neq 0$, the Eq. (4.34) expression differs from $L = Q\dot\Phi - E_{\mathrm{tot}}$ by $Q^2 / C \neq 0$.
  - [`fluxoniumCircuit_lagrangian_reduction`](Papers/arxiv_2304_08531/Benchmarks.lean) derives the exact reduced Lagrangian with $-Q^2/(2C)$ directly from [`circuitLagrangian`](Papers/arxiv_2304_08531/SymplecticMechanics.lean).

### 5. Sign Convention for the Fluxonium External Inductive Bias Term (Section 4.4, Eq. (4.32) vs. Eqs. (4.33)–(4.35))

- **Source location and statement (`main-long.tex`, lines 760–775, Eqs. (4.32)–(4.35))**:
  Eq. (4.32) writes the inductive coupling energy as $E = M I_s(\phi_{v_1} - \phi_{v_2}) = -M I_s \Phi$ (where $\Phi = \phi_{v_2} - \phi_{v_1}$), while Eq. (4.33) writes $-M I_s(\phi_{v_2} - \phi_{v_1}) = -M I_s \Phi$ in $L$ and Eq. (4.35) obtains $\frac{1}{2L}(\Phi - \phi_{\mathrm{ext}})^2$ with $\phi_{\mathrm{ext}} = -L M I_s$.
- **Note**:
  Since $L = -E_{\mathrm{tot}} + q\Omega\dot\phi$, writing $-M I_s \Phi$ in $L$ corresponds to $+M I_s \Phi = M I_s(\phi_{v_2} - \phi_{v_1})$ in $E_{\mathrm{tot}}$ (opposite in sign to Eq. (4.32)); with $E = -M I_s \Phi$ in $E_{\mathrm{tot}}$, the Lagrangian contains $+M I_s \Phi$ and completes the square to $-\frac{1}{2L}(\Phi - L M I_s)^2$ (plus constant), corresponding to $\phi_{\mathrm{ext}} = +L M I_s$ rather than $\phi_{\mathrm{ext}} = -L M I_s$.
- **Compiling counterexample and repaired formalization**:
  - [`fluxonium_bias_sign_erratum`](Papers/arxiv_2304_08531/Benchmarks.lean) proves the exact square-completion identities for both signs and shows that for all $L, M, I_s, \Phi \neq 0$, Eq. (4.32) and Eq. (4.33) yield distinct Lagrangians.
  - [`fluxoniumCircuit_energy_reduction`](Papers/arxiv_2304_08531/Benchmarks.lean) and [`fluxoniumCircuit_lagrangian_reduction`](Papers/arxiv_2304_08531/Benchmarks.lean) establish the identities with coupling energy $+M I_s \Phi$ in $E_{\mathrm{tot}}$ and $\phi_{\mathrm{ext}} = -L M I_s$ as in Eq. (4.35).

### 6. Second-Row Sign of $\Omega$ in the Series-Capacitor Example (Appendix B, Eq. (B2))

- **Source location and statement (`main-long.tex`, lines 1320–1328, Eqs. (B1)–(B2))**:
  For the three-node circuit with capacitive branches $e_1 : v_1 \to v_2$ and $e_2 : v_2 \to v_3$, Eq. (B1) writes
  $$L = q_{e_1}(\dot\phi_{v_2} - \dot\phi_{v_1}) + q_{e_2}(\dot\phi_{v_3} - \dot\phi_{v_2}) - \frac{1}{2C_1}q_{e_1}^2 - \frac{1}{2C_2}q_{e_2}^2 - \frac{1}{2L}(\phi_{v_3} - \phi_{v_1})^2,$$
  and Eq. (B2) writes
  $$\Omega = \begin{pmatrix} -1 & 1 & 0 \\ 0 & 1 & -1 \end{pmatrix}.$$
- **Note**:
  Under the paper's incidence convention $A_{e,\mathrm{head}(e)} = +1$ and $A_{e,\mathrm{tail}(e)} = -1$ (`main-long.tex`, Eq. (2.8), line 277), branch $e_2 : v_2 \to v_3$ has second row $(0, -1, 1)$, matching $q_{e_2}(\dot\phi_{v_3} - \dot\phi_{v_2})$ in Eq. (B1) and the right null vector $(1, 1, 1)^{\mathrm{T}}$; the matrix in Eq. (B2) instead yields $q_{e_2}(\dot\phi_{v_2} - \dot\phi_{v_3})$.
- **Compiling counterexample and repaired formalization**:
  - [`seriesCapInd_eqB2_sign_erratum`](Papers/arxiv_2304_08531/Examples.lean) verifies on `Fin 2 × Fin 3` that the Eq. (B2) matrix is unequal to $\Omega$ and produces $q_{e_2}(\dot\phi_{v_2} - \dot\phi_{v_3})$.
  - [`seriesCapJjCircuit_capIncidenceMatrix`](Papers/arxiv_2304_08531/Examples.lean) proves $\Omega = \begin{pmatrix} -1 & 1 & 0 \\ 0 & -1 & 1 \end{pmatrix}$ directly from [`Circuit.capIncidenceMatrix`](Papers/arxiv_2304_08531/CircuitGraph.lean).

## Source & Attribution

- **Title**: *Symplectic geometry and circuit quantization*
- **Author(s)**: Andrew Osborne, Trevyn Larson, Sarah Jones, Ray W. Simmonds, András Gyenis, Andrew Lucas
- **Copyright**: Copyright © 2023 Andrew Osborne, Trevyn Larson, Sarah Jones, Ray W. Simmonds, András Gyenis, Andrew Lucas (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.08531 (`arXiv:2304.08531v1`); DOI: https://doi.org/10.1103/PRXQuantum.5.020309; PRX Quantum 5, 020309 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Source version**: `arXiv:2304.08531v1` (staged compiled source `main-long.tex`, up to `\end{document}` at line 1356, together with circuit diagrams in `Figures/`).
- **Compiled TeX coverage**: Formalizes the compiled definitions, lemmas, propositions, observations, corollaries, theorems, and worked circuit benchmarks across Sections 1–4 and Appendices A–B. Six minor sign, transpose, and notation discrepancies identified in the compiled source are documented with compiling Lean counterexamples and amended statements in `## Formalization Notes`.

## Module Overview and Source Correspondence

Package modules: [`Papers/arxiv_2304_08531/`](Papers/arxiv_2304_08531/).

| Source section & label | Content | Formal declarations & modules |
|:--- |:--- |:--- |
| Section 2.1 (Eqs. (2.6)–(2.7)) | Element constitutive relations for linear/nonlinear capacitors, JJs, and QPS elements | [`linearCapEnergy`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`qpsEnergy`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`linearIndEnergy`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`jjEnergy`](Papers/arxiv_2304_08531/SymplecticMechanics.lean) |
| Section 2.2 & Appendix A.1 (Theorem 8, Corollary 9) | Circuit multigraphs, capacitive/inductive subgraphs, incidence matrices $A_{ev}$ and $\Omega_{ev}$, cycle and cocycle bases, nullspaces, island counts, and cyclomatic identity | [`Circuit`](Papers/arxiv_2304_08531/CircuitGraph.lean), [`fullIncidenceMatrix`](Papers/arxiv_2304_08531/CircuitGraph.lean), [`Circuit.capIncidenceMatrix`](Papers/arxiv_2304_08531/CircuitGraph.lean), [`Circuit.capIncidenceMatrix_left_ker_real_iff`](Papers/arxiv_2304_08531/CircuitGraph.lean), [`Circuit.capIncidenceMatrix_right_ker_real_iff`](Papers/arxiv_2304_08531/CircuitGraph.lean), [`Circuit.rank_capIncidenceMatrix_eq`](Papers/arxiv_2304_08531/CircuitGraph.lean), [`Circuit.cyclomatic_identity`](Papers/arxiv_2304_08531/CircuitGraph.lean), [`tripleCapIndCircuit_cycles_erratum`](Papers/arxiv_2304_08531/Examples.lean) |
| Section 2.3 | First-order Lagrangians $L = -H + p^{\mathrm{T}} M \dot{x}$, noncanonical symplectic forms, Poisson brackets, and canonical/congruence transformations | [`firstOrderLagrangian`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`noncanonicalSymplecticForm`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`poissonBracket_noncanonicalSymplecticForm`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`noncanonicalSymplecticMatrix_poisson_sign_erratum`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`isSymplectomorphism_canonicalTransform`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`isSymplectomorphism_congruenceTransform`](Papers/arxiv_2304_08531/SymplecticMechanics.lean) |
| Section 2.3–2.4 | Circuit Lagrangian, Euler–Lagrange equations, left/right null constraints, presymplectic reduction, and smooth closed two-forms | [`circuitLagrangian`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`circuitEulerLagrange_iff`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`left_null_constraint`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`right_null_constraint`](Papers/arxiv_2304_08531/SymplecticMechanics.lean), [`circuitPresymplecticBilin`](Papers/arxiv_2304_08531/SymplecticReduction.lean), [`circuitQuotientSymplecticForm`](Papers/arxiv_2304_08531/SymplecticReduction.lean), [`isSymplectomorphism_forestSubspaceQuotientEquiv`](Papers/arxiv_2304_08531/SymplecticReduction.lean) |
| Section 2.5 & Appendix A.2 (Eqs. (A15)–(A20)) | Spanning-forest fundamental-path matrices $K_{ef}(\mathcal{T})$, loop charge constraints, conjugate coordinates $(Q_f, \Phi_f)$, and non-compact Darboux reduction | [`fundPathMatrix`](Papers/arxiv_2304_08531/CanonicalReduction.lean), [`forestCharges`](Papers/arxiv_2304_08531/CanonicalReduction.lean), [`forestFluxes`](Papers/arxiv_2304_08531/CanonicalReduction.lean), [`kineticPairing_eq_forest_pairing`](Papers/arxiv_2304_08531/CanonicalReduction.lean), [`exists_forestCoordinates`](Papers/arxiv_2304_08531/CanonicalReduction.lean), [`isSymplectomorphism_forestCotangentEquiv`](Papers/arxiv_2304_08531/ForestTransition.lean) |
| Appendix A.2 (Theorem 10, Eqs. (A21)–(A30)) | Spanning-forest transition matrices $\Sigma_{\mathbb{Z}}(F, F')$, cocycle laws, unimodularity, symplectomorphism invariance, single-edge exchange factorization, and exchange connectivity | [`forestTransitionMatrixInt`](Papers/arxiv_2304_08531/ForestTransition.lean), [`det_forestTransitionMatrixInt_eq_one_or_neg_one`](Papers/arxiv_2304_08531/ForestTransition.lean), [`isSymplectomorphism_forestPhaseEquiv`](Papers/arxiv_2304_08531/ForestTransition.lean), [`forestTransitionMatrix_singleEdge_factorization`](Papers/arxiv_2304_08531/ForestTransition.lean), [`exists_single_edge_exchange_chain`](Papers/arxiv_2304_08531/ForestTransition.lean) |
| Section 3 & Appendix A.2 (Observations 11–12) | Periodic flux identification $\Phi_i \sim \Phi_i + \phi_0$ on torus/cylinder quotients and cohomological obstruction to exact primitive one-forms | [`PeriodicFluxQuotient`](Papers/arxiv_2304_08531/SymplecticReduction.lean), [`isSymplectic_periodicFluxQuotientTwoForm`](Papers/arxiv_2304_08531/SymplecticReduction.lean), [`notMem_exactForms_of_isSymplectic_pi_addCircle`](Papers/arxiv_2304_08531/SymplecticReduction.lean), [`notMem_exactForms_of_isSymplectic_torus`](Papers/arxiv_2304_08531/SymplecticReduction.lean) |
| Appendix A.2 (Theorem 13, Eqs. (A34)–(A38)) | Capacitively shunted island Noether charges, Euler–Lagrange conservation, zero-sum identity, and linear independence | [`Circuit.capShuntedIslands`](Papers/arxiv_2304_08531/CircuitGraph.lean), [`islandNoetherCharge`](Papers/arxiv_2304_08531/SymplecticReduction.lean), [`hasDerivAt_islandNoetherCharge_of_eulerLagrange`](Papers/arxiv_2304_08531/SymplecticReduction.lean), [`islandNoetherCharge_const_of_eulerLagrange`](Papers/arxiv_2304_08531/SymplecticReduction.lean), [`sum_islandNoetherCharge_eq_zero`](Papers/arxiv_2304_08531/SymplecticReduction.lean), [`finrank_span_islandNoetherChargeLinear`](Papers/arxiv_2304_08531/SymplecticReduction.lean) |
| Section 3 & Appendix A.2 (Theorem 10) | Non-compact canonical commutation relations $[\hat{\Phi}_i, \hat{Q}_j] = \mathrm{i}\hbar \delta_{ij}$ on Schwartz space, invertible linear forest transformations, and periodic flux-phase operators on circle Sobolev spaces | [`fluxOperator`](Papers/arxiv_2304_08531/Quantization.lean), [`chargeOperator`](Papers/arxiv_2304_08531/Quantization.lean), [`commutator_flux_charge`](Papers/arxiv_2304_08531/Quantization.lean), [`commutator_transformedFlux_transformedCharge`](Papers/arxiv_2304_08531/Quantization.lean), [`periodicFluxPhaseHarmonicOp`](Papers/arxiv_2304_08531/Quantization.lean), [`compactReducedChargeOp`](Papers/arxiv_2304_08531/Quantization.lean), [`commutator_periodicFluxPhaseHarmonic_compactCharge`](Papers/arxiv_2304_08531/Quantization.lean) |
| Sections 1.1, 2.5, 4.1–4.2 & Appendix B | Finite circuit constructors and worked benchmarks: parallel $C_1$–$C_2$–$L$ circuit, two-forest circuit, series-inductor QPS and series-capacitor JJ/inductor circuits, dualmon qubit, and redundant-mode quantization | [`finCircuit`](Papers/arxiv_2304_08531/FiniteCircuits.lean), [`twoNodeSingleCapCircuit`](Papers/arxiv_2304_08531/FiniteCircuits.lean), [`parallelCapIndCircuit`](Papers/arxiv_2304_08531/Examples.lean), [`fig2Circuit`](Papers/arxiv_2304_08531/CircuitGraph.lean), [`seriesInductorQpsCircuit`](Papers/arxiv_2304_08531/Examples.lean), [`seriesCapJjCircuit`](Papers/arxiv_2304_08531/Examples.lean), [`dualmonCircuit`](Papers/arxiv_2304_08531/Examples.lean), [`seriesCapIndQuantumHamiltonian`](Papers/arxiv_2304_08531/Examples.lean) |
| Sections 4.3–4.7 | Worked benchmarks: offset-charge transmon (CPB), external-flux-biased fluxonium, flux-tunable transmon with time-dependent flux, singular and regularized QPS circuits, and nodal capacitance matrix reduction | [`cpbCircuit`](Papers/arxiv_2304_08531/Benchmarks.lean), [`fluxoniumCircuit`](Papers/arxiv_2304_08531/Benchmarks.lean), [`tunableTransmonCircuit`](Papers/arxiv_2304_08531/Benchmarks.lean), [`singularQpsCircuit`](Papers/arxiv_2304_08531/Benchmarks.lean), [`regularizedQpsCircuit`](Papers/arxiv_2304_08531/Benchmarks.lean), [`nodalFluxLagrangian_of_linearCap`](Papers/arxiv_2304_08531/SymplecticMechanics.lean) |
