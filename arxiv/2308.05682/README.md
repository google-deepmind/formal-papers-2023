# Complex Eigenvalue Density of the Wigner Reaction Matrix with Absorption

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Yan V. Fyodorov, *"On the density of complex eigenvalues of Wigner reaction matrix in a disordered or chaotic system with absorption"* (`arXiv:2308.05682v1`), formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Formalizing Yan V. Fyodorov, *"On the density of complex eigenvalues of Wigner reaction matrix in a disordered or chaotic system with absorption"* (`arXiv:2308.05682v1`, `K-eigenvalues.tex`) identified eight mathematical and typographical discrepancies in the preprint. Each discrepancy is documented below with a verified counterexample in `Papers/arxiv-2308.05682/ErrataExamples.lean`, `Papers/arxiv-2308.05682/ConnectedSlitJump.lean`, or `Papers/arxiv-2308.05682/ConnectedSlitRemark2.lean`, and repaired in the main formalization.

### 1. Omitted Factor $q$ in the Connected $\sigma$-Model Kernel (Eqs. `corrG`, `corrGperf1`, `corrGperf2`)

- **Source location**: `K-eigenvalues.tex`, Section 2.2, lines 249–250 (`corrG`), lines 260–261 (`corrGperf1`), and line 266 (`corrGperf2`).
- **Note**: The linear-in-$\lambda$ and linear-in-$\lambda_1$ terms in the numerator and denominator of the channel product are printed as $2\pi\nu(E)\gamma_c\lambda$ and $2\pi\nu(E)\gamma_c\lambda_1$ (and $2\gamma_c\lambda_1$ after specializing to $E = 0$, $\pi\nu(0) = 1$, $\gamma_c = \gamma$), omitting the factor $q$ that appears in the subsequent Fourier transform $\sqrt{q^2 + 2\gamma\lambda_1 q + \gamma^2}$ (line 270) and in the Cartan variable $\tilde{x} = (p^2 + q^2 + \gamma^2)/(2\gamma q)$ (Eq. `xtilddef`).
- **Counterexample (`erratum_corrG_missing_q`)**: At $(p, q, \gamma, \lambda, \lambda_1) = (0, 2, 1, 0, 2)$, the printed formula without $q$ gives $1 - \frac{2 \cdot 2 \cdot 1 \cdot (2 - 0)}{0^2 + 2^2 + 2 \cdot 1 \cdot 2 + 1^2} = \frac{1}{9}$, whereas $\frac{\tilde{x} + \lambda}{\tilde{x} + \lambda_1} = \frac{5/4 + 0}{5/4 + 2} = \frac{5}{13} \ne \frac{1}{9}$. With the factor $q$ restored ($2\gamma q \lambda_1$), the identity holds identically (`corrGperf1_with_q_eq`).

### 2. Denominator Subscript Typo in the Two-Channel Non-Equivalent Formula (Eq. `twochannonequiv`)

- **Source location**: `K-eigenvalues.tex`, Section 2.2, line 396 (`twochannonequiv`).
- **Note**: Inside the single integral over $\lambda \in [-1, 1]$, the second bracketed integrand is printed as $\frac{\mathcal{F}(\lambda, x_1)}{x_2 - \lambda_2} + \frac{\mathcal{F}(\lambda, x_2)}{x_1 - \lambda_1}$, swapping $x_1, x_2$ and introducing undefined subscripts $\lambda_1, \lambda_2$ in place of the integration variable $\lambda$. Partial-fraction decomposition of $\frac{(\tilde{x}_1 + \lambda)(\tilde{x}_2 + \lambda)}{(\tilde{x}_1 + \lambda_1)(\tilde{x}_2 + \lambda_1)}$ yields $\frac{\mathcal{F}(\lambda, x_1)}{x_1 - \lambda} + \frac{\mathcal{F}(\lambda, x_2)}{x_2 - \lambda}$.
- **Counterexample (`erratum_twoChannel_index_typo`)**: On $\mathcal{F}(\lambda, x) = 1$ at $(\gamma_1, \gamma_2, u, v) = (1, 2, 1, 2)$ (where $x_1 = 3/2$ and $x_2 = 9/8$), substituting constant $(\lambda_1, \lambda_2) = (0, 0)$ into the printed expression yields $\frac{2}{9/8} + \frac{2}{3/2} = \frac{28}{9}$, whereas the exact integral $\int_{-1}^1 \left(\frac{1}{3/2 - \lambda} + \frac{1}{9/8 - \lambda}\right) d\lambda = \ln 5 + \ln 17 \ne \frac{28}{9}$.

