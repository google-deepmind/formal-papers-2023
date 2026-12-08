# $\theta$-splitting Densities and Reflection Positivity (`arXiv:2308.01051v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`, `module` system) formalization of Jobst Ziebell, *$\theta$-splitting
Densities and Reflection Positivity* (`arXiv:2308.01051v2`, 2023-08-02).

All results are proved in Lean under standard Lean axioms (`propext`, `Classical.choice`,
`Quot.sound`) with zero `sorry`s.

## Formalization Notes

Source: `document.tex` (*$\theta$-splitting Densities and
Reflection Positivity*, Jobst Ziebell, Lett. Math. Phys. **114**, 53 (2024), `arXiv:2308.01051v2`).

### 1. Theorem 3.3 (`document.tex`, lines 262–281): Omitted Centering Hypothesis

#### Note

In `document.tex` (lines 262–281), Theorem 3.3 is stated for an
arbitrary $\theta$-invariant Gaussian measure $\mu$ on $\mathcal{D}^*_\beta$, omitting the
hypothesis that $\mu$ is **centred**:

> Let $\mu$ be a $\theta$-invariant Gaußian measure on $\mathcal{D}^*_\beta$. Then $\mu$ is
> reflection positive if and only if $(\phi, \theta \phi)_{L^2(\mu)} \ge 0$ for all
> $\phi \in \mathcal{D}_+$.

The proof in `document.tex` immediately uses real-valuedness of $\hat{\mu}$ and the centred
characteristic-function identity
$\hat{\mu}(\phi) = \exp\!\big(-\tfrac{1}{2}(\phi, \phi)_{L^2(\mu)}\big)$ (which holds for
centred Gaussian measures in Section 2, line 122, rather than uncentred Gaussian measures
whose characteristic function carries the phase factor $\exp(i\,\mathbb{E}[T(\phi)])$).

Without centring, the $(\Leftarrow)$ direction is false: an uncentred Gaussian measure whose
mean $m_0 \in \mathcal{D}^*_\beta$ is $\theta$-invariant and non-zero on $\mathcal{D}_+$ can
satisfy $(\phi, \theta \phi)_{L^2(\mu)} \ge 0$ for all $\phi \in \mathcal{D}_+$ while failing
reflection positivity.

#### Lean Counterexample (`Papers/arxiv_2308_01051/GaussianReflectionPositivity.lean`)

With $e_0 = (1, 0, \dots, 0) \in \mathbb{R}^{d+1}$,
$m = 2(\delta_{e_0} + \delta_{-e_0}) \in \mathcal{D}^*_\beta$, and
$u = \delta_{e_0} - \delta_{-e_0} \in \mathcal{D}^*_\beta$, define the pushforward of the
standard real normal distribution $Z \sim \mathcal{N}(0, 1)$ along
$z \mapsto m + z u$:
$$\mu := (z \mapsto m + z u)_* \mathcal{N}(0, 1) \qquad (\text{Lean: } \texttt{uncenteredCounterexampleMeasure } d).$$
- `isGaussian_uncenteredCounterexampleMeasure`: $\mu$ is a Gaussian Borel probability measure on
  $\mathcal{D}^*_\beta$.
- `isThetaInvariant_uncenteredCounterexampleMeasure`: $\theta_* \mu = \mu$ (since $\theta m = m$,
  $\theta u = -u$, and $-Z \sim Z$).
- `inner_thetaTest_nonneg_uncenteredCounterexampleMeasure`: for every $\phi \in \mathcal{D}_+$,
  letting $a = \phi(e_0)$ and using $\phi(-e_0) = 0$,
  $$(\phi, \theta \phi)_{L^2(\mu)} = \mathbb{E}[(2+Z)(2-Z)a^2] = 3 a^2 \ge 0.$$
- `not_isReflectionPositive_uncenteredCounterexampleMeasure`: choosing $\phi_0 \in \mathcal{D}_+$
  with $\phi_0(e_0) = 1$, $\psi = (\phi_0, -\phi_0)$, and $c = (1, -\exp(-4i))$ gives
  $$\sum_{m, n = 0}^1 c_m^* \hat{\mu}(\psi_m - \theta \psi_n) c_n = 2 e^{-2} - 2 < 0,$$
  so $\mu$ is not reflection positive.

#### Amended Statement

Adding `ProbabilityTheory.IsCenteredGaussian μ` makes Theorem 3.3 valid as
`Papers.arxiv_2308_01051.isReflectionPositive_iff_of_isCenteredGaussian_of_isThetaInvariant`.
(Note that Corollary 3.9 and Example 3.10 still hold for uncentred Gaussian measures without
modifying their statements, as proved in `isReflectionPositive_withDensity_exp_of_isGaussian` and
`isReflectionPositive_map_withDensity_exp_of_isThetaSplittingOn` by translating by the
$\theta$-fixed continuous linear mean distribution $m_0$.)

### 2. Definition 3.8 (`def:ThetaSplittingGeneral`, `document.tex`, lines 445–454): Quotient Domain of $G$

#### Typographical Note

Definition 3.8 (`document.tex`, lines 447–453) declares $G : X \to [-\infty, \infty]$ while
writing $F = G \circ \pi^X_+ + G \circ \pi^X_+ \circ \theta$ with the quotient map
$\pi^X_+ : X \to X / j^{-1}(\ker \pi_+)$, and the proof of Corollary 3.9 (line 472) applies $G$
to elements of $X / j^{-1}(\ker \pi_+)$ via $G(\pi^X_+ x)$. The formalization
`Papers.arxiv_2308_01051.IsThetaSplittingOn` gives $G$ its intended domain type
$M.\mathrm{PosQuotient} := X / j^{-1}(\ker \pi_+)$.

