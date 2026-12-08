# Acceptability of Classical Groups in Non-Zero Characteristic

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Saikat Panja, *Acceptability of classical groups in non-zero characteristic* (`arXiv:2303.01133`). All definitions, theorems, counterexamples, and repaired statements are proved strictly under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2303_01133`.

## Source & Attribution

- **Title**: *Acceptability of classical groups in non-zero characteristic*
- **Author(s)**: Saikat Panja
- **Copyright**: Copyright © 2023 Saikat Panja (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.01133 (`arXiv:2303.01133v1`); DOI: https://doi.org/10.1016/j.laa.2023.03.025; Linear Algebra and its Applications
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Summary

A group `Γ` is **acceptable** (in the sense of M. Larsen) if for every finite group `H`, any two element-conjugate homomorphisms `φ₁, φ₂ : H →* Γ` are globally conjugate. The paper establishes that general linear, special linear, unitary, symplectic, and odd/even orthogonal groups over an algebraically closed field `K` of prime characteristic `p > 0` are not acceptable in the relevant ranks.

This formalization covers every compiled definition, lemma, proposition, theorem, and corollary of `arXiv:2303.01133` on canonical matrix and quadratic-form group carriers (`GL (Fin n) K`, `Matrix.SpecialLinearGroup (Fin n) K`, `Matrix.symplecticGroup (Fin n) K`, `BruhatTits.unitaryGroup`, and `TauCeti.QuadraticMap.orthogonalGroup`), generalizing the `q ≥ 5` / `q > 5` restrictions to arbitrary algebraically closed fields of every prime characteristic `p > 0` (including `p = 2, 3`).

## Formalization Notes

Three statement discrepancies in the source paper (`arXiv:2303.01133`) are resolved with formal counterexamples and sharp repairs proved under standard Lean axioms:

1. **Omitted finiteness hypotheses in centralizer lemmas (`gen.tex:10-12`, `gen.tex:24-26`, `arXiv:2303.01133`):**
   - Lemma 2.2 (`lem:centralizer`) and Lemma 2.3 (`lem:abelian-centralizer`) state that centralizers of any element `a ∈ G` or any abelian subgroup `A ≤ G` in an acceptable group `G` are acceptable. The proof applies acceptability of `G` to homomorphisms on `H × ⟨a⟩` (resp. `H × A`), which requires `⟨a⟩` (resp. `A`) to be finite. Without finiteness (when `a` has infinite order or `A` is an infinite abelian subgroup), both statements fail in general.
   - **Counterexamples (`CentralizerCounterexample.lean`):** `Papers.arxiv_2303_01133.exists_isAcceptable_not_isAcceptable_centralizer` and `Papers.arxiv_2303_01133.exists_isAcceptable_not_isAcceptable_abelian_centralizer`. Specifically, taking the finite non-acceptable group `K₀ := GL (Fin 2) (GaloisField 2 2)` (`not_isAcceptable_gl2_galoisField_two_two`), embedding `K₀` via its left regular permutation representation as a subgroup `K ≤ M := GL K₀ ℚ` (where `M` is acceptable by character theory in characteristic `0`, `isAcceptable_gl_charZero`), and forming the HNN extension `G := HNNExtension M K K (MulEquiv.refl K)` with stable letter `t`, every finite subgroup of `G` conjugates into `M` (via the Bass–Serre tree) and the retraction `hnnRetract K : G →* M` sending `t ↦ 1` preserves conjugacy in `M`, so `G` is acceptable (`isAcceptable_hnn_self`). By Britton's lemma, every element commuting with `t` retracts into `K` (`retract_mem_of_commute_t`), splitting the inclusion `K →* Subgroup.centralizer {t}`, so `Subgroup.centralizer {t}` and `Subgroup.centralizer (Subgroup.zpowers t)` are not acceptable (`not_isAcceptable_centralizer_t`).
   - **Sharp repairs (`General.lean`):** `Papers.arxiv_2303_01133.isAcceptable_centralizer_of_isOfFinOrder` (requiring `IsOfFinOrder a`) and `Papers.arxiv_2303_01133.isAcceptable_centralizer_of_finite` (requiring `Finite A`, without assuming `A` is abelian). All downstream applications in Sections 4–6 use finite-order elements produced by `exists_isOfFinOrder_pow_ne_one`.

2. **Boundary rank `n = 1` and power-map hypothesis in linear-group statements (`glsl.tex:71-73`, `glsl.tex:95-97`, `glsl.tex:107-109`, `arXiv:2303.01133`):**
   - Theorem 4.3 (`thm:gl-not-acc`), Proposition 4.5 (`prop:sl-not-accep-power-map`), and the unnumbered corollary at `glsl.tex:107-109` omit the `n ≥ 2` rank restriction. At `n = 1`, `GL(1, R) ≃* Rˣ` is abelian and `SL(1, R)` is trivial, so both are acceptable (`isAcceptable_gl_one`, `isAcceptable_sl_one`), while `x ↦ x^1` is surjective and `gcd(q - 1, 1) = 1`. In addition, the proof of Proposition 4.5 (`glsl.tex:99`) states that surjectivity of `ψ_n(x) = x^n` on `𝔽̄_q` implies bijectivity (which holds on finite fields `𝔽_q` when `gcd(q - 1, n) = 1`, but fails on `𝔽̄_p` whenever `n` has a prime factor distinct from `p`), and the scaling factor at `glsl.tex:102` requires the inverse `ψ_n⁻¹(det φ_i(x))⁻¹`.
   - **Sharp repairs (`LinearGroups.lean`):** `not_isAcceptable_gl` and `not_isAcceptable_sl` hold unconditionally for all `n ≥ 2` over any algebraically closed field of prime characteristic `p > 0` (`surjective_pow_of_isAlgClosed` notes that `x ↦ x^n` is always surjective on `K` for `0 < n`), while `isAcceptable_gl_of_sl_of_power_bijective`, `not_isAcceptable_sl_of_power_bijective`, and `isAcceptable_gl_of_sl_of_coprime_card` formalize the paper's bijective and finite-field coprime reductions.

3. **Non-existence of nontrivial involutions on algebraically closed fields of positive characteristic (`conju.tex:11`, `uni.tex:1-66`, `arXiv:2303.01133`):**
   - Section 3.2 (`conju.tex:11`) defines `U(n, 𝔽̄_q)` using an involution `σ` of `𝔽̄_q`. By the positive-characteristic Artin–Schreier theorem (`ArtinSchreier.lean`: `ringEquiv_eq_refl_of_involutive_charP`), every involutive ring automorphism `σ : K ≃+* K` of an algebraically closed field of prime characteristic `p > 0` equals `RingEquiv.refl K`, so `BruhatTits.unitaryGroup (σ : K →+* K) (antiDiag K n)` coincides with the orthogonal matrix group preserving `antiDiag K n`. (In `uni.tex:41-51`, the lower-right off-diagonal entry `-a` of `X₁, X_a` lies at `(3, 4)` rather than `(4, 3)` in 1-based indexing so that `X_a` preserves `antiDiag K 4`.)
   - **Formalized unitary results (`UnitaryGroups.lean`, `UnitaryInduction.lean`):** All Section 5 results (`isAcceptable_unitary_of_succ`, `not_isAcceptable_unitary_four`, `not_isAcceptable_unitary` for `n ≥ 4`) are proved for `BruhatTits.unitaryGroup (σ : K →+* K) (antiDiag K n)` over any algebraically closed field of prime characteristic, and `not_isAcceptable_unitary_four_of_fixed_indep` / `not_isAcceptable_unitary_of_even_fixed_indep` further prove non-acceptability for fields of prime characteristic admitting a genuine nontrivial involution whose fixed subfield has degree `≥ 2` over `𝔽_p` (such as finite unitary groups `U(2m, 𝔽_{q^2})` with `q = p^f, f ≥ 2`, inhabited by `exists_unitary_fixed_indep_witness`, alongside `isAcceptable_unitary_identity_of_succ` for the identity Hermitian form).

4. **Implicit rank lower bounds in `cor:sl-odd` (`glsl.tex:77`) and `th:symplectic-not-acc` (`symp.tex:67`):**
   - Corollary 4.4 (`cor:sl-odd`, `glsl.tex:77`) states that `SL(2n + 1, 𝔽̄_q)` is not acceptable for all `n ∈ ℕ`, which fails at `n = 0` since `SL(1, 𝔽̄_q)` is trivial and acceptable (`isAcceptable_sl_one`). The formalization makes `1 ≤ n` explicit in `not_isAcceptable_sl_odd`.
   - Theorem 6.4 (`th:symplectic-not-acc`, `symp.tex:67`) states that `Sp(2n, 𝔽̄_q)` is not acceptable without stating `n ≥ 1`, whereas `Sp(0, 𝔽̄_q)` is trivial and acceptable. The formalization makes `1 ≤ n` explicit in `not_isAcceptable_symplecticGroup` and `not_isAcceptable_paperSymplecticGroup`.

5. **Field notation typo in Theorem 6.10 (`thm:Orth-odd-not-acc`, `symp.tex:189`):**
   - Theorem 6.10 (`thm:Orth-odd-not-acc`, `symp.tex:189`) writes `O(2m, q)` instead of `O(2m, 𝔽̄_q)` (whereas Propositions 6.8–6.9 and `conc.tex` state the result over `𝔽̄_q`). The formalization proves non-acceptability over any algebraically closed field `K` of prime characteristic `p` for `2 ≤ m` (`not_isAcceptable_evenOrthogonal`, `not_isAcceptable_evenOrthogonalMatrix`, `not_isAcceptable_orthogonalGroup_of_nondegenerate`).

## Module Map

| Module | Source section(s) | Key declarations |
| :--- | :--- | :--- |
| `Papers/arxiv_2303_01133/Defs.lean` | §1 (`Introduction.tex`), §3 (`conju.tex`) | `IsElementConjugate`, `IsGloballyConjugate`, `IsAcceptable`, `IsStronglyAcceptable`, `antiDiag`, `paperSymplecticMatrix`, `paperSymplecticGroup`, `stdEvenQuadraticForm`, `stdOddQuadraticForm`, `twistedDual`, `IsTwistedSymmetric`, `IsTwistedIrreducible`, `dualPoly`, `IsSelfReciprocal`, `IsStarIrreducible`, `IsMilnorType1`/`2`/`3`, `IsSymplecticPartition`, `IsOrthogonalPartition` |
| `Papers/arxiv_2303_01133/General.lean` | §2 (`gen.tex`) | `isAcceptable_prod_iff` (`lem:product`), `isAcceptable_centralizer_of_isOfFinOrder` (`lem:centralizer`, repaired), `isAcceptable_centralizer_of_finite` (`lem:abelian-centralizer`, repaired), `not_isAcceptable_subgroup_gl_of_sq_zero`, `exists_not_in_primeSubfield_of_isAlgClosed`, `exists_isOfFinOrder_pow_ne_one` |
| `Papers/arxiv_2303_01133/CentralizerCounterexample.lean` | §2 (`gen.tex`) | `isAcceptable_gl_charZero`, `not_isAcceptable_gl2_galoisField_two_two`, `isAcceptable_hnn_self`, `retract_mem_of_commute_t`, `exists_isAcceptable_not_isAcceptable_centralizer`, `exists_isAcceptable_not_isAcceptable_abelian_centralizer` |
| `Papers/arxiv_2303_01133/LinearGroups.lean` | §4 (`glsl.tex`) | `isAcceptable_gl_of_succ` (`lem:gl-smaller-case`), `not_isAcceptable_gl_two` (`prop:gl2-not-acc`), `isAcceptable_gl_one`, `not_isAcceptable_gl` (`thm:gl-not-acc`, repaired), `not_isAcceptable_sl_odd` (`cor:sl-odd`), `isAcceptable_sl_one`, `surjective_pow_of_isAlgClosed`, `isAcceptable_gl_of_sl_of_power_bijective`, `not_isAcceptable_sl_of_power_bijective` (`prop:sl-not-accep-power-map`), `isAcceptable_gl_of_sl_of_coprime_card`, `not_isAcceptable_sl_ge_four` (`prop:sl4q-not-acc`), `not_isAcceptable_sl` |
| `Papers/arxiv_2303_01133/ArtinSchreier.lean` | §3.2 (`conju.tex`), §5 (`uni.tex`) | `ringEquiv_eq_refl_of_involutive_charP` |
| `Papers/arxiv_2303_01133/UnitaryInduction.lean` | §5 (`uni.tex`) | `isAcceptable_unitary_identity_of_succ`, `isAcceptable_unitary_antiDiag_of_add_two`, `unitaryAntiDiagEquivIdentity` |
| `Papers/arxiv_2303_01133/UnitaryGroups.lean` | §3.2 (`conju.tex`), §5 (`uni.tex`) | `not_isAcceptable_unitary_four_of_fixed_indep`, `not_isAcceptable_unitary_four` (`prop:unit-4`), `isAcceptable_unitary_of_succ` (`lem:unitary-induction`), `not_isAcceptable_unitary` (`thm:unitary-not-acc`), `not_isAcceptable_unitary_of_even_fixed_indep` |
| `Papers/arxiv_2303_01133/SymplecticGroups.lean` | §3.3 (`conju.tex`), §6 (`symp.tex:2-72`) | `symplecticGroupMulEquivPaper`, `isAcceptable_symplecticGroup_of_succ` (`prop:smaller-symp`), `not_isAcceptable_symplecticGroup_one` (`prop:sp2-not-acc`), `slTwoMulEquivSymplecticOne`, `not_isAcceptable_sl_two` (`cor:sp2-not-acc`), `not_isAcceptable_symplecticGroup` (`th:symplectic-not-acc`), `not_isAcceptable_paperSymplecticGroup` |
| `Papers/arxiv_2303_01133/OrthogonalGroups.lean` | §3.3 (`conju.tex`), §6 (`symp.tex:73-195`) | `isAcceptable_oddOrthogonal_of_succ` (`prop:orthogonal-induction`), `not_isAcceptable_oddOrthogonal_two` (`prop:Ortho5-not-acceptable`), `not_isAcceptable_oddOrthogonal` (`thm:OddOrth-not-acceptable`), `isAcceptable_evenOrthogonal_of_succ` (`prop:induction-orthogonal`), `not_isAcceptable_evenOrthogonal_two` (`prop:orth+4-not-accp`), `not_isAcceptable_evenOrthogonal` (`thm:Orth-odd-not-acc`), `evenOrthogonalGroupEquivMatrix`, `oddOrthogonalGroupEquivMatrix`, `not_isAcceptable_evenOrthogonalMatrix`, `not_isAcceptable_oddOrthogonalMatrix` |
| `Papers/arxiv_2303_01133/OrthogonalClassification.lean` | §3.3 (`conju.tex:33-34`), §6 (`symp.tex`) | `nondegenerate_stdEvenQuadraticForm`, `nondegenerate_stdOddQuadraticForm`, `equivalent_stdEvenQuadraticForm_of_even_finrank`, `equivalent_stdOddQuadraticForm_of_odd_finrank`, `not_isAcceptable_orthogonalGroup_of_nondegenerate` |
| `Papers/arxiv_2303_01133/` | Umbrella | Re-exports all ten modules above |

## Building

```bash
lake build
```
