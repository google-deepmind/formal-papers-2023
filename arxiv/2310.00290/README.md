# Universality of Almost Periodic Orbits in Certain Composite Functions (`arXiv:2310.00290v7`)

> This formalization is of v7 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

A complete, `sorry`-free Lean 4 formalization of Chikara Nakayama and Tsuyoshi Yoneda,
*Universality of almost periodic orbits in certain composite functions* (`arXiv:2310.00290v7`),
verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

All formalizable definitions, equations, and theorems in the compiled source of
Chikara Nakayama and Tsuyoshi Yoneda, *Universality of almost periodic orbits in certain composite
functions* (`arXiv:2310.00290v7`, `main.tex`, strictly before
`\end{document}`) hold faithfully as formalized under standard domain conventions:

1. **Grid discretization and Euclidean norm (Eq. (8), Eq. (3)):**
   In `main.tex`, vectors in $[-1, 1]^d$ carry the Euclidean $L^2$ norm (so coordinatewise rounding
   error at most $1/K$ yields vector error at most $\sqrt{d}/K$), and the tie-breaking notation
   $\arg\min_{a \in A^d} |y(t) - (a - 0)|$ selects the nearest grid point $a \in A^d$ with error
   $\le 1/K$ per coordinate.
2. **Coordinate-sum vs. Euclidean norm on $\mathbb{R}^d$ in Definition 1 and Theorem 3:**
   Definition 1 states Bohr almost periodicity for real scalar functions $f : \mathbb{R} \to \mathbb{R}$,
   while Theorems 2 and 3 produce vector-valued limiting orbits in $\mathbb{R}^d$ ($y(t) \in [-1, 1]^d$).
   The formalization represents vector-valued Bohr almost periodic functions coordinatewise
   (`Papers.arxiv_2310_00290.IsAlmostPeriodicVec`, with each component satisfying Definition 1)
   and proves both the continuous trigonometric-sum limit and the discrete orbit limit
   (`Papers.arxiv_2310_00290.IsAlmostPeriodicOrbit`), alongside the explicit $d = 1$ scalar
   specialization matching the $\Phi : [-1, 1] \to [-1, 1]$ domain notation in Theorem 3.
3. **Asymptotic convergence vs. pointwise constant limit in Theorem 3:**
   The notation $y(t) \to ap(t)$ as $t \to \infty$ in Theorem 3 denotes asymptotic proximity
   $y(t) - ap(t) \to 0$ as $t \to \infty$ (with $y(t) = ap(t) + R(t)$, $R(t) \to 0$), and uniqueness
   of the discrete almost periodic orbit $ap|_{\mathbb{N}}$ follows from Bohr's asymptotic uniqueness
   theorem.

## Source & Attribution