### 3. Omitted Absorption Factor $y$ in the Zero-Dimensional Single-Channel Density (Eq. `singlechan0d`)

- **Source location**: `K-eigenvalues.tex`, Section 2.2, line 438 (`singlechan0d`).
- **Note**: The exponential prefactor is printed as $e^{-x_\gamma}$ rather than $e^{-y x_\gamma}$. Differentiating $\int_{-1}^1 \frac{e^{-y(x - \lambda)}}{x - \lambda}\,d\lambda$ produces $e^{-y x_\gamma}$, which is also required for the total eigenvalue count $\int_0^\infty \int_{-\infty}^\infty \rho_{0d, M=1}(u, v)\,du\,dv = 1$.
- **Counterexample (`erratum_zeroDimOneChannel_missing_y`)**: While `densityZeroDimOneChannel y γ u v` with $e^{-y x_\gamma}$ integrates to $1$ for every $y > 0, \gamma > 0$ (`integral_densityZeroDimOneChannel_eq_one`), replacing $e^{-y x_\gamma}$ by $e^{-x_\gamma}$ at $(y, \gamma) = (2, 1)$ yields a double integral strictly unequal to $1$.

### 4. Omitted Absorption Factors $y$ in the Zero-Dimensional Two-Channel Density (Eq. `2chan0dequiv`)

- **Source location**: `K-eigenvalues.tex`, Section 2.2, line 442 (`2chan0dequiv`).
- **Note**: Three factors of $y$ are omitted in the printed expression: $e^{-x_\gamma}$ instead of $e^{-y x_\gamma}$, $\sinh y\,[y(x_\gamma^2 - 1) - 2 x_\gamma]$ instead of $\sinh y\,[y^2(x_\gamma^2 - 1) - 2 y x_\gamma]$, and $\sinh(1 - y x_\gamma)$ instead of $\sinh y\,(1 - y x_\gamma)$.
- **Counterexample (`erratum_zeroDimTwoChannel_missing_y`)**: At $(y, \gamma, u, v) = (2, 1, 0, 1)$ (where $x_\gamma = 1$), the printed formula evaluates to $\frac{e^{-1}}{2\pi}(-2\sinh 2 + 2(2\cosh 2 - \sinh(-1)))$, which differs from the exact value $\frac{e^{-2}}{2\pi}(-2\sinh 2 + 2(2\cosh 2 + \sinh 2))$ of `densityZeroDimTwoChannel 2 1 0 1`.

### 5. Additional Non-Resonance Hypothesis for Vanishing Off-Diagonal Slit Jumps (`Section 2.1`)

- **Source location**: `K-eigenvalues.tex`, Section 2.1, lines 210–211.
- **Note**: The text states that assuming all eigenvalues are distinct ($u_c - i v_c \ne u_{c'} - i v_{c'}$ for $c \ne c'$) implies that the off-diagonal slit jump across $q = -w$ ($w > 0$) vanishes ($\delta\tilde{C}^{(off)}_\alpha(k, w > 0) = 0$). However, the off-diagonal denominator in Eq. `corr3off` vanishes at $q = -w$ precisely when $u_c = u_{c'}$ and $2w = v_c + v_{c'}$, which can occur even when $v_c \ne v_{c'}$ (so $u_c - i v_c \ne u_{c'} - i v_{c'}$). The sharp non-resonance condition is $u_c \ne u_{c'} \lor 2w \ne v_c + v_{c'}$ (`fourierSpectralOffDiag_slit_jump_eq_zero_of_ne`), which is in particular satisfied when the real parts $u_c$ are pairwise distinct (`fourierSpectralOffDiag_slit_jump_eq_zero`).
- **Counterexamples (`erratum_offDiag_distinct_eigenvalues_midpoint_jump`, `erratum_offDiag_distinct_eigenvalues_distributional_limit`)**: For $M = 2$ with $u = (0, 0)$ and $v = (1, 3)$, the eigenvalues $-i$ and $-3i$ are distinct, yet at $k = 1$ and the midpoint $w = 2 > 0$, the pointwise jump across $q = -2 \mp i\varepsilon$ equals $i(e^1 + e^{-1})\cos(\varepsilon)/\varepsilon \ne 0$ (e.g. at $\varepsilon = 1$), and its distributional limit as $\varepsilon \to 0^+$ against any compactly supported continuous $\varphi$ with $\mathrm{supp}\,\varphi \subset (0, \infty)$ is $i\pi(e^1 + e^{-1})\varphi(2)$ (strictly nonzero on a tent function supported in $[1, 3]$).

