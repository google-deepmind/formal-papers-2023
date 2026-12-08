# Memory-Sample Lower Bounds for Learning with Classical-Quantum Hybrid Memory (`arXiv:2303.00209`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Qipeng Liu, Ran Raz, and Wei Zhan, *Memory-Sample Lower Bounds for Learning with Classical-Quantum Hybrid Memory* (`arXiv:2303.00209`), proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) in `namespace Papers.arxiv_2303_00209`.

All compiled results across `intro.tex`, `main.tex`, `appendix_missing_proof.tex`, and `appendix_linear_quantum.tex` are formalized with zero `sorry`s, including concrete non-degenerate joint-hypothesis non-vacuity witnesses (`thm_main_nonvacuous`, `thm_C_nonvacuous`) and compiling counterexamples + repairs for two intermediate compiled statements (Lemma B.1 / `lem:variant-FG` and Lemma 5.3 / `lemma:ipbound`; see `## Formalization Notes`).

## Source & Attribution

- **Title**: *Memory-Sample Lower Bounds for Learning with Classical-Quantum Hybrid Memory*
- **Author(s)**: Qipeng Liu, Ran Raz, Wei Zhan
- **Copyright**: Copyright © 2023 Qipeng Liu, Ran Raz, Wei Zhan (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.00209 (`arXiv:2303.00209v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Overview

| Module | Contents |
| :--- | :--- |
| `Papers/arxiv_2303_00209/Defs.lean` | Extractors (`IsL2Extractor`), classical–quantum systems (`IsCQSystem`), channels (`HybridChannel`), branching programs (`HybridBranchingProgram`), Claims 3.2–3.3 |
| `Papers/arxiv_2303_00209/FidelityAndTruncation.lean` | Squared fidelity, Lemma B.1 (`lem_variant_FG`) + counterexample, Proposition 4.2, truncation witnesses, Lemmas 4.1 & 4.3, Corollary 4.4 |
| `Papers/arxiv_2303_00209/AntiConcentration.lean` | Unitarily invariant complex sphere measure and Hermitian quadratic-form anti-concentration (Lemma 3.1) |
| `Papers/arxiv_2303_00209/Whitening.lean` | Appendix A parameter bounds (`paramR`, `paramK`, `paramL`, `eq_qr`, `eq_lr`, `eq_m`), whitening & double-counting |
| `Papers/arxiv_2303_00209/TruncatedProgram.lean` | Truncated branching program (`truncTau*`), Lemmas 4.7, 4.9, 4.11, 4.12, 4.14 and Corollaries 4.8, 4.10, 4.13 |
| `Papers/arxiv_2303_00209/TargetSystem.lean` | Evolution identity, Lemma 5.1 (`lemma_tau_l2_bound`), target system `σ`, bad events (`IsBadEvent`) |
| `Papers/arxiv_2303_00209/Badness.lean` | Bad-event probability bound (Lemma 5.2, `lemma_badness`) |
| `Papers/arxiv_2303_00209/SupportProj.lean` | Support projections and Loewner propagation across the `G_∞` truncation step |
| `Papers/arxiv_2303_00209/BadnessLevels.lean` | Classical badness register `τ^{(t)}_{XVWB}` and Lemma 5.4 (`lemma_badnessweight`) |
| `Papers/arxiv_2303_00209/LoewnerBadness.lean` | Repaired operator-level Loewner badness decomposition (`loewnerBadness_invariants`) |
| `Papers/arxiv_2303_00209/MainTheorem.lean` | Lemma 4.5 (`lemma_main`), Corollary 4.6 (`cor_g_2`), Theorem 2 (`thm_main_explicit`, `thm_main`), Theorem 1 (`thm_main_informal`) |
| `Papers/arxiv_2303_00209/Witnesses.lean` | Walsh–Hadamard parity extractor, `thm_main_nonvacuous`, and disproof `lemma_ipbound_counterexample` |
| `Papers/arxiv_2303_00209/QuantumInfo.lean` | Weyl monotonicity, Mirsky `L₁` bound, binary entropy bound, Fannes–Audenaert, quantum Pinsker |
| `Papers/arxiv_2303_00209/QuantumExtractors.lean` | `X`-strong quantum extractors, `quantumDependency`, Eq. `eq:tauv`, Lemmas C.1 & C.2 |
| `Papers/arxiv_2303_00209/LinearQuantumBound.lean` | Lemma C.3, `PureQuantumBranchingProgram`, Theorem 3 (`thm_C`), parity quantum extractor, `thm_C_nonvacuous` |
| `Papers/arxiv_2303_00209/` | Umbrella module re-exporting all submodules |

## Claim-by-Claim Results

| Source label (`arXiv:2303.00209`) | Lean declaration (`Papers.arxiv_2303_00209.*`) | Notes |
| :--- | :--- | :--- |
| Theorem 1 (`thm:main_informal`, `intro.tex:42-50`) | `thm_main_informal` | Explicit constants `K₀ = 29, L₀ = 660, R₀ = 56, C = 20` |
| Lemma 3.1 (`lemma:anticc`, `main.tex:262-265`) | `lemma_anticc`, `lemma_anticc_explicit` | Explicit constant `c = 4`; adds non-degeneracy hypotheses `σ ≠ 0` and `[Nonempty ι]` (see Formalization Notes) |
| Claim 3.2 (`claim:lotp`, `main.tex:314-317`) | `claim_lotp` | Law of total probability for CQ systems |
| Claim 3.3 (`claim:chan`, `main.tex:336-339`) | `claim_chan` | Channel preservation of CQ structure |
| Theorem 2 (`thm:main`, `main.tex:384-388`) | `thm_main`, `thm_main_explicit` | Non-vacuity proved by `thm_main_nonvacuous` |
| Lemma 4.1 (`lemma:id_dist`, `main.tex:412-415`) | `lemma_id_dist` | Truncated conditional distribution identity |
| Proposition 4.2 (`prop:distance_weight`, `main.tex:437-440`) | `prop_distance_weight` | Generalized gentle-projection bound |
| Lemma 4.3 (`lemma:traced`, `main.tex:441-444`) | `lemma_traced` | Per-block truncation trace-distance bound |
| Corollary 4.4 (`cor:traced`, `main.tex:458-461`) | `cor_traced` | Full CQ truncation trace-distance bound |
| Lemma 4.5 (`lemma:main`, `main.tex:498-500`) | `lemma_main` | Via repaired `loewnerBadness_invariants` |
| Corollary 4.6 (`cor:g_2`, `main.tex:507-509`) | `cor_g_2` | `G_2` truncation trace-distance bound |
| Lemma 4.7 (`lemma:cinfty`, `main.tex:517-520`) | `lemma_cinfty` | Heavy-coordinate probability tail |
| Corollary 4.8 (`cor:g_inf1`, `main.tex:531-535`) | `cor_g_inf1` | `τ^{(t,∘)}` Loewner and trace bounds |
| Lemma 4.9 (`main.tex:555-557`) | `lemma_g_inf_weight` | Weight bound for `G_∞`-violating states |
| Corollary 4.10 (`cor:g_inf2`, `main.tex:584-586`) | `cor_g_inf2` | `G_∞` truncation trace-distance bound |
| Lemma 4.11 (`lemma:2norm`, `main.tex:597-600`) | `lemma_2norm` | `L_2` norm bound after `G_∞` truncation |
| Lemma 4.12 (`lemma:g_a`, `main.tex:610-613`) | `lemma_g_a`, `lemma_g_a_sharp` | Whitening double-counting for `G_a` |
| Corollary 4.13 (`cor:g_a`, `main.tex:632-634`) | `cor_g_a` | Average `G_a` truncation error |
| Lemma 4.14 (`lemma:evol`, `main.tex:652-654`) | `lemma_evol` | Evolution contracts trace distance |
| Lemma 5.1 (`main.tex:709-711`) | `lemma_tau_l2_bound` | `L_2` bound `≤ 4 · 2^ℓ · 2^{-n/2}` on `τ^{(t)}` |
| Lemma 5.2 (`lemma:badness`, `main.tex:752-755`) | `lemma_badness` | Bad-sample probability `≤ 2^{-k}` |
| Lemma 5.3 (`lemma:ipbound`, `main.tex:868-871`) | `lemma_ipbound_counterexample`, `loewnerBadness_invariants` | See Formalization Notes (repaired) |
| Lemma 5.4 (`lemma:badnessweight`, `main.tex:929-932`) | `lemma_badnessweight` | Binomial tail on badness register |
| Appendix A (`eq:qr`, `eq:lr`, `eq:m`, `appendix_missing_proof.tex:1-26`) | `eq_qr_strong`, `eq_qr`, `eq_lr`, `eq_m` | Concrete thresholds `15 ≤ k', 660 ≤ ℓ', 28 ≤ r'` |
| Lemma B.1 (`lem:variant-FG`, `appendix_missing_proof.tex:31-36`) | `variant_FG_unsquared_counterexample`, `lem_variant_FG` | See Formalization Notes (repaired) |
| Theorem 3 (`thm:C`, `appendix_linear_quantum.tex:24-27`) | `thm_C` | Non-vacuity proved by `thm_C_nonvacuous` |
| Definition & Eq. `eq:tauv` (`appendix_linear_quantum.tex:30-39`) | `quantumDependency`, `eq_tauv` | Factor-2 optimality of `ρ_V` |
| Lemma C.1 (`lemma:C1`, `appendix_linear_quantum.tex:45-47`) | `lemma_C1`, `lemma_C1_general` | Quantum Pinsker and Fannes–Audenaert |
| Lemma C.2 (`appendix_linear_quantum.tex:74-77`) | `lemma_C2` | Exact constant `2 (n + q) · 2^{-r/2}` |
| Lemma C.3 (`appendix_linear_quantum.tex:95-98`) | `lemma_C3` | Dependency bound `≤ 4 √(n + q) · 2^{-r/4}` |

## Formalization Notes

During formalization of `arXiv:2303.00209`, two intermediate statements in the compiled source required minor statement-level repairs (both leaving all main results — Lemma 4.5, Theorem 2, Theorem 1, and Theorem 3 — completely intact), along with two minor clarifications documented below:

1. **Generalized Fuchs–van de Graaf (Lemma B.1, `lem:variant-FG`, `appendix_missing_proof.tex:31-36`, `arXiv:2303.00209`)**:
   The statement writes the left-hand side with unsquared fidelity `F(ρ, σ)` instead of squared fidelity `F(ρ, σ)²`, whereas the proof on `appendix_missing_proof.tex:44-47` establishes the squared-fidelity inequality `(1/4) ‖ρ - σ‖_Tr² ≤ ((Tr[ρ] + Tr[σ])/2)² - F(ρ, σ)²` (and hence `≤ Tr[ρ]² - F(ρ, σ)²` for `Tr[ρ] ≥ Tr[σ]`). For `1 × 1` positive semidefinite matrices `ρ = (1/2)` and `σ = (1/4)`, the literal unsquared inequality fails (`9/64 - √(1/8) < 0` against `(1/4) ‖ρ - σ‖_Tr² = 1/64 > 0`), as certified unconditionally by `Papers.arxiv_2303_00209.variant_FG_unsquared_counterexample`. The repaired squared-fidelity inequality is proved as `Papers.arxiv_2303_00209.lem_variant_FG` and implies Proposition 4.2 (`prop_distance_weight`) exactly as stated.

2. **Scalar badness inner-product bound (Lemma 5.3, `lemma:ipbound`, `main.tex:868-871`, `arXiv:2303.00209`)**:
   In `main.tex:844-865`, the classical badness register `B` is updated by multiplying the `w`-block by the scalar probability `P^{τ^{(t)}}_{B|w}(β)` (`badnessDistW`) rather than tracking the operator-valued contribution per badness level. At stage `t = 1`, when a hybrid channel maps a rare good sample `(a*, +1)` and all other samples `(a, b)` into orthogonal quantum basis states `|v₀, w₀⟩` and `|v₁, w₀⟩` within the same classical state `w₀`, the classical badness distribution `P^{τ^{(1)}}_{B|w₀}` is dominated by the `|v₁, w₀⟩` mass while `P^{τ^{(1)}}_{X|v₀, w₀}` is conditioned purely on `|v₀, w₀⟩`. Under all standing hypotheses of Theorem 2 (`thm:main`) and `2^ℓ · 2^{-n/2} ≤ ‖P‖₂ ≤ 4 · 2^ℓ · 2^{-n/2}` on the parity learning extractor `M = walshHadamard 2000` (`q = 1, m = 1, T = 1`), the literal inequality of `lemma:ipbound` fails strictly (`LHS = 2 · 2^{-n} > RHS`), as certified unconditionally under standard Lean axioms by `Papers.arxiv_2303_00209.lemma_ipbound_counterexample`.
   The underlying argument repairs cleanly by replacing the scalarized badness weights with an operator-valued Loewner decomposition `loewnerBadness` satisfying the three inductive invariants in `Papers.arxiv_2303_00209.loewnerBadness_invariants` (`σ^{(t)}_{V|w} ≤ 2^{-n} ∑_β 2^β R^{(t)}_{w,β}`, `∑_w Tr[R^{(t)}_{w,β}] ≤ (1 + 2^{-r})^t · 2^{-k β} C(t, β)`, and `τ^{(t)}_{V|w} ≤ ∑_β R^{(t)}_{w,β} ≤ (1 - 2^{-r})^{-3t} τ^{(t)}_{V|w}`), from which Lemma 4.5 (`lemma_main`), Corollary 4.6 (`cor_g_2`), Theorem 2 (`thm_main`), and Theorem 1 (`thm_main_informal`) follow exactly as stated.

3. **Constant alignment in Lemma C.2 (`appendix_linear_quantum.tex:74-93`, `arXiv:2303.00209`)**:
   The statement of Lemma C.2 (`appendix_linear_quantum.tex:76`) asserts `I^ρ(X; M(A, X), V) ≤ 2 (n + q) · 2^{-r/2}`, while the proof on line 91 passes through Lemma C.1 (incurring an extra factor of `2` from `eq:tauv`) to arrive at `5 (n + q) · 2^{-r/2}`. Applying sharp Fannes–Audenaert directly to `‖ρ_{BXV} - ρ_B ⊗ ρ_{XV}‖_Tr ≤ 2 · 2^{-r}` avoids that extra factor of `2` and establishes the sharper stated constant `2 (n + q) · 2^{-r/2}` unconditionally in `Papers.arxiv_2303_00209.lemma_C2`.

4. **Non-degeneracy hypotheses in anti-concentration (Lemma 3.1, `lemma:anticc`, `main.tex:262-265`, `arXiv:2303.00209`)**:
   `Papers.arxiv_2303_00209.lemma_anticc` and `Papers.arxiv_2303_00209.lemma_anticc_explicit` add the mathematically necessary non-degeneracy hypotheses `[Nonempty ι]` (so that the Hilbert space dimension `d = |ι|` is positive and the complex unit sphere is nonempty) and `σ ≠ 0` (since for `σ = 0`, `|v† σ v| = 0 ≤ ε ‖σ‖_2 / d` holds with probability `1` for every `ε > 0`, violating `c √ε + e^{-d}` for small `ε`).
