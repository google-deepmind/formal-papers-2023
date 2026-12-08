# Formalization of `arXiv:2312.03482`

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

## Formalization Notes

Pascal Lefèvre, Daniel Li, Hervé Queffélec, and Luis Rodríguez-Piazza, *Characterization of weighted Hardy spaces on which all composition operators are bounded* (`arXiv:2312.03482`, DOI `10.2140/apde.2025.18.1921`, `main.tex`).

---

### 1. Statement Discrepancy in Proposition 6.3 Item 1

1. **Source location**: `main.tex`, Proposition 6.3, item 1, lines 2261 and 2272–2273:
   > *"$1)$ If $\beta$ is essentially decreasing, then we have $(i),(ii),(iii)$ in Definition `\ref{defadmis}`."*
   > Proof (lines 2272–2273): *"$1)$ Let us assume that $\beta$ is essentially decreasing. Then item $(i)$ holds, as well as item $(ii)$, by Proposition `\ref{prop multipliers}`. Item $(iii)$ is Theorem `\ref{theo CS T_a beta SO}`."*

2. **Discrepancy & counterexample**: Theorem `\ref{theo CS T_a beta SO}` establishes that disc automorphisms induce bounded composition operators on $H^2(\beta)$ when $\beta$ is **slowly oscillating**, rather than when $\beta$ is essentially decreasing. Essential decreasingness does not imply slow oscillation (as noted earlier in Section 2 of the paper). Taking the factorial-step weight
   $$\beta_0 = \beta_1 = 1, \qquad \beta_n = \frac{1}{k!} \quad \text{for } k! < n \le (k + 1)! \quad (k \ge 1)$$
   (`Complex.factorialStepWeight 1`), the sequence $\beta$ is non-increasing (hence essentially decreasing with constant $1$), so items $(i)$ and $(ii)$ of Definition `\ref{defadmis}` hold. However, for $k \ge 2$ we have $(k - 1)! < k! \le k!$ and $k! < 2 \cdot k! \le (k + 1)!$, so $\beta_{2 \cdot k!} / \beta_{k!} = (k!)^{-1} / ((k - 1)!)^{-1} = 1 / k \to 0$ across indices within a factor of $2$. Thus $\beta$ is not slowly oscillating, and by Theorem `\ref{theo CNS for T_a}` (`Papers.arxiv_2312_03482.not_mapsToWeightedHardy_factorialStepWeight_one_discAutMap`), no nonzero disc automorphism $T_a$ induces a bounded composition operator on $H^2(\beta)$. Hence item $(iii)$ of Definition `\ref{defadmis}` fails.

3. **Compiling Lean counterexample**:
   In `Papers/arxiv_2312_03482/MultiplierTheory.lean`:
   - `Papers.arxiv_2312_03482.factorialStepWeight_one_counterexample_prop_admissible_one` proves that `factorialStepWeight 1` is essentially decreasing (`IsEssentiallyDecreasing (factorialStepWeight 1)`), yet the Möbius automorphism $z \mapsto b_{-1/2}(z) = \frac{z + 1/2}{1 + z/2}$ fails `MapsToWeightedHardy (factorialStepWeight 1)` and `IsAdmissibleWeightedHardy (factorialStepWeight 1)` fails.
   - `Papers.arxiv_2312_03482.exists_isEssentiallyDecreasing_not_isAdmissibleWeightedHardy` packages the existential witness `∃ (β : ℕ → ℝ) (hdisc : IsDiscWeight β), IsEssentiallyDecreasing β ∧ ¬ @IsAdmissibleWeightedHardy β hdisc`.

4. **Amended sharp theorems**:
   In `Papers/arxiv_2312_03482/MultiplierTheory.lean`:
   - `Papers.arxiv_2312_03482.isAdmissibleWeightedHardy_part_one_two_of_isEssentiallyDecreasing` proves that `IsEssentiallyDecreasing β` implies items $(i)$ and $(ii)$ of Definition `\ref{defadmis}`.
   - `Papers.arxiv_2312_03482.isAdmissibleWeightedHardy_part_three_four_of_isSlowlyOscillating` proves that `IsSlowlyOscillating β` implies items $(iii)$ and $(iv)$ of Definition `\ref{defadmis}`.
   - `Papers.arxiv_2312_03482.isAdmissibleWeightedHardy_iff` proves the sharp characterization: for every positive disc weight $\beta$, `IsAdmissibleWeightedHardy β ↔ IsEssentiallyDecreasing β ∧ IsSlowlyOscillating β`.

---

### 2. Formalization Notes on Proof Steps (Statements Preserved or Strengthened)

The following proof-level adjustments in `main.tex` preserve every stated theorem without requiring extra hypotheses:

1. **Lemma 4.8 (`\label{lemma LU}`, `main.tex` line 1255)**:
   In the dyadic-$\lambda$ block decomposition, the off-block check treats $n \ge 1$ and omits the index $n = 0$. Including $0 \in J_0 = \{0\} \cup [1, \lambda)$ in `Papers/arxiv_2312_03482/AutomorphismSufficiency.lean` (`Papers.arxiv_2312_03482.exists_weighted_schur_clm_of_offdiag_decay`) covers $n = 0$ cleanly via $m \ge \lambda^2 \ge \lambda \cdot 0$.