### 6. Channel-Index Typo and Equivalent-Channel Multiplicity in Eq. `corrSUSYdisc`

- **Source location**: `K-eigenvalues.tex`, Section 2.2, line 241 (`corrSUSYdisc`), line 256, and line 363.
- **Note**:
  1. In the second sum over $b = 1, \dots, M$ in Eq. `corrSUSYdisc`, the real shift is printed as $\gamma_c \frac{E}{2}$ instead of $\gamma_b \frac{E}{2}$.
  2. At $E = 0$, $\pi\nu(0) = 1$, lines 256 and 363 state that analytic continuation of Eq. `corrSUSYdisc` yields $\rho^{(disc)}(u, v) = \sum_{c=1}^M \delta(u)\delta(v - \gamma_c)$. Because Eq. `corrSUSYdisc` is a double sum $\left(\sum_c\right)\left(\sum_b\right)$, its off-diagonal $c \ne b$ terms contribute only zero slit jump when the $\gamma_c$ are distinct (`fourierSpectralOffDiag_slit_jump_eq_zero_of_ne`), leaving only the diagonal sum `sigmaDisconnectedDiagKernel` (`tendsto_fourier_inversion_sigmaDisconnectedDiag`), whereas for $M$ equivalent channels $\gamma_c = \gamma$ ($M \ge 2$) all terms share $(u_c, v_c) = (0, \gamma)$ and the full double sum `sigmaDisconnectedKernel` equals $M$ times `sigmaDisconnectedDiagKernel`, producing $M^2 \delta(u)\delta(v - \gamma)$ rather than $M \delta(u)\delta(v - \gamma)$.
- **Counterexamples (`erratum_corrSUSYdisc_gamma_c_typo`, `erratum_corrSUSYdisc_offdiag_equivChannels`)**: At $(E, \nu, M, \gamma, p, q) = (2, 1/\pi, 2, (1, 2), 1, 1)$, the printed $b$-sum with $\gamma_c$ evaluates to $197/300 - i/50 \notin \mathbb{R}$, whereas `sigmaDisconnectedKernel` evaluates to $13/20$. At $E = 0$, $\nu = 1/\pi$, $M = 2$, $\gamma = (1, 1)$, `sigmaDisconnectedKernel` equals $2 \cdot \mathrm{sigmaDisconnectedDiagKernel} = \frac{4}{p^2 + (q+1)^2}$ (evaluating to $1 \ne 1/2$ at $(p, q) = (0, 1)$), so its Fourier inversion yields $4\psi(0)\varphi(1) \ne \sum_{c=1}^2 \psi(0)\varphi(\gamma_c)$ whenever $\psi(0)\varphi(1) \ne 0$.

### 7. Omitted Factor $-i$ in the Connected Slit Jump (Eq. `slitphiB`)

- **Source location**: `K-eigenvalues.tex`, Section 2.2, line 280 (`slitphiB`).
- **Note**: The slit jump $\delta\phi(k, v > 0) = \lim_{\varepsilon \to 0^+}(\phi(k, -v - i\varepsilon) - \phi(k, -v + i\varepsilon))$ is printed on line 280 as $\pi\gamma\left(\frac{\partial^2}{\partial v^2} - k^2\right) v \frac{\cos(k s)}{s}\,\theta(2\gamma\lambda_1 v - v^2 - \gamma^2)$, omitting the imaginary factor $-i$ (where $s = \sqrt{2\gamma\lambda_1 v - v^2 - \gamma^2}$). Inside the cut, $a(-v \mp i\varepsilon) \to \mp i s$, so the difference across the branch cut carries $-2i$ and yields $-i\pi\gamma\left(\frac{\partial^2}{\partial v^2} - k^2\right)\left(v\frac{\cos(k s)}{s}\right)$ (`phiKernel_slit_jump_inside`), which together with the $(2\pi^2 i)^{-1}$ prefactor from Eq. `slitdiagB` and the $(2\pi)^{-1}$ Fourier normalization yields the real prefactor $(4\pi)^{-1}$ in Eq. `denKcontFINA`.
- **Counterexample (`erratum_slitphiB_missing_neg_I` in `ConnectedSlitJump.lean`)**: At $(\gamma, \lambda_1, k, v) = (1, 2, 0, 1)$, the printed right-hand side evaluates to the strictly positive real number $\frac{\pi}{4\sqrt{2}}$, whereas $\lim_{\varepsilon \to 0^+}(\phi(0, -1 - i\varepsilon) - \phi(0, -1 + i\varepsilon)) = -i\frac{\pi}{4\sqrt{2}} \notin \mathbb{R}$.

