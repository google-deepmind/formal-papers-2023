# Spectral Properties of the Laplacian of Temporal Networks Following a Constant Block Jacobi Model

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the mathematical theory in `arXiv:2301.13159v1` by Zhana Kuncheva and
Ognyan Kounchev.

## Source & Attribution

- **Title**: *Spectral properties of the Laplacian of temporal networks following a constant block Jacobi model*
- **Authors**: Zhana Kuncheva and Ognyan Kounchev
- **Copyright**: Copyright © 2023 Zhana Kuncheva and Ognyan Kounchev (retained under CC BY 4.0)
- **Source**: https://arxiv.org/abs/2301.13159 (`arXiv:2301.13159v1`, submitted 2023-01-12)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) —
  canonical URL: https://creativecommons.org/licenses/by/4.0/, full legal code:
  https://creativecommons.org/licenses/by/4.0/legalcode
- **Disclaimer of Warranties**: The original preprint is licensed without warranties of any kind, as
  set forth in Section 5 of CC BY 4.0 (https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: The Lean 4 modules (`Papers/arxiv_2301_13159/` and
  `Papers/arxiv_2301_13159/*.lean`) and companion documentation (`README.md`)
  constitute an AI-generated formalization adapted from `arXiv:2301.13159v1`, translating and
  formalizing its mathematical definitions, propositions, theorems, and proofs in Lean 4 (including
  localized statement refinements documented in `## Formalization Notes`). No endorsement by or
  affiliation with the original authors or copyright holders is implied.

## Scope

- **Sections 2, 3, and 4.1 (Eq. (12))**:
  All mathematical definitions, algebraic decompositions, spectral theorems, eigenvalue ordering
  bounds, block-sinusoid eigenvector constructions, multiplicity parity characterizations, and
  quantitative invariant-subspace least-squares approximation and $O(\omega)$ perturbation bounds
  are formalized over genuine finite simple graphs (`SimpleGraph V`), block matrices
  (`Matrix (Fin T × V) (Fin T × V) ℝ`), and Euclidean spaces (`EuclideanSpace ℝ (Fin T × V)`).
- **Sections 4.2 and 4.3**: These subsections report empirical simulation plots on random
  Erdős–Rényi and Sales-Pardo benchmark networks (which the authors explicitly note await further
  rigorous theoretical justification) and contain no formal theorem statements.

## Section-to-Module Mapping

| Source section (`arXiv:2301.13159v1`) | Lean module | Summary of formalized content |
| :--- | :--- | :--- |
| Section 2 (Eqs. (1)–(2)) | `Papers/arxiv_2301_13159/Defs.lean` | Core definitions for multilayer temporal networks with diagonal ordinal couplings, normalized supra-Laplacian $\mathcal{L} = \mathcal{D}^{-1/2}(\mathcal{D} - \mathcal{A})\mathcal{D}^{-1/2}$, uncoupled layer-zero vectors $\{V^t\}$, and periodic constant block Jacobi blocks $\widetilde{L}$ and $\widetilde{L}_W = -\omega(D + 2\omega I)^{-1}$. |
| Section 2 | `Papers/arxiv_2301_13159/SupraLaplacianTheory.lean` | Block Jacobi and block-circulant properties, positive semidefiniteness and quadratic forms of general multilayer supra-Laplacians, decomposition $\mathcal{L}^0 = \bigoplus_{t=1}^T L^t$ with $T$-dimensional kernel, and structural properties of the constant block Jacobi supra-Laplacian. |
| Section 3 (Eqs. (3)–(8), Theorem 1) | `Papers/arxiv_2301_13159/BlockFourierTransform.lean` | Three-term cyclic block recurrence, block DFT and inverse DFT, unitary block diagonalization, Theorem 1 (characteristic polynomial factorization, complex/real spectrum unions, algebraic and geometric multiplicity sums, and eigenvalue multiset decomposition), fiber reflection symmetry, and repaired odd/even-$T$ multiplicity parity laws. |
| Section 3 (Eqs. (10)–(11), lines 506–515) | `Papers/arxiv_2301_13159/FourierSpectrum.lean` | Spectrum and multiplicity corollaries for `constBlockJacobiSupraLap`, complex and real block-sinusoid eigenvectors (`blockExpVec`, `blockCosVec`, `blockSinVec`) with 2D eigenspaces at paired modes, $\dim \ker \mathcal{L} = 1$ on connected graphs, and $K_2$ multiplicity parity counterexamples plus universal refutations. |
| Section 3 (Eq. (9), Proposition 3) & Section 4 (Fig. 5) | `Papers/arxiv_2301_13159/EigenvalueOrdering.lean` | Golub–Van Loan Weyl bounds on ascending eigenvalues, Proposition 3 monotonicity of $\lambda_j^{(k)}$ on $0 \le k \le \lfloor T / 2 \rfloor$ for $\omega \ge 0$ and antitone symmetry on the second half-period, exact $d$-regular shift formula, and Proof 4 of Proposition 3 proof-display counterexamples plus universal refutation. |
| Section 4.1 (Eq. (12)) | `Papers/arxiv_2301_13159/EigenvectorApproximation.lean` | Least-squares projection error $\min_{\{\alpha_t\}} \lVert v - \sum_{t=1}^T \alpha_t V^t \rVert$ onto $\ker \mathcal{L}^0$, exact vanishing on regular graphs, positive uncoupled spectral gap coercivity, and quantitative upper and lower eigenvector approximation bounds. |
| Section 4.1 | `Papers/arxiv_2301_13159/PerturbationBounds.lean` | Explicit $O(\omega)$ operator-norm perturbation bounds for constant block Jacobi and general time-varying ordinal couplings, $\varepsilon$-$\omega$ and $\omega \to 0^+$ convergence, and non-regular connected intended-domain witness on `SimpleGraph.pathGraph 3`. |
| Paper umbrella | `Papers/arxiv_2301_13159/` | Public umbrella module re-exporting all seven modules with end-to-end documentation and source correspondence. |

## Formalization Notes

Two localized mathematical observations arose while formalizing Section 3 of `arXiv:2301.13159v1`
(`2022-01-10_Final_draft.tex`), both accompanied by standard-axiom counterexamples on the
connected complete graph $K_2$ (`⊤ : SimpleGraph (Fin 2)`) satisfying all standing assumptions of
the paper and by sharp repaired Lean 4 theorems:

1. **Sign and degree normalization in Proof 4 of Proposition 3 (`2022-01-10_Final_draft.tex:421`–`428`, `arXiv:2301.13159v1`)**:
   The statement of Proposition 3 — that for $\omega \ge 0$, the $j$-th ascending eigenvalue
   $\lambda_j^{(k)}$ of the Fourier fiber $\widetilde{L} + 2\cos\left(k\frac{2\pi}{T}\right)\widetilde{L}_W$
   is nondecreasing in $k$ on the first half-period — holds unconditionally for every finite simple
   graph $G$. However, the final paragraph of Proof 4 remarks that the eigenvalues of
   $\widetilde{L}_W$ are nonnegative and coincide with the weights $\omega_j^{t,p}$, writing for
   constant $\omega$:
   $$\lambda_j^{(k)} = \lambda_j(\widetilde{L}) + 2\cos\left(k\frac{2\pi}{T}\right)\omega.$$
   In fact, from Section 2 (`2022-01-10_Final_draft.tex:232`–`233`),
   $\widetilde{L}_W = -\omega (D + 2\omega I)^{-1}$ has strictly negative eigenvalues
   $-\frac{\omega}{d_i + 2\omega}$ whenever $\omega > 0$
   (`Papers.arxiv_2301_13159.jacobiOffDiagBlock_eigenvaluesInc_neg`). Combining the minus sign in
   $\widetilde{L}_W$ with the decrease of $\cos\left(k\frac{2\pi}{T}\right)$ on
   $0 \le k \le \lfloor T / 2 \rfloor$ makes the fiber difference
   $2\left(\cos\left(k_1\frac{2\pi}{T}\right) - \cos\left(k_2\frac{2\pi}{T}\right)\right)\omega(D + 2\omega I)^{-1}$
   positive semidefinite for $0 \le k_1 \le k_2 \le \lfloor T / 2 \rfloor$, proving Proposition 3
   directly via Weyl's inequality (`Papers.arxiv_2301_13159.jacobiFiberEigenvalue_mono_first_half`,
   with odd/even specializations
   `Papers.arxiv_2301_13159.jacobiFiberEigenvalue_mono_odd_sub_one`,
   `Papers.arxiv_2301_13159.jacobiFiberEigenvalue_mono_odd`,
   `Papers.arxiv_2301_13159.jacobiFiberEigenvalue_mono_even_sub_one`, and
   `Papers.arxiv_2301_13159.jacobiFiberEigenvalue_mono_even`). On a $d$-regular graph, the exact
   identity is $\lambda_j^{(k)} = \lambda_j(\widetilde{L}) - \frac{2\omega}{d + 2\omega}\cos\left(k\frac{2\pi}{T}\right)$
   (`Papers.arxiv_2301_13159.IsRegularOfDegree.jacobiFiberEigenvalue_eq`). On $K_2$ with
   $\omega = 1$, `Papers.arxiv_2301_13159.counterexample_prop2_proof_shift_formula_fin2` proves at
   $T = 3, k = 0, j = 0$ that $\lambda_0^{(0)} = 0 \neq \frac{8}{3} = \lambda_0(\widetilde{L}) + 2\cos(0)\cdot 1$,
   `Papers.arxiv_2301_13159.counterexample_prop2_proof_shift_decreases_fin2` proves that passing
   from $k = 0$ to $k = 1$ strictly increases $\lambda_0^{(k)}$ at $T = 3$ and $T = 5$ whereas
   $\lambda_0(\widetilde{L}) + 2\cos\left(k\frac{2\pi}{T}\right)\omega$ strictly decreases, and
   `Papers.arxiv_2301_13159.not_prop2_proof_shift_formula` universally refutes the unnormalized
   shift display under all standing assumptions.

