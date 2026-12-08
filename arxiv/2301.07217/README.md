# Integral Operator Frames on Hilbert C*-modules (`arXiv:2301.07217v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Integral Operator Frames on Hilbert C*-modules* (`arXiv:2301.07217v1`, `main.tex`), proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`).

## Formalization Notes

### Source Notes & Formalization notes (`arXiv:2301.07217v1`)

Statement and proof-step discrepancies observed while formalizing compiled `main.tex` (`arXiv:2301.07217v1`). Each entry below cites the exact compiled location, summarizes the discrepancy, gives a compiling Lean counterexample on genuine Hilbert `C*`-module carriers satisfying all standing assumptions of the paper, and states the sharp repaired formalization.

### 1. Surjectivity equivalence for general adjointable operators (Section 1, Lemma 1.5 , `main.tex` L111–118)

* **Source claim**: Lemma 1.5 (, citing Arambašić 2007) states that for any two Hilbert `C*`-modules `H, K` over `A` and any `T ∈ End_A^*(H, K)`, surjectivity of `T` is equivalent to two-sided norm bounds (`m ‖x‖ ≤ ‖T x‖ ≤ M ‖x‖`) and to two-sided `A`-inner-product bounds (`m' ⟪x, x⟫_A ≤ ⟪T x, T x⟫_A ≤ M' ⟪x, x⟫_A`).
* **Note**: Both directions fail for non-self-adjoint operators `T` (the correct condition in (i) is surjectivity of the adjoint `T^*`, which coincides with surjectivity of `T` when `H = K` and `T = T^*`).
* **Lean counterexamples**:
  * `(ii) ⇏ (i)` and `(iii) ⇏ (i)` (`Papers.arxiv_2301_07217.erratum_lemma_sb_norm_not_surjective` in `Papers/arxiv_2301_07217/Preliminaries.lean`): the canonical isometric embedding `embedFirstC2 : ℂ → EuclideanSpace ℂ (Fin 2)` (`z ↦ (z, 0)`) satisfies `‖T z‖ = ‖z‖` and `⟪T z, T z⟫_ℂ = ⟪z, z⟫_ℂ`, yet is not surjective.
  * `(i) ⇏ (ii)` and `(i) ⇏ (iii)` (`Papers.arxiv_2301_07217.erratum_lemma_sb_surjective_not_boundedBelow` in `Papers/arxiv_2301_07217/Preliminaries.lean`): the coordinate projection `projFirstC2 : EuclideanSpace ℂ (Fin 2) → ℂ` (`(z₁, z₂) ↦ z₁`) is surjective, yet vanishes on `(0, 1) ≠ 0` and admits no positive lower bound.
* **Amended statements**: `Papers.arxiv_2301_07217.repaired_lemma_sb_surjective_adjoint_tfae` (general `T`, with `Function.Surjective T.adjoint`) and `Papers.arxiv_2301_07217.repaired_lemma_sb_selfAdjoint_tfae` (`IsSelfAdjoint T`).

### 2. Upper-bound exponent in the proof of canonical dual existence (Section 2, Theorem 2.7 proof, `main.tex` L430)

* **Source claim**: Inside the proof of Theorem 2.7 (`main.tex` L430), the upper integral bound for the canonical dual family `{T_ω S_T⁻¹}` is written as `B ‖S_T⁻¹‖⁻² ⟨x, x⟩_A`.
* **Note**: The exponent should be `+2` (`B ‖S_T⁻¹‖²`) rather than `-2`, since `⟨S_T⁻¹ x, S_T⁻¹ x⟩_A ≤ ‖S_T⁻¹‖² ⟨x, x⟩_A`. Whenever `‖S_T⁻¹‖ > 1`, the bound `B ‖S_T⁻¹‖⁻²` can fail while the theorem statement itself ("every integral operator frame admits a dual integral operator frame") remains valid using `B ‖S_T⁻¹‖²`.
* **Lean counterexample**: `Papers.arxiv_2301_07217.erratum_thm_dual_upper_bound` (`Papers/arxiv_2301_07217/IntegralOperatorFrame.lean`) exhibits `A = H = ℂ`, `Ω = Bool` with counting measure, and `T_ω = (1 / 2) • 1` (`A = B = 1 / 2`, `S_T⁻¹ = 2 • 1`, `‖S_T⁻¹‖ = 2`), where `∫ ⟪T_ω S_T⁻¹ (1), T_ω S_T⁻¹ (1)⟫_ℂ dμ = 2 > 1 / 8 = (1 / 2) * 2⁻²`.
* **Formalized statement**: `Papers.arxiv_2301_07217.canonicalDualFamily_isIntegralOperatorFrameWithBounds` proves the frame property of `{T_ω S_T⁻¹}` with explicit bounds `A₀ / ‖S_T‖ ^ 2` and `B * ‖S_T⁻¹‖ ^ 2` (on nontrivial `H`), and `Papers.arxiv_2301_07217.canonicalDualFamily_isDual` establishes the dual integral operator frame property (`Papers/arxiv_2301_07217/IntegralOperatorFrame.lean`).

### 3. Missing square on `‖K‖` in scalar perturbation bound (Section 3, Theorem 3.1, `main.tex` L497–538)

