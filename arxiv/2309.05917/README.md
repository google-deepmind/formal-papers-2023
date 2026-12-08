# Public Key Cryptosystems Based on Iterated Functions Systems (`arXiv:2309.05917`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of Jacques Peyriere, Fengxia Liu, Zhiyong Zheng, and Zixian Gong,
*Public key cryptosystems based on Iterated Functions Systems* (`arXiv:2309.05917`). All results are
proved unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`)
with zero `sorry`s and zero custom axioms.

## Source & Attribution

- **Title**: *Public key cryptosystems based on Iterated Functions Systems*
- **Author(s)**: Jacques Peyriere, Fengxia Liu, Zhiyong Zheng, Zixian Gong
- **Copyright**: Copyright © 2023 Jacques Peyriere, Fengxia Liu, Zhiyong Zheng, Zixian Gong (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.05917 (`arXiv:2309.05917v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope and Module Overview

The formalization covers all four sections of `main.tex` inside
`namespace Papers.arxiv_2309_05917`, re-exported from `Papers/arxiv_2309_05917/`:

| Module | Source section (`main.tex`) | Key Lean declarations |
| :--- | :--- | :--- |
| `Papers.arxiv_2309_05917.IFS` | Section 1 (`main.tex:41-116`): Eq. (`\ref{ifs}`), Def. (`\ref{separation}`), Problems 1–2, Algorithms 1–2 | `ifsEval`, `HasSeparation`, `not_hasSeparation_of_finite`, `algo1`, `algo1_eq_some_iff`, `algo1_ifsEval`, `algo2Fuel`, `IsNonPeriodicAt`, `algo2Fuel_ifsEval`, `algo2Fuel_ifsEval_of_suffix_ne` |
| `Papers.arxiv_2309_05917.LocalRing` | Section 2.1 (`main.tex:119-145`) & `mods p` (`main.tex:309`): $\mathrm{rem}_p$, $\mathcal{R}_p$ (`\ref{ring}`), $\widetilde{\psi}$, $\psi$ | `remP`, `remP_intCast`, `modsP`, `modsP_intCast`, `two_mul_abs_modsP_lt`, `localSubring`, `mem_localSubring_iff_coprime_den`, `psiTilde_eq_of_rat_eq`, `psi`, `psiPoly`, `psiPoly_comp`, `psi_eval`, `polyIfsEval_conj` |
| `Papers.arxiv_2309_05917.AffineCrypto` | Section 2.2 (`main.tex:147-202`): affine protocol example, Eq. (`\ref{main}`), $p = 19687$ example, variable-length scheme | `exampleAffineIFS`, `hasSeparation_exampleAffineIFS`, `examplePublicPoly_ifsEval`, `example_decrypt_correct`, `example19687_publicPoly_eq`, `example19687_orbit_card`, `example19687_no_nontrivial_joint_invariant`, `example19687_not_hasSeparation`, `exampleVarLen_decrypt_correct` |
| `Papers.arxiv_2309_05917.GeneralAffine` | Section 2.3 (`main.tex:203-222`): general affine framework and counterexamples | `generalAffine_eval_form`, `generalAffinePublicPoly_ifsEval`, `generalAffine_recoverPoint_eq`, `generalAffine_fixedLen_decrypt_correct`, `generalAffine_varLen_decrypt_correct`, `section23_nonvacuity_witness` |
| `Papers.arxiv_2309_05917.ProjectiveCrypto` | Section 3 (`main.tex:224-332`): $\mathbb{P}_d(K)$, homographies, Algorithm 3 (`\ref{algo3}`), 1D & 2D examples, projective protocol, matrix norms & eigendirections | `affineEmbed`, `mem_range_affineEmbed_iff`, `homography`, `matIfsEval`, `homography_matIfsEval`, `algo3Fuel`, `algo3Fuel_matIfsEval`, `hasSeparation_projEx1D`, `hasSeparation_projEx2D`, `projDecrypt_correct`, `matNormH_mul_le`, `matNormV_mul_le`, `projective_entry_bound_of_norm_bound`, `common_left_eigenvector_of_affine`, `common_right_eigenvector_of_1d_affine` |
| `Papers.arxiv_2309_05917.Authentication` | Section 4 (`main.tex:334-352`): two-party message authentication and integrity protocol | `abs_det_le_matNormV_pow`, `not_dvd_det_of_norm_bound`, `authChallenge`, `authMask`, `authUnmask`, `auth_bob_extracts_challenge`, `auth_unmask_mask`, `auth_full_roundtrip`, `section4_nonvacuity_witness` |

## Formalization Notes

Several minor statement discrepancies and typographical slips in `main.tex` (`arXiv:2309.05917`) were identified during formalization. Each item below is accompanied by a compiling counterexample theorem and a sharp repaired theorem under standard Lean axioms.

1. **Section 1 interval example (`main.tex:66`)**:
   The text states that $(x / 2, 1 - x / 2)$ satisfies Definition 1 on $[0, 1)$ and on $(0, 1]$. On $[0, 1)$, however, $f_1(0) = 1 \notin [0, 1)$ (so $S_1 \not\subseteq S$), and on $(0, 1]$, $f_0(1) = 1 / 2 = f_1(1)$ (so $S_0 \cap S_1 \ne \emptyset$).
   - Counterexamples: `Papers.arxiv_2309_05917.not_hasSeparation_introExample_Ico`, `Papers.arxiv_2309_05917.not_hasSeparation_introExample_Ioc`.
   - Repairs: $(x / 2, 1 - x / 2)$ satisfies Definition 1 on the open interval $(0, 1)$ (`Papers.arxiv_2309_05917.hasSeparation_introExample_Ioo`), while the orientation-preserving pair $(x / 2, (x + 1) / 2)$ satisfies Definition 1 on both $[0, 1)$ and $(0, 1]$ (`Papers.arxiv_2309_05917.hasSeparation_binaryHalf_Ico`, `Papers.arxiv_2309_05917.hasSeparation_binaryHalf_Ioc`).

