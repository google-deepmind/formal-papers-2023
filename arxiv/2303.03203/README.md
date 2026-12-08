# Linear Dynamics of an Operator Associated to the Collatz Map

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Vincent Béhani, *"Linear dynamics of an operator associated to the Collatz
map"* (`arXiv:2303.03203v1`, DOI `10.1090/proc/16627`).

## Source & Attribution

- **Title**: *Linear dynamics of an operator associated to the Collatz map*
- **Author(s)**: Vincent Béhani
- **Copyright**: Copyright © 2024 Vincent Béhani (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.03203 (`arXiv:2303.03203v1`); DOI: https://doi.org/10.1090/proc/16627; Proceedings of the American Mathematical Society (Rank #83)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Scope

All definitions, propositions, lemmas, claims, and theorems in Sections 1--4 of
`main.tex` (`arXiv:2303.03203v1`) — including the Bayart--Grivaux
Gaussian ergodicity theorem (Theorem 3.22 of Bayart--Grivaux 2006), the Frequent Hypercyclicity
Criterion, the Godefroy--Shapiro Criterion, and the ergodic-to-frequently-hypercyclic implication —
are proved completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with
zero `sorry`s and zero external axioms. Section 4's three open questions (exact spectral radius of
$\mathcal{T}$, weights with $\liminf_{n \to \infty} \omega(n) = 0$, and the sequence-space action
on $\mathbb{C}^{\mathbb{N}}$) remain open problems in the source paper; the Section 4 spectral
inclusion and Bergman iterate-norm proposition stated inside Question 1 are proved in full.

Every paper declaration resides inside `namespace Papers.arxiv_2303_03203` and is exported from
`Papers/arxiv_2303_03203/`. For disk-analytic weights `ω`, `WeightedBergmanSpace ω` and its
quotient `WeightedBergmanQuotient ω hω` are identified with `Complex.WeightedHardySpace` and its
quotient modulo `weightedHardyLowDegreeSubspace`. For the classical Bergman weight
$\omega_0(n) = (n + 1)/\pi$, `WeightedBergmanSpace bergmanWeight` and $\mathcal{X} =
\mathcal{B}_{\omega_0}^2 / \mathcal{H}_0$ are canonically identified via continuous linear
equivalences with `Complex.DiskBergmanSpace 2` and
`Complex.DiskBergmanSpace 2 ⧸ diskLowDegreeSubspace`, and the main dynamical results are
transported directly onto `Complex.DiskBergmanSpace 2 ⧸ diskLowDegreeSubspace`.

## Section-to-Module Mapping

