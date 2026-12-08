# Uniform Stability of Recovering the Sturm–Liouville Operators with Frozen Argument

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Maria Kuznetsova, *Uniform stability of recovering the
Sturm-Liouville operators with frozen argument* (`arXiv:2304.02090v1`, *Results in Mathematics* 78
(2023), Article 169). Every definition, representation identity, auxiliary lemma, spectral
existence theorem, and main uniform Lipschitz stability theorem in
`main.tex` is proved unconditionally from scratch using only the
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms and
zero `megatheorem` declarations.

## Source & Attribution

- **Title**: *Uniform stability of recovering the Sturm-Liouville operators with frozen argument*
- **Author(s)**: Maria Kuznetsova
- **Copyright**: Copyright © 2023 Maria Kuznetsova (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2304.02090 (`arXiv:2304.02090v1`); DOI: https://doi.org/10.1007/s00025-023-01945-z; Springer Mathematics Journals
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md`/`## Formalization Notes` files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview

For a complex-valued potential $q \in L_2(0, \pi; \mathbb{C})$, a frozen point $a \in [0, \pi]$,
and boundary orders $\alpha, \beta \in \{0, 1\}$, consider the nonlocal Sturm–Liouville boundary
value problem $\mathcal{B}_{a,\alpha,\beta}(q)$:
$$\ell y := -y''(x) + q(x)\,y(a) = \lambda\,y(x), \quad x \in (0, \pi), \qquad
  y^{(\alpha)}(0) = y^{(\beta)}(\pi) = 0.$$
With asymptotic nodes $z_n = n - \frac{\alpha + \beta}{2}$ ($n \in \mathbb{N}_+$) and boundary mode
$\varphi_0(z) = \sin z$, $\varphi_1(z) = \cos z$, the index set $\mathbb{N}_+$ splits into the
uninformative trigger set $\Omega = \{n \in \mathbb{N}_+ : \varphi_\alpha(a z_n) = 0\}$ and its
active complement $\overline{\Omega} = \mathbb{N}_+ \setminus \Omega$. On $\Omega$, the eigenvalues
coincide with $z_n^2$ independently of $q$, so unique and stable recovery of $q$ (**Inverse Problem
1**) combines the active spectral data on $\overline{\Omega}$ (measured in the weighted norm
$\|\{x_n\}_{n \in \overline{\Omega}}\|_{\mathbf{a}} =
\|\{x_n\,\varphi_\alpha(a z_n)^{-1}\}_{n \in \overline{\Omega}}\|_{\ell_2}$, where the divisor
$\varphi_\alpha(a z_n)$ may become arbitrarily small for irrational $a/\pi$) with the Fourier
coefficients $\xi_n = \int_0^\pi q(t)\,\varphi_\alpha(z_n t)\,dt$ for $n \in \Omega$.

All external analytical prerequisites cited in the paper—variation-of-parameters equivalence with
the characteristic function $\Delta(\lambda)$, equality of operator-theoretic algebraic
multiplicity with complex analytic vanishing order, Rouché root counting and the square-root
asymptotics `\eqref{main asymp}`, Hadamard canonical-product factorization of $\Delta(\lambda)$,
and the sine-type infinite-product stability bounds of Lemma 1 and its Dirichlet eigenvalue
analogue—are formalized directly from Mathlib complex, functional, and harmonic analysis under the
standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Module Structure

| File | Description |
| :--- | :--- |
| `Papers/arxiv_2304_02090/` | Umbrella module re-exporting all 14 submodules. |
| `Papers/arxiv_2304_02090/Defs.lean` | $L_2(0, \pi; \mathbb{C})$ potential carrier `PotentialL2`, trigonometric modes $\varphi_\gamma$, asymptotic nodes $z_n$, index sets $\Omega$ and $\overline{\Omega}$, Fourier coefficients $\xi_n$, and weighted norm $\|\cdot\|_{\mathbf{a}}$. |
| `Papers/arxiv_2304_02090/OperatorDefs.lean` | Complex Sobolev carrier $W^{2,2}(0, \pi; \mathbb{C})$, boundary domain `bvpDomain`, nonlocal operator `frozenSLOp`, eigenvalues, root subspaces, and `algebraicMultiplicity`. |
| `Papers/arxiv_2304_02090/CharFunDefs.lean` | Entire square-root kernels `cosSqrt` and `sincSqrt`, characteristic function `charFun`, spectral predicates `IsSpectralRootSeq` and `IsSpectrumSeq`, and weighted-to-unweighted $\ell_2$ bounds. |
| `Papers/arxiv_2304_02090/FourierSystem.lean` | Orthogonality and $L_2(0, \pi)$ Parseval identities for $\{\varphi_\alpha(z_n t)\}_{n \in \mathbb{N}_+}$ across all four $(\alpha, \beta) \in \{0, 1\}^2$. |
| `Papers/arxiv_2304_02090/FourierParseval.lean` | Bessel summability, Fourier completeness, $(\Omega, \overline{\Omega})$ potential norm splitting `\eqref{hat q}`, and complementary-mode Parseval bounds for kernels $W$. |
| `Papers/arxiv_2304_02090/CharacteristicRep.lean` | Explicit $L_2$ kernel `kernelW`, integral representation `\eqref{Delta}`, active recovery identity `\eqref{main relation}`, difference bound `\eqref{g1}`, and **Lemma 2** (`\eqref{est}`). |
| `Papers/arxiv_2304_02090/VariationOfParams.lean` | Variation-of-parameters solution of $(\ell - \mu)y = f$, explicit resolvent on $\Delta(\mu) \ne 0$, and equivalence $\mu \in \sigma_p(\mathcal{B}_{a,\alpha,\beta}(q)) \iff \Delta(\mu) = 0$. |
| `Papers/arxiv_2304_02090/CanonicalProduct.lean` | Entire canonical infinite products `canonicalSpecProd` for perturbed node sequences, analytic vanishing orders, and Euler sine/cosine product evaluations. |
| `Papers/arxiv_2304_02090/OperatorMultiplicity.lean` | Weinstein–Aronszajn rank-one resolvent-residue analysis proving finite-dimensionality of root subspaces and `algebraicMultiplicity q a α β μ = analyticOrderNatAt (charFun q a α β) μ`. |
| `Papers/arxiv_2304_02090/HadamardFactorization.lean` | Expanding square-contour quotient estimates, Liouville uniqueness, and Hadamard canonical-product factorization of `charFun q a α β`. |
| `Papers/arxiv_2304_02090/KernelStability.lean` | Punctured-node scaling factors, telescoping canonical-product estimates, **Lemma 1** (`\eqref{l2 bounded}`–`\eqref{W}`), and its Dirichlet eigenvalue analogue. |
| `Papers/arxiv_2304_02090/RoucheCounting.lean` | Homotopy-Jensen Rouché root-counting theorem and isolating-contour / disk estimates for $\Delta(\rho^2)$. |
| `Papers/arxiv_2304_02090/SpectralRoots.lean` | Unconditional existence of spectral root sequences `exists_isSpectralRootSeq` and spectrum sequences `exists_isSpectrumSeq` satisfying `\eqref{main asymp}`. |
| `Papers/arxiv_2304_02090/MainStability.lean` | Master three-ball Schwarz `dslope` estimate (`\eqref{hat Delta}`–`\eqref{g}`), **Theorem 1**, **Theorem 2**, **Inverse Problem 1** uniqueness corollaries, and concrete isospectral sharpness witness $q(t) = \sin(2t)$ at $a = \pi / 2$. |

## Source-to-Lean Correspondence

| Paper Reference (`main.tex`) | Mathematical Statement | Lean Declaration |
| :--- | :--- | :--- |
| Section 1, `\eqref{SL-equation}`–`\eqref{bc}` (`lines 54–62`) | Nonlocal frozen-argument Sturm–Liouville operator $\mathcal{B}_{a,\alpha,\beta}(q)$, eigenvalues, and algebraic multiplicity | `Papers.arxiv_2304_02090.bvpDomain`, `Papers.arxiv_2304_02090.frozenSLOp`, `Papers.arxiv_2304_02090.IsEigenvalue`, `Papers.arxiv_2304_02090.algebraicMultiplicity` |
| Section 1, `\eqref{main asymp}` (`lines 79–86`) | Spectral root and eigenvalue predicates and unconditional existence for every $q \in L_2(0, \pi)$ | `Papers.arxiv_2304_02090.IsSpectralRootSeq`, `Papers.arxiv_2304_02090.IsSpectrumSeq`, `Papers.arxiv_2304_02090.exists_isSpectralRootSeq`, `Papers.arxiv_2304_02090.exists_isSpectrumSeq` |
| Section 1 (`lines 91–105`) | Index sets $\Omega$, $\overline{\Omega}$, Fourier coefficients $\xi_n$, and weighted norm $\|\cdot\|_{\mathbf{a}}$ | `Papers.arxiv_2304_02090.zeroTriggerSet`, `Papers.arxiv_2304_02090.activeSpecSet`, `Papers.arxiv_2304_02090.potentialCoeff`, `Papers.arxiv_2304_02090.weightedSpecNorm` |
| **Inverse problem 1** (`lines 92–97`) | Unique recovery of $q$ from active spectrum and $\{\xi_n\}_{n \in \Omega}$, plus concrete isospectral sharpness witness $q(t) = \sin(2t)$ at $a = \pi / 2$ | `Papers.arxiv_2304_02090.unique_recovery_of_same_active_roots`, `Papers.arxiv_2304_02090.unique_recovery_of_same_algebraicMultiplicity`, `Papers.arxiv_2304_02090.isospectral_sin_two_potential_pi_div_two` |
| **Theorem 1**, `\eqref{bounded}`–`\eqref{result}` (`lines 111–123`) | Uniform Lipschitz stability $\|q_1 - q_2\|_{L_2(0,\pi)} \le C_r \Xi + \sqrt{2/\pi}\,\|\{\xi_{1,n} - \xi_{2,n}\}_{n \in \Omega}\|$ across all $a \in [0, \pi]$ and $\alpha, \beta \in \{0, 1\}$ with $C_r > 0$ depending only on $r$ | `Papers.arxiv_2304_02090.theorem1_uniform_stability` |
| Section 2 (`lines 135–142`) | Entire characteristic function $\Delta(\lambda)$, eigenvalue characterization $\lambda \in \sigma_p \iff \Delta(\lambda) = 0$, and algebraic multiplicity equality | `Papers.arxiv_2304_02090.charFun`, `Papers.arxiv_2304_02090.isEigenvalue_iff_charFun_eq_zero`, `Papers.arxiv_2304_02090.algebraicMultiplicity_eq_analyticOrderNatAt` |
| Section 2, `\eqref{Delta}` (`lines 143–150`) | Integral kernel representation of $\Delta(\lambda)$ via $W \in L_2(0, \pi)$ (with $\int_0^\pi W = 0$ for $\alpha = \beta = 0$) and canonical-product factorization | `Papers.arxiv_2304_02090.kernelW`, `Papers.arxiv_2304_02090.charFun_eq_charFunFromW`, `Papers.arxiv_2304_02090.integral_kernelW_eq_zero`, `Papers.arxiv_2304_02090.charFun_eq_canonicalSpecProd_of_isSpectralRootSeq` |
| **Lemma 1**, `\eqref{l2 bounded}`–`\eqref{W}` (`lines 157–168`) | Uniform $L_2(0, \pi)$ boundedness and Lipschitz stability of the kernel $W$ with respect to $\{n(\rho_n - \tilde\rho_n)\}_{\ell_2}$ | `Papers.arxiv_2304_02090.lemma1_charFunFromW_stability`, `Papers.arxiv_2304_02090.lemma1_kernelW_stability` |
| **Lemma 2**, `\eqref{est}` (`lines 172–197`) | Uniform disk bound $|\Delta(\rho^2)| \le C_M n^{\alpha + \beta - 1}$ on $\|\rho - z_n\| \le M$ for $\|W\|_{L_2} \le M$ | `Papers.arxiv_2304_02090.lemma2_charFunFromW_bound` |
| Section 3, `\eqref{hat q}` & `\eqref{main relation}` (`lines 202–218`) | Orthogonal basis Parseval splitting across $(\Omega, \overline{\Omega})$ and active Fourier-to-$\Delta(z_n^2)$ identity | `Papers.arxiv_2304_02090.norm_sub_le_potentialCoeff_split`, `Papers.arxiv_2304_02090.potentialCoeff_eq_of_mem_activeSpecSet`, `Papers.arxiv_2304_02090.ell2SeqNorm_potentialCoeff_sub_active_eq` |
| Section 3, `\eqref{hat Delta}`–`\eqref{g}` (`lines 219–264`) | Divided-difference identity and three-ball Schwarz estimates on $\tilde S_n \subset S_n \subset Z_n$, plus `\eqref{g1}` difference estimate | `Papers.arxiv_2304_02090.norm_sub_apply_le_of_dslope_balls`, `Papers.arxiv_2304_02090.exists_charFunFromW_sub_bound` |
| **Theorem 2**, `\eqref{lambda stab}` (`lines 270–284`) | Uniform Lipschitz stability for Dirichlet ($\alpha = \beta = 0$) eigenvalues $\|\Lambda_n - n^2\|_{\mathbf{a}} \le r$ with $C_r > 0$ depending only on $r$, together with the eigenvalue analogue of Lemma 1 | `Papers.arxiv_2304_02090.theorem2_dirichlet_eigenvalue_stability`, `Papers.arxiv_2304_02090.exists_kernelW_stability_lambda` |