2. **Theorem 5.1 (`\label{example without ED}`, `main.tex` line 1982)**:
   In the inductive choice of exponents $n_l$, the paper writes $n_l \ge N_{l-1} m_l$. To prevent the $z^{n_k + N_{k-1} m_k}$ term of $g_1 \phi_k^{m_k}$ from colliding with the $O(z^{2 n_k})$ remainder of $\phi_k^{m_k}$ on line 2152, strict inequality $n_k + N_{k-1} m_k < 2 n_k$ (i.e., $N_{k-1} m_k < n_k$) is needed. Choosing $n_k \ge (N_{k-1} + 1) m_k$ with $m_k \ge 4$ in `Papers/arxiv_2312_03482/BlaschkeObstruction.lean` (`Papers.arxiv_2312_03482.isEssentiallyDecreasing_of_forall_mapsToWeightedHardy_of_nonconstant`) preserves the separation cleanly.

3. **Additional edge-case notes (`OriginFixing.lean`, `AutomorphismPropagation.lean`, `AutomorphismSufficiency.lean`, `ZorboskaFixedPoint.lean`)**:
   - Proposition `\ref{phi(0)=0}` (`1) \Rightarrow 2)`): the test symbol $\phi_{m,n}(z) = z \bigl(\frac{1 + z^{m-n}}{2}\bigr)^{1/n}$ requires $n \ge 1$; the $n = 0$ case ($\beta_m \le C \beta_0$) follows from $n = 1$ via $\beta_m \le 4 M^2 \beta_1 = (4 M^2 \beta_1 / \beta_0) \beta_0$.
   - Lemma `\ref{lemma 1}` and Lemma `\ref{majo coeff}`: $M(r) = r^\rho$ / $M(r) = e^{-\rho}$ does not apply to $\varphi \equiv 0$ (where $M(r) = 0$); using $M(r) \le r^\rho$ / $M(r) \le e^{-\rho}$ covers $\varphi \equiv 0$ without extra hypotheses.
   - Theorem `\ref{theo cond suff}`: the statement lists polynomial growth alongside polynomial decay and `\eqref{cond Luis}`, though `\eqref{cond Luis}` already implies $\beta$ is bounded above; our formalization omits the redundant hypothesis.
   - Theorem `\ref{theo example}` (`main.tex` proof): the bound $\beta_n \ge (k+1)/n$ has a reversed inequality (for $k=3, n=7$, $1/6 < 4/7$), whereas $\beta_n = 1/k! > 1/n \ge 1/(2n)$ holds directly since $k! < n$.
   - Proposition `\ref{polynomial lb necessary}` (`\eqref{slow growth of reproducing kernels}`): the bound $\|K_x\| \le \|C_{T_a}\| / (\sqrt{\beta_0} (1 - x)^s)$ extends from $x \in (0, 1)$ to $x = 0$ since $\|K_0\| = 1/\sqrt{\beta_0}$ and $\|C_{T_a}\| \ge 1$.
   - Theorem 6.5 (`main.tex` lines 2344–2387): our proof explicitly excludes elliptic automorphisms before applying Denjoy–Wolff via `Papers.arxiv_2312_03482.not_isEllipticAut_of_isCompactOperator_compositionCLM` from compactness on the infinite-dimensional Hilbert space $H^2(\beta)$.

## Source & Attribution

