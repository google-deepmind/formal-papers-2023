# Transposed Poisson Structures on the Planar Galilean Conformal Algebra

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

None.

Every definition, lemma, and theorem in the compiled source `planar.tex` (*Transposed Poisson Structures on the planar Galilean conformal algebra* by Henan Wu and Wenting Zhang, `arXiv:2310.03282v1`, submitted `2023-10-04`) is mathematically valid and has been formalized in Lean 4 without modification.

## Source & Attribution

- **Title**: *Transposed Poisson Structures on the planar Galilean conformal algebra*
- **Author(s)**: Henan Wu, Wenting Zhang
- **Copyright**: Copyright © 2023 Henan Wu, Wenting Zhang (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2310.03282 (`arXiv:2310.03282v1`); arXiv math.RA (2023), submitted 2023-10-04
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This formalization proves under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) all results of Henan Wu and Wenting Zhang's preprint *Transposed Poisson Structures on the planar Galilean conformal algebra* (`arXiv:2310.03282v1`, compiled source `planar.tex`):

1. **Planar Galilean conformal algebra ($\mathcal{W}$)**: constructed explicitly as the free module over a commutative ring $R$ with basis $\{L_m, H_m, I_m, J_m \mid m \in \mathbb{Z}\}$, equipped with its Lie bracket, verified `LieRing` and `LieAlgebra R` instances, non-abelianity (`exists_lie_ne_zero`), $\mathbb{Z}_2 \times \mathbb{Z}_2 \times \mathbb{Z}$-grading (`GradedLieAlgebra`), and finite Lie generation over any field $K$ of characteristic zero (`lieSpan_generatorFinset_eq_top`).
2. **Graded $\frac{1}{2}$-derivations**: every $\frac{1}{2}$-derivation $D$ of $\mathcal{W}$ over a field $K$ of characteristic zero decomposes into a finite sum of homogeneous $\frac{1}{2}$-derivations $D_{(\bar{a}, \bar{b}, \gamma)}$ across $(\bar{a}, \bar{b}, \gamma) \in \mathbb{Z}_2 \times \mathbb{Z}_2 \times \mathbb{Z}$. Analyzing each parity sector via explicit integer difference equations proves that every homogeneous component of nonzero degree vanishes and every degree-zero component is a scalar multiple of the identity. Consequently, every $\frac{1}{2}$-derivation of $\mathcal{W}$ is a scalar multiple of `LinearMap.id`.
3. **Triviality of transposed Poisson structures**: by the $\frac{1}{2}$-derivation rigidity criterion for non-abelian Lie algebras, every commutative associative multiplication compatible with the Lie bracket of $\mathcal{W}$ via the transposed Leibniz rule $2 z \cdot [x, y] = [z \cdot x, y] + [x, z \cdot y]$ is identically zero, so $\mathcal{W}$ admits no nontrivial transposed Poisson algebra structure.

## Section-to-Module Map

| Paper Section / Result | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| Umbrella export | `Papers/arxiv_2310_03282/` | Re-exports all four paper modules |
| Section 2, Definition 2.3 ($\mathcal{W}$) & Section 3 grading | `Papers/arxiv_2310_03282/Algebra.lean` | `PlanarGalileanConformal`, `basis`, `genL`, `genH`, `genI`, `genJ`, `instLieRing`, `instLieAlgebra`, `gradeSubmodule`, `instGradedLieAlgebra`, `lieSpan_generatorFinset_eq_top` |
| Section 3, Lemmas 3.1–3.6 & difference equations (3.1)–(3.20) | `Papers/arxiv_2310_03282/Recurrence.lean` | `eq_zero_eval_of_add_mul_sub_eq`, `eq_const_of_shift_eq`, `eq_zero_of_weight_zero_eq`, `eq_zero_of_odd_weight_zero_eq`, `eq_zero_of_right_shift_eq`, `eq_zero_of_neg_shift_eq`, `eq_zero_of_heisenberg_weight_eq`, `eq_zero_of_coupled_shift_eq`, `eq_zero_of_neg_coupled_shift_eq`, `eq_zero_of_virasoro_to_heisenberg_eq` |
| Section 3, Subsections 3.1–3.4 ($\frac{1}{2}$-derivations of $\mathcal{W}$) | `Papers/arxiv_2310_03282/HalfDerivations.lean` | `homogeneousDeltaDerivation_zero_zero`, `homogeneousDeltaDerivation_zero_one_eq_zero`, `homogeneousDeltaDerivation_one_zero_eq_zero`, `homogeneousDeltaDerivation_one_one_eq_zero`, `exists_eq_smul_id_of_isDeltaDerivation_inv_two`, `isDeltaDerivation_inv_two_iff`, `deltaDerivationSubmodule_inv_two_eq_span_id` |
| Section 3, Main Theorem (transposed Poisson structures on $\mathcal{W}$) | `Papers/arxiv_2310_03282/TransposedPoisson.lean` | `eq_zero_of_isTransposedPoissonMul`, `isTransposedPoissonMul_iff`, `not_isTransposedPoissonAlgebra`, `mul_eq_zero_of_isTransposedPoissonBracket`, `eq_zero_of_isTransposedPoissonMul_complex`, `not_isTransposedPoissonAlgebra_complex`, `nonvacuity_planarGalileanConformal_complex` |