| Source section & item | Module | Key declarations (`Papers.arxiv_2303_03203.*`) |
| :--- | :--- | :--- |
| Sec. 1: Collatz maps $T_0, T$ & preimages | `CollatzMap.lean` | `collatzZero`, `collatz`, `collatzZero_eventually_one_iff_collatz`, `collatzPreimageOne`, `collatzPreimage`, `seqTripleOne`, `seqTripleTwo`, `collatzPreimagePolys` |
| Sec. 1: Weighted Bergman space $\mathcal{B}_\omega^2$, quotient $\mathcal{X}_\omega$, classical Bergman space $\mathcal{B}^2$ | `WeightedBergman.lean` | `bergmanWeight`, `WeightedBergmanSpace`, `WeightedBergmanSpace.evalDisk`, `weightedBergmanEquivWeightedHardy`, `bergmanToDiskBergman`, `WeightedBergmanQuotient`, `weightedBergmanQuotEquivWeightedHardyQuot`, `bergmanQuotEquivDiskBergmanQuot` |
| Sec. 2, Prop. : boundedness & norm formulas | `CollatzOperator.lean` | `IsCollatzBoundedWeight`, `collatzOp`, `prop_norm_iff_isBounded`, `prop_norm_iff_isBounded_on_monomials`, `prop_norm_sq`, `prop_norm_pow_sq`, `bergmanCollatzOp`, `not_isCollatzBoundedWeight_four_pow`, `norm_bergmanCollatzOp_sq` |
| Sec. 2, Def. & Prop. : Neklyudov eigenvectors | `NeklyudovEigenvectors.lean` | `neklyudovCoeff`, `neklyudovFun`, `neklyudovMem_iff`, `neklyudovVec`, `collatzOp_neklyudovVec`, `neklyudovMem_of_bddBelow`, `neklyudovMem_bergmanWeight`, `evalDisk_neklyudovVec` |
| Sec. 2, Lemma , Claim , Thm.  | `SpectralDensity.lean` | `lemma_sequences`, `claim_coeff_eq_zero`, `theorem_densityeigenvectors`, `theorem_densityeigenvectors_bergman`, `dense_span_neklyudovVec_annulus` |
| Sec. 2, Lemma , Thm.  | `SpectralDensity.lean` | `quotCoeff_adjoint_collatzOp`, `lemma_sequences2`, `theorem_noeigenvalues`, `theorem_noeigenvalues_bergman` |
| Sec. 4, Question 1 spectral inclusion & iterate-norm Prop. | `SpectralDensity.lean` | `prop_bergman_norm_pow_sq_eq_max_polys`, `bergmanCollatzOp_pointSpectrum_and_spectrum` |
| Sec. 3.1, Thm.  & Godefroy--Shapiro Thm. | `HypercyclicityChaos.lean` | `theorem_hypercyclicity`, `theorem_hypercyclicity_bergman`, `theorem_godefroyShapiro_collatzOp`, `theorem_godefroyShapiro_bergman` |
| Sec. 3.2, Claim , perfectly spanning & Thm.  | `HypercyclicityChaos.lean` | `claim_dense_span_neklyudovVec_circle`, `hasPerfectlySpanningUnimodularEigenvectors_collatzOp`, `hasPerfectlySpanningUnimodularEigenvectors_bergman`, `theorem_chaos`, `theorem_chaos_bergman` |
| Sec. 1 & 3.2, Thms. , , ,  | `GaussianErgodicity.lean` | `theorem_ergodicity`, `theorem_ergodicity_bergman`, `theorem_ergodicity_ae_frequentlyHypercyclic`, `theorem_ergodicity_ae_frequentlyHypercyclic_bergman`, `theorem_frequenthypercyclicity`, `theorem_frequenthypercyclicity_bergman`, `theorem_intro1`, `theorem_intro2`, `diskBergmanCollatzOp`, `theorem_diskBergmanCollatzOp_dynamics` |
| Sec. 3.2, proof of Thm.  periodic-span witness | `GaussianErgodicity.lean` | `exists_fixedPt_bergmanCollatzOp_notMem_span_neklyudovVec` |

## Shared Library Modules Reused

The formalization reuses the following paper-independent `PaperLib` modules:

* `PaperLib.NumberTheory.Collatz.StoppingTime`: classical (`Nat.collatzClassicStep`) and modified (`Nat.collatzStep`) Collatz maps and eventual termination equivalence.
* `PaperLib.Analysis.Complex.DiskSpace.{Basic,Bergman,BergmanDensity}`: canonical classical Bergman space `Complex.DiskBergmanSpace 2` and area-integral identities.
* `PaperLib.Analysis.Complex.WeightedHardy.Basic`: canonical weighted Hardy space `Complex.WeightedHardySpace`.
* `PaperLib.Dynamics.LinearDynamics.UpperDensity.Lower`: lower natural density $\underline{\mathrm{dens}}(A)$ on `ℕ`.
* `PaperLib.Dynamics.LinearDynamics.Chaos.Hypercyclicity` & `PaperLib.Dynamics.LinearDynamics.FrequentHypercyclicity`: Devaney chaos criteria and conjugacy invariance for continuous linear operators, frequent hypercyclicity, the TVS Godefroy--Shapiro Criterion, the Frequent Hypercyclicity Criterion, and the ergodic-to-frequently-hypercyclic implication.
* `PaperLib.Dynamics.LinearDynamics.GaussianErgodicity.Selection`: complex symmetric Gaussian random variables, complex Gaussian Borel probability measures, normalized Haar probability measure on `Circle`, perfectly spanning sets of unimodular eigenvectors, and Kuratowski--Ryll-Nardzewski measurable eigenvector field extraction.
* `PaperLib.Dynamics.LinearDynamics.GaussianErgodicity.Ergodicity`: atomless Wiener Cesàro decay on `Circle × Circle` and the Bayart--Grivaux Gaussian ergodicity theorem (full-support complex Gaussian invariant ergodic Borel probability measure for operators with a perfectly spanning set of unimodular eigenvectors).

