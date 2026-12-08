# Scaling Limit of Time-Averaged Distributions for CTQW and Szegedy's Walk on the Path

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of `arXiv:2301.00283v1`:

> Yusuke Ide, *Scaling limit of the time averaged distribution for continuous time quantum walk and Szegedy's walk on the path*, arXiv:2301.00283v1 [quant-ph, math.PR] (2022).

## Formalization Notes

The notes below record minor typographical and notational discrepancies in the compiled source of
Yusuke Ide, *"Scaling limit of the time averaged distribution for continuous time quantum walk and
Szegedy's walk on the path"*, `arXiv:2301.00283v1` (`main.tex`),
together with their formal resolutions and machine-checked counterexamples on genuine
`BirthDeathChain` instances under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`).

All counterexamples in `Papers/arxiv_2301_00283/ErrataCounterexamples.lean` are instantiated on
`Papers.arxiv_2301_00283.symChainTwo`, the symmetric birth-and-death chain on the three-vertex
path graph $P_3$ (`n = 2`, vertex type `Fin 3`) with reflecting walls $p^R_0 = 1$, $p^L_2 = 1$ and
interior transition probabilities $p^L_1 = p^R_1 = \frac{1}{2} \in (0, 1)$, satisfying every
standing assumption of Section 2 (`main.tex` lines 143–146).

---

### 1. Ambient Dimension Typo $\mathbb{C}^n$ vs. $\mathbb{C}^{n+1}$ (`arXiv:2301.00283v1`, Section 3, `main.tex` line 315)

- **Compiled source (`main.tex` line 315)**: States that the $n + 1$ eigenvalues
  $1 = \lambda_0 > \lambda_1 > \cdots > \lambda_{n-1} > \lambda_n = -1$ of the $(n + 1) \times
  (n + 1)$ Jacobi matrix $J$ have corresponding eigenvectors $\{|v_\ell\rangle\}_{\ell=0}^n$
  forming *"an orthonormal basis of $n$-dimensional complex vector space $\mathbb{C}^n$"*.
- **Machine-checked counterexamples (`Papers/arxiv_2301_00283/ErrataCounterexamples.lean`)**:
  - `Papers.arxiv_2301_00283.counterexample_line315_no_orthonormalBasis`: proves for every
    `BirthDeathChain n` that no `OrthonormalBasis (Fin (n + 1)) ℂ (EuclideanSpace ℂ (Fin n))` can
    exist (dimension mismatch $n + 1 \neq n$).
  - `Papers.arxiv_2301_00283.counterexample_line315_symChainTwo`: instantiates the obstruction on
    `symChainTwo` ($n = 2$, $3 \neq 2$).
- **Resolution**: Since $V(P_{n+1}) = \{0, 1, \ldots, n\}$ has cardinality $n + 1$ and $J$ is an
  $(n + 1) \times (n + 1)$ real symmetric matrix (`main.tex` lines 143, 171–176), its orthonormal
  eigenbasis $\{|v_\ell\rangle\}_{\ell=0}^n$ spans $(n + 1)$-dimensional space (`Fin (n + 1)`).
  Formalized on `EuclideanSpace ℝ (Fin (n + 1))` (and lifted to $\mathbb{C}$ where needed) as
  `BirthDeathChain.jacobiEigBasis` and `BirthDeathChain.jacobiEigVec` in
  `Papers/arxiv_2301_00283/JacobiSpectrum.lean`.

---

### 2. Spectral Decomposition and Simplicity of $U_{\mathrm{DTQW}}(t)$ (`arXiv:2301.00283v1`, Section 3, `main.tex` lines 241–268, 360–401)

- **Compiled source (`main.tex` lines 360–401)**: Displays
  $$U_{\mathrm{DTQW}}(t) = \mu_0 |u_0\rangle\langle u_0| + \sum_{\ell=1}^{n-1} \left(\frac{1}{2(1-\lambda_\ell^2)} \sum_{\pm} \mu_{\pm\ell} |u_{\pm\ell}\rangle\langle u_{\pm\ell}|\right) + \mu_n |u_n\rangle\langle u_n|,$$
  with case list line 386 reading $\mu_n = \lambda_n = -1,\; |u_{n-1}\rangle = |\overline{v_{n-1}}\rangle$, and states on line 401 *"All the eigenvalues of $U_{\mathrm{DTQW}}(t)$ are also simple"*.
- **Discrepancies**:
  1. **Omitted time exponent $t$**: The eigenvalues $\mu_0, \mu_{\pm\ell}, \mu_n$ on the right-hand
     side omit the discrete-time power $^t$ ($\mu_0^t, \mu_{\pm\ell}^t, \mu_n^t$).
  2. **Subscript typo on line 386**: Line 386 defines $|u_{n-1}\rangle = |\overline{v_{n-1}}\rangle$
     instead of $|u_n\rangle = |\overline{v_n}\rangle$ (corresponding to $\mu_n = \lambda_n = -1$
     used on lines 371 and 438–449).
  3. **Active $2n$-dimensional arc subspace vs. unused boundary kets (`main.tex` lines 241–268,
     360–372)**: On the full $2(n + 1)$-dimensional vertex-coin space $\mathbb{C}^{n+1} \otimes
     \mathbb{C}^2$, the coin operator $C$ fixes the two unused reflecting-boundary basis kets
     $|0\rangle \otimes |L\rangle$ and $|n\rangle \otimes |R\rangle$ (`main.tex` lines 241–248),
     while the shift display (`main.tex` lines 259–268) lists only the $2n$ active directed arcs
     (extended by fixing $|0\rangle \otimes |L\rangle$ and $|n\rangle \otimes |R\rangle$ in
     `BirthDeathChain.shiftOp` so $S$ and $U = S C$ are unitary on $\mathbb{C}^{n+1} \otimes
     \mathbb{C}^2$). Regardless of how $S$ is extended to those two unused directions, the $2n$
     active eigenvectors $|u_0\rangle$, $|u_{\pm\ell}\rangle$ ($1 \le \ell \le n - 1$), and
     $|u_n\rangle$ span only a $2n$-dimensional subspace orthogonal to $|0\rangle \otimes |L\rangle$
     and $|n\rangle \otimes |R\rangle$, so no invertible (in particular unitary) operator on
     $\mathbb{C}^{n+1} \otimes \mathbb{C}^2$ can equal the $2n$-term active spectral sum.
  4. **Eigenvalue simplicity of $U_{\mathrm{DTQW}}(t)$ vs. $U = S C$ (`main.tex` line 401)**: The
     $2n$ active eigenvalues $\mu_0, \mu_{\pm\ell}, \mu_n$ of the one-step generator $U = S C$ are
     distinct (simple), whereas the $t$-th power $U_{\mathrm{DTQW}}(t) = U^t$ can have repeated
     eigenvalues for specific $t$ (for example, at $t = 0$, $U_{\mathrm{DTQW}}(0) = I$, and at any
     even $t$, $\mu_0^t = \mu_n^t = 1$).
- **Machine-checked counterexamples (`Papers/arxiv_2301_00283/ErrataCounterexamples.lean`)**:
  - `Papers.arxiv_2301_00283.counterexample_dtqwOp_missing_pow`: on `symChainTwo` at $t = 2$,
    $U_{\mathrm{DTQW}}(2)(|0\rangle \otimes |R\rangle)$ differs from the $t$-independent right-hand
    side without $^t$ applied to $|0\rangle \otimes |R\rangle$.
  - `Papers.arxiv_2301_00283.counterexample_line386_sub_one_not_eigenvector` and
    `Papers.arxiv_2301_00283.counterexample_line386_spectral_sum`: on `symChainTwo` ($n = 2$,
    $n - 1 = 1$), $|\overline{v_1}\rangle$ is not a $-1$-eigenvector of $U = S C$, and substituting
    $|\overline{v_1}\rangle\langle\overline{v_1}|$ for $|u_2\rangle\langle u_2|$ at $t = 1$ fails to
    reproduce $U_{\mathrm{DTQW}}(1)(|0\rangle \otimes |R\rangle)$.
  - `Papers.arxiv_2301_00283.counterexample_isUnit_ne_active_sum`: extension-independent
    obstruction showing that on `symChainTwo`, no invertible matrix $M$ on $\mathbb{C}^3 \otimes
    \mathbb{C}^2$ equals the $2n$-term active spectral sum (because the active sum annihilates
    $|0\rangle \otimes |L\rangle$), specialized to $U_{\mathrm{DTQW}}(0) = I$ and
    $U_{\mathrm{DTQW}}(t)$ in `Papers.arxiv_2301_00283.counterexample_dtqwOp_zero_ne_arcProj`
    and `Papers.arxiv_2301_00283.counterexample_dtqwOp_ne_active_sum`.
  - `Papers.arxiv_2301_00283.counterexample_line401_dtqwOp_zero_not_simple`: on `symChainTwo` at
    $t = 0$, the two nonzero orthogonal active eigenvectors $|u_0\rangle$ and $|u_2\rangle$ both
    satisfy $U_{\mathrm{DTQW}}(0) u = 1 \cdot u$.
- **Amended statements (`Papers/arxiv_2301_00283/SzegedySpectrum.lean`)**:
  `BirthDeathChain.szegedyBasisEig_injOn_active` proves simplicity of all $2n$ active eigenvalues
  of the one-step generator $U = S C$; `BirthDeathChain.dtqwOp_mul_arcProj` proves the
  $2n$-projector expansion with $\mu^t$ and $|u_n\rangle = |\overline{v_n}\rangle$ on the active
  arc subspace `arcProj`; `BirthDeathChain.dtqwOp_eq_sum_proj` gives the full
  $2(n + 1) \times 2(n + 1)$ identity including the two fixed boundary projections; and
  `BirthDeathChain.dtqwOp_mulVec_init` proves that the $2n$-term active sum holds verbatim on the
  initial walk state $|0\rangle \otimes |R\rangle$.

---

### 3. Normalization Prefactor $\frac{1}{2(1-\lambda_\ell^2)}$ vs. $\frac{1}{4(1-\lambda_\ell^2)^2}$ in Intermediate $\bar{p}_D(j)$ Sum (`arXiv:2301.00283v1`, Section 3, `main.tex` line 421)

- **Compiled source (`main.tex` lines 403–450, specifically line 421)**: Writes the interior
  summand of $\bar{p}_D(j)$ with prefactor $\frac{1}{2(1 - \lambda_\ell^2)}$:
  $$\frac{1}{2(1 - \lambda_\ell^2)} \sum_{\pm} \left\{\left|(\langle j| \otimes \langle L|)|u_{\pm\ell}\rangle\right|^2 + \left|(\langle j| \otimes \langle R|)|u_{\pm\ell}\rangle\right|^2\right\} \left|\langle u_{\pm\ell}|(|0\rangle \otimes |R\rangle)\right|^2.$$
- **Note**: Because the unnormalized eigenvectors $|u_{\pm\ell}\rangle$ satisfy
  $\|u_{\pm\ell}\|^2 = 2(1 - \lambda_\ell^2)$, each rank-one spectral projector is
  $P_{\pm\ell} = \frac{1}{2(1 - \lambda_\ell^2)} |u_{\pm\ell}\rangle\langle u_{\pm\ell}|$. Taking
  squared moduli $\|( \langle j| \otimes I_2 ) P_{\pm\ell} (|0\rangle \otimes |R\rangle)\|^2$
  squares the normalization constant to $\frac{1}{4(1 - \lambda_\ell^2)^2}$. Note that the
  subsequent Jacobi closed-form expression on lines 453–504 of `main.tex` is unaffected (it uses the
  correct $\frac{1}{4(1 - \lambda_\ell^2)^2}$ algebra after cancelling one factor of
  $1 - \lambda_\ell^2$ from $|\langle u_{\pm\ell}|(|0\rangle \otimes |R\rangle)|^2 =
  (1 - \lambda_\ell^2)|v_\ell(0)|^2$).
- **Machine-checked counterexamples (`Papers/arxiv_2301_00283/ErrataCounterexamples.lean`)**:
  Defining `Papers.arxiv_2301_00283.uncorrectedDtqwTimeAvg` as the literal right-hand side of
  lines 403–450 with prefactor $\frac{1}{2(1 - \lambda_\ell^2)}$:
  - `Papers.arxiv_2301_00283.sum_uncorrectedDtqwTimeAvg_symChainTwo` and
    `Papers.arxiv_2301_00283.counterexample_line421_sum_ne_one`: on `symChainTwo`,
    $\sum_{j=0}^2 \text{uncorrectedDtqwTimeAvg}(j) = \frac{3}{2} \neq 1$.
  - `Papers.arxiv_2301_00283.symChainTwo_dtqwTimeAvg_zero` and
    `Papers.arxiv_2301_00283.counterexample_line421_timeAvg_zero`: at vertex $j = 0$, the true
    Cesàro limit is $\bar{p}_D(0) = \frac{1}{4}$, whereas `uncorrectedDtqwTimeAvg symChainTwo 0 =
    3 / 8`.
- **Amended statement (`Papers/arxiv_2301_00283/DiscreteWalk.lean`)**:
  `BirthDeathChain.tendsto_dtqwTimeAvg` and `BirthDeathChain.dtqwTimeAvg_eq_eigenvector_sum` prove
  the intermediate formula with the squared prefactor $\frac{1}{4(1 - \lambda_\ell^2)^2}$, from
  which `BirthDeathChain.dtqwTimeAvg_eq_jacobi_sum` derives lines 453–504 directly.

## Source & Attribution

- **Title**: *Scaling limit of the time averaged distribution for continuous time quantum walk and Szegedy's walk on the path*
- **Author(s)**: Yusuke Ide
- **Copyright**: Dedicated to the public domain under CC0 1.0 Universal (CC0 1.0) Public Domain Dedication.
- **Source**: https://arxiv.org/abs/2301.00283 (`arXiv:2301.00283v1`); arXiv quant-ph (2022)
- **Source Paper License**: CC0 1.0 Universal (CC0 1.0) Public Domain Dedication (https://creativecommons.org/publicdomain/zero/1.0/, legal code: https://creativecommons.org/publicdomain/zero/1.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 4(b) of CC0 1.0; see https://creativecommons.org/publicdomain/zero/1.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Compiled source coverage**: Covers all compiled sections of `arXiv:2301.00283v1` (`main.tex` Sections 1–4, lines 1–900):
  - **Section 2 (`Defs.lean`)**: Birth-and-death chain $(p^L, p^R)$ with reflecting walls $p^R_0 = p^L_n = 1$ on the path graph `SimpleGraph.pathGraph (n + 1)` (`Fin (n + 1)`, $n \ge 1$), stationary distribution $\pi$ and normalization $C_\pi$, detailed balance $\pi(j) p^R_j = p^L_{j+1} \pi(j+1)$, transition matrix $P$, symmetric Jacobi matrix $J = D_\pi^{1/2} P D_\pi^{-1/2}$, normalized Laplacian $\mathcal{L} = I_{n+1} - J$, continuous-time quantum walk $U_{\mathrm{CTQW}}(t) = \exp(it\mathcal{L})$ and Cesàro time-averaged distribution $\bar{p}_C$, and Szegedy's discrete-time quantum walk $U = S C$ with flip-flop shift $S$, coin $C$, and Cesàro time-averaged distribution $\bar{p}_D$.
  - **Section 3 (`JacobiSpectrum.lean`, `ContinuousWalk.lean`, `SzegedySpectrum.lean`, `DiscreteWalk.lean`)**:
    - Spectral simplicity and strict ordering $1 = \lambda_0 > \lambda_1 > \cdots > \lambda_{n-1} > \lambda_n = -1$ of $J$, bipartite parity symmetry $\lambda_{n-\ell} = -\lambda_\ell$, ground/top eigenstate identities $v_0(j)^2 = v_n(j)^2 = \pi(j)$, boundary/interior three-term recurrences, and similarity equivalence $P = D_\pi^{-1/2} J D_\pi^{1/2}$ proving that $P$ and $J$ share the same characteristic polynomial, eigenvalues, and second-largest eigenvalue $\lambda_1 < 1$ (`JacobiSpectrum.lean`).
    - Spectral decomposition of $U_{\mathrm{CTQW}}(t)$, convergence of the continuous-time Cesàro integral to $\bar{p}_C(j) = \sum_{\ell=0}^n |v_\ell(j)|^2 |v_\ell(0)|^2$, canonical law `ctqwPMF`, and distribution function `ctqwCDF` (`ContinuousWalk.lean`).
    - Lifted kets $|\overline{v_\ell}\rangle$, Szegedy coin-shift reflection identities, the $2n$ simple active eigenvalues $\mu_0 = 1$, $\mu_{\pm\ell} = \exp(\pm i \arccos \lambda_\ell)$, $\mu_n = -1$ and eigenvectors $|u_0\rangle, |u_{\pm\ell}\rangle, |u_n\rangle$, and the spectral decomposition of $U_{\mathrm{DTQW}}(t)$ (`SzegedySpectrum.lean`).
    - Convergence of the discrete-time Cesàro sum to $\bar{p}_D(j)$, its Jacobi closed form, canonical law `dtqwPMF` and distribution function `dtqwCDF`, and the telescoping cumulative distribution identity
      $$\bar{F}_n^D(k) = \bar{F}_n^C(k) + \frac{1}{2} \sum_{\ell=1}^{n-1} \frac{1}{1 - \lambda_\ell^2}\left\{-p^R_k |v_\ell(k)|^2 + p^L_{k+1} |v_\ell(k+1)|^2\right\} |v_\ell(0)|^2 \qquad (0 \le k \le n - 1)$$
      (`DiscreteWalk.lean`).
  - **Section 4 (`ScalingLimit.lean`, `BiasedChainLimit.lean`)**: Main scaling-limit theorem (`tendstoInDistribution_dtqw_of_ctqw` and `tendstoInDistribution_dtqw_of_ctqw_rv`, Theorem 4.1 / `thm:ScalingLimit`): if $\limsup_{n\to\infty} \lambda_1 < 1$ (where `secondJacobiEig` equals the greatest eigenvalue of the Markov transition matrix $P$ strictly less than $1$, `secondJacobiEig_isGreatest_transitionMatrix_eigenvalues_lt_one`), then weak convergence (`MeasureTheory.TendstoInDistribution`) of $\bar{X}_n^C / n$ to $\bar{X}$ as $n \to \infty$ implies weak convergence of $\bar{X}_n^D / n$ to the same limiting random variable $\bar{X}$. For the space-homogeneous biased chain (`biasedChain`, $p^R_j = p \in (0, 1)$, Section 1 line 136), `BiasedChainLimit.lean` proves the exact interior Jacobi eigenvalues $\lambda_\ell = 2\sqrt{p(1-p)}\cos(\ell\pi/n)$, the exact spectral-gap dichotomy $\limsup_{n\to\infty} \lambda_1 < 1 \iff p \neq 1/2$ (`limsup_biasedChain_secondJacobiEig_lt_one_iff`, including the $p = 1/2$ symmetric-walk limit $\lambda_1 = \cos(\pi/n) \to 1$ in `tendsto_symmetricChain_secondJacobiEig` and `not_limsup_symmetricChain_secondJacobiEig_lt_one`), and shows that for $1/2 < p < 1$ both $\bar{X}_n^C / n$ and $\bar{X}_n^D / n$ converge weakly to the canonical uniform distribution `TauCeti.Probability.uniformMeasure 0 1` (`exists_joint_scalingLimit_witness`). Note that `\section{Ehrenfest Model}` (`main.tex` lines 901–987) lies inside `\begin{comment}...\end{comment}` and is excluded from the compiled preprint.
  - **Statement discrepancies (`ErrataCounterexamples.lean`, `## Formalization Notes`)**: Minor typographical discrepancies in Section 3 display formulas and remarks of `arXiv:2301.00283v1` (ambient dimension $\mathbb{C}^n$ vs. $\mathbb{C}^{n+1}$ on line 315, omitted $^t$ powers, the $|u_{n-1}\rangle$ subscript typo on line 386, the $2n$-dimensional active arc subspace obstruction, eigenvalue degeneracy of $U_{\mathrm{DTQW}}(0)$ on line 401, and the unsquared normalization prefactor on line 421) are documented in `## Formalization Notes` with machine-checked counterexamples on $P_3$ (`n = 2`).