### 8. Branch-Side Sign Condition for the Complex Cartan Variable in Remark 2

- **Source location**: `K-eigenvalues.tex`, Section 2.2, Remark 2, line 378.
- **Note**: Line 378 states unconditionally that substituting $u \to p$ and $q \to -v - i 0$ into $\tilde{x} = \frac{p^2 + q^2 + \gamma^2}{2\gamma q}$ implies $\tilde{x} \to -x_\gamma + i 0$. Expanding at $p = u \in \mathbb{R}$ and $q = -v - i\varepsilon$ gives $\mathrm{Im}\,\tilde{x}(u, -v - i\varepsilon) = \frac{\varepsilon(u^2 + \gamma^2 - v^2 - \varepsilon^2)}{2\gamma(v^2 + \varepsilon^2)}$ (`cartanVarComplex_neg_sub_I_eq`), which is positive for small $\varepsilon > 0$ only on the regime $v^2 < u^2 + \gamma^2$ (`cartanVarComplex_neg_sub_I_im_pos`), whereas on the complementary regime $u^2 + \gamma^2 \le v^2$ (with $\gamma > 0$), $\mathrm{Im}\,\tilde{x}(u, -v - i\varepsilon) < 0$ for every $\varepsilon > 0$ (approaching $-x_\gamma - i 0$).
- **Counterexample (`erratum_remark2_cartanVarComplex_im_neg` in `ConnectedSlitRemark2.lean`)**: For every $\gamma > 0$, $u^2 + \gamma^2 \le v^2$, and $\varepsilon > 0$, $\mathrm{Im}\,\tilde{x}(u, -v - i\varepsilon) < 0$. In particular, at $(\gamma, u, v) = (1, 0, 2)$ (where $x_\gamma = 5/4 > 1$), both $\mathrm{Im}\,\tilde{x} < 0$ and $\mathrm{Im}(\tilde{x}/(\tilde{x} + 2)) < 0$ hold for every $\varepsilon > 0$, opposite in sign to $\mathrm{Im}((-5/4 + i\varepsilon)/(-5/4 + i\varepsilon + 2)) > 0$.

## Source & Attribution

- **Title**: *On the density of complex eigenvalues of Wigner reaction matrix in a disordered or chaotic system with absorption*
- **Author(s)**: Yan V. Fyodorov
- **Copyright**: Copyright © 2023 Yan V. Fyodorov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.05682 (`arXiv:2308.05682v1`); arXiv cond-mat.dis-nn (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- Every mathematical derivation in Sections 1–2.1 and Appendices A–B, as well as every deduction in Section 2.2 starting from the explicit analytic nonlinear $\sigma$-model integral expressions (`corrSUSYdisc` and `corrSUSYcon`) — including matrix spectral theorems, Fourier transforms, branch-cut slit jumps, distributional Fourier inversion, Cartan Jacobian coordinate changes, two-dimensional integration by parts, combinatorial Leibniz collapse, Cartan Laplacian transformations, boundary delta cancellation, Remark 2 cut-jump limits, zero-dimensional formulas ($M = 1, 2$) with end-to-end strictly-positive bridge witness, the two-channel non-equivalent formula ($\gamma_1 \ne \gamma_2$), and the quasi-1D modified Bessel derivation — is formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).
- As in the paper itself, the physics supersymmetry/Grassmann mapping from a microscopic random matrix ensemble to the nonlinear $\sigma$-model integral representations (`corrSUSYdisc` and `corrSUSYcon` in Section 2.2) is taken at its explicit analytic integral definition rather than derived from Grassmann supermatrix integration.
- Eight mathematical/typographical discrepancies in `arXiv:2308.05682v1` identified during formalization are documented with verified counterexamples in `## Formalization Notes`, `Papers/arxiv-2308.05682/ErrataExamples.lean`, `Papers/arxiv-2308.05682/ConnectedSlitJump.lean`, and `Papers/arxiv-2308.05682/ConnectedSlitRemark2.lean`.