## Formalization Notes

### Periodic-Point Span Equality in the Proof of Theorem 

- **Source location**: `main.tex`, Section 3.2, proof of Theorem
  , lines 2131--2142 (`arXiv:2303.03203v1`).
- **Discrepancy**: In the proof that $\mathcal{T}$ is chaotic, the source invokes
  `[gro11, Proposition 2.33]` to write the equality
  \[
    \mathrm{Per}(\mathcal{T})
    = \mathrm{span}\bigl[h_m(\mu, \cdot);\; m \ge 0,\; \mu \in \{e^{\alpha i \pi} : \alpha \in \mathbb{Q}\}\bigr].
  \]
  While the algebraic span of root-of-unity Neklyudov eigenvectors is contained in
  $\mathrm{Per}(\mathcal{T})$ — which is all that is needed to deduce that
  $\mathrm{Per}(\mathcal{T})$ is dense in $\mathcal{X}_\omega$ — the reverse inclusion fails.
  Indeed, because $\mathcal{T}$ is a bounded linear operator on the Hilbert space
  $\mathcal{X}_\omega$, the fixed-point subspace $\ker(\mathcal{T} - I) \subseteq
  \mathrm{Per}(\mathcal{T})$ is closed, so it contains convergent infinite series of Neklyudov
  fixed points $h_m(1, \cdot)$ that cannot lie in the finite algebraic linear span of all
  Neklyudov eigenvectors $\{h_m(\mu, \cdot)\}$.
- **Counterexample**: On the classical Bergman quotient space $\mathcal{X}$ ($\omega = \omega_0$),
  the series
  \[
    f := \sum_{r = 0}^\infty 2^{-r}\, h_{3r + 1}(1, \cdot)
  \]
  converges absolutely in $\mathcal{X}$ (since $\|h_m(1, \cdot)\| \le 2\sqrt{\pi}$ uniformly in
  $m$), satisfies $\mathcal{T} f = f$ (hence $f \in \mathrm{Per}(\mathcal{T})$), and has
  $(6r + 3)$-th Taylor coefficient $-2^{-r} \ne 0$ for every $r \ge 0$, whereas every finite
  linear combination of Neklyudov eigenvectors $h_m(\mu, \cdot)$ has vanishing $(6r + 3)$-th
  coefficient for all sufficiently large $r$. Formalized and proved under standard Lean axioms in
  `Papers.arxiv_2303_03203.exists_fixedPt_bergmanCollatzOp_notMem_span_neklyudovVec`
  (`Papers/arxiv_2303_03203/GaussianErgodicity.lean`).
- **Repaired proof**: Replacing the equality with the inclusion
  \[
    \mathrm{span}\bigl[h_m(\mu, \cdot);\; m \ge 0,\; \mu \in \{e^{\alpha i \pi} : \alpha \in \mathbb{Q}\}\bigr]
    \subseteq \mathrm{Per}(\mathcal{T})
  \]
  (via `Dynamics.span_rootOfUnity_eigenvectors_subset_periodicPts`) and combining with Claim
   yields the exact stated conclusion of Theorem  without altering
  its hypotheses (`Papers.arxiv_2303_03203.theorem_chaos` and
  `Papers.arxiv_2303_03203.theorem_chaos_bergman`).
