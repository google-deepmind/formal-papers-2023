# Formalization of arXiv:2301.11782v3 — *A note on Bohr's theorem for Beurling integer systems*

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

None. See `## Formalization Notes`.

## Source & Attribution

- **Title**: *A note on Bohr's theorem for Beurling integer systems*
- **Author(s)**: Frederik Broucke, Athanasios Kouroupis, Karl-Mikael Perfekt
- **Copyright**: Copyright © 2023 Frederik Broucke, Athanasios Kouroupis, Karl-Mikael Perfekt (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2301.11782 (`arXiv:2301.11782v3`); DOI: https://doi.org/10.1007/s00208-023-02756-x; Math. Ann. (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview & Scope

- **Source TeX**: `D12.tex` (`arXiv:2301.11782v3`)
- **Package modules**: `Papers/arxiv_2301_11782/` (`Papers.arxiv_2301_11782`)
- **Reusable `PaperLib` modules**:
  - `PaperLib.NumberTheory.Beurling.Defs`
  - `PaperLib.NumberTheory.Beurling.Bohr`
  - `PaperLib.NumberTheory.Beurling.Primes`
  - `PaperLib.NumberTheory.Beurling.Zeta`
  - `PaperLib.NumberTheory.Beurling.Hardy`
- **Verification**: Complete, `sorry`-free formalization under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with no extra axioms or megatheorems.

## Highlights & Architectural Design

1. **Reusable Beurling & Bohr Theory (`PaperLib.NumberTheory.Beurling.*`)**:
   - Generalized Dirichlet series, convergence/uniform/absolute abscissae, Abel summation, Bohr/Landau/Bayart gap hierarchy, and separating witnesses (`Defs.lean`).
   - Gaussian-smoothed Perron inversion via rectangle Cauchy contour shifting, proving both Bohr--Titchmarsh zero-order convergence and Bohr's uniform convergence theorem (`Bohr.lean`).
   - Set- and sequence-based Beurling prime systems, unique prime factorization `(P →₀ ℕ) ≃* ℕ_P`, counting functions $\pi_P$ and $N_P$, sub-semigroup polynomial gap inheritance, and Beurling irrationality measure $\mu_P(x)$ (`Primes.lean`).
   - Beurling zeta function $\zeta_P(s)$, Euler product, Möbius series $1 / \zeta_P(s)$, finite-prime deletion identities, and Riemann zeta specialization (`Zeta.lean`).
   - Beurling Dirichlet polynomials, Besicovitch $L^2$/$L^4$ means, Hilbert--Hardy space $\mathcal{H}_P^2$, signed multiplicative Cauchy--Schwarz, outer elements, character twists, and the canonical conjecture predicates `Beurling.HelsonPropertyFor` / `Beurling.HelsonConjecture` (`Hardy.lean`).
2. **Adjoining Beurling Primes & Metric Irrationality Measure (`FiniteAdjoin.lean`)**:
   - Proved the Bohr--`HasPolyGap` equivalence, Borel--Cantelli single-prime adjoining (`Lemma 2.1`, generalizing $C \in \mathbb{R}$), inductive finite-tuple adjoining to the rational primes (`Theorem 1.1`), coordinatewise finite perturbation, and the metric bound $\mu_q(x) \le 2\sigma_c(\zeta_q)$ almost everywhere (`Proposition 3.1`).
3. **Prime Sequence Perturbation (`Perturbation.lean`)**:
   - Proved `Theorem 1.2`: any Beurling prime sequence $q$ with $\sigma_c(\zeta_q) < \infty$ can be perturbed within $q_n^{-A}$ to a Beurling prime sequence satisfying Bohr's condition, via uniform finite Euler bounds, inductive Diophantine selection without constant decay, and order-rank pigeonhole re-sorting.
4. **Random Beurling Primes, Continuation, Perron Density & Disproof of Helson's Conjecture (`LiNodes.lean`–`MainTheorem.lean`, `HardyCounterexample.lean`)**:
   - Constructed the modified logarithmic integral $\mathrm{li}(x) = \int_1^x (1 - u^{-1})/\log u\,du$, unit-mass nodes $x_k = \mathrm{li}^{-1}(k)$, and Kolmogorov product measure `Measure.infinitePi liNodeMeasure` (`LiNodes.lean`).
   - Proved Borel--Cantelli pairwise separation $|\nu - \mu| \ge (\nu\mu)^{-A}$ after finite pruning (`RandomGap.lean`), Hoeffding concentration (`RandomExpSumConcentration.lean`) and $(x,t)$-interpolation (`RandomExpSum.lean`) for the prime exponential sum, zero-free analytic continuation $\zeta_q(s) = s e^{Z(s)}/(s-1)$ with $\|Z(\sigma+it)\| \ll_{\sigma_0} \sqrt{\log(|t|+2)}$ (`ZetaContinuation.lean`), and Gaussian CDF Perron inversion for $N_q(x) = a x + O_\varepsilon(x^{1/2+\varepsilon})$ (`PerronDensity.lean`).
   - Combined `Theorem 1.3` (`MainTheorem.lean`) with the outer shifted-Möbius series $f(s) = 1 / \zeta_q(s + 1/2 + \varepsilon)$ ($0 < \varepsilon < 1/2$) and convergence of $1 / \zeta_q$ on $\{\mathrm{Re}(s) > 1/2\}$ (`HardyCounterexample.lean`, `MainTheorem.lean`) to obtain an unconditional refutation `Papers.arxiv_2301_11782.not_helsonConjecture : ¬ Beurling.HelsonConjecture` under standard Lean axioms.

## Source-to-Lean Correspondence

| Paper Item (`arXiv:2301.11782v3`) | Primary Lean Module(s) | Key Declarations |
|:--- |:--- |:--- |
| Sec. 1 (`\eqref{BC}`–`\eqref{NC}`), Bohr's Theorem | `Beurling/Defs.lean`, `Beurling/Bohr.lean` | `Beurling.SatisfiesBohrCondition`, `Beurling.SatisfiesBohrCondition.hasBohrProperty` |
| Sec. 1 (`\eqref{BCalt}`) | `FiniteAdjoin.lean` | `Papers.arxiv_2301_11782.satisfiesBohrCondition_zetaFreqSeq_iff_exists_hasPolyGap` |
| Sec. 2 Lemma 2.1 | `FiniteAdjoin.lean` | `Papers.arxiv_2301_11782.ae_adjoin_hasPolyGap_of_isPrimeSet`, `Papers.arxiv_2301_11782.ae_adjoin_hasPolyGap` |
| Sec. 1 & 2 Theorem 1.1 | `FiniteAdjoin.lean` | `Papers.arxiv_2301_11782.ae_ordinaryPrimeSet_union_satisfiesBohrCondition`, `Papers.arxiv_2301_11782.exists_fin_isPrimeSet_satisfiesBohrCondition` |
| Sec. 1 & 2 Theorem 1.2 | `Perturbation.lean` | `Papers.arxiv_2301_11782.exists_isPrimeSeq_satisfiesBohrCondition_of_strictMono`, `Papers.arxiv_2301_11782.exists_isPrimeSeq_satisfiesBohrCondition_le_rpow_neg` |
| Sec. 1 & 2 Theorem 1.3 | `LiNodes.lean`, `RandomGap.lean`, `RandomExpSumConcentration.lean`, `RandomExpSum.lean`, `ZetaContinuation.lean`, `PerronDensity.lean`, `MainTheorem.lean` | `Papers.arxiv_2301_11782.ae_exists_pruned_primeSeq_bohr_rh_lh`, `Papers.arxiv_2301_11782.exists_isPrimeSeq_bohr_rh_lh_of_pairwise_gap`, `Papers.arxiv_2301_11782.exists_isPrimeSeq_bohr_rh_lh` |
| Sec. 3 Proposition 3.1 | `Beurling/Primes.lean`, `FiniteAdjoin.lean` | `Beurling.irrationalityMeasure`, `Papers.arxiv_2301_11782.ae_irrationalityMeasure_le_two_mul_zetaAbscissa` |
| Sec. 1 & 3 Helson's Conjecture, `\eqref{eq:fdef}`, Unnumbered Prop. | `Beurling/Hardy.lean`, `HardyCounterexample.lean`, `MainTheorem.lean` | `Beurling.HelsonConjecture`, `Papers.arxiv_2301_11782.genDirichletConverges_moebius_of_zeroOrder`, `Papers.arxiv_2301_11782.isOuter_and_genDirichletSum_shiftedMoebiusCoeff_eq_zero_of_expZ`, `Papers.arxiv_2301_11782.exists_isPrimeSeq_bohr_rh_lh_recipZeta_and_outer_family`, `Papers.arxiv_2301_11782.not_helsonConjecture` |