## Module Map

| Module | Source correspondence (`K-eigenvalues.tex`) | Content |
|:--- |:--- |:--- |
| `Papers/arxiv_2308_05682/` | Umbrella | Public export of all modules in `Papers.arxiv_2308_05682`. |
| `Papers/arxiv-2308.05682/Defs.lean` | Eqs. (1)–(16), (18)–(29) | Tight-binding Hamiltonian, Wigner reaction matrix, Heidelberg $S$-matrix, two-resolvent trace correlator, Cartan coordinate $x_\gamma(u, v)$, differential operators, $\sigma$-model kernels, and explicit densities. |
| `Papers/arxiv-2308.05682/WignerMatrix.lean` | Section 1, Eqs. (1)–(3) | Tight-binding Hermiticity/adjacency specialization, Hermiticity/unitarity at zero absorption ($\alpha = 0$), lower-half-plane eigenvalues ($\mathrm{Im}\,K_c < 0$) and contraction ($\Vert S x \Vert \le \Vert x \Vert$) for $\alpha > 0$, and top-left resolvent minor identification. |
| `Papers/arxiv-2308.05682/SpectralResolvent.lean` | Section 2.1, Eqs. (5)–(9) | Spectral decomposition for diagonal and similarity-diagonalizable $K$-matrices, partial fractions, and Lorentzian/Cauchy Fourier transforms for $q > 0$. |
| `Papers/arxiv-2308.05682/SlitJumpInversion.lean` | Section 2.1, Eqs. (10)–(12); Section 2.2 | Branch-cut jump across $q = -v \mp i\varepsilon$, Poisson-kernel limit, sharp off-diagonal non-resonance criterion, Fourier inversion, and disconnected $\sigma$-model reduction. |
| `Papers/arxiv-2308.05682/SigmaModel.lean` | Section 2.2, Remarks 1–2 | Equivalent forms of $\mathcal{R}_M$, binomial-Leibniz collapse to $\rho^{(con)}_M(u, v)$, and Cartan radial Laplacian identity $\Delta_{u,v} \Phi(x_\gamma) = v^{-2} \mathcal{L}_{x_\gamma} \Phi(x_\gamma)$. |
| `Papers/arxiv-2308.05682/BoundaryCancellation.lean` | Appendix A | Boundary limit $\lim_{x \to 1^+} (x^2 - 1)\Phi'(x) = -2$ and two-dimensional polar delta-function cancellation of $\rho^{(disc)}$. |
| `Papers/arxiv-2308.05682/ZeroDimAndTwoChannel.lean` | Section 2.2, Eqs. (24)–(28) | Closed-form zero-dimensional eigenvalue densities $\rho_{0d, M=1}(u, v)$ and $\rho_{0d, M=2}(u, v)$ (with strict positivity), plus the two-channel non-equivalent density $\rho_{\gamma_1, \gamma_2}(u, v)$, confluent limit $\gamma_2 \to \gamma_1$, and joint witness. |
| `Papers/arxiv-2308.05682/QuasiOneDimBessel.lean` | Remark 3, Appendix B | Quasi-1D energy scale $\Delta_\xi = D/\xi^2$, reflection modulus bounds, modified Bessel derivative identities, Gradshteyn–Ryzhik `5.54` and `8.846.14`, and exponential decay bounds. |
| `Papers/arxiv-2308.05682/QuasiOneDim.lean` | Remark 3, Eq. (29), Appendix B | Differentiation under the integral, $\kappa$-derivative cancellation, $\kappa \to \infty$ asymptotics, exact single-channel quasi-1D density $\rho_{1d, M=1}(u, v)$, strict positivity, and joint witness. |
| `Papers/arxiv-2308.05682/ErrataExamples.lean` | `## Formalization Notes` (§§1–6) | Compiling counterexamples documenting discrepancies 1–6 in `arXiv:2308.05682v1` alongside their corrected forms. |
| `Papers/arxiv-2308.05682/ConnectedSlit.lean` | Section 2.2, line 270, Eq. `slitphiA` | Slit-plane square-root branch `slitBranchRoot` on $\mathbb{C} \setminus [q_-, q_+]$ and complex-analytic properties of `phiKernel`. |
| `Papers/arxiv-2308.05682/ConnectedSlitFourier.lean` | Section 2.2, lines 268–271 | Evaluation of the $p$-Fourier transform of the Cauchy quarter-Laplacian kernel recovering `phiKernel` for $q > 0$. |
| `Papers/arxiv-2308.05682/ConnectedSlitJump.lean` | Section 2.2, Eqs. `slitphiA`–`slitphiB` | Pointwise branch-cut jump of `phiKernel` outside and inside $[v_-, v_+]$ plus the counterexample `erratum_slitphiB_missing_neg_I` (Note 7). |
| `Papers/arxiv-2308.05682/ConnectedSlitDerivative.lean` | Section 2.2, Eq. `corrGperf2` | Arbitrary-order $\lambda_1$-differentiation commuting with the $p$-Fourier transform of `sigmaConnectedKernel`. |
| `Papers/arxiv-2308.05682/ConnectedSlitJumpLimit.lean` | Section 2.2, Eqs. `slitphiA`–`slitphiB` | Distributional $\varepsilon \to 0^+$ slit-jump limit of `phiKernel` against $\chi \in C_c^2((0, \infty))$ via two integrations by parts and dominated convergence. |
| `Papers/arxiv-2308.05682/ConnectedSlitInversion.lean` | Section 2.2, lines 283–293 | Inverse $k$-Fourier transform of the distributional slit jump against $\psi \in C_c^4(\mathbb{R})$ recovering `cartanSlitSlice` with prefactor $(4\pi)^{-1}$. |
| `Papers/arxiv-2308.05682/ConnectedSlitCartan.lean` | Section 2.2, lines 283–309 | Trigonometric substitution, $C^m((1, \infty))$ regularity, compact support strictly inside $(1, \infty)$ when avoiding $(0, \gamma)$, and $(\lambda_1, v) \leftrightarrow (u, v)$ Cartan Jacobian change of variables. |
| `Papers/arxiv-2308.05682/ConnectedSlitRemark2.lean` | Section 2.2, Remark 2, lines 368–386 | Complex Cartan variable `cartanVarComplex`, exact $v^2 < u^2 + \gamma^2$ branch-side sign analysis with `erratum_remark2_cartanVarComplex_im_neg` (Note 8), finite-$\eta$ derivative identity, and $\eta \to 0^+$ distributional limits. |
| `Papers/arxiv-2308.05682/ConnectedSlitHigherDeriv.lean` | Section 2.2, lines 283–348 | Higher-order $\lambda_1$-differentiation of the Fourier-inverted `phiKernel` slit jump, $(l - 1)$-fold $\lambda_1$-integration by parts on $[a, b] \subset (1, \infty)$, and $C^2((1, \infty))$ radial integral regularity. |
| `Papers/arxiv-2308.05682/ConnectedCartanIBP.lean` | Section 2.2, lines 283–310 | Punctured and global two-dimensional integration by parts for $\Phi(x_\gamma(u, v))$ against $\psi(u)\chi(v)$ avoiding $(0, \gamma)$. |
| `Papers/arxiv-2308.05682/ConnectedDensityBridge.lean` | Section 2.2, Eqs. `corrG`–`denKcontFINA` | End-to-end Section 2.2 bridge `connectedDensity_slit_bridge` connecting `sigmaConnectedKernel` through `phiKernel` and `cartanSlitSlice` to `connectedDensityPreSum` and `connectedDensity` for arbitrary $M \ge 1$. |
| `Papers/arxiv-2308.05682/ConnectedZeroDimBridge.lean` | Section 2.2, Eqs. `denKcontFINA`, `singlechan0d`, `2chan0dequiv` | Zero-dimensional specializations ($M \ge 1$, $M = 1$, $M = 2$) of `connectedDensity_slit_bridge` and concrete strictly-positive non-vacuity witness at $(M, y, \gamma_0) = (2, 1, 1)$. |
