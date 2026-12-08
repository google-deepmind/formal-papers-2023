# Unconditional Convergence of General Fourier Series (`arXiv:2310.02194`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Vakhtang Tsagareishvili, Giorgi Tutberidze, and Giorgi Cagareishvili,
*Unconditional convergence of general Fourier series* (`arXiv:2310.02194`), formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

Formalization notes for Vakhtang Tsagareishvili, Giorgi Tutberidze, and Giorgi Cagareishvili,
*Unconditional convergence of general Fourier series* (`arXiv:2310.02194`, `V.Tsagareishvili_G.Tutberidze_G.Cagareishvili.tex`).

### 1. Theorem 3.2 (lines 252–262): Exponent Quantifier Scope in the Conclusion

- **Source statement** (`V.Tsagareishvili_G.Tutberidze_G.Cagareishvili.tex`, lines 253–261):
  After fixing an arbitrary $\varepsilon \in (0, 1)$ and assuming $(b_n) \in \ell_{q(\varepsilon)}$ satisfies
  $\limsup_{n \to +\infty} M_n(b, \varepsilon) = +\infty$, the conclusion states:
  > "then there exists a function $g \in \mathrm{Lip}_1$ such that for any $\varepsilon \in (0,1)$,
  > $\sum_{n=1}^\infty |C_n(g)|^{2-\varepsilon} = +\infty$."
