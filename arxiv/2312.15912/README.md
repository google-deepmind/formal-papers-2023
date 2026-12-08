# Cryptoanalysis McEliece-type cryptosystem based on correction of errors and erasures

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Kirill Yackushenoks and Fedor Ivanov, *"Cryptoanalysis McEliece-type
cryptosystem based on correction of errors and erasures"* (`arXiv:2312.15912`). Every theorem and
concrete witness is proved unconditionally under standard Lean axioms (`propext`,
`Classical.choice`, `Quot.sound`) on canonical `Mathlib` and `TauCeti` linear-coding carriers.

## Source & Attribution

- **Title**: *Cryptoanalysis McEliece-type cryptosystem based on correction of errors and erasures*
- **Author(s)**: Kirill Yackushenoks, Fedor Ivanov
- **Copyright**: Copyright © 2023 Kirill Yackushenoks, Fedor Ivanov (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.15912 (`arXiv:2312.15912v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope & Module Structure

All declarations live inside `namespace Papers.arxiv_2312_15912`, exported via
`Papers/arxiv_2312_15912/`, and build on `TauCeti.LinearCode`, `Matrix.generatedBy`,
`Matrix.checkedBy`, `TauCeti.LinearCode.IsParityCheckMatrix`, `Set.hammingMinDist`,
`TauCeti.puncture`, `hammingNorm`, `hammingDist`, `PEquiv.toMatrix`, and `Matrix.diagonal`.
The formalization covers all compiled mathematical definitions, proofs, equations, Algorithm 1,
and remedial constructions in `main.tex` (Sections 2–4). Sections
5–6 (`Implementation` and `Conclusion`) describe a Python trial implementation and narrative
summary with no additional mathematical theorems.

| Module | Paper section (`main.tex`) | Summary |
| :--- | :--- | :--- |
| `Papers/arxiv_2312_15912/Defs.lean` | Section 2 (`main.tex:74-133`) | `erasureDiag`, `KTKSystem`, `pubGen`, `pubErr`, `encrypt`, `pubParityCheck`, `attackParityCheck`, `attackCode`, `syndrome`, rank & Hamming-weight lemmas |
| `Papers/arxiv_2312_15912/Decryption.lean` | Section 2 (`main.tex:88-133`) | Unmasking `y M⁻¹`, punctured minimum distance `≥ d - r(D)`, decryption correctness & encryption injectivity, parity-check identity `H_pubᵀ = M⁻¹ Hᵀ`, syndrome reduction `y H_pubᵀ = e H_*ᵀ` |
| `Papers/arxiv_2312_15912/SyndromeAttack.lean` | Section 3, Attack 1 (`main.tex:190-213`) | Repaired injectivity of `W D P₁ + P₂`, refutation of literal `W D P₁` claims (`main.tex:195-198`), `d(C') ≥ 2 t + a`, unique syndrome decoding for `wt(e) ≤ t` when `a ≥ 1` |
| `Papers/arxiv_2312_15912/PermutationAttack.lean` | Section 3, Attack 2 (`main.tex:214-320`) | `E_pub = E₁ + E₂` for `M = P`, `≤ |F|^{r(D)}` (`2^{r(D)}`) subcode bound, collision & kernel (`e W D = 0`) identities, Algorithm 1 (`alg:cap`) soundness & recovery of `P* = P₂ P`, `2 n · 2^r = 2^{r + 1 + log₂ n}`, `rank(A₁) = r(D)`, quasi-systematic reduction `e A₀ = s₂`, erasure-error separation, MMT probability ratio & 84% repetition bound |
| `Papers/arxiv_2312_15912/RemedialAndWitnesses.lean` | Section 4 (`main.tex:322-333`) | Extended code `G = [G₀ ‖ G₁]` (`r(D) = v`, rate `k / (n + v) < k / n`, `d(C') ≥ d(C₀)` decoupling `t` from `v`), modified `E_pub' = (W U G + W D P₁ + P₂) P` closing Attack 2 while preserving decryption and Attack 1, and concrete `[8, 4, 4]` & `[10, 4]` binary witnesses |
| `Papers/arxiv_2312_15912/` | Root umbrella | Re-exports all five modules |

## Statement-by-Statement Correspondence

### Section 2: Cryptosystem, Decryption, and Syndrome Setup (`main.tex:74-133`)

- **Key parameters & public matrices** (`main.tex:75-87`, `main.tex:102`):
  `KTKSystem`, `KTKSystem.pubGen`, `KTKSystem.pubErr`, `KTKSystem.encrypt`, `rank_erasureDiag`.
- **Decryption algebra & erasure-punctured decoding** (`main.tex:88-107`):
  `KTKSystem.unmask_encrypt`, `KTKSystem.unmask_encrypt_sub_codeword`,
  `KTKSystem.recover_error_of_unmask_sub`, `KTKSystem.encrypt_sub_error`,
  `KTKSystem.hammingMinDist_puncture_ge`, `KTKSystem.restrict_retainedCoords_injective_on_code`,
  `KTKSystem.hammingDist_unmask_retainedCoords_le`,
  `KTKSystem.unique_codeword_of_retainedCoords_dist_le`, `KTKSystem.exists_punctured_decoder`,
  `KTKSystem.decrypt_of_punctured_decoder`, `KTKSystem.encrypt_injective_of_weight_le`.
- **Parity-check and syndrome reduction** (`main.tex:109-127`):
  `KTKSystem.pubGen_mul_pubParityCheck_transpose`,
  `KTKSystem.isParityCheckMatrix_pubParityCheck`,
  `KTKSystem.pubErr_mul_pubParityCheck_transpose`, `KTKSystem.syndrome_encrypt_eq`.

### Section 3: Attack 1 — Minimum Distance of `C'` and Unique Syndrome Decoding (`main.tex:190-213`)

- **Nonsingularity consequences** (`main.tex:194-198`, repaired; see Formalization Notes):
  `KTKSystem.errorErasureMat_vecMul_injective`, `KTKSystem.errorErasureMat_vecMul_ne_zero`,
  and refutations `KTKSystem.exists_ne_zero_vecMul_WDP₁_eq_zero`,
  `KTKSystem.exists_ne_vecMul_WDP₁_eq`, `witnessKTKSystem_refutes_literal_WDP₁_claim`.
- **Minimum distance lower bound** (`main.tex:199-212`):
  `KTKSystem.hammingNorm_ge_of_mem_attackCode`, `KTKSystem.attackCode_nontrivial`,
  `KTKSystem.le_attackCode_minDist` (`d' ≥ 2 t + a` when `r(D) + 2 t + a = d`).
- **Unique syndrome decoding** (`main.tex:70`, `main.tex:212`):
  `KTKSystem.unique_syndrome_solution_of_weight_le`,
  `KTKSystem.existsUnique_syndrome_solution_of_encrypt` (for `a ≥ 1` and `wt(e) ≤ t`).

### Section 3: Attack 2 — Permutation Mask `M = P`, Algorithm 1, and Quasi-Systematic Reduction (`main.tex:214-320`)

- **Decomposition and subcode cardinality** (`main.tex:214-225`, `main.tex:262-266`):
  `KTKSystem.pubErr₂_eq_permStar`, `KTKSystem.pubErr_eq_pubErr₁_add_pubErr₂`,
  `KTKSystem.pubErr₁_eq_pubErr_sub_pubErr₂`, `KTKSystem.codewordSummandSubcode_le_pubCode`,
  `KTKSystem.finrank_codewordSummandSubcode_le`, `KTKSystem.card_codewordSummandSubcode_le`,
  `KTKSystem.card_codewordSummandSubcode_le_two_pow`, `KTKSystem.card_pubErr₁_generatedBy_le`,
  `KTKSystem.sub_vecMul_pubErr_of_same_codeword`,
  `KTKSystem.add_vecMul_pubErr_of_same_codeword_charTwo`.
- **Kernel vectors `e W D = 0` and weight rejection** (`main.tex:226-231`):
  `KTKSystem.vecMul_pubErr_of_vecMul_WD_eq_zero`, `KTKSystem.finrank_ker_WD`,
  `KTKSystem.card_ker_WD`, `KTKSystem.hammingNorm_vecMul_pubErr_ge_of_codeword_ne_zero`.
- **Algorithm 1 (`alg:cap`) to restore `P*`** (`main.tex:234-261`):
  `alg1Init`, `alg1UpdateCoord`, `alg1Step`, `alg1Run`, `KTKSystem.alg1Run_sound`,
  `KTKSystem.alg1Run_recovers_perm`, `alg1_while_iterations_identity`.
- **Matrices `A₁`, `A₂`, exact rank `rank(A₁) = r(D)`, and quasi-systematic reduction**
  (`main.tex:268-319`):
  `KTKSystem.attackMat₁_eq`, `KTKSystem.attackMat₂_eq`, `KTKSystem.attackMat₁_add_attackMat₂`,
  `KTKSystem.syndrome_encrypt_split_eq`, `KTKSystem.rank_attackMat₁_eq`,
  `KTKSystem.exists_quasiSystematic_reduction`, `KTKSystem.quasiSystematic_syndrome_iff`,
  `KTKSystem.quasiSystematic_unique_of_weight_le`,
  `KTKSystem.quasiSystematic_erasure_error_separation`.
- **MMT probability ratio & repetition bound** (`main.tex:313-318`):
  `mmtSuccessProb`, `mmtSuccessProb_ratio`, `repeated_trial_prob_ge_84pct`.

### Section 4: Remedial Ideas and Concrete Witnesses (`main.tex:322-333`)

- **Extended code `G = [G₀ ‖ G₁]` with `r(D) = v`** (`main.tex:322-327`):
  `extendedGen`, `extendedCode`, `extendedGen_linearIndependent`, `finrank_extendedCode`,
  `extended_rate_lt`, `extended_erasureRank_eq`, `extended_attackCode_weight_ge`,
  `extended_encrypt_injective`.
- **Modified error matrix `E_pub' = (W U G + W D P₁ + P₂) P`** (`main.tex:328-332`, `main.tex:347`):
  `KTKSystem.remedialPubErr`, `KTKSystem.remedialEncrypt`, `KTKSystem.remedial_unmask_encrypt`,
  `KTKSystem.remedial_decrypt_of_punctured_decoder`, `KTKSystem.remedial_syndrome_eq`,
  `KTKSystem.remedial_vecMul_of_vecMul_WD_eq_zero`, `KTKSystem.remedial_blocks_alg1_filter`,
  `KTKSystem.remedial_codewordSummand_eq_pubCode`.
- **Concrete non-degenerate witnesses**:
  `witnessKTKSystem`, `witnessKTKSystem_joint_nonvacuity` (`[8, 4, 4]` extended binary Hamming code
  with `r(D) = 1`, `t = 1`, `a = 1`, `d = 4`, self-dual `H = G`, nontrivial `W`, `π₁`, `π₂`, `π`,
  `U`), `witnessKTKSystem_refutes_literal_WDP₁_claim`, and `witnessRemedialIdea1_nonvacuity`
  (`[10, 4]` extended code with `v = 2`, `t = 1`, `2 t + v = 4 = d₀`).

## Formalization Notes

1. **Intermediate injectivity claim at `main.tex:195-198` (`arXiv:2312.15912`)**:
   Immediately after recalling that `W D P₁ + P₂` is nonsingular (`main.tex:194`), the source
   prints two numbered consequences for `W D P₁` alone:
   (1) *"if `e₁ ≠ e₂` then `e₁ W D P₁ ≠ e₂ W D P₁`"* (`main.tex:196`) and
   (2) *"if `e ≠ 0` then `e W D P₁ ≠ 0`"* (`main.tex:197`).
   Under all standing hypotheses of Section 2 (`r(D) < d(C) ≤ n`, `W` invertible, `P₁` permutation,
   `W D P₁ + P₂` invertible), `W D P₁` has rank `r(D) < n` and is therefore always singular; in
   fact Section 3 (`main.tex:227`) itself later relies on nonzero vectors satisfying `e W D = 0`.
   - **Compiling refutations (standard Lean axioms):**
     `Papers.arxiv_2312_15912.KTKSystem.exists_ne_zero_vecMul_WDP₁_eq_zero` and
     `Papers.arxiv_2312_15912.KTKSystem.exists_ne_vecMul_WDP₁_eq` prove that both literal
     statements fail on every valid `KTKSystem`; `witnessKTKSystem_refutes_literal_WDP₁_claim`
     exhibits the explicit nonzero vector `e = Pi.single 3 1` on the `[8, 4, 4]` extended binary
     Hamming instance `witnessKTKSystem` (whose standing hypotheses are witnessed jointly by
     `witnessKTKSystem_joint_nonvacuity`).
   - **Sharp repair and downstream preservation:**
     Nonsingularity of `W D P₁ + P₂` instead gives
     `e₁ ≠ e₂ → e₁ (W D P₁ + P₂) ≠ e₂ (W D P₁ + P₂)` and `e ≠ 0 → e (W D P₁ + P₂) ≠ 0`
     (`KTKSystem.errorErasureMat_vecMul_injective` and `KTKSystem.errorErasureMat_vecMul_ne_zero`),
     which is exactly what `main.tex:203` uses to establish `d(C') ≥ 2 t + a` and unique syndrome
     decoding (`KTKSystem.le_attackCode_minDist`,
     `KTKSystem.existsUnique_syndrome_solution_of_encrypt`).
2. **Typographical and convention clarifications in compiled equations**:
   - At `main.tex:96,100`, the source writes `(m + W D U) G` where dimensional conformity (`m` is
     `1 × k`, `W D U` is `n × k`) requires `(m + e W D U) G`, formalized in
     `KTKSystem.unmask_encrypt`.
   - At `main.tex:248` inside Algorithm 1 (`for j ← 1 to n`), the source writes `if e[i] = 1` with
     an unbound index `i`; `alg1Step` uses the loop index `j` (`e j ≠ 0`, generalizing `e[j] = 1`
     from `ZMod 2` to any field `F`). In addition, `KTKSystem.alg1Run_recovers_perm` states the
     exact condition under which Algorithm 1 recovers `P*` (kernel samples `e W D = 0` of weight
     `t`), while `KTKSystem.hammingNorm_vecMul_pubErr_ge_of_codeword_ne_zero` proves that the
     weight filter `wt(b) = t` automatically rejects every vector with `e W D U G ≠ 0`.
   - At `main.tex:270` and `main.tex:290`, the missing factor `e` on the right-hand side of
     `y H_pubᵀ = e (W D P₁ + P₂) Hᵀ` and the missing transpose in `y H_pub = s` are aligned with
     `main.tex:120` and `main.tex:280`.
   - At `main.tex:325`, the extended code `G = [G₀ ‖ G₁]` has rate `R = k / (n + v)`, which is
     strictly smaller than `k / n` (`extended_rate_lt`).
   - All results are proved over an arbitrary field `F` and finite index types `ι`, `κ`, `ρ`, with
     explicit `ZMod 2` specializations where the source states binary counts (`2^{r(D)}`).
   - The uncompiled `\begin{comment}...\end{comment}` block (`main.tex:136-188`) is excluded per
     compiled-TeX scope; the matrix block structure illustrated by the external figures referenced
     at `main.tex:297,306` is formalized directly from the compiled equations at
     `main.tex:280-318`.
