# Some Results of Topological Genericity (`arXiv:2309.15042v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Source & Attribution

- **Title**: *Some results of topological genericity*
- **Author(s)**: C. Pandis
- **Copyright**: Copyright © 2023 C. Pandis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2309.15042 (`arXiv:2309.15042v2`); DOI: https://doi.org/10.1007/s00025-024-02200-9; *Results in Mathematics*
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Mathematical Scope

This directory formalizes `arXiv:2309.15042v2` in Lean 4 inside `namespace Papers.arxiv_2309_15042` (exported via `Papers/arxiv_2309_15042/`). Every compiled definition, preliminary proposition, theorem, proof argument, and mathematical remark of the paper is proved under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with zero custom megatheorems and zero unproved external hypotheses:

1. **Function-space foundations (`PaperLib`)**:
   - Countable bounded-sum F-metrics, cofinal seminorm towers, completeness, and topological vector space structure (`PaperLib.Topology.Baire.CountableFMetric`), together with the general Siskaki and Nestoridis–Thirios $G_\delta$-density dichotomies (`PaperLib.Topology.Baire.SiskakiUnbounded`).
   - Unrestricted closed-disc and symmetric Borel–Carathéodory bounds and locally uniform convergence from real parts (`PaperLib.Analysis.Complex.BorelCaratheodory`).
   - Sub-unit and general analytic Hardy F-spaces $H^p(\mathbb{D})$ ($0 < p < \infty$), Riesz square-root factorization, radial dilation density, polynomial density, and $H^\infty(\mathbb{D})$ polynomial non-density (`PaperLib.Analysis.Complex.DiskSpace.SubOne`, `PaperLib.Analysis.Complex.DiskSpace.SubOneDensity`).
   - Localized arc Hardy F-spaces $H^p_{[A, B]}$ ($0 < p \le \infty$, $A < B$), completeness, Jensen inclusions, and full-arc topological equivalence when $B - A \ge 2\pi$ (`PaperLib.Analysis.Complex.DiskSpace.LocalizedHardy`, `PaperLib.Analysis.Complex.DiskSpace.LocalizedHardyMap`).
   - Harmonic Hardy F-spaces $h^p(\mathbb{D})$ ($0 < p < \infty$), normalized harmonic conjugation (`u.conj 0 = 0`), and locally uniform continuity of harmonic conjugation via both Borel–Carathéodory and the concentric $h^2$ Parseval identity (`PaperLib.Analysis.Complex.DiskSpace.HarmonicHardy`, `PaperLib.Analysis.Complex.DiskSpace.HarmonicConjugate`).
   - Projective intersection F-spaces $\bigcap_{p < a} H^p(\mathbb{D})$, $\bigcap_{p < a} H^p_{[A, B]}$, and $\bigcap_{p < a} h^p(\mathbb{D})$ ($0 < a \le \infty$), cofinal sequence independence, and polynomial density (`PaperLib.Analysis.Complex.DiskSpace.IntersectionHardy`, `PaperLib.Analysis.Complex.DiskSpace.LocalizedIntersection`, `PaperLib.Analysis.Complex.DiskSpace.HarmonicIntersection`), alongside the complex disc algebra $A(\mathbb{D})$ (`PaperLib.Analysis.Complex.DiskAlgebra`).