- **Title:** Universality of almost periodic orbits in certain composite functions
- **Authors:** Chikara Nakayama, Tsuyoshi Yoneda
- **Copyright:** Copyright © 2023 Chikara Nakayama and Tsuyoshi Yoneda (authors' copyright retained under CC BY 4.0)
- **Source:** [`https://arxiv.org/abs/2310.00290`](https://arxiv.org/abs/2310.00290) (`arXiv:2310.00290v7`, submitted 2025-06-14, updated 2025-06-17)
- **Source Paper License:** Creative Commons Attribution 4.0 International (CC BY 4.0) — [`https://creativecommons.org/licenses/by/4.0/`](https://creativecommons.org/licenses/by/4.0/) (legal code: [`https://creativecommons.org/licenses/by/4.0/legalcode`](https://creativecommons.org/licenses/by/4.0/legalcode))
- **Disclaimer of Warranties:** Provided as-is and without warranties of any kind (see Section 5 of the CC BY 4.0 legal code at [`https://creativecommons.org/licenses/by/4.0/legalcode`](https://creativecommons.org/licenses/by/4.0/legalcode)).
- **Modifications / Adaptation Notice:** This Lean 4 formalization (`Papers/arxiv_2310_00290/`, `Papers/arxiv_2310_00290/*.lean`), together with `README.md`, is an AI-generated adaptation translating and formalizing the mathematical definitions, statements, and proofs of the source preprint into Lean 4. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

This formalization covers every compiled definition, estimate, and theorem in
`main.tex` (`arXiv:2310.00290v7`, strictly before `\end{document}`):

- **Namespace & canonical carriers:** All declarations live in `namespace Papers.arxiv_2310_00290`.
  $\mathbb{R}^d$ is modeled as `EuclideanSpace ℝ (Fin d)` equipped with its Euclidean $L^2$ norm,
  $[-1, 1]^d$ as `Papers.arxiv_2310_00290.hypercube d`, and Bohr almost periodic functions by
  uniform approximation with complex exponential polynomials `Papers.arxiv_2310_00290.trigPolyEval`.
- **Non-vacuity:** Each main theorem includes concrete two-dimensional intended-domain benchmarks
  (`Papers.arxiv_2310_00290.trig_expansion_nonvacuity_dim_two`,
  `Papers.arxiv_2310_00290.almostPeriodicOrbits_nonvacuity_dim_two`,
  `Papers.arxiv_2310_00290.ar_nonvacuity_oscillatory_dim_two`, and
  `Papers.arxiv_2310_00290.ar_nonvacuity_damped_dim_two`).

## Module Map

| Source section / results | Lean module | Main declarations |
|:--- |:--- |:--- |
| Setup (Eqs. (1)–(2)), grid discretization (Eq. (8)), pattern transitions (Eqs. (9)–(12)), error bound (Eq. (3)), Theorem 1 | `Papers/arxiv_2310_00290/Discretization.lean` | `Papers.arxiv_2310_00290.hypercube`, `compositeOrbit`, `lipschitzOn_of_sSup_quotient`, `norm_iterate_sub_le_of_lipschitzOn`, `discretizeVec`, `exists_eps_norm_sub_discretizeVec_lt_of_mem_gridCube`, `discretizedOrbit`, `exists_pattern_enumeration`, `approxOrbit`, `errorFactor`, `norm_approxOrbit_sub_compositeOrbit_le`, `exists_periodic_approxOrbit`, `periodic_eq_trig_sum`, `exists_approxOrbit_trig_expansion_and_error_bound` |
| Definition 1, Bohr closure, Fejér trigonometric interpolation, and asymptotic uniqueness | `Papers/arxiv_2310_00290/BohrAlmostPeriodic.lean` | `Papers.arxiv_2310_00290.trigPolyEval`, `IsAlmostPeriodic`, `isAlmostPeriodic_iff_sSup`, `IsAlmostPeriodicVec`, `IsAlmostPeriodicOrbit`, `IsAlmostPeriodicVec.of_uniform_approx`, `fejerInterpKernel`, `fejerInterpVec`, `eq_of_isAlmostPeriodicOrbit_of_tendsto` |
| Theorem 2 (Eqs. (4)–(5)), period LCM, and transient re-selection | `Papers/arxiv_2310_00290/AlmostPeriodicOrbits.lean` | `Papers.arxiv_2310_00290.lcmPeriod`, `exists_reselected_transient_times`, `sSup_range_norm_sub_eq_sSup_Iic_lcm`, `convergenceStepTerm`, `norm_approxOrbit_shift_sub_le`, `exists_almostPeriodicVec_tendsto_sup_compositeOrbit`, `exists_almostPeriodicVec_tendsto_of_tsum_lt`, `exists_almostPeriodicOrbit_tendsto_sup_compositeOrbit` |
| Delay-coordinate AR maps on `hypercube d` (Eqs. (6)–(7)), factorization (Eq. (13)), representation (Eq. (14)), Theorem 3 | `Papers/arxiv_2310_00290/Autoregressive.lean` | `Papers.arxiv_2310_00290.IsDelayCoordinateMap`, `arMap`, `IsAutoregressiveModel`, `arExtendedSeries`, `mapsTo_hypercube_arMap_iff_sum_abs_le_one`, `arCharPoly`, `exists_arCharPoly_factorization`, `norm_le_one_of_isRoot_arCharPoly`, `rootMultiplicity_eq_one_of_isRoot_arCharPoly_of_norm_eq_one`, `exists_arExtendedSeries_representation`, `exists_almostPeriodic_decomposition_arExtendedSeries`, `existsUnique_almostPeriodicOrbit_tendsto_of_isAutoregressiveModel`, `existsUnique_almostPeriodicOrbit_tendsto_of_scalar_ar` |
| Umbrella module re-exporting the full formalization | `Papers/arxiv_2310_00290/` | Re-exports all four intra-paper modules |
