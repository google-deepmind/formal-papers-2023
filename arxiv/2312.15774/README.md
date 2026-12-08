# Formalization of `arxiv-2312.15774`

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

This document records mathematical discrepancies identified in the compiled LaTeX source
`main.tex` (`arXiv:2312.15774v2`) of Yueqi Sheng and Qiang Wu,
*Central limit theorem of overlap for the mean field Ghatak–Sherrington model*
(DOI `10.1063/5.0213436`). Every discrepancy below is repairable, accompanied by a formal
counterexample on the canonical Ghatak–Sherrington spin-glass carriers proved under standard Lean
axioms in `ErrataBasis.lean` or `ErrataMoments.lean`, and repaired cleanly across all downstream
results.

1. **Proposition 1.1 (`main.tex:170-171`, `arXiv:2312.15774v2`) — spin-radius
   exponent `S^2` vs `S^4` in the distinct-overlap bound**:
   - *Source text*: States $\nu((R_{1,2} - q)^2) \le \frac{16 S^2}{N}$ for distinct replicas
     (whereas the self-overlap bound on the next line already reads
     $\nu((R_{1,1} - p)^2) \le \frac{16 S^4}{N}$).
   - *Discrepancy*: Since spins lie in $\{-S, \dots, S\}$, overlaps scale as $S^2$ and squared
     overlaps scale as $S^4$, so the $S^2$ factor in the $R_{1,2}$ bound fails for large $S$
     (matching the $16 S^4 / N$ scaling in [AC21, Proposition 2]).
   - *Formal counterexample*: `Papers.arxiv_2312_15774.counterexample_prop_ac21_S_sq`
     (`ErrataBasis.lean`) exhibits $S = 5, N = 2, D = 10, h = 0$ where every neighborhood
     $(0, \tilde{\beta})$ contains $\beta > 0$ with
     $\nu((R_{0,1} - q)^2) > 16 \cdot 5^2 / 2$ for every $q \in \mathbb{R}$.
   - *Repair*: Formalized as `Papers.arxiv_2312_15774.prop_ac21` (`Concentration.lean`) with
     bound $16 S^4 / N$ for both $R_{1,2}$ and $R_{1,1}$.

2. **Definition 1.2 (`main.tex:187-190`, `arXiv:2312.15774v2`) — diagonal vs
   off-diagonal swap of `p` and `q`**:
   - *Source text*: Defines $Q_{k,l} := p$ if $k \neq l$ and $Q_{k,l} := q$ if $k = l$, inverting
     the convention of Proposition 1.1 (`main.tex:170`) and the rest of the paper (where $p$ is the
     self-overlap limit $R_{k,k} \to p$ and $q$ is the distinct-replica overlap limit
     $R_{k,l} \to q$).
   - *Formal counterexample*: `Papers.arxiv_2312_15774.counterexample_def_q_swapped`
     (`ErrataBasis.lean`) shows at $S = 1, D = 0, h = 0$ and every $\beta \in (0, \tilde{\beta}(1))$
     that $q = 0 < 2/3 < p$ and $\nu(R_{0,0} - Q^{\mathrm{lit}}_{0,0}) \ge 2/3$ for all $N \ge 1$,
     so $N^{1/2} \nu(R_{0,0} - Q^{\mathrm{lit}}_{0,0})$ diverges rather than being $O(N^{-1/2})$.
   - *Repair*: `Papers.arxiv_2312_15774.targetOverlap` (`FixedPoint.lean`) sets
     $Q_{k,l} = p$ when $k = l$ and $Q_{k,l} = q$ when $k \neq l$.