2. **Paper modules (`Papers/arxiv_2309_15042/`)**:
   - `SmirnovWitness.lean`: constructs Smirnov's witness $f(z) = (1 - z)^{-1}(-\log(1 - z))$ in $H^p(\mathbb{D})$ for all $0 < p < 1$ with unbounded harmonic-number Taylor coefficients, and proves boundedness of Taylor coefficients for the normalized primitive $F(f)$ of any $f \in H^{1/2}(\mathbb{D})$.
   - `HardyUnboundedTaylor.lean`: formalizes Section 2 Proposition 2.1 (`dense_span_monomial_diskHardyBelow`, `denseRange_polynomialToDiskHardyBelow`), the closed-disc Borel–Carathéodory bound (`sSup_norm_closedBall_le_borelCaratheodory_analytic`), and the Nestoridis–Thirios and Siskaki unboundedness dichotomies (`nestoridis_thirios_unbounded_dichotomy`, `siskaki_variation_unbounded_dichotomy`), followed by Section 3 $G_\delta$-density of unbounded Taylor coefficients for $f$ and $f^{(n)}$ (and their countable Baire intersection) in $\bigcap_{p < 1} H^p(\mathbb{D})$ (`isGδ_and_dense_hardyBelowUnboundedTaylorSet`, `isGδ_and_dense_hardyBelowDerivUnboundedTaylorSet`, `dense_iInter_hardyBelowDerivUnboundedTaylorSet`), $H^p(\mathbb{D})$ ($0 < p < 1$), $H^p_{[A, B]}$ ($0 < p < 1$, $A < B$), and $\bigcap_{p < 1} H^p_{[A, B]}$, together with boundedness of primitive Taylor coefficients on $\bigcap_{p < 1} H^p(\mathbb{D})$ (`bddAbove_taylorCoeff_hardyBelowPrimitiveFun`).
   - `DiskAlgebraNonL1.lean`: constructs an explicit Rudin–Shapiro series in $A(\mathbb{D})$ with non-$\ell^1$ Taylor coefficients (`rudinShapiroWitness`) and proves $G_\delta$-density in $A(\mathbb{D})$ of $\mathcal{E} = \{f \in A(\mathbb{D}) : \beta(f) \notin \ell^1\}$ (`isGδ_and_dense_diskAlgebraNonL1Set`), $\mathcal{R}_n = \{f \in A(\mathbb{D}) : \beta(f^{(n)}) \notin \ell^1\}$ for all $n \in \mathbb{N}$ (`isGδ_and_dense_diskAlgebraDerivNonL1Set`), and $\bigcap_{n \in \mathbb{N}} \mathcal{R}_n$ (`dense_iInter_diskAlgebraDerivNonL1Set`).
   - `DurenWitness.lean`: constructs Duren's lacunary rational series $\sum_{n=1}^\infty \varepsilon_n z^{2^n}/(1 - z^{2^{n+1}})$, proves membership of its real part in $\bigcap_{p < 1} h^p(\mathbb{D})$ for every bounded sequence $|\varepsilon_n| \le 1$, and uses a blockwise Paley–Zygmund Rademacher sign construction to exhibit a $\pm 1$ sequence (`durenWitnessSeq`) whose normalized harmonic conjugate lies outside $h^q(\mathbb{D})$ for every $q > 0$.
   - `HarmonicConjugateGenericity.lean`: formalizes the loci $\Lambda_q$ (`conjNotInHarmonicHardy`) and $\mathcal{L}$ (`conjNotInAnyHarmonicHardy`), proves locally uniform continuity of harmonic conjugation via both Borel–Carathéodory (`tendstoLocallyUniformlyOn_harmonicConjugate_claim`) and concentric $h^2$ isometry (`tendstoLocallyUniformlyOn_harmonicConjugate_claim_via_h2`), proves $G_\delta$-density of $\Lambda_q$ via both Siskaki's $M = 2^q$ bound (`isGδ_and_dense_conjNotInHarmonicHardy`) and elementary $M = 1$ subadditivity (`isGδ_and_dense_conjNotInHarmonicHardy_of_subadd`), deduces $G_\delta$-density of $\mathcal{L} = \bigcap_{n \ge 2} \Lambda_{1/n}$ by Baire's theorem (`isGδ_and_dense_conjNotInAnyHarmonicHardy`), and establishes the corresponding results in each individual space $h^p(\mathbb{D})$ for $0 < p < 1$ (`isGδ_and_dense_conjNotInAnyHarmonicHardyAt`).

## Verification

```bash
lake build
lake exe runLinter --no-build
lake exe module-system 'Papers.arxiv_2309_15042'
lake exe axioms --module 'Papers.arxiv_2309_15042'
```