## Source & Attribution

- **Title**: *$\theta$-splitting Densities and Reflection Positivity*
- **Author(s)**: Jobst Ziebell
- **Copyright**: Copyright © 2023 Jobst Ziebell (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.01051 (`arXiv:2308.01051v2`); DOI: https://doi.org/10.1007/s11005-024-01799-8; Lett Math Phys 114, 53 (2024)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` is an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.
- **Staged Source**: `document.tex`

## Scope

Every formalizable definition, theorem, lemma, corollary, example, and remark across Sections 2
and 3 of `document.tex` (`arXiv:2308.01051v2`) is formalized on
canonical topological, measure-theoretic, and nuclear-space carriers:

- Euclidean space-time $\mathbb{R}^{d+1}$ (`EuclideanSpace ℝ (Fin (d + 1))`) and positive-time
  half-space $\mathbb{R}_{>0} \times \mathbb{R}^d$;
- Real test-function spaces $\mathcal{D}(\mathbb{R}^{d+1})$ and
  $\mathcal{D}(\mathbb{R}_{>0} \times \mathbb{R}^d)$ with their canonical LF topologies, Schwartz
  space $\mathcal{S}(\mathbb{R}^{d+1})$, discrete lattice configuration spaces $\mathbb{R}^\Lambda$,
  and their strong duals $\mathcal{D}^*_\beta$, $(\mathcal{D}_+)^*_\beta$;
- Nuclearity, barrelledness, and Suslin structure of the test-function spaces, completeness and
  Suslin Borel/Radon structure of their strong duals, Gaussian Minlos existence and uniqueness,
  Lukacs moment-generating analyticity, and Schur's Hadamard product lemma;
- Reflection positivity, Theorem 3.2, Theorem 3.3 (with explicit centering hypothesis and
  uncentered counterexample), $\theta$-splitting densities, Theorem 3.5 via Minlos
  disintegration, $\theta$-model spaces, Examples 3.6 & 3.10, Remark 3.7, Definition 3.8, and
  Corollary 3.9 (valid for general Gaussian Borel measures, centered or uncentered);
- Constructive non-degenerate ($\mu \neq \delta_0$) $\theta$-invariant reflection positive
  Gaussian and $\phi^4$ witnesses on $\mathcal{D}^*_\beta$, $\mathcal{S}(\mathbb{R}^{d+1})$, and
  the integer lattice $\mathbb{Z}^{d+1} \subseteq \mathbb{R}^{d+1}$.

## Section-to-Module Mapping

| Source Section (`document.tex`) | Lean Module | Key Declarations |
|:--- |:--- |:--- |
| §2 Preliminaries (Eq. (1), Thm 2.1, Thm 2.2, Cor 2.3, Lem 2.4) | `Papers/arxiv_2308_01051/Preliminaries.lean` | `SpaceTime`, `posHalfSpace`, `TestSpace`, `PosTestSpace`, `DistSpace`, `PosDistSpace`, `inclPos`, `piPlus`, `timeReflectionCLE`, `thetaTest`, `thetaDual`, `borel_prod_distSpace`, `ext_of_charFunStrongDual_eval`, `nullMeasurableSet_image_of_continuous`, `nullMeasurable_of_comp_continuous`, `posSemidef_hadamard` |
| §3 Def 3.1, Thm 3.2, Thm 3.3, & uncentered counterexample | `Papers/arxiv_2308_01051/GaussianReflectionPositivity.lean` | `IsReflectionPositive`, `IsThetaInvariant`, `memLp_eval_two_of_isReflectionPositive_analytic`, `inner_thetaTest_nonneg_of_isReflectionPositive`, `isReflectionPositive_iff_of_isCenteredGaussian_of_isThetaInvariant`, `uncenteredCounterexampleMeasure`, `not_isReflectionPositive_uncenteredCounterexampleMeasure` |
| §3 Def 3.4 & Thm 3.5 (`thm:ReflectionPositivity`) | `Papers/arxiv_2308_01051/ThetaSplitting.lean` | `IsThetaSplitting`, `isFiniteMeasure_withDensity_exp`, `isReflectionPositive_withDensity_exp_of_isThetaSplitting` |
| §3 $\theta$-model spaces, Ex 3.6, Rmk 3.7, Def 3.8, Cor 3.9, Ex 3.10 ($\phi^4$) | `Papers/arxiv_2308_01051/ThetaModelSpaces.lean` | `ThetaModelSpace`, `IsThetaSplittingOn`, `isReflectionPositive_withDensity_exp_of_isGaussian`, `isReflectionPositive_map_withDensity_exp_of_isThetaSplittingOn`, `testThetaModelSpace`, `schwartzThetaModelSpace`, `latticeThetaModelSpace`, `isSuslinSpace_latticeSpace`, `phi4Interaction`, `isThetaSplittingOn_phi4Interaction`, `isReflectionPositive_phi4_schwartz` |
| Non-degenerate $\theta$-invariant reflection positive witnesses | `Papers/arxiv_2308_01051/Witnesses.lean` | `exists_nondegenerate_reflectionPositive_gaussian_distSpace`, `exists_nondegenerate_reflectionPositive_gaussian_schwartz`, `exists_nondegenerate_reflectionPositive_lattice_model` |
| Package export | `Papers/arxiv_2308_01051/` | Exports all submodules above |