3. **Definition 2.1 (`main.tex:313-318`, `arXiv:2312.15774v2`) — scalar
   `b = ⟨σ_1⟩`, `b̃ = ⟨σ_1^2⟩` vs site-wise `b_i`, `b̃_i`**:
   - *Source text*: Writes a single site-1 quenched mean $b := \langle \sigma_1 \rangle$ and
     $\tilde{b} := \langle \sigma_1^2 \rangle$ inside the site sums defining $T_{k,l}, T_k, S_l, T, S$.
   - *Discrepancy*: For a fixed quenched disorder realization $g$, the quenched expectations
     $\langle \sigma_i \rangle_g$ and $\langle \sigma_i^2 \rangle_g$ depend on site $i$, so using
     site $1$'s mean across all sites breaks quenched centering (whereas later computations, e.g.,
     `main.tex:913`, use site-wise $b_i, \tilde{b}_i$).
   - *Formal counterexample*: `Papers.arxiv_2312_15774.counterexample_def_basis_scalar_site`
     (`ErrataBasis.lean`) constructs at $S = 1, N = 3, D = 0, h = 0$ and every
     $\beta \in (0, \tilde{\beta}(1))$ a disorder array $g$ with
     $\langle S_1^{\mathrm{lit}} \rangle_g \neq 0$.
   - *Repair*: `Papers.arxiv_2312_15774.basisTkl`, `basisTk`, `basisSl`, `basisTGen`,
     `basisSGen` (`Basis.lean`) use site-wise `quenchedSiteMean` and `quenchedSiteSqMean`.

4. **Lemma 2.2 (`main.tex:330-334`, `arXiv:2312.15774v2`) — converse
   direction at `h = 0`**:
   - *Source text*: Asserts an "if and only if" characterization of uncorrelated basis pairs
     ($\operatorname{Cov}(X, Y) = 0$ iff $\{X, Y\}$ is not $\{S_k, T_k\}$ or $\{S, T\}$).
   - *Discrepancy*: At zero external field $h = 0$, quenched spin-flip symmetry forces
     $\langle \sigma_i \rangle_g = 0$ for all $g$, making $T_k \equiv 0$ and $T \equiv -q$
     constant, so $\operatorname{Cov}(S_k, T_k) = 0$ and $\operatorname{Cov}(S, T) = 0$ even
     though $\{S_k, T_k\}$ and $\{S, T\}$ are correlated-type pairs.
   - *Formal counterexample*: `Papers.arxiv_2312_15774.counterexample_lem_independence_converse`
     (`ErrataBasis.lean`) proves vanishing covariance of $(S_0, T_0)$ and $(S, T)$ at
     $S = 1, N = 2, n = 2, D = 0, h = 0$ for every $\beta \in (0, \tilde{\beta}(1))$.
   - *Repair*: The sound forward implication (zero quenched/annealed covariance for every pair
     outside $\{S_k, T_k\}$ and $\{S, T\}$) is proved in
     `Papers.arxiv_2312_15774.lem_independence_quenched` and `lem_independence_cov` (`Basis.lean`).

5. **Eq. (3.4) (`main.tex:580-589`, `arXiv:2312.15774v2`) — set-brace
   parity and `+ R_{n, f}` sign**:
   - *Source text*: Writes the replica-pair sign as $(-1)^{|\{a, b\} \cap [n]|}$ (using set braces,
     which collapses diagonal pairs $a = b \le n$ to cardinality $1$, giving $-1$ instead of $+1$)
     and adds $+R_{n,f}$ instead of subtracting $-R_{n,f}$ in the second display (`main.tex:585`).
   - *Formal counterexample*: `Papers.arxiv_2312_15774.counterexample_derivative_two_set_sign`
     (`ErrataBasis.lean`) shows at $S = 1, N = 2, n = 1, D = 0, h = 0$ and every
     $\beta \in (0, \tilde{\beta}(1))$ that `literalSetSign 1 0 0 = -1 ≠ replicaSign 1 0 0` and
     that $\frac{d}{dt} \nu_t(\epsilon_{0,0})$ differs from the literal RHS at some $t \in (0, 1)$.
   - *Repair*: `Papers.arxiv_2312_15774.replicaSign` and `derivative_two_gen` / `derivative_two`
     (`CavityDeriv.lean`, `Concentration.lean`) use the multiset parity sign
     `(-1)^{1_{a < n} + 1_{b < n}}` (positive on diagonal pairs $a = b$) and the correct minus sign
     on the remainder term.