2. **Unpaired boundary Fourier modes in the multiplicity parity discussion (`2022-01-10_Final_draft.tex:506`–`515`, `arXiv:2301.13159v1`)**:
   Using the fiber symmetry
   $\widetilde{L} + 2\cos\left(k\frac{2\pi}{T}\right)\widetilde{L}_W = \widetilde{L} + 2\cos\left((T - k)\frac{2\pi}{T}\right)\widetilde{L}_W$,
   the prose states that for odd $T$ unique eigenvalues occur only at $k = \frac{T - 1}{2} - 1$, and
   for even $T$ all eigenvalues have even multiplicity. Under the involution
   $k \mapsto (T - k) \bmod T$ on $\{0, \dots, T - 1\}$, the fixed points satisfy
   $2k \equiv 0 \pmod T$: for **odd** $T$, the sole unpaired mode is $k = 0$ (whereas
   $k = \frac{T - 1}{2} - 1$ for $T \ge 5$ pairs with $T - k$), and for **even** $T$, both $k = 0$
   and the Nyquist mode $k = \frac{T}{2}$ are unpaired. In particular, on every connected graph on
   $N \ge 2$ vertices with $T \ge 1$ and $\omega > 0$, $\dim \ker \mathcal{L} = 1$
   (`Papers.arxiv_2301_13159.Connected.finrank_ker_constBlockJacobiSupraLap_eq_one`), arising
   exclusively from $k = 0$. The sharp factorizations and parity criteria are proved in
   `Papers.arxiv_2301_13159.charpoly_periodicBlockJacobi_of_odd`,
   `Papers.arxiv_2301_13159.even_finrank_eigenspace_periodicBlockJacobi_of_odd`,
   `Papers.arxiv_2301_13159.charpoly_periodicBlockJacobi_of_even`, and
   `Papers.arxiv_2301_13159.even_finrank_eigenspace_periodicBlockJacobi_of_even`. On $K_2$ with
   $\omega = 1$, `Papers.arxiv_2301_13159.counterexample_even_layers_odd_multiplicity_fin2` and
   `Papers.arxiv_2301_13159.not_forall_even_multiplicity_even_layers` exhibit $0$ with odd
   multiplicity $1$ at $T = 4$, while
   `Papers.arxiv_2301_13159.counterexample_odd_layers_midpoint_not_unique_fin2` and
   `Papers.arxiv_2301_13159.not_simple_eigenvalues_at_odd_sub_one` exhibit a fiber eigenvalue at
   $T = 5$, $k = 1 = \frac{5 - 1}{2} - 1$ with eigenspace dimension at least $2$.