- **Note**:
  Re-quantifying the exponent parameter $\varepsilon'$ over all of $(0, 1)$ in the conclusion is not valid when $\varepsilon' < \varepsilon$. In the proof (lines 390–395), the Banach–Steinhaus argument produces $g \in \mathrm{Lip}_1([0, 1])$ for which $\sum_{k=1}^\infty b_k C_k(g)$ diverges; by Theorem C, this implies $(C_k(g)) \notin \ell_{p(\varepsilon)}$, i.e., $\sum_{n=0}^\infty |C_n(g)|^{2 - \varepsilon'} = +\infty$ for every $\varepsilon' \in [\varepsilon, 1)$ (where $2 - \varepsilon' \le 2 - \varepsilon = p(\varepsilon)$).
- **Counterexample (`Papers.arxiv_2310_02194.theorem2_unrestricted_eps_counterexample`)**:
  In `Papers/arxiv-2310.02194/OptimalityCounterexample.lean`, we construct an explicit orthonormal system $(\varphi_n)$ on $[0, 1]$ and a sequence $b \in \ell_{q(1/2)} = \ell_3$ satisfying $\limsup_{n \to \infty} M_n(b) = +\infty$ such that at $\varepsilon' = 1/10 \in (0, 1)$ (with $\varepsilon' < 1/2$), the series $\sum_{n=0}^\infty |C_n(g)|^{2 - \varepsilon'}$ converges for every $g \in \mathrm{Lip}_1([0, 1])$.
- **Formalized statement (`Papers.arxiv_2310_02194.theorem2`)**:
  In `Papers/arxiv-2310.02194/OptimalityTheorem.lean`, Theorem 3.2 is proved for all $\varepsilon' \in [\varepsilon, 1)$, matching the exact conclusion established by the proof.

### 2. Lemma 2.2 (Proof of Lemma 2.2): Absolute Values and Non-Strict Inequality

- In the proof of Lemma 2.2, the source text writes $a_k^{q(\varepsilon)}$ and $<$ in the Hölder estimate; in `Papers/arxiv-2310.02194/Defs.lean` (`l2_partial_bound`), these are stated with $|a_k|^{q(\varepsilon)}$ and $\le$ to handle nonpositive terms and zero sequences cleanly.

## Source & Attribution

- **Title**: *Unconditional convergence of general Fourier series*
- **Author(s)**: Vakhtang Tsagareishvili, Giorgi Tutberidze, Giorgi Cagareishvili
- **Copyright**: Copyright © 2023 Vakhtang Tsagareishvili, Giorgi Tutberidze, Giorgi Cagareishvili (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.02194v2 (`arXiv:2310.02194v2`); arXiv math.FA (2025)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Overview & Scope

The paper characterizes and constructs conditions on a general orthonormal system $(\varphi_n)$ in $L^2([0, 1])$ under which the general Fourier series $\sum C_n(f) \varphi_n(x)$ of every Lipschitz function $f \in \mathrm{Lip}_1([0, 1])$ converges unconditionally almost everywhere on $[0, 1]$:

1. **Preliminaries & Classical Background (Section 2)**:
   - Fourier coefficients $C_n(f)$, partial system sums $P_n(a, x)$, mean antiderivative norms $M_n(a)$, and coefficient functionals $B_n(f)$ on $\mathrm{Lip}_1([0, 1])$, together with the discrete integration-by-parts identity (`abel_integral_identity`, `abel_integral_identity_memLp`, Lemma 2.1) and $\ell_2$-to-$\ell_{q(\varepsilon)}$ partial-sum estimate (`l2_partial_bound`, Lemma 2.2).
   - Complete proofs of the three classical results used in the paper: Banach's divergence theorem (`banach_exists_orthonormal_limsup_eq_top`, Theorem A), the Menchov–Rademacher unconditional almost-everywhere convergence theorem (`menshov_rademacher_unconditional_ae`, Theorem B), and $\ell_p$–$\ell_q$ sequence duality (`lp_dual_summable_iff`, Theorem C).
2. **Main Unconditional Convergence, Optimality & Subsystems (Section 3)**:
   - **Theorem 3.1 (`theorem1`) & Corollary 3.3 (`cor1`)**: If $(C_n(1)) \in \ell_{2-\varepsilon}$ and $M_n(a) = O_\varepsilon(1)$ for every $a \in \ell_{q(\varepsilon)}$, then $\sum |C_n(f)|^{2-\varepsilon} < \infty$ and $\sum C_n(f) \varphi_n(x)$ converges unconditionally almost everywhere on $[0, 1]$ for all $f \in \mathrm{Lip}_1([0, 1])$.
   - **Theorem 3.2 (`theorem2`) & Quantifier Scope (`theorem2_unrestricted_eps_counterexample`)**: If $\limsup_{n \to \infty} M_n(b) = +\infty$ for some $b \in \ell_{q(\varepsilon)}$, then there exists $g \in \mathrm{Lip}_1([0, 1])$ such that $\sum |C_n(g)|^{2-\varepsilon'} = +\infty$ for all $\varepsilon' \in [\varepsilon, 1)$. As documented in `## Formalization Notes`, the re-quantified range $\varepsilon' \in (0, 1)$ stated in the source text fails when $\varepsilon' < \varepsilon$, which is proved via an explicit counterexample at $\varepsilon = 1/2$, $\varepsilon' = 1/10$.
   - **Theorems 3.4 & 3.5 (`theorem4`, `theorem5`)**: Every orthonormal system $(\varphi_n)$ contains a subsystem $(\varphi_{n_k})$ satisfying $M_n(da) = O_\varepsilon(1)$ for any positive weight $(d_n)$, and when $(d_n)$ is positive nondecreasing with $d_n = O(\sqrt{n})$ the weighted Fourier series $\sum d_k C_{n_k}(f) \varphi_{n_k}(x)$ converges unconditionally almost everywhere on $[0, 1]$ for every $f \in \mathrm{Lip}_1([0, 1])$.
   - **Theorem 3.6 (`theorem6`)**: Sharpness of the mean-zero condition—there exist $g \in \mathrm{Lip}_1([0, 1])$ and an orthonormal system $(\Phi_n)$ with $\int_0^1 \Phi_n(x)\,dx = 0$ for all $n$ whose Fourier coefficients fail to lie in $\ell_{2-\varepsilon}$ for any $\varepsilon \in (0, 2)$ and whose partial sums diverge almost everywhere.
3. **Efficiency for Classical Orthonormal Systems (Section 4)**:
   - **Theorem 4.1 (`theorem7`)**: Any system $(\varphi_n)$ in $L^2([0, 1])$ with antiderivative bound $|\int_0^x \varphi_n(u)\,du| \le C / (n + 1)$ satisfies $M_n(a) = O_\varepsilon(1)$ for all $a \in \ell_{2-\varepsilon}$, instantiated to both the real trigonometric system (`trigSystem`, `trigSystem_meanAntiderivativeNorm_bounded`) and the base-`2` Walsh system (`walshSystem`, `walshSystem_meanAntiderivativeNorm_bounded`).
   - **Theorem 4.2 (`theorem8`)**: The orthonormal Haar system (`haarSystem`) satisfies $M_n(a) = O_\varepsilon(1)$ for all $a \in \ell_{2-\varepsilon}$ and $\varepsilon \in (0, 1)$.

All sequences are indexed by `ℕ` (`0, 1, 2, ...`), corresponding to `1`-based indexing (`1, 2, 3, ...`) in the source paper.

## Module Map

- [`Papers/arxiv_2310_02194/`](Papers/arxiv_2310_02194/): Root umbrella importing all formalization modules.
- [`Papers/arxiv-2310.02194/Defs.lean`](Papers/arxiv_2310_02194/Defs.lean): Canonical carriers (`unitMeasure`, `L2Unit`, `LipOneUnit`, `lpSeq`), conjugate exponents `conjP` and `conjQ`, Fourier functionals `onsCoeff`, `partialSystemSum`, `meanAntiderivativeNorm`, `coeffFunctionalCLM`, Lemma 2.1 (`abel_integral_identity`, `abel_integral_identity_memLp`), and Lemma 2.2 (`l2_partial_bound`).
- [`Papers/arxiv-2310.02194/SequenceDualityAndMenshov.lean`](Papers/arxiv_2310_02194/SequenceDualityAndMenshov.lean): Theorem C (`lp_dual_summable_iff`), Theorem B (`menshov_rademacher_unconditional_ae`), Theorem 3.1 (`theorem1`), Corollary 3.3 (`cor1`), Theorem 3.4 (`theorem4`), and Theorem 3.5 (`theorem5`).
- [`Papers/arxiv-2310.02194/OptimalityTheorem.lean`](Papers/arxiv_2310_02194/OptimalityTheorem.lean): Theorem 3.2 (`theorem2`).
- [`Papers/arxiv-2310.02194/OptimalityCounterexample.lean`](Papers/arxiv_2310_02194/OptimalityCounterexample.lean): Counterexample (`theorem2_unrestricted_eps_counterexample`) for $\varepsilon' < \varepsilon$ in Theorem 3.2.
- [`Papers/arxiv-2310.02194/BanachKernelBounds.lean`](Papers/arxiv_2310_02194/BanachKernelBounds.lean): Dyadic Haar subspaces (`haarSpan`, `exists_haar_span_approx`) and discrete Hilbert-kernel $\ell^2$ bound (`hilbert_mat_op_bound`).
- [`Papers/arxiv-2310.02194/BanachBlockHelpers.lean`](Papers/arxiv_2310_02194/BanachBlockHelpers.lean): Schur-complement positivity, harmonic column lower bounds, pointwise amplification, and orthogonal high-frequency Haar pairs for Banach's construction.
- [`Papers/arxiv-2310.02194/BanachSingleBlock.lean`](Papers/arxiv_2310_02194/BanachSingleBlock.lean): Measure-contraction bounds and the single inductive block extension (`single_banach_block`).
- [`Papers/arxiv-2310.02194/BanachDivergence.lean`](Papers/arxiv_2310_02194/BanachDivergence.lean): Theorem A (`banach_not_summable_rpow`, `banach_exists_orthonormal_limsup_eq_top`) and Theorem 3.6 (`theorem6`).
- [`Papers/arxiv-2310.02194/ClassicalSystems.lean`](Papers/arxiv_2310_02194/ClassicalSystems.lean): Theorem 4.1 (`theorem7`), trigonometric system instantiation (`trigSystem_meanAntiderivativeNorm_bounded`), and Theorem 4.2 (`theorem8`, `haarSystem`).
- [`Papers/arxiv-2310.02194/WalshSystem.lean`](Papers/arxiv_2310_02194/WalshSystem.lean): Base-`2` Walsh system instantiation (`walshSystem`, `orthonormal_walshSystem`, `walshSystem_antiderivative_bound`, `walshSystem_meanAntiderivativeNorm_bounded`) on top of `PaperLib.NumericalAnalysis.QuasiMonteCarlo.WalshBasis`.
