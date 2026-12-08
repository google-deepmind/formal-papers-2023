# Euler-Bernoulli Beams with Contact Forces: Existence, Uniqueness, and Numerical Solutions

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Euler-Bernoulli beams with contact forces: existence, uniqueness, and numerical solutions*
- **Author(s)**: Mohamed A. Serry, Sean D. Peterson, Jun Liu
- **Copyright**: Copyright © 2023 Mohamed A. Serry, Sean D. Peterson, Jun Liu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2307.02597 (`arXiv:2307.02597v1`); arXiv math.NA (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This formalization covers all analytical and numerical results of `arXiv:2307.02597v1` in Lean 4 under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`):

- **Continuous fourth-order BVP** (`ContinuousBVP.lean`): formulation of $w^{(4)} = f(x, w)$ on $[a, b]$ with Navier boundary conditions $w(a) = \alpha_1$, $w(b) = \alpha_2$, $w''(a) = \beta_1$, $w''(b) = \beta_2$ for continuous, bounded-above, antitone contact forces $f$, equivalence with the iterated Dirichlet Green's function integral equation, Schauder existence (Theorem 1), integration-by-parts uniqueness (Theorem 2), existence and uniqueness (Theorem 3), and specialization to the piecewise linear unilateral contact force $f(x, y) = -K(y - g(x))\mathbf{H}(y - g(x))$.
- **Discrete spectrum & resolvent bounds** (`DiscreteSpectrum.lean`): uniform grid $x_i = a + i h$ with $h = (b - a) / (N + 1)$, fourth-order finite-difference pentadiagonal matrix $\mathcal{A} = T_N^2$, DST-I orthogonal diagonalization with eigenvalues $16 \sin^4(i \pi / (2(N + 1)))$, strict entrywise positivity of $\mathcal{A}^{-1}$, and Euclidean operator-norm bounds for $(\mathcal{A} + \frac{h^4 K}{2} I)^{-1}$.
- **Discrete BVP & AVE fixed-point iterations** (`DiscreteBVP.lean`): finite-difference boundary vector $\bar{\mathcal{B}}$ and discrete system $\mathcal{A}\mathcal{W} = \bar{\mathcal{B}} + h^4(\mathcal{M} + \mathcal{F}_M(\mathcal{W}))$, discrete existence and uniqueness via Schauder's fixed-point theorem and positive definiteness of $\mathcal{A}^{-1}$ (Theorem 4), absolute value equation (AVE) reformulation for the piecewise linear contact force, mesh-independent contractivity $\mathcal{C} = (b - a)^4 K / ((b - a)^4 K + 32) < 1$ of the fixed-point map $\mathcal{T}$ (Lemma 5), and global geometric convergence of fixed-point iterations $W^j = \mathcal{T}^{[j]}(W^0)$ (Theorem 6).
- **Finite-difference truncation stencils** (`TruncationStencil.lean`): boundary and interior fourth-order finite-difference truncation stencils, fourth-order Taylor integral remainders, exact fifth-derivative integral formulas for $\mathcal{E}_N$, and uniform $O(h^5)$ supremum and $O(h^{4.5})$ Euclidean bounds.
- **Discrete-to-continuous convergence & vocal-fold benchmark** (`Convergence.lean`): exact nodal AVE residual identity, $O(\sqrt{h})$ Euclidean convergence $\|\mathcal{W}^{\mathrm{true}} - \mathcal{W}\|_2 \le \tilde{C}\sqrt{h}$ for all $N \ge 1$ (Theorem 7), and full instantiation on the vocal-fold static posturing example ($[a, b] = [0, 1]$, $K = 10^4$, $g(x) = x/2$, $w(0) = w(1) = 0$, $w''(0) = w''(1) = -20$, $W^0 = 0$).

(Simulation plots in Figure 2 for $N \in \{10, 20, 50, 100\}$ are accompanied by formal proofs of the underlying iteration bounds and $O(1/\sqrt{N + 1})$ convergence across all $N \ge 1$.)

## Module Map

| Module | Contents |
|:--- |:--- |
| `Papers/arxiv_2307_02597/` | Public root export module |
| `Papers/arxiv_2307_02597/ContinuousBVP.lean` | Continuous 4th-order BVP, Green's operator, Theorems 1–3 |
| `Papers/arxiv_2307_02597/DiscreteSpectrum.lean` | Beam matrix $\mathcal{A} = T_N^2$, DST-I eigenvalues, resolvent norms |
| `Papers/arxiv_2307_02597/DiscreteBVP.lean` | Discrete BVP (Theorem 4), AVE reformulation, Lemma 5, Theorem 6 |
| `Papers/arxiv_2307_02597/TruncationStencil.lean` | Finite-difference stencils, $w^{(5)}$ integral remainders, $O(h^5)$ / $O(h^{4.5})$ bounds |
| `Papers/arxiv_2307_02597/Convergence.lean` | Nodal AVE residual, $O(\sqrt{h})$ convergence (Theorem 7), Section 6.2 example |

## Theorem Mapping

| Source Result (`Main.tex`, `arXiv:2307.02597v1`) | Lean Declaration(s) |
|:--- |:--- |
| Theorem 1 | `Papers.arxiv_2307_02597.exists_isBeamBVPSol` |
| Theorem 2 | `Papers.arxiv_2307_02597.eqOn_of_isBeamBVPSol` |
| Theorem 3 | `Papers.arxiv_2307_02597.exists_isBeamBVPSol_uniqueOn`, `existsUnique_isBeamBVPSolOn` |
| Theorem 4 | `Papers.arxiv_2307_02597.existsUnique_isDiscreteBVPSol` |
| Lemma 5 | `Papers.arxiv_2307_02597.contractingWith_aveIterOp` |
| Theorem 6 | `Papers.arxiv_2307_02597.tendsto_aveIter_aveUniqueSol`, `norm_aveIter_sub_aveUniqueSol_le`, `tendsto_aveIter_and_norm_sub_le` |
| Theorem 7 | `Papers.arxiv_2307_02597.exists_norm_nodalVec_sub_aveUniqueSol_le`, `exists_norm_nodalVec_sub_aveUniqueSol_le_for_all_pos` |
| Section 6.2 Example | `Papers.arxiv_2307_02597.vocalFoldExactSol`, `vocalFoldDiscreteSol`, `tendsto_vocalFold_iter_and_norm_sub_le`, `exists_vocalFold_convergence` |