* **Source claim**: Theorem 3.1 (`main.tex` L498, L535) asserts that for an integral operator frame `{T_ω}` with bounds `A, B`, a nonzero `K ∈ End_A^*(H)`, and scalars `{c_ω}`, the perturbed family `{T_ω + c_ω K}` is an integral operator frame whenever `∫_Ω |c_ω|² dμ(ω) < A / ‖K‖`.
* **Note**: In the proof (`main.tex` L505), the constant `R` is defined as `R = ∫_Ω |c_ω|² ‖K‖² dμ(ω)`. The requirement `R < A` therefore yields `∫_Ω |c_ω|² dμ(ω) < A / ‖K‖²`, rather than `A / ‖K‖`. When `‖K‖ > 1`, `A / ‖K‖² < A / ‖K‖`, allowing `R ≥ A` while `∫_Ω |c_ω|² dμ(ω) < A / ‖K‖`.
* **Lean counterexample**: `Papers.arxiv_2301_07217.erratum_thm_3_1_linear_norm_bound` (`Papers/arxiv_2301_07217/Perturbation.lean`) takes `A = H = ℂ`, `Ω = [0, 1]` with Lebesgue measure (`measureIcc01`), `T_ω = 1` (`A = B = 1`), `K = 2 • 1` (`‖K‖ = 2`), and `c_ω = -1 / 2`, giving `∫_[0,1] |c_ω|² dμ = 1 / 4 < 1 / 2 = A / ‖K‖` while `T_ω + c_ω K = 0` identically.
* **Formalized statement**: `Papers.arxiv_2301_07217.isIntegralOperatorFrame_add_scalar_mul` (`Papers/arxiv_2301_07217/Perturbation.lean`) establishes the frame property under `∫_Ω ‖c ω‖ ^ 2 ∂μ < A₀ / ‖K‖ ^ 2` (with `MemLp c 2 μ`) and proves the sharp `C*`-spectral-order bounds `(√A₀ - √R) ^ 2` and `(√B + √R) ^ 2` directly in `A`.

## Source & Attribution

* **Title**: Integral Operator Frames on Hilbert C*-modules
* **Authors**: Hatim Labrigui, Mohamed Rossafi, Abdeslam Touri, and Nadia Assila
* **Copyright**: Copyright © 2023 Hatim Labrigui, Mohamed Rossafi, Abdeslam Touri, and Nadia Assila (retained under CC BY 4.0)
* **Source**: <https://arxiv.org/abs/2301.07217> (`arXiv:2301.07217v1`, `math.FA`, 2023-01-17)
* **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) — <https://creativecommons.org/licenses/by/4.0/> (legalcode: <https://creativecommons.org/licenses/by/4.0/legalcode>)
* **Disclaimer of Warranties**: Provided without warranties (see Section 5 of CC BY 4.0 at <https://creativecommons.org/licenses/by/4.0/legalcode>).
* **Modifications / Adaptation Notice**: This Lean 4 formalization (`Papers/arxiv_2301_07217/`, `Papers/arxiv_2301_07217/*.lean`, and `README.md`) is an AI-generated adapted work translating and formalizing the mathematical definitions, examples, statements, and proofs of the source preprint in Lean 4 (including statement repairs documented in `## Formalization Notes`). No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Mathematical Conventions

* **Exact scope**: All compiled definitions, examples, lemmas, and theorems in Sections 1–3 of `main.tex` (`arXiv:2301.07217v1`) are formalized under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with amended statements for the three discrepancies recorded in `## Formalization Notes` and explicit Bochner-integrability / measurability hypotheses where integrals or adjointable `L²` operators are formed.
* **Inner-product linearity convention**: `CStarModule A H` uses right `A`-linearity `⟪x, a • y⟫_A = a * ⟪x, y⟫_A`, so discrete rank-one frame terms take the form `⟪x i, v⟫_A * ⟪v, x i⟫_A`.
* **Completed `L²` module**: `l²(Ω, H)` is modeled by `CStarModule.L2CStarModule A H μ`, the Banach completion of `Lp H 2 μ` under the `C*`-module norm `‖f‖ = √‖∫ ω, ⟪f ω, f ω⟫_A ∂μ‖`, together with the canonical embedding `CStarModule.ofLpCLM`. Synthesis `R_T^*` acts globally on `L2CStarModule A H μ` and coincides with the Bochner integral `∫ ω, (T ω).adjoint (g ω) ∂μ` on the dense Bochner-integrable adjoint domain.

## Module & Section Correspondence

| Source section (`main.tex`) | Lean module | Main contents |
|:--- |:--- |:--- |
| Section 1 (`L56–141`) | `Papers/arxiv_2301_07217/Preliminaries.lean` | Left/right/two-sided inverses, discrete frames & `K`-frames (Defs 1.1–1.3), Lemmas 1.4–1.8 (`l1`–`l4`), Theorem 1.9 (`t0`), Note 1 (Lemma 1.5, ) counterexamples and amended criteria |
| Section 2 (`L142–493`) | `Papers/arxiv_2301_07217/IntegralOperatorFrame.lean` | Integral operator Bessel/frame/tight/Parseval predicates (Def 2.1, ), `R_T`/`R_T^*`/`S_T`, Theorems 2.3, 2.4, Def 2.5, Theorem 2.7 (+ L430 exponent formalization note), Def 2.8, Theorem 2.9 |
| Section 2 Examples (`L162–237`, `L329–412`) | `Papers/arxiv_2301_07217/Examples.lean` | Diagonal `2×2` complex matrix Hilbert `C*`-module `DiagMat2`, Lebesgue measure on `[0, 1]` (`measureIcc01`), Example 2.2 frame (`1/4, 1/3`), Example 2.6 dual frame (`3, 4`) + Bochner duality identity, Theorem 2.3 & 2.9 non-vacuity witnesses |
| Section 3 (`L495–587`) | `Papers/arxiv_2301_07217/Perturbation.lean` | `IsPositivelyConfined`, Note 3 (Theorem 3.1 `A / ‖K‖` vs `A / ‖K‖²`) counterexample and amended Theorem 3.1, Theorem 3.2 in `C*`-spectral order, non-degenerate `DiagMat2` witnesses |
| Umbrella | `Papers/arxiv_2301_07217/` | Public re-export of all paper modules |
