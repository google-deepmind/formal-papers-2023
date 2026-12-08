# Bogomolov Multiplier of Lie Algebras (`arXiv:2301.01963v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Pradeep K. Rai, *Bogomolov multiplier of Lie Algebras* (`arXiv:2301.01963v1`, `main.tex`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

In `main.tex` (`arXiv:2301.01963v1`), Section 1 introduces $B_0(L)$ for finite-dimensional Lie algebras over a field $\Omega$, whereas two results in Sections 2 and 3 omit explicit finite-dimensionality hypotheses from their statements while relying on finite-dimensional dual or cohomological identifications in their proofs. Below we document both statement discrepancies, provide compiling Lean 4 counterexamples under standard Lean axioms (`Papers/arxiv_2301_01963/Errata.lean`), and record the amended statements (`Papers/arxiv_2301_01963/HopfFormula.lean` and `Papers/arxiv_2301_01963/ExactSequence.lean`).

---

### Discrepancy 1 — Theorem 2.6 omits finite dimensionality of `(L' ∩ H) ⧸ ⟨K(L) ∩ H⟩`

1. **Source location**: `main.tex` (`arXiv:2301.01963v1`), Theorem 2.6 (lines 315–323) and proof line 340.
   The source states without a finite-dimensionality hypothesis:
   > Let $H$ be a central ideal in $L$ and $T = \langle K(L) \cap H \rangle$. Then $\frac{L' \cap H}{\langle K(L) \cap H \rangle}$ is isomorphic to the image of the map $\mathrm{tra}: \mathrm{Hom}_T(H, \Omega) \mapsto B_0(L/H)$. In particular, $\frac{L' \cap H}{\langle K(L) \cap H \rangle} \cong B_0(L/H)$ if the map $\mathrm{tra}$ is surjective.
   Line 340 of the proof identifies $\mathrm{Hom}\bigl((L' \cap H)/T, \Omega\bigr) \cong (L' \cap H)/T$, which holds only when $(L' \cap H)/T$ is finite-dimensional over $\Omega$.
2. **Counterexample**: Take $\Omega = \mathbb{Q}$, $L = \mathrm{FreeClassTwo}(\mathbb{Q}, \mathbb{N})$ (the free class-$2$ nilpotent $\mathbb{Q}$-Lie algebra on $\mathbb{N}$), and $H = \mathrm{span}_{\mathbb{Q}}\bigl\{[e_{4k}, e_{4k+1}] + [e_{4k+2}, e_{4k+3}] \mid k \in \mathbb{N}\bigr\}$.
   - Since $\mathbb{N}$ is nontrivial, $Z(L) = L'$ and $H \le Z(L) \cap L'$, so $H$ is a central ideal and $L' \cap H = H$.
   - By Plücker vanishing (`Papers.arxiv_2301_01963.bracketSpanSubmodule_fourTupleIdeal_eq_bot`), $K(L) \cap H = \{0\}$, so $T = \langle K(L) \cap H \rangle = 0$. Hence $(L' \cap H)/T \cong H \cong \bigoplus_{\mathbb{N}} \mathbb{Q}$, which is countably infinite.
   - Because $B_0(L) = 0$ unconditionally (`Papers.arxiv_2301_01963.subsingleton_bogomolovCohomology_freeClassTwo`), exactness of the Bogomolov five-term sequence (Theorem 2.3) forces $\mathrm{tra} \colon \mathrm{Hom}_T(H, \mathbb{Q}) \to B_0(L/H)$ to be surjective.
   - Unconditionally (`Papers.arxiv_2301_01963.bogomolovTraRangeEquivDualQuot`), $\mathrm{im}(\mathrm{tra}) \cong B_0(L/H) \cong \mathrm{Dual}_{\mathbb{Q}}\bigl((L' \cap H)/T\bigr) \cong \mathbb{Q}^{\mathbb{N}}$, which is uncountable. Thus neither $(L' \cap H)/T \cong \mathrm{im}(\mathrm{tra})$ nor $(L' \cap H)/T \cong B_0(L/H)$ holds even as a bijection.
3. **Lean counterexample**: `Papers.arxiv_2301_01963.erratum_thm9_false` in `Papers/arxiv_2301_01963/Errata.lean` verifies all remaining hypotheses (`H ≤ center Ω L` and `Function.Surjective (bogomolovTra H hH)`) and proves `IsEmpty` for both asserted equivalences.
4. **Amended theorems**:
   - Unconditional dual statement (no finite dimensionality required): `Papers.arxiv_2301_01963.bogomolovTraRangeEquivDualQuot` and `Papers.arxiv_2301_01963.bogomolovCohomologyEquivDualQuotOfSurjective` in `Papers/arxiv_2301_01963/HopfFormula.lean` prove $\mathrm{Dual}_{\Omega}\bigl((L' \cap H)/\langle K(L) \cap H \rangle\bigr) \simeqₗ[\Omega] \mathrm{range}(\mathrm{tra})$ (and $\simeqₗ[\Omega] B_0(L/H)$ when $\mathrm{tra}$ is surjective).
   - Amended statement: `Papers.arxiv_2301_01963.bogomolovTraRangeEquivQuot` and `Papers.arxiv_2301_01963.bogomolovCohomologyEquivQuotOfSurjective` in `Papers/arxiv_2301_01963/HopfFormula.lean` add the minimal hypothesis `[FiniteDimensional Ω ((L' ∩ H) ⧸ T)]`.

---

### Discrepancy 2 — Theorem 3.1 omits `[FiniteDimensional Ω L]`

1. **Source location**: `main.tex` (`arXiv:2301.01963v1`), Theorem 3.1 (lines 358–363) and line 356.
   The source states without a finite-dimensionality hypothesis:
   > Let $L$ be a Lie algebra with a free presentation $L \cong F/R$, and $M$ be an ideal of $L$, such that $T = \ker(F \mapsto L/M)$. Then the sequence
   > \[ 0 \mapsto \frac{R \cap \langle K(F) \cap T \rangle}{\langle K(F) \cap R \rangle} \mapsto B_0(L) \mapsto B_0(L/M) \mapsto \frac{M \cap L'}{\langle K(L)\cap M \rangle} \mapsto 0 \]
   > is exact.
   Line 356 cites Rostami–Parvizi–Niroomand Proposition 4.3, which holds unconditionally for the homological Bogomolov multiplier $B(L)$ (`Papers.arxiv_2301_01963.bogomolovHopf_exact_sequence`), whereas passing to the cohomological dual $B_0(L) \cong B(L)^*$ reverses the exact sequence in infinite dimensions and relies on Corollary 1.2 ($B(L) \cong B_0(L)$), which requires finite dimensionality of $L$.
2. **Counterexample**: Take $\Omega = \mathbb{Q}$, $L = \mathrm{FreeClassTwo}(\mathbb{Q}, \mathbb{N})$, canonical free presentation $\pi \colon \mathrm{FreeLie}_{\mathbb{Q}}(L) \twoheadrightarrow L$, and ideal $M = \mathrm{span}_{\mathbb{Q}}\bigl\{[e_{4k}, e_{4k+1}] + [e_{4k+2}, e_{4k+3}] \mid k \in \mathbb{N}\bigr\}$.
   - Since $B_0(L) = 0$, any exact sequence $0 \to \mathrm{Left} \to B_0(L) \xrightarrow{f_2} B_0(L/M) \xrightarrow{f_3} (M \cap L')/\langle K(L) \cap M \rangle \to 0$ forces $\mathrm{im}(f_2) = 0 = \ker(f_3)$, making $f_3 \colon B_0(L/M) \to (M \cap L')/\langle K(L) \cap M \rangle$ a bijection.
   - However, $(M \cap L')/\langle K(L) \cap M \rangle \cong \bigoplus_{\mathbb{N}} \mathbb{Q}$ is countable while $B_0(L/M) \cong \mathbb{Q}^{\mathbb{N}}$ is uncountable, a contradiction.
3. **Lean counterexample**: `Papers.arxiv_2301_01963.erratum_thm0_false` in `Papers/arxiv_2301_01963/Errata.lean` constructs $\pi$ (`Function.Surjective π`) and $M$ and proves that no $\mathbb{Q}$-linear maps $f_1, f_2, f_3$ can satisfy exactness.
4. **Amended theorems**:
   - Unconditional Hopf-quotient sequence (no finite dimensionality required): `Papers.arxiv_2301_01963.bogomolovHopf_exact_sequence` in `Papers/arxiv_2301_01963/ExactSequence.lean`.
   - Repaired cohomological sequence: `Papers.arxiv_2301_01963.bogomolovExactSequence_repaired` in `Papers/arxiv_2301_01963/ExactSequence.lean` adds `[FiniteDimensional Ω L]`.

## Source & Attribution

- **Title**: *Bogomolov Multiplier of Lie algebras*
- **Author(s)**: Pradeep K. Rai
- **Copyright**: Copyright © 2023 Pradeep K. Rai (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.01963 (`arXiv:2301.01963v1`); DOI: https://doi.org/10.1016/j.laa.2023.04.024; Linear Algebra and its Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

- **Covered sections**: Formalizes all definitions, lemmas, propositions, theorems, and corollaries in Sections 1–3 of `main.tex` (`arXiv:2301.01963v1`), including compiling counterexamples (`Papers.arxiv_2301_01963.erratum_thm9_false`, `Papers.arxiv_2301_01963.erratum_thm0_false`) and sharp amended formulations for the two statements (Theorem 2.6 and Theorem 3.1) that omit finite-dimensionality hypotheses in infinite dimensions.
- **First-principles prerequisites**: Batten's five-term exact sequence (Theorem 2.1), Batten's Hopf formula for $H_2(L; K)$ and $H^2(L, K)$, Ellis's non-abelian exterior-square isomorphism, and Rostami–Parvizi–Niroomand's Hopf formula for $B(L)$ are all proved under standard Lean axioms in `PaperLib.Algebra.Lie.SchurMultiplier`.

## Module Structure

### Shared Lie Schur and Bogomolov Multiplier Library (`PaperLib.Algebra.Lie.SchurMultiplier`)
- `PaperLib/Algebra/Lie/SchurMultiplier/FiveTerm.lean`: unconditional universal coefficients over fields, central-ideal inflation/restriction/transgression, Batten's five-term exact sequence and extension criterion, free-presentation transgression surjectivity, stem-cover bijectivity, and `TauCeti.heisenberg ℚ` witness.
- `PaperLib/Algebra/Lie/SchurMultiplier/Isoclinism.lean`: central-quotient bracket, bundled isoclinisms and `AreIsoclinic`, abelian-factor stabilization, and isomorphism invariance.
- `PaperLib/Algebra/Lie/SchurMultiplier/FreeClassTwo.lean`: free class-2 nilpotent Lie algebras `FreeClassTwo`, derived series, center, quotient presentation, and dimension formulas.
- `PaperLib/Algebra/Lie/SchurMultiplier/Heisenberg.lean`: higher-dimensional Heisenberg Lie algebras `SymplecticHeisenbergLie`, comparison at `n = 1`, dimension and center formulas, and non-isomorphic isoclinic witnesses.
- `PaperLib/Algebra/Lie/SchurMultiplier/ExteriorSquare.lean`: non-abelian exterior square `ExteriorSquare`, Ellis's isomorphism with `GarlandCover`, `ℳ(L)`, `ℳ₀(L)`, and `B(L) ≃ H₂(L; R) ⧸ commutingHomologySubmodule`.
- `PaperLib/Algebra/Lie/SchurMultiplier/HopfFormula.lean`: commutator spans `⟨K(L) ∩ S⟩`, Batten's Hopf formula `H₂(L; K) ≃ (F' ∩ R) ⧸ [F, R]`, Rostami–Parvizi–Niroomand's Hopf formula `B(L) ≃ (F' ∩ R) ⧸ ⟨K(F) ∩ R⟩`, and separation witnesses (`ℚ × ℚ`, `sl (Fin 2) R`).

### Paper Formalization (`Papers.arxiv_2301_01963`)
- `Papers/arxiv_2301_01963/Basic.lean`: `B₀(L)` (`bogomolovCohomology`), representative independence, isomorphism invariance, central inflation, unconditional duality `B₀(L) ≃ Dual Ω B(L)`, finite-dimensional isomorphism `B₀(L) ≃ B(L)`, `Hom_T(H, A)`, and generalized Heisenberg Lie algebras `IsGeneralizedHeisenberg`.
- `Papers/arxiv_2301_01963/HopfFormula.lean`: Theorem 2.1, Lemma 2.2, Theorem 2.3, Theorem 2.4, Corollary 2.5, dual and repaired Theorem 2.6, Theorem 1.1, and Corollary 1.2.
- `Papers/arxiv_2301_01963/ExactSequence.lean`: unconditional Hopf-quotient exact sequence (`bogomolovHopf_exact_sequence`) and repaired Theorem 3.1 (`bogomolovExactSequence_repaired`).
- `Papers/arxiv_2301_01963/Applications.lean`: Theorem 3.2 (`B₀(L_d) = 0`), Corollary 3.3 (`B₀(H_{2n+1}) = 0`), Theorem 1.5 (`dim_Ω B(L) ≥ n`), and concrete joint intended-domain witness (`exists_nontrivial_finiteDimensional_classTwo_bogomolov_witness`).
- `Papers/arxiv_2301_01963/Isoclinism.lean`: Lemma 3.4, Lemma 3.5 (with explicit evaluation `coe_bogomolovCohomologyIsoOfIsoclinism_mk`), and Theorem 1.6 (isoclinism invariance of `B₀(L)` and `B(L)`).
- `Papers/arxiv_2301_01963/Errata.lean` & `## Formalization Notes`: compiling counterexamples (`erratum_thm9_false`, `erratum_thm0_false`) and documentation for the two omitted finite-dimensionality hypotheses.
- `Papers/arxiv_2301_01963/`: top-level re-export module.

## Source-to-Lean Correspondence

| Source item (`main.tex`) | Lean declaration(s) | Status |
|:--- |:--- |:--- |
| Sec. 1 Def. $L \wedge L$, $\mathcal{M}(L)$, $\mathcal{M}_0(L)$, $B(L)$ (L143–160) | `LieAlgebra.ExteriorSquare`, `schurMultiplier`, `commutingWedgeIdeal`, `BogomolovMultiplier` | Faithful |
| Sec. 1 Def. $B_0(L)$ (L171–174) | `Papers.arxiv_2301_01963.bogomolovCohomology`, `mem_bogomolovCohomology_mk_iff` | Generalizes (no finite-dim) |
| Theorem 1.1 (L183–185, L347) | `Papers.arxiv_2301_01963.bogomolovCohomologyEquivHopfQuotient` | Faithful |
| Corollary 1.2 (L188–190) | `Papers.arxiv_2301_01963.bogomolovMultiplierEquivBogomolovCohomology` | Faithful |
| Sec. 1 Def. Isoclinism (L202–214) | `LieAlgebra.centralQuotientBracket`, `LieAlgebra.Isoclinism`, `LieAlgebra.AreIsoclinic` | Faithful |
| Theorem 1.5 (L218–220, L416–446) | `Papers.arxiv_2301_01963.exists_finiteDimensional_classTwo_finrank_bogomolov_ge` | Faithful |
| Theorem 1.6 (L222–224, L448–492) | `Papers.arxiv_2301_01963.bogomolovMultiplier_iso_of_areIsoclinic` | Faithful |
| Theorem 2.1 (L240–246) | `Papers.arxiv_2301_01963.batten_five_term_exact` | Faithful |
| Lemma 2.2 (L250–260) | `Papers.arxiv_2301_01963.centralTransgression_mem_bogomolov_iff` | Generalizes (no finite-dim) |
| Theorem 2.3 (L262–279) | `Papers.arxiv_2301_01963.bogomolov_five_term_exact` | Generalizes (no finite-dim) |
| Theorem 2.4 (L283–291) | `Papers.arxiv_2301_01963.bogomolovTra_bijective_of_cover` | Faithful |
| Corollary 2.5 (L301–313) | `Papers.arxiv_2301_01963.bogomolovCohomologyEquivCoverQuot` | Faithful |
| Theorem 2.6 (L315–342) | `Papers.arxiv_2301_01963.bogomolovTraRangeEquivDualQuot`, `bogomolovTraRangeEquivQuot`, `erratum_thm9_false` | Source discrepancy repaired (`[FiniteDimensional]` on `(L' ∩ H) ⧸ T`) |
| Theorem 3.1 (L358–363) | `Papers.arxiv_2301_01963.bogomolovHopf_exact_sequence`, `bogomolovExactSequence_repaired`, `erratum_thm0_false` | Source discrepancy repaired (`[FiniteDimensional Ω L]`) |
| Sec. 3 Def. Generalized Heisenberg & $L_d$ (L365–371) | `Papers.arxiv_2301_01963.IsGeneralizedHeisenberg`, `freeClassTwo_isGeneralizedHeisenberg` | Faithful |
| Theorem 3.2 (L373–393) | `Papers.arxiv_2301_01963.subsingleton_bogomolovCohomology_freeClassTwo`, `subsingleton_bogomolovCohomology_freeClassTwo_fin` | Generalizes (any `α`) |
| Corollary 3.3 (L400–412) | `Papers.arxiv_2301_01963.subsingleton_bogomolovCohomology_heisenbergLie` | Faithful |
| Lemma 3.4 (L451–473) | `Papers.arxiv_2301_01963.isoclinismPullbackCocycle_apply`, `isoclinismPullbackCocycle_mem_bogomolov` | Generalizes (no finite-dim) |
| Lemma 3.5 (L475–487) | `Papers.arxiv_2301_01963.bogomolovCohomologyIsoOfIsoclinism`, `coe_bogomolovCohomologyIsoOfIsoclinism_mk` | Generalizes (no finite-dim) |
