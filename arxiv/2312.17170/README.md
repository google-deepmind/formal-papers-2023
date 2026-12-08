# Formalization of `arXiv:2312.17170v1`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Formalization in Lean 4 (`v4.36.0`) of Volodymyr V. Bavula, *Classification of multiplication
modules over multiplication rings with finitely many minimal primes*, `arXiv:2312.17170v1`
(published in *Glasgow Mathematical Journal*, **67** (2025), 67–71).

## Source & Attribution

- **Title**: *Classification of multiplication modules over multiplication rings with finitely many minimal primes*
- **Author(s)**: Volodymyr Bavula
- **Copyright**: Copyright © 2023 Volodymyr Bavula (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.17170 (`arXiv:2312.17170v1`); DOI: https://doi.org/10.1017/S0017089524000247; Glasgow Math. J. 67 (2025) 67–71
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All results in `main.tex` (`\label{C4May18}`, and
every numbered intermediate step in Section 2) are proved unconditionally under standard Lean
axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms, zero megatheorems,
and zero `sorry`s.

## Module Map

- **`Papers/arxiv_2312_17170/`**: top-level umbrella importing all three submodules.
- **`Papers/arxiv_2312_17170/DirectSumCriteria.lean`**:
  - `IntersectionCondition` and `OrthogonalityCondition`,
    together with co-annihilator non-vanishing (`OrthogonalityCondition.inf_annihilator_ne_bot`,
    `OrthogonalityCondition.annihilator_ne_bot`).
  - `IsOrthogonalizer` and `StrongOrthogonalityCondition`.
  - `isMultiplicationModule_iff_intersection_and_strongOrthogonality` and
    `IsMultiplicationModule.summand_of_directSum`, plus internal direct-sum
    equivalences (`DirectSum.IsInternal.isMultiplicationModule_iff`) and counterexamples.
- **`Papers/arxiv_2312_17170/ModuleClassification.lean`**:
  - `theorem_C4May18`: Alsuraiheed–Bavula structure theorem decomposing
    multiplication rings with finitely many minimal primes as finite products of Dedekind domains
    and Artinian local principal ideal rings.
  - Central orthogonal idempotents (`orthogonalIdempotent`, `idempotentSummand`,
    `idempotentDecompositionLinearEquiv`) and steps (i)–(iv) of Section 2.
  - `theorem_2Dec18`: classification of all multiplication modules over $R$.
  - `theorem_A9Dec18`: classification of faithful multiplication modules over $R$.
  - `corollary_a2Dec18`: multiplication modules over Artinian multiplication
    rings are cyclic (epimorphic images of $R$).
  - `corollary_b2Dec18`: $\mathrm{End}_R(M) \simeq R / \mathrm{ann}_R(M)$ is a
    multiplication ring and $M$ is a faithful multiplication $\mathrm{End}_R(M)$-module.
- **`Papers/arxiv_2312_17170/DistributiveCharacterization.lean`**:
  - `distributiveSubmodule_iff_sup_inf_eq`, `distributiveSubmodule_iff_inf_sup_eq`, and
    `isDistributiveModule_iff_forall_isDistributive`: distributive submodules and modules.
  - `theorem_RES_T_part1`, `theorem_RES_T_part2_maximal`, `theorem_RES_T_part2_prime`,
    `theorem_RES_T_part3_le`, `theorem_RES_T_part3_eq`.
  - `theorem_9Dec18` and all intermediate steps (i)–(vii): $R$ is a
    multiplication ring with finitely many minimal primes iff there exists a faithful, Noetherian,
    distributive $R$-module.
  - `theorem_B9Dec18`: coincidence of faithful, Noetherian, distributive
    modules and faithful multiplication modules over multiplication rings with finitely many minimal
    primes.
  - Concrete non-vacuity and sharpness benchmarks over $R = \mathbb{Z} \times \mathbb{Z}/4\mathbb{Z}$.

## Shared Prerequisites (`PaperLib/RingTheory/MultiplicationModule/`)

Paper-independent carriers and foundational theorems live in:
- `PaperLib/RingTheory/MultiplicationModule/Basic.lean`: `IsMultiplicationRing`,
  `IsMultiplicationModule`, `Module.companionIdeal`, permanence laws, and finite generation.
- `PaperLib/RingTheory/MultiplicationModule/Barnard.lean`: `Submodule.IsDistributive`,
  `IsDistributiveModule`, local cyclicity of finitely generated distributive modules, and
  Barnard's unique maximal-ideal product theorem.
- `PaperLib/RingTheory/MultiplicationModule/LocalGlobal.lean`: Barnard's local-global
  characterization, El-Bast–Smith cancellation law, and endomorphism ring isomorphism.
- `PaperLib/RingTheory/MultiplicationModule/MinimalPrimes.lean`: Mott's theorem,
  Alsuraiheed–Bavula structure theorem, and classifications over local rings and Dedekind domains.