## File Organization

| File | Contents |
|:--- |:--- |
| `Papers/arxiv_2301_00283/Defs.lean` | Birth-and-death chains on $P_{n+1}$, $\pi$, $P$, $J$, $\mathcal{L}$, CTQW, Szegedy's walk, and `biasedChain` |
| `Papers/arxiv_2301_00283/JacobiSpectrum.lean` | Simple strictly decreasing symmetric Jacobi spectrum, $J$-vs-$P$ spectral equivalence, and eigenvector recurrences |
| `Papers/arxiv_2301_00283/ContinuousWalk.lean` | CTQW spectral sum, Cesàro time-average convergence, `ctqwPMF`, and `ctqwCDF` |
| `Papers/arxiv_2301_00283/SzegedySpectrum.lean` | Szegedy walk eigenvalues/eigenvectors, simplicity on the active arc subspace, and $U_{\mathrm{DTQW}}(t)$ decomposition |
| `Papers/arxiv_2301_00283/DiscreteWalk.lean` | Szegedy Cesàro limit, Jacobi closed form of $\bar{p}_D$, `dtqwPMF`, `dtqwCDF`, and telescoping CDF relation |
| `Papers/arxiv_2301_00283/ErrataCounterexamples.lean` | Concrete $n = 2$ counterexamples for Section 3 display-formula and remark discrepancies |
| `Papers/arxiv_2301_00283/ScalingLimit.lean` | Theorem 4.1 (`thm:ScalingLimit`) and intermediate Section 4 limit identities |
| `Papers/arxiv_2301_00283/BiasedChainLimit.lean` | Exact `biasedChain` Jacobi spectrum, $p \neq 1/2$ spectral-gap dichotomy, uniform `[0, 1]` scaling limit, and joint non-vacuity witness |
| `Papers/arxiv_2301_00283/` | Root umbrella export module |
| `## Formalization Notes` | Compiled-source statement discrepancies and counterexample index |
