# Unexpected Averages of Mixing Matrices (`arXiv:2308.16378v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 of *Unexpected Averages of Mixing Matrices* by Pedro Baptista, Gabriel Coutinho, and Vitor Marques (`arXiv:2308.16378v1`).

## Formalization Notes

### 1. Missing Frequency Factor in Affine Scaling of Characteristic Functions (Proposition 12, item (iii))

- **Compiled Source Location (`arXiv:2308.16378v1`)**: Section 4, Proposition 12 (`Fourier.tex`, lines 18–27), item (iii):
  $$\phi_{aR + b}(w) = \mathrm{e}^{\mathrm{i} b}\phi_R(aw).$$
- **Note**: For real constants $a, b \in \mathbb{R}$, the characteristic function of $aR + b$ evaluated at $w \in \mathbb{R}$ is
  $$\phi_{aR + b}(w) = \mathbb{E}[\mathrm{e}^{\mathrm{i} w (aR + b)}] = \mathrm{e}^{\mathrm{i} w b}\,\mathbb{E}[\mathrm{e}^{\mathrm{i} (aw) R}] = \mathrm{e}^{\mathrm{i} w b}\phi_R(aw),$$
  so the factor $w$ was omitted in the prefactor exponent $\mathrm{e}^{\mathrm{i} b}$ when $w \neq 1$.
- **Lean Counterexample (`Papers/arxiv_2308_16378/CharacteristicFunctions.lean`)**:
  `Papers.arxiv_2308_16378.propCharacFunc_literal_counterexample` exhibits a continuous standard Gaussian distribution $R \sim \mathcal{N}(0, 1)$ (`ProbabilityTheory.gaussianReal 0 1`) and parameters $(a, b, w) = (1, \pi / 2, 2)$, where
  $$\mathrm{Im}\bigl(\phi_{1\cdot R + \pi/2}(2)\bigr) = \mathrm{Im}\bigl(\mathrm{e}^{\mathrm{i}\pi - 2}\bigr) = 0 \neq \mathrm{e}^{-2} = \mathrm{Im}\bigl(\mathrm{e}^{\mathrm{i}\pi/2}\phi_R(2)\bigr).$$
- **Sharp Amended Statement (`Papers/arxiv_2308_16378/CharacteristicFunctions.lean`)**:
  `Papers.arxiv_2308_16378.propCharacFunc_affine_repaired` establishes the exact identity
  $$\phi_{aR + b}(w) = \mathrm{e}^{\mathrm{i} w b}\phi_R(aw)$$
  for all Borel measures on $\mathbb{R}$ and all $a, b, w \in \mathbb{R}$.

## Source & Attribution

- **Title**: *Unexpected Averages of Mixing Matrices*
- **Author(s)**: Pedro Baptista, Gabriel Coutinho, Vitor Marques
- **Copyright**: Copyright © 2023 Pedro Baptista, Gabriel Coutinho, Vitor Marques (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.16378 (`arXiv:2308.16378v1`); arXiv quant-ph (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope

All formal definitions, propositions, lemmas, theorems, corollaries, and explicit graph examples in Sections 2–6 of `arXiv:2308.16378v1` are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`). Section 7 poses open research questions without formal assertions. A minor typographical omission in the affine scaling identity of characteristic functions (Section 4, characteristic-function properties proposition, item (iii), missing the frequency factor $w$ in $\mathrm{e}^{\mathrm{i} w b}$) is documented with a Lean counterexample and sharp amended theorem in `## Formalization Notes`.

## Section-to-Module Mapping

| Paper Section | Content | Lean Module |
| --- | --- | --- |
| Entry point | Re-exports all formalized modules for `arXiv:2308.16378v1` | [Papers/arxiv_2308_16378/](Papers/arxiv_2308_16378/) |
| Section 2 | Generalized average mixing matrices $\widehat{M}_R$, uniform average mixing, Dirac distributions, $[0, T]$ limit to $\widehat{M}$, cosine expansion, doubly stochasticity, and Loewner/eigenvalue/trace bounds | [GeneralDensities.lean](Papers/arxiv_2308_16378/GeneralDensities.lean) |
| Section 3 | Eigenvalue multiplicity trace inequalities, complete graph dichotomy $K_n$ ($n \ge 5$ vs. $n \le 4$), complete bipartite no-go bound $K_{m,n}$ ($m + n > 7$), and discrete uniform average mixing on $P_3$ | [DiscreteDistributions.lean](Papers/arxiv_2308_16378/DiscreteDistributions.lean) |
| Section 4 | Characteristic function formulation of $\widehat{M}_R$, repaired affine scaling + Gaussian counterexample, Gaussian family on $P_3$, Gaussian and Bernoulli families on $K_3$, and 4-fold discrete convolution on $P_4$ | [CharacteristicFunctions.lean](Papers/arxiv_2308_16378/CharacteristicFunctions.lean) |
| Sections 5 & 6 | Cartesian product factorization $M^{G \square H}(t) = M^G(t) \otimes M^H(t)$, covariance trace identity on $G \square H$, non-uniformity of $K_5 \square K_5$, completely positive unital average quantum state channel $\Psi_R$, and Hilbert–Schmidt Gram matrix duality for $\widehat{M}_{R_2 - R_1}$ | [CartesianProductsAndStates.lean](Papers/arxiv_2308_16378/CartesianProductsAndStates.lean) |
