# Exploring the Approximation Capabilities of Multiplicative Neural Networks for Smooth Functions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of Ido Ben-Shaul, Tomer Galanti, and Shai Dekel, *"Exploring the
Approximation Capabilities of Multiplicative Neural Networks for Smooth Functions"*
(`arXiv:2301.04605v1`, `arxiv_version.tex`), proved under standard
Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no external axiomatized pillars.

All compiled definitions, neural network constructions, approximation theorems, sampling examples,
and appendices of `arXiv:2301.04605v1` are formalized inside namespace `Papers.arxiv_2301_04605`,
with the proper-subspace claim in Lemma 2 refined to its sharp necessary
and sufficient condition $2r \le d$ as detailed in [Formalization Notes](#formalization-notes).

## Source & Attribution

- **Title**: *Exploring the Approximation Capabilities of Multiplicative Neural Networks for Smooth Functions*
- **Author(s)**: Ido Ben-Shaul, Tomer Galanti, Shai Dekel
- **Copyright**: Copyright © 2023 Ido Ben-Shaul, Tomer Galanti, Shai Dekel (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.04605 (`arXiv:2301.04605v1`); arXiv cs.LG (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

### Root Umbrella
* [Papers/arxiv_2301_04605/](Papers/arxiv_2301_04605/) — Re-exports all paper modules under
  `Papers.arxiv_2301_04605`.

### Reusable Library Extensions (`PaperLib/`)
* [BernsteinAnalytic.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/NeuralNetwork/BernsteinAnalytic.lean) —
  Hidden-neuron counts for `NeuralNetwork.ANN`, scaled open Bernstein ellipses
  `Complex.scaledBernsteinEllipse`, Schwarz holomorphic real/imaginary decomposition, rescaled
  Chebyshev polynomial approximation
  `Polynomial.Chebyshev.exists_chebyshev_poly_approx_scaledBernsteinEllipse` (Trefethen, Theorem 8.2),
  clipped Chebyshev recurrence ReLU networks `NeuralNetwork.ANN.chebyshevSeriesRelu`, and
  `NeuralNetwork.exists_ann_analytic_scaledBernsteinEllipse`.
* [BandlimitedApproximation.lean](https://github.com/google-deepmind/formal-papers/blob/main/PaperLib/NumericalAnalysis/NeuralNetwork/BandlimitedApproximation.lean) —
  Hidden-neuron counts for depth-extended and parallel ReLU combinations, Maurey's convex-hull
  approximation lemma in real inner product spaces, finite kernel-sum discretization on $[0, 1]^d$,
  and dimension-robust $L^2([0, 1]^d)$ generalized bandlimited approximation by deep ReLU networks
  `NeuralNetwork.exists_ann_bandlimited_scaledBernsteinEllipse` (Montanelli–Yang–Du, Theorem 3.2).

### Paper Formalization (`Papers/arxiv_2301_04605/`)
* [Defs.lean](Papers/arxiv_2301_04605/Defs.lean) — Approximation distances (`approxDist`, `minimaxApproxDist`), bounded
  Banach embeddings (`IsBanachEmbedded`), unit/frequency cubes (`unitCube`, `freqCube`), $L^2([0, 1]^d)$
  norm (`l2CubeNorm`), unnormalized angular Fourier transforms (`angularFourierLp`, `angularFourier`),
  multi-index Sobolev spaces (`HasWeakMultiDerivLp`, `sobolevWNorm`, `sobolevWSeminorm`) bridged to
  `TauCeti.Wkp` and `MemSobolev`, generalized bandlimited Hilbert spaces (`spectralRetrievalSet`,
  `MemGenBandlimited`, `minNormSpectrum`, `genBandlimitedInner`, `genBandlimitedNorm`), Sobolev-type
  balls (`SobolevTypeBall`, `sobolevBallNorm`), Barron's space $P_1$ (`BarronP1Space`) with its
  embedding into $\mathcal{B}_{1, 1}$, and scaled Bernstein $s$-ellipses (`openBernsteinEllipse`,
  `closedBernsteinEllipse`, `bernsteinEllipseCurve`).
* [Architectures.lean](Papers/arxiv_2301_04605/Architectures.lean) — Multilayered perceptrons (`mlpNeuronCount`,
  `annToMLPSpec`, `annToMLPParameters`, `ann_layer_recursion`, `realize_annToMLPSpec`),
  multiplicative layers/chains/networks (`MultiplicativeLayer`, `MultiplicativeChain`,
  `MultiplicativeNet`), parameter-count comparison (`paramCount_eq_affine_add_outDim`), architectural
  depth extension and parallel linear combination (`extendDepth`, `linearCombBoundedLength`),
  single-head self-attention quadratic query-key realization
  (`inner_query_key_realized_by_multiplicativeNet`), and univariate polynomial realization
  (`poly_realization`, `polyMultiplicativeNet_deg_two_diagram` matching Figure 2,
  `realizeScalar_polyMultiplicativeNetDiag`).
* [AnalyticBandlimited.lean](Papers/arxiv_2301_04605/AnalyticBandlimited.lean) — Chebyshev approximation on
  `openBernsteinEllipse` (`chebyshev_poly_approx_bernsteinEllipse`), deep multiplicative network
  approximation of real-analytic functions (`multiplicative_approx_analytic`,
  `multiplicative_approx_analytic_isBigO`), Maurey's theorem (`maurey_convexHull_approx`,
  `maurey_closure_convexHull_approx`), generalized bandlimited approximation by multiplicative
  networks (`multiplicative_approx_bandlimited`, `multiplicative_approx_bandlimited_isBigO`), and
  its exponential Fourier kernel $K(t) = \exp(i t)$ specialization
  (`multiplicative_approx_exp_bandlimited`, `multiplicative_approx_exp_bandlimited_isBigO`).
* [BandlimitedExample.lean](Papers/arxiv_2301_04605/BandlimitedExample.lean) — Appendix A Example 1 (`normSinc`, `tensorSinc`,
  `tensorSincShift`, `orthonormal_tensorSincShift`, pointwise and $L^2(\mathbb{R}^d)$ multivariate
  Whittaker–Shannon–Nyquist sampling expansions `shannon_nyquist_hasSum_pointwise`,
  `shannon_nyquist_hasSum_pointwise_of_continuous`, `shannon_nyquist_hasSum_L2`) and Figure 1 unit
  cube vertex-to-center distance geometry (`norm_sub_unitCubeCenter_of_vertex`, explicit `d = 1, 2, 3`
  verifications).
* [SobolevEmbedding.lean](Papers/arxiv_2301_04605/SobolevEmbedding.lean) — Multinomial identity (`norm_pow_two_mul_eq_sum_multinomial`),
  Plancherel/Parseval identity for weak derivatives (`norm_weakMultiDerivLp_sq`), Adams-type norm
  estimate (`sobolevWNorm_le_const_mul_norm_add_seminorm`), Fourier Hilbert space
  (`FourierHilbertSpace d r`), `sobolevBallSubmodule d r`, and bounded Banach embeddings into
  `TauCeti.Wkp` (`isBanachEmbedded_fourierHilbertToWkp`, `isBanachEmbedded_sobolevBallToWkp`).
* [SobolevProperSubspace.lean](Papers/arxiv_2301_04605/SobolevProperSubspace.lean) — Analysis of Lemma 2: non-closure of
  `SobolevTypeBall` under scaling (`not_smul_closed_sobolevTypeBall`), strict subset inclusion,
  the paper's radial power-law counterexample for $2r < d$ (`radialTailSpectrum`), logarithmic
  boundary counterexample at $2r = d$ (`radialLogSpectrum`), Cauchy–Schwarz surjectivity for
  $2r > d$ (`surjective_sobolevBallToWkp_of_dim_lt_two_mul`), sharp equivalence
  `not_surjective_sobolevBallToWkp_iff`, and `(d, r) = (2, 2)` witness
  `surjective_sobolevBallToWkp_two_two`.
* [SobolevApproximation.lean](Papers/arxiv_2301_04605/SobolevApproximation.lean) — Frequency bandlimiting operator
  `bandlimitFn`, truncation error bound `l2CubeNorm_sub_bandlimitFn_le`, Theorem 5 multiplicative
  Sobolev approximation (`strict_sobolev_ms_of_one_le`, `strict_sobolev_ms`,
  `strict_sobolev_ms_isBigO`), and Theorem 4 deep ReLU Sobolev approximation (`strict_sobolev_rs_of_one_le`,
  `strict_sobolev_rs`, `strict_sobolev_rs_mlp`, `strict_sobolev_rs_isBigO`).

## Formalization Notes

* **Axiom hygiene**: External literature prerequisites cited in `arXiv:2301.04605v1` — Chebyshev
  approximation on Bernstein ellipses (Trefethen 2019, Theorem 8.2), Maurey's empirical convex-hull
  lemma (Pisier 1981 / Milman–Schechtman 1986), Parseval's identity for distributional weak
  derivatives, Adams' Sobolev norm inequality, and Montanelli–Yang–Du's deep ReLU bandlimited
  approximation bound (Theorem 3.2 of Montanelli et al., 2021) — are all proved directly from
  `Mathlib` and `TauCeti` foundations under standard Lean axioms.
* **Minor typographical slips in `arxiv_version.tex`**:
  * Line 310 prints the codomain of $F \in S_{f, K}$ as $\to \mathbb{R}$, whereas lines 308, 312,
    319, and 468 all take complex spectral densities $F : [-M, M]^d \to \mathbb{C}$; formalized with
    $\mathbb{C}$-valued $L^2([-M, M]^d)$ spectra.
  * Line 400 repeats $x_{i, e}$ in the self-attention score inner product instead of $x_{i, j}$;
    `singleHeadSelfAttention` uses the standard cross-token score $\langle W^{Q, i} x_{i, e}, W^{K, i} x_{i, j} \rangle$,
    while `inner_query_key_realized_by_multiplicativeNet` formalizes the same-token quadratic form
    $\langle W^Q x, W^K x \rangle$ highlighted in the surrounding text.
  * Line 491 (Theorem 5) prints *"deep ReLU network $f^{\mathrm{MS}}$"* and lines 229 and 557
    mention $d^2$ in narrative summaries of Theorem 5, whereas the proof (lines 494–555) and Table 1
    (line 252) construct a multiplicative network with linear-$d$ depth $\mathcal{O}(d \epsilon^{-1/r})$
    and neuron count $\mathcal{O}(d \epsilon^{-(2+1/r)})$, matching `strict_sobolev_ms`.
  * Lines 825, 968, and 975 omit a factor $2$ from Theorem 1's Chebyshev error bound and invert the
    sign on $\log_2(1/\epsilon)$ when expanding $\log_2(C_K / \epsilon)$; the Lean proofs establish
    the exact inequalities (`2 * C_K` and $+\log_2(1/\epsilon)$) with all stated asymptotic bounds intact.

The subsection below records the verified mathematical statement discrepancy encountered while
formalizing `arxiv_version.tex` (`arXiv:2301.04605v1`) in Lean 4
under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

### 1. Lemma 2 (, `arxiv_version.tex:652–720`)

* **Claimed statement**: *"Let $r>0$ and $d \geq 2$. Then, $\mathcal{B}_{2r, 2}$ is embedded as a
  proper subspace of $\mathcal{W}^{r, 2}$."* (Also referenced in Table 1 at lines 250–252 and Section 4
  at line 483 as $\mathcal{B}_{2r, 2} \subsetneq \mathcal{W}^{r, 2}$.)
* **Formalization findings and sharp repair**:
  1. **Order parameter $r \in \mathbb{N}$**: Section 2.1 (`arxiv_version.tex:288`) defines the
     multi-index Sobolev space $\mathcal{W}^{r, p}$ for integer smoothness orders $r \in \mathbb{N}$
     (matching Theorems 4–5 at lines 487 and 491), whereas Lemma 2 writes real $r > 0$.
  2. **$\mathcal{B}_{2r, 2}$ is not a linear subspace**: By its definition (`arxiv_version.tex:341`),
     $\mathcal{B}_{2r, 2}$ imposes unit-ball bounds
     $(2\pi)^{-d} \int_{\mathbb{R}^d} |\mathcal{F}f(\omega)|\,\mathrm{d}\omega \le 1$ and
     $(2\pi)^{-d} \int_{\mathbb{R}^d} |\omega|^{2r} |\mathcal{F}f(\omega)|^2\,\mathrm{d}\omega \le 1$.
     Thus $\mathcal{B}_{2r, 2}$ is a bounded convex balanced subset rather than a vector subspace: for
     every $d, r \in \mathbb{N}$, it is not closed under positive scalar multiplication
     (`Papers.arxiv_2301_04605.not_smul_closed_sobolevTypeBall`), and for every $1 \le d$ and
     $r \in \mathbb{N}$, it is strictly contained in $\mathcal{W}^{r, 2}(\mathbb{R}^d)$
     (`Papers.arxiv_2301_04605.exists_hasWeakMultiDerivLp_notMem_sobolevTypeBall`).
  3. **Sharp characterization $2r \le d$ for properness of the linear span**: Interpreting the claim
     as stating that the real linear span $\mathrm{span}_{\mathbb{R}}(\mathcal{B}_{2r, 2})$
     (`Papers.arxiv_2301_04605.sobolevBallSubmodule d r`, embedded via
     `Papers.arxiv_2301_04605.sobolevBallToWkp d r`) is a proper subspace of
     $\mathcal{W}^{r, 2}(\mathbb{R}^d)$:
     * The paper's radial power-law counterexample (`arxiv_version.tex:697–717`, formalized via
       `Papers.arxiv_2301_04605.radialTailSpectrum`) has
       $\mathcal{F}f(\omega) = |\omega|^{-(r + (d + \varepsilon)/2)}$ for $|\omega| > 1$ with
       $\varepsilon > 0$, which requires $2r + \varepsilon \le d$, i.e., the strict inequality $2r < d$
       (`Papers.arxiv_2301_04605.not_surjective_sobolevBallToWkp_of_two_mul_lt`).
     * At the critical boundary $2r = d$ ($d \ge 2$), properness of the linear span still holds via the
       radial logarithmic Fourier spectrum `Papers.arxiv_2301_04605.radialLogSpectrum`
       (`Papers.arxiv_2301_04605.not_surjective_sobolevBallToWkp_of_two_mul_eq`, unified with
       $2r < d$ in `Papers.arxiv_2301_04605.not_surjective_sobolevBallToWkp_of_two_mul_le`).
     * Conversely, whenever $2r > d$ ($d \ge 1$), the weight $(1 + \|\omega\|^{2r})^{-1}$ is
       integrable on $\mathbb{R}^d$ (`Papers.arxiv_2301_04605.integrable_inv_one_add_norm_pow`).
       By Cauchy–Schwarz, every $f \in \mathcal{W}^{r, 2}(\mathbb{R}^d)$ satisfies
       $\mathcal{F}f \in L^1(\mathbb{R}^d)$
       (`Papers.arxiv_2301_04605.integrable_angularFourier_of_hasWeakMultiDerivLp`), hence scales
       positively into $\mathcal{B}_{2r, 2}$
       (`Papers.arxiv_2301_04605.exists_pos_smul_mem_sobolevTypeBall_of_hasWeakMultiDerivLp`),
       making `sobolevBallToWkp d r` surjective and `sobolevBallSubmodule d r = ⊤`
       (`Papers.arxiv_2301_04605.surjective_sobolevBallToWkp_of_dim_lt_two_mul`).
     * This yields the sharp equivalence `¬ Function.Surjective (sobolevBallToWkp d r) ↔ 2 * r ≤ d`
       (`Papers.arxiv_2301_04605.not_surjective_sobolevBallToWkp_iff`,
       `Papers.arxiv_2301_04605.sobolevBallSubmodule_ne_top_iff`), together with the concrete
       counterexample at $(d, r) = (2, 2)$ (`Papers.arxiv_2301_04605.surjective_sobolevBallToWkp_two_two`).
  4. **Embedding bound and proof constant**: The bounded Banach-space embedding itself holds for all
     $d, r \in \mathbb{N}$ (`Papers.arxiv_2301_04605.isBanachEmbedded_fourierHilbertToWkp`,
     `Papers.arxiv_2301_04605.isBanachEmbedded_sobolevBallToWkp`), with the sharp factor
     $(d : \mathbb{R})^{r/2}$ in `Papers.arxiv_2301_04605.sobolevWNorm_le_const_mul_sobolevBallNorm`
     (correcting $d^r$ in `arxiv_version.tex:692`, which drops the square root from line 672). Because
     Theorems 4 and 5 depend only on $f \in \mathcal{B}_{2r, 2}$ and not on properness of the linear
     span, all downstream approximation theorems hold unconditionally for all $d \ge 2$ and $r \ge 1$.