6. **Corollary 3.8 (`main.tex:661`, `arXiv:2312.15774v2`) — missing
   `k`-dependent growth factor in `(C' / N)^k`**:
   - *Source text*: States $\nu((R^-_{1,2} - q)^{2k}) \le (C' / N)^k$ with a single constant $C'$
     independent of $k$.
   - *Discrepancy*: For any fixed $\beta \in [0, \tilde{\beta})$, the $2k$-th centered overlap
     moment grows like $(2k - 1)!! / N^k = \Theta((k / N)^k)$, so no $k$-independent $C' > 0$
     exists uniformly over all $k \ge 1$ and $N \ge 1$.
   - *Formal counterexample*: `Papers.arxiv_2312_15774.counterexample_cor_moment_bound_no_k`
     (`ErrataMoments.lean`) proves at $S = 1, \beta = 0, D = 0, h = 0$ that no $C' > 0$ satisfies
     the uniform bound across all $k, N \ge 1$.
   - *Repair*: `Papers.arxiv_2312_15774.cor_moment_bound` (`Concentration.lean`) gives the sharp
     $k$-dependent bound $(C' \cdot k / N)^k$ (yielding the exact `O_N(2k)` scaling used throughout
     Sections 3–4).

7. **Theorem 4.18 (`main.tex:1959`, `arXiv:2312.15774v2`) — omitted `1/2`
   factor in the `β^2 E K_4 B_1^2` term of `C_0`**:
   - *Source text*: In the closed formula for $C_0$, writes
     $(M_2 I_5 / 2 + \beta^2 E K_4) B_1^2$, omitting the factor $1/2$ on $\beta^2 E K_4 B_1^2$
     produced by eliminating $B_0^2$ from the coupled system in Lemma 4.15.
   - *Formal counterexample*: `Papers.arxiv_2312_15774.counterexample_covC0_missing_half`
     (`ErrataMoments.lean`) exhibits at $S = 1, N = 1, D = 0, h = 1$ an inverse temperature
     $\beta \in (0, \beta'(1))$ where the literal formula disagrees with both the true limiting
     covariance `scaledCovC0` and the coupled-recursion consistency value
     $(\alpha_1 + \alpha_0 \beta_2) / (1 - \alpha_0 \beta_0)$.
   - *Repair*: `Papers.arxiv_2312_15774.covC0` / `scaledCovC0` (`Constants.lean`) include the
     exact $1/2$ factor on both terms, satisfying `st_consistency` (`Constants.lean`) and
     `thm_var_ST` (`MomentsST.lean`).

8. **Theorem 1.3 (`main.tex:221`), Lemma 4.1 (`main.tex:1292`), and Theorem 4.12
   (`main.tex:1765-1766`, `arXiv:2312.15774v2`) — `C_0^2` vs unsquared signed covariance `C_0`**:
   - *Source text*: Writes $C_0^2$ in the covariance entries of Theorem 1.3, Lemma 4.1, and
     Theorem 4.12, whereas Theorem 4.18 (`main.tex:1959`) defines
     $\nu(ST) = C_0 + O_N(3)$ without a square (matching the fact that a covariance can be negative
     or strictly in $(0, 1)$, so $C_0^2 \neq C_0$).
   - *Formal counterexample*: `Papers.arxiv_2312_15774.counterexample_covC0_sq_mismatch`
     (`ErrataMoments.lean`) exhibits at $S = 1, D = 0, h = 1$ an inverse temperature
     $\beta \in (0, \beta'(1))$ with $0 < C_0 < 1$, so $C_0^2 \neq C_0$ (and
     $(C_0 / N)^2 \neq C_0 / N$ for every $N \ge 1$).
   - *Repair*: `Papers.arxiv_2312_15774.sigma0Matrix`, `basisCovMatrix`, and `overlapCovMatrix`
     (`CovMatrices.lean`), together with `thm_ST_moments` (`MomentsST.lean`), `lem_general_formal`,
     `lem_general`, `thm_main`, and `thm_main_clt` (`MainTheorem.lean`), use the unsquared signed
     covariance `covC0`.

9. **Lemma 2.2 (`main.tex:371-389`, `arXiv:2312.15774v2`) — inverse-temperature threshold
   quantifier typo**:
   - *Source text*: States "There exist $\beta' \in (0, \beta]$ ... s.t. for $0 \le \beta' \le \beta$",
     which swaps the threshold parameter $\beta'$ and the inverse temperature $\beta$ (making the
     threshold depend on $\beta$).
   - *Repair*: `Papers.arxiv_2312_15774.lem_general` and `lem_general_exists` (`MainTheorem.lean`)
     state the intended uniform high-temperature regime $0 \le \beta < \beta'(S) \le \tilde{\beta}(S)$.

10. **Lemma 4.10, Lemma 4.11, Lemma 5.3, and Lemma 5.4 (`main.tex:1660-1695`, Appendix A.2,
    `arXiv:2312.15774v2`) — LHS operator `ν` vs `ν'_0` (and omitted `β^2 / 2` in Appendix A.2)**:
    - *Source text*: Writes $\nu(\epsilon(1) \prod U_v)$ on the left-hand side of the cavity
      derivative displays (and omits an outer $\beta^2 / 2$ factor in the intermediate Appendix A.2
      proofs of Lemmas 5.3 and 5.4).
    - *Repair*: `Papers.arxiv_2312_15774.lem_derivative_Tk` and `lem_derivative_Sk`
      (`PeelOffTkSkDeriv.lean`) formalize the intended cavity derivative
      $\nu'_0(\epsilon(1) \prod U^-_v)$ on the left-hand side with the exact $\beta^2 / 2$ factor.

11. **Lemma 5.5 and Lemma 5.6 (Appendix A.3, `arXiv:2312.15774v2`) — `(S_a, S)` vs `(S_a, T)` and
    `T_b Y_b X` vs `T_b X Y_b` display typos**:
    - *Source text*: In the intersection decompositions of Appendix A.3, writes $(S_a, S)$ in place
      of $(S_a, T)$ in both lemmas and $T_b Y_b X$ in place of $T_b X Y_b$ in Lemma 5.5.
    - *Repair*: `Papers.arxiv_2312_15774.lem_T_terms_intersections` and
      `lem_S_term_intersections` (`IntersectionST.lean`) formalize the exact intersection
      trichotomy and dichotomy using $(S_a, T)$ and $T_b X Y_b$.

## Source & Attribution

- **Title**: *Central limit theorem of overlap for the mean field Ghatak–Sherrington model*
- **Author(s)**: Yueqi Sheng, Qiang Wu
- **Copyright**: Copyright © 2024 Yueqi Sheng, Qiang Wu (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.15774 (`arXiv:2312.15774v2`); DOI: https://doi.org/10.1063/5.0213436; *Journal of Mathematical Physics*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

This directory contains a formalization of the quantitative joint central limit theorem for the
overlap and self-overlap array of the mean-field Ghatak–Sherrington spin-glass model in the
high-temperature regime $0 \le \beta < \beta'(S)$, proved in Yueqi Sheng and Qiang Wu
(`arXiv:2312.15774v2`).

- **Axioms**: Every declaration in `Papers.arxiv_2312_15774` is proved unconditionally under
  standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom axioms.
- **Namespace**: All declarations live inside `namespace Papers.arxiv_2312_15774` and are exported
  by `Papers/arxiv_2312_15774/`.
- **Source Repairs**: Minor repairable discrepancies in `arXiv:2312.15774v2` (such as the
  $S^4$ exponent in Proposition 1.1, the $p/q$ swap in Definition 1.2, site-wise quenched means in
  Definition 2.1, the missing $1/2$ factor in `C_0` in Theorem 4.18, and the unsquared signed
  covariance `C_0` in Theorem 1.3) are formally counterexampled in `ErrataBasis.lean` and
  `ErrataMoments.lean` and repaired across all downstream results; see `## Formalization Notes` for full details.
- **Main Results (`MainTheorem.lean`)**:
  - `lem_general_formal` (Lemma 4.1): $O_N(H + 1)$ Gaussian moment matching for
    all mixed monomials of the Talagrand basis $\{T_{k,l}, T_k, S_k, T, S\}$.
  - `lem_general` and `lem_general_exists` (Lemma 2.2): convergence in distribution
    (`TendstoInDistribution`) of the $\sqrt{N}$-rescaled Talagrand basis vector under
    `jointGibbsMeasure` to `multivariateGaussian 0 (basisCovMatrix S n β D h)`.
  - `thm_main_betaPrime` and `thm_main` (Theorem 1.3): quantitative $O(N^{-1/2})$ joint
    Gaussian moment convergence for all mixed moments of the rescaled centered (self-)overlap array
    $\{\sqrt{N}(R_{k,l} - Q_{k,l})\}_{1 \le k \le l \le n}$.
  - `thm_main_clt`: distributional convergence (`TendstoInDistribution`) of the $\sqrt{N}$-rescaled
    centered (self-)overlap array under `annealedMeasure` to
    `multivariateGaussian 0 (overlapCovMatrix S n β D h)`.
  - `nonvacuity_thm_main`: explicit spin-$1$, $2$-replica high-temperature witness establishing
    joint satisfiability of the standing hypotheses and strict positivity of the limiting overlap
    variance `varA2`.

## Module Map

| Module | Contents |
| --- | --- |
| `Spin.lean` | Finite spin alphabet `Spin S = {-S, …, S}`, ordered replica pairs `ReplicaPairs n`, support/intersection cardinalities |
| `Recursion.lean` | Asymptotic order predicate `isOrderNO`, univariate/bivariate Gaussian moments, coupled moment-matching recursion (Lemma 4.4) |
| `Defs.lean` | Configurations `Config N S`, Gaussian disorder `disorderMeasure`, Hamiltonian, Gibbs measures (`replicaGibbsMeasure`, `annealedMeasure`, `jointGibbsMeasure`), expectations `quenchedExpect`/`nu`/`nuDisorderReplica`, symmetries, `BasisIdx n` |
| `Overlaps.lean` | Overlaps `overlap`, last-spin variables `lastSpin`/`lastSpinProd`, cavity overlaps `overlapMinus`, bounds and site symmetries |
| `Basis.lean` | Site-wise quenched moments, Talagrand basis `{T_{k,l}, T_k, S_k, T, S}` (Definition 2.1), overlap decompositions, quenched/annealed orthogonality (Lemma 2.2) |
| `Rewrite.lean` | Replica-decoupling overlap rewrite (Claim 3.1) |
| `InterpolationBase.lean` | Smart-path cavity interpolation `hamiltonianT`, `quenchedExpectT`, `nuT`, endpoint decoupling |
| `SingleSpin.lean` | High-temperature thresholds `betaTilde`/`betaPrime`, decoupled single-spin expectations `singleSpinQuenched`/`nu0Single` |
| `FixedPoint.lean` | Replica-symmetric fixed-point map `rsMap`, existence/uniqueness (`fixedPointP`, `fixedPointQ`), repaired `targetOverlap` (Definition 1.2) |
| `SingleSpinConstants.lean` | Single-spin cavity constants `A..H`, `I_1..I_5`, `K_1..K_4`, `M_1..M_3`, `M`, identities (Claim 4.14), positivity and Cauchy–Schwarz (`GD - E² ≥ 0`) |
| `Constants.lean` | Limiting variances/covariances `varA2..covC0`, algebraic relations (Claim 3.14, Claim 4.17), `sigma1Matrix` PSD, coupled-system consistency |
| `CavityFirstDeriv.lean` | Gaussian integration-by-parts first derivative of `nuT` (Lemma 3.4) |
| `CavityDeriv.lean` | Repaired signed cavity derivative (Eq. (3.4)), exponential decay (Lemma 3.7), first/second Taylor error bounds |
| `Concentration.lean` | Repaired overlap concentration (Proposition 1.1), higher-moment bounds (Lemma 3.3, Corollary 3.8) |
| `CavityApprox.lean` | First- and second-order cavity approximations (Proposition 3.6) for mixed overlap products |
| `BasisCavity.lean` | Cavity approximation and vanishing `nu0` identities for Talagrand basis factor products |
| `LastSpinCavity.lean` | Last-spin replacement (Lemma 3.9, Corollary 3.10) and general cavity expansion (Section 4) |
| `SecondMoments.lean` | Second-moment computations for `T_{1,2}`, `T_1`, `S_1`, and `S_1 T_1` (Lemma 3.13, Theorem 3.15, Lemma 3.16, Lemma 3.17, Lemma 3.19, Lemma 3.20, Lemma 3.21) |
| `PeelOffTkl.lean` | First-order derivative structure and peel-off induction for `T_{k,l}` (Lemma 4.3, Theorem 4.2) |
| `PeelOffTkSkSymm.lean` | Symmetry-constant reductions for `(T_1, S_1)` (Lemma 5.2) |
| `PeelOffTkSkIntersections.lean` | Replica-intersection decompositions for `T_k` and `S_k` cavity derivatives |
| `PeelOffTkSkDeriv.lean` | First-order cavity derivative formulas for `T_k` and `S_k` (Lemma 4.10, Lemma 4.11) |
| `PeelOffTkSk.lean` | Coupled `(T_k, S_k)` recursions and peel-off induction (Lemma 4.7, Theorem 4.6) |
| `IntersectionSTBase.lean` | Disorder-only `(T, S)` moment definitions `nuST` and base intersection helpers |
| `IntersectionST.lean` | Replica-intersection formulas for `T` and `S` terms (Lemma 5.5, Lemma 5.6) |
| `DerivSTBase.lean` | Base cavity derivative reductions for `(T, S)` monomials |
| `DerivSTSums.lean` | Aggregated intersection sums for `(T, S)` cavity derivatives |
| `DerivST.lean` | First-order derivative formulas for `T` and `S` (Lemma 4.19, Lemma 4.20) |
| `GaussianCLT.lean` | Multivariate Gaussian method of moments (`TendstoInDistribution` via Cramér–Wold and characteristic functions) |
| `CovMatrices.lean` | `sigma0Matrix`, `basisCovMatrix`, `overlapCovMatrix`, block Gaussian moment factorization, linear pushforward `basisToOverlapCLM` |
| `MomentsST.lean` | Coupled `(T, S)` recursions (Lemma 4.15), asymptotic variances/covariance (Theorem 4.18), `posSemidef_sigma0Matrix`, Gaussian moment matching (Theorem 4.12) |
| `MainTheorem.lean` | Assembly of `lem_general_formal`, `lem_general`, `thm_main`, `thm_main_clt`, and `nonvacuity_thm_main` |
| `ErrataBasis.lean` | Formal counterexamples for Proposition 1.1, Definition 1.2, Definition 2.1, Lemma 2.2, and Eq. (3.4) |
| `ErrataMoments.lean` | Formal counterexamples for Corollary 3.8, Theorem 4.18, and Theorem 1.3 (`C_0^2`) |