2. **Index-zero omission in Algorithms 1 and 2 pseudocode (`main.tex:82,100`)**:
   The failure guard in Algorithms 1 and 2 writes $S_1 \cup S_2 \cup \dots \cup S_{\nu - 1}$ rather than $S_0 \cup S_1 \cup \dots \cup S_{\nu - 1}$ (matching the prose $\bigcup f_j(S)$ on `main.tex:75`), which rejects every valid point in $S_0$.
   - Counterexample: `Papers.arxiv_2309_05917.literal_algo_guard_omits_zero`.
   - Repairs: `Papers.arxiv_2309_05917.algo1_eq_some_iff` and `Papers.arxiv_2309_05917.algo2Fuel_ifsEval` use the full union over `Fin ν`.

3. **Algorithm 2 fixed-point termination and Section 2.2 variable-length collision (`main.tex:93-108,199-201`)**:
   - In Problem 2 / Algorithm 2, if a nonempty word $u$ satisfies $\Phi_{f, u}(x) = x$, the loop `while z ≠ x` terminates immediately and returns the empty word rather than $u$ (`Papers.arxiv_2309_05917.algo2Fuel_fails_of_periodic`). The exact necessary and sufficient condition for Algorithm 2 to recover every word $w$ from $(x, \Phi_{f, w}(x))$ is `IsNonPeriodicAt f x` (implied by $x \notin \bigcup_j S_j$, proved in `Papers.arxiv_2309_05917.isNonPeriodicAt_of_not_mem_sub`).
   - In the Section 2.2 variable-length scheme (`main.tex:199-201`), $f_0(\alpha) = \alpha$ is a fixed point, so trailing `0` bits in $w'$ do not change $\Phi_{f, w'}(\alpha)$. For $n = 5$ ($\lceil \log_2 5 \rceil = 3$), the distinct messages `w₁ = [1, 0]` (appending `010`) and `w₂ = [1]` (appending `001`) produce the exact same rational point $\Phi_{f, w'_1}(\alpha) = \Phi_{f, w'_2}(\alpha)$ and hence identical cryptograms under all keys (`Papers.arxiv_2309_05917.exampleVarLen_collision_at_alpha`). Additionally, when $n = 2^k$ (e.g. $n = 4$), $\lceil \log_2 n \rceil$ bits cannot encode $|w| = n$ (`Papers.arxiv_2309_05917.exampleVarLen_bitwidth_counterexample`).
   - Repair: using $\lceil \log_2(n + 1) \rceil$ length bits together with a terminating sentinel bit `1` and prime $p > 3^{n + \lceil \log_2(n + 1) \rceil + 1}\beta$ guarantees that no nonempty suffix fixes $\alpha$ and yields full round-trip decryption via Algorithm 2 (`Papers.arxiv_2309_05917.exampleVarLen_decrypt_correct`).

4. **Section 2.2 intermediate decryption identity (`main.tex:184`)**:
   The intermediate prose equality writes $3^n \Phi_{f, w}(\alpha) = \alpha + \mathrm{rem}_p(3^n u(c) - 3^n \varphi(\alpha))$ (omitting the factor $3^n$ multiplying $\alpha$), whereas the displayed final equation on `main.tex:185` is exact.
   - Counterexample to the literal line-184 intermediate equality: `Papers.arxiv_2309_05917.example_line184_intermediate_counterexample`.
   - Proved exact recovery and decryption: `Papers.arxiv_2309_05917.example_recoverPoint_eq` and `Papers.arxiv_2309_05917.example_decrypt_correct`.

5. **Section 2.3 general affine framework (`main.tex:206,208,215`)**:
   - On `main.tex:206`, $\Phi_{f, w}(\alpha) = \alpha + k / \varpi^n$ with $k \in \mathbb{Z}$ requires $\alpha \in \mathbb{Z}$ (or clearing the denominator of $\alpha$ as well); for $\alpha = 1 / 5$, $\beta = 1$, $f_0(x) = x / 2 + 1 / 2$, $f_1(x) = x / 4 + 1 / 4$, the coefficient denominator lcm is $\varpi = 4$ yet $4(\Phi_{f, [0]}(1 / 5) - 1 / 5) = 8 / 5 \notin \mathbb{Z}$ (`Papers.arxiv_2309_05917.generalAffine_nonInt_alpha_counterexample`).
   - On `main.tex:208`, $v(x) = (x - a) / b$ swaps $a$ and $b$; the inverse of $u(x) = a x + b$ is $u^{-1}(x) = (x - b) / a$ (`Papers.arxiv_2309_05917.generalAffine_swapped_v_counterexample`).
   - On `main.tex:215`, multiplying $u(c) - \alpha$ by $\varpi^n$ instead of $\varpi^N$ (where $N = n + L$ bounds the length of the length-tagged word $w'$) fails whenever $|w'| > n$ (`Papers.arxiv_2309_05917.generalAffine_exponent_counterexample`).
   - Repairs: `Papers.arxiv_2309_05917.generalAffine_eval_form`, `Papers.arxiv_2309_05917.generalAffine_recoverPoint_eq`, `Papers.arxiv_2309_05917.generalAffine_fixedLen_decrypt_correct`, and `Papers.arxiv_2309_05917.generalAffine_varLen_decrypt_correct` (with joint non-vacuity witness `Papers.arxiv_2309_05917.section23_nonvacuity_witness`).