- **Title**: *Characterization of weighted Hardy spaces on which all composition operators are bounded*
- **Author(s)**: Pascal Lefèvre, Daniel Li, Hervé Queffélec, Luis Rodríguez-Piazza
- **Copyright**: Copyright © 2025 Pascal Lefèvre, Daniel Li, Hervé Queffélec, Luis Rodríguez-Piazza (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.03482 (`arXiv:2312.03482v1`); DOI: https://doi.org/10.2140/apde.2025.18.1921; *Analysis & PDE* 18 (2025), 1921–1958
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

---

## Scope & Overview

This formalization covers all definitions, propositions, lemmas, theorems, corollaries, and separating witnesses in `main.tex` (Sections 1–6 and the Appendix), verified completely under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero additional axioms.

- **Package modules**: `Papers/arxiv_2312_03482/` (`Papers.arxiv_2312_03482`).
- **Namespace**: All paper-specific declarations live inside `namespace Papers.arxiv_2312_03482`.

## Reusable Background Infrastructure (`PaperLib/Analysis/Complex/WeightedHardy/`)

1. `PaperLib/Analysis/Complex/WeightedHardy/WeightSequence.lean`: positive disc weights `Complex.IsDiscWeight`, Hadamard radius characterization `Complex.isDiscWeight_tfae`, regularity classes (`IsEssentiallyDecreasing`, `IsSlowlyOscillating`, `HasPolynomialDecay`, `HasPolynomialGrowth`), tail-supremum envelope `supTailWeight`, separating witnesses (`factorialStepWeight`, `dyadicOscillatingWeight`), and kernel-series growth bounds.
2. `PaperLib/Analysis/Complex/WeightedHardy/Basic.lean`: Hilbert space `Complex.WeightedHardySpace β` ($H^2(\beta)$) on `Metric.ball (0 : ℂ) 1`, Taylor-coefficient and holomorphic constructors, reproducing kernels `reproducingKernel` and `derivReproducingKernel`, boundary divergence and weak nullity of normalized derivative kernels, unitary rotations `rotationIso`, and isometric identification `hardySpaceIso` with `TauCeti.HardySpace`.
3. `PaperLib/Analysis/Complex/WeightedHardy/Kacnelson.lean`: Lorentzian Fourier phase-averaging proof of ordered diagonal similarity and Kacnel'son's lower-triangular theorem (`HilbertBasis.diagConjCLM`, `HilbertBasis.kacnelsonConjCLM`) with sharpness witnesses.
4. `PaperLib/Analysis/Complex/WeightedHardy/Composition.lean`: holomorphic disc self-maps `IsDiscSelfMap`, Möbius disc automorphisms `discAutMap`, origin-fixing factorization `originFactor`, Closed Graph composition operators `compositionCLM`, pointwise multipliers `multiplierCLM`, and conditional $(w, \varphi)$-multipliers `conditionalMultiplierCLM`.

## Paper Modules (`Papers/arxiv_2312_03482/`)

| Module | Paper Sections & Labels | Key Formalized Results |
|:--- |:--- |:--- |
| `StationaryPhase.lean` | Appendix | Monotonic convex-phase oscillatory integral bounds, quantitative stationary phase around interior critical points, and Van der Corput estimates. |
| `BlaschkeCoeffMean.lean` | §4.3 | Boundary Poisson phase for $T_a$, Cauchy–Fourier integral formula for $\widehat{T_a^n}(m)$, uniform stationary phase, and $\delta / n$ mean-square lower bound on $[1/2, 2/3]$. |
| `WeightRegularity.lean` | §1–§2 | Hadamard test-series characterization, $H^2 \hookrightarrow H^2(\beta)$ embedding, unilateral shift power-boundedness, compact-ratio characterization of slow oscillation, and reproducing-kernel slow growth. |
| `OriginFixing.lean` | §3 | Uniform vs pointwise origin-fixing boundedness (`IsEssentiallyDecreasing`), exponential Taylor decay for $|\varphi'(0)| < 1$, Kacnel'son sufficiency for weak decreasingness + polynomial decay, and `weaklyDecreasingNonEDWeight` separation witness. |
| `AutomorphismPropagation.lean` | §4.1 | Real Möbius group law, rotational invariance, double-radius norm propagation, single-to-all disc-automorphism propagation, and necessary polynomial kernel decay. |
| `AutomorphismSufficiency.lean` | §4.2 | Exponential off-diagonal Taylor decay, dyadic-$\lambda$ block Schur + Hilbert–Schmidt similarity, and sufficiency of `IsSlowlyOscillating β` for all disc automorphisms. |
| `AutomorphismNecessity.lean` | §4.3 & §1 | Matrix Bessel identities, harmonic-arithmetic mean necessity of `IsSlowlyOscillating β`, failure of $C_{T_a}$ on `weaklyDecreasingNonEDWeight` and `factorialStepWeight 1`, and full automorphism equivalence. |
| `BlaschkeTailDecay.lean` | §5 (`\label{crucial lemma}`, `\label{example without ED}` preliminaries) | Lemma 5.2 uniform tail $\ell^2$-decay of analytic powers, circle Parseval identities, index-selection lemma, and infinite Blaschke product convergence and holomorphy. |
| `BlaschkeObstruction.lean` | §5 & §1 | Recursive infinite Blaschke product obstruction `isEssentiallyDecreasing_of_forall_mapsToWeightedHardy`, full characterization `all_compositionCLM_tfae` (`IsEssentiallyDecreasing β ∧ IsSlowlyOscillating β`), and separating witnesses. |
| `MultiplierTheory.lean` | §6 (`\label{quinque}`, Theorem 6.5) | Contractive multiplier embedding, $\mathcal{M}(H^2(\beta)) = H^\infty \iff \mathrm{IsEssentiallyDecreasing}\ \beta$, admissibility characterization + discrepancy counterexample (`factorialStepWeight 1`), and Zorboska corollary on admissible spaces. |
| `ConditionalMultipliers.lean` | §6 (Corollary 6.4) | Conditional $(w, \varphi)$-multiplier lifting from $H^2$, characterization of $\mathcal{M}(H^2(\beta), \varphi) = H^2(\beta)$ by $\|\varphi\|_\infty < 1$, and characterization of $\mathcal{M}(H^2(\beta), \varphi) = H^\infty(\mathbb{D})$ by finite Blaschke products. |
| `ZorboskaFixedPoint.lean` | §6 (Theorem 6.5, lines 2344–2387) | Proof under standard Lean axioms of Zorboska's interior Denjoy–Wolff fixed-point theorem for compact composition operators on disc-automorphism-invariant weighted Hardy spaces via minimal divergent derivative-kernel order $k_0$. |
