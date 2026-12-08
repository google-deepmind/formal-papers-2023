# Ideals with Approximate Unit in Semicrossed Products

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Charalampos Magiatis, *Ideals with approximate unit in semicrossed products* (`arXiv:2301.04380v1`).

All results in `Papers.arxiv_2301_04380` and its supporting `PaperLib` modules are proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Ideals with approximate unit in semicrossed products*
- **Author**: Charalampos Magiatis
- **Copyright**: Copyright © 2023 Charalampos Magiatis (retained by the author under CC BY 4.0)
- **Source**: [https://arxiv.org/abs/2301.04380](https://arxiv.org/abs/2301.04380) (`arXiv:2301.04380v1`); published in *Canadian Mathematical Bulletin* (2023), DOI [10.4153/s0008439523000711](https://doi.org/10.4153/s0008439523000711)
- **Source Paper License**: Creative Commons Attribution 4.0 International (`CC BY 4.0`) — [https://creativecommons.org/licenses/by/4.0/](https://creativecommons.org/licenses/by/4.0/) (legal code: [https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties**: The adapted work is provided as-is without warranties of any kind, as set out in Section 5 of `CC BY 4.0` ([https://creativecommons.org/licenses/by/4.0/legalcode](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice**: This directory (`Papers/arxiv_2301_04380/`), `Papers/arxiv_2301_04380/`, and `README.md` constitute an AI-generated Lean 4 formalization adapted from `arXiv:2301.04380v1`, translating and formalizing the mathematical definitions, statements, and proofs in Lean 4. No endorsement by or affiliation with the original author or copyright holder is implied.

## Scope and Formalized Content

Every definition, construction, lemma, theorem, corollary, and remark in `main.tex` is formalized in `namespace Papers.arxiv_2301_04380` on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers, with no missing claims and no source discrepancies:

1. **Semicrossed Product Construction & Fourier Analysis (Section 1)**:
   - Dynamical pullbacks $\alpha_n(f) = f \circ \phi^n$ on $C_0(X, \mathbb{C})$ for continuous proper maps $\phi : X \to X$, twisted $\ell^1(\mathbb{Z}_+, C_0(X, \mathbb{C}))$ Banach algebra, faithful orbit/Fock and atomic representations, representation-independence of the operator norm, concrete operator algebra `SemicrossedProduct X φ hφ` (and unital subalgebra embedding when $X$ is compact), contractive Fourier coefficient projections, Fejér/Cesàro norm convergence, admissible closed set sequences $\{X_n\}_{n=0}^\infty$ satisfying $X_{n+1} \cup \phi(X_{n+1}) \subseteq X_n$, and associated closed two-sided ideals $\mathcal{I} \sim \{X_n\}_{n=0}^\infty$.
2. **Right Approximate Units (Theorem 2.1, )**:
   - Equivalence between existence of a bounded (equivalently, contractive) right approximate unit in $\mathcal{I} \sim \{X_n\}_{n=0}^\infty$ and $X_n = X_{n+1}$ for all $n \in \mathbb{N}$ (`forall_eq_succ_of_hasBoundedRightApproximateUnit`, `hasBoundedRightApproximateUnit_iff_forall_eq_succ`, `hasContractiveRightApproximateUnit_iff_forall_eq_succ`).
3. **Left Approximate Units, Dichotomy & Homeomorphisms (Theorem 2.2 , Corollary 2.3 , Proposition 2.4)**:
   - Three-way equivalence (`hasBoundedLeftApproximateUnit_tfae`) between a bounded (or contractive) left approximate unit in a nonzero ideal $\mathcal{I} \sim \{X_n\}_{n=0}^\infty$ under a proper continuous surjection $\phi$, the iterate condition $X_0 \subsetneq X$ with $\phi^n(X \setminus X_n) = X \setminus X_0$, and the successive-difference condition $\phi(X \setminus X_1) = X \setminus X_0$ and $\phi(X_{n+1} \setminus X_{n+2}) = X_n \setminus X_{n+1}$.
   - Stabilization-vs-strict-descent dichotomy (`forall_eq_or_forall_ssubset_of_hasBoundedLeftApproximateUnit`), constant-sequence corollary (`hasBoundedLeftApproximateUnit_const_iff`), and homeomorphism wandering-set decomposition (`hasBoundedLeftApproximateUnit_homeomorph_iff`).
4. **Two-Sided Approximate Units & Automatic Contractivity (Corollary 2.5 , Remark 2.6)**:
   - Equivalence for two-sided approximate units (`hasBoundedApproximateUnit_iff`, `hasContractiveApproximateUnit_iff`), automatic contractivity of left/right/two-sided approximate units on associated ideals (`associatedIdeal_contractive_iff_bounded`), contractive two-sided approximate unit on `SemicrossedProduct X φ hφ` (`hasContractiveApproximateUnit_semicrossedProduct`), and concrete infinite witnesses on `(ℤ, · + 1)` and `(OnePoint ℤ, onePointIntShiftHomeo)`.
5. **$M$-Ideal Characterization (Corollary 2.7 )**:
   - Complete proof of the Effros--Ruan $M$-ideal theorem for unital operator algebras (`Subalgebra.isMIdeal_iff_isClosedTwoSidedIdeal_and_hasContractiveApproximateUnit` in `PaperLib.Analysis.OperatorAlgebras.EffrosRuan`) and isometric transfer (`isMIdeal_tfae`, `isMIdeal_iff_hasBoundedApproximateUnit`, `isMIdeal_iff_hasContractiveApproximateUnit`, `isMIdeal_iff_forall_eq_succ_and_image_compl`), plus a concrete $M$-ideal witness on `(OnePoint ℤ, onePointIntShiftHomeo)` (`onePointC0Ideal_mIdeal_witness`).

## Module Map

- `Papers/arxiv_2301_04380/` — Root export module re-exporting all modules below.
- `Papers/arxiv_2301_04380/SemicrossedL1.lean` — Dynamical pullbacks, twisted $\ell^1$ algebra, faithful orbit and atomic representations.
- `Papers/arxiv_2301_04380/SemicrossedProduct.lean` — Norm independence, `SemicrossedProduct X φ hφ`, unital compact case, monomials, and Fourier coefficients.
- `Papers/arxiv_2301_04380/FourierAndIdeals.lean` — Fourier convolution, Cesàro means, admissible set sequences, and associated ideals.
- `Papers/arxiv_2301_04380/RightApproximateUnit.lean` — Theorem 2.1 and contractive right approximate unit construction.
- `Papers/arxiv_2301_04380/LeftApproximateUnit.lean` — Theorem 2.2, dichotomy, Corollary 2.3, and Proposition 2.4.
- `Papers/arxiv_2301_04380/TwoSidedApproximateUnit.lean` — Corollary 2.5, Remark 2.6, global approximate unit, and concrete shift witnesses.
- `Papers/arxiv_2301_04380/MIdeals.lean` — Corollary 2.7 via the Effros--Ruan theorem and `OnePoint ℤ` $M$-ideal witness.

### Supporting General Infrastructure (`PaperLib/`)

- `PaperLib/Analysis/BanachAlgebra/ApproximateUnit.lean` — Filter- and net-based one-sided and two-sided approximate units in normed algebras/ideals and `CStarAlgebra` bridge.
- `PaperLib/Analysis/Normed/MStructureTransport.lean` — Isometric transport of $L$-projections, $M$-projections, $L$/$M$-summands, and $M$-ideals.
- `PaperLib/Analysis/OperatorAlgebras/BidualLProjection.lean` — Arens regularity, embedding of $A^{**}$ into the enveloping von Neumann algebra, and central idempotent realization of dual $L$-projections.
- `PaperLib/Analysis/OperatorAlgebras/EffrosRuan.lean` — Effros--Ruan $M$-ideal theorem for unital operator algebras and $2 \times 2$ matrix sharpness witnesses.

## Formalization Notes

None.
