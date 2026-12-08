# Unifilar Machines and the Adjoint Structure of Bayesian Filtering (`arXiv:2305.02826v2`)

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Nathaniel Virgo, *Unifilar Machines and the Adjoint Structure of Bayesian
Filtering*, `arXiv:2305.02826v2` (published in *Proceedings of the Sixth International Conference on
Applied Category Theory (ACT 2023)*, EPTCS 397, 2023, pp. 299–317).

## Source & Attribution

- **Title**: *Unifilar Machines and the Adjoint Structure of Bayesian Filtering*
- **Author(s)**: Nathaniel Virgo
- **Copyright**: Copyright © 2023 Nathaniel Virgo (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2305.02826 (`arXiv:2305.02826v2`); DOI: https://doi.org/10.4204/EPTCS.397.18; EPTCS 397, 2023, pp. 299–317
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` (`## Formalization Notes`) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Conditional Hypotheses

- **Explicit conjecture/preprint hypotheses (not kernel axioms):** None (the open conjecture at `act2023.tex:2381` is formalized strictly as the unused `Prop` definition `Papers.arxiv_2305_02826.BorelStochCountableTransducerConjecture`).

## Scope & Shared Foundations

All definitions, propositions, theorems, examples, and appendices (Appendices A.1–A.5) of
`arXiv:2305.02826v2` (`act2023.tex`) are formalized inside
`namespace Papers.arxiv_2305_02826` on canonical `Mathlib`, `TauCeti`, and `PaperLib` carriers:

- **General Markov category foundations (`PaperLib/CategoryTheory/MarkovCategory/`)**:
  - `PaperLib/CategoryTheory/MarkovCategory/Conditional.lean`: marginals
    (`CategoryTheory.MarkovCategory.marginalFst`, `CategoryTheory.MarkovCategory.marginalSnd`),
    conditionals (`CategoryTheory.MarkovCategory.IsConditional`,
    `CategoryTheory.MarkovCategory.HasConditionals`), causality and positivity
    (`CategoryTheory.MarkovCategory.IsCausal`,
    `CategoryTheory.MarkovCategory.isCausal_of_hasConditionals`,
    `CategoryTheory.MarkovCategory.positiveCategoryOfHasConditionals`), parameterized generalised
    almost-sure equality (`CategoryTheory.MarkovCategory.IsGASEq₂`), conditional determinism
    (`CategoryTheory.MarkovCategory.IsConditionalDeterministic`,
    `CategoryTheory.MarkovCategory.IsDeterministicGiven`), and parameterized Bayesian inverses
    (`CategoryTheory.MarkovCategory.IsBayesianInverse`).
  - `PaperLib/CategoryTheory/MarkovCategory/Representable.lean`: distribution objects,
    `CategoryTheory.MarkovCategory.RepresentableMarkovCategory`, the deterministic wide subcategory
    via `CategoryTheory.WideSubcategory`
    (`CategoryTheory.MarkovCategory.deterministicMorphismProperty`,
    `CategoryTheory.MarkovCategory.DeterministicSubcategory`,
    `CategoryTheory.MarkovCategory.detInclusion`) with adjunction
    `CategoryTheory.MarkovCategory.detInclAdjunction` ($J \dashv P$), induced monad
    `CategoryTheory.MarkovCategory.distMonad`, Kleisli equivalence
    `CategoryTheory.MarkovCategory.kleisliDistEquiv`,
    `CategoryTheory.MarkovCategory.StronglyRepresentableMarkovCategory`, conditionals from strong
    representability (`CategoryTheory.MarkovCategory.hasConditionals_of_stronglyRepresentable`), and
    sampling cancellation (`CategoryTheory.MarkovCategory.eq_of_isDeterministicGiven_comp_samp`).
  - `PaperLib/CategoryTheory/MarkovCategory/BorelStoch.lean`: standard Borel structure on the
    Giry space `MeasureTheory.ProbabilityMeasure`
    (`CategoryTheory.MarkovCategory.standardBorelSpace_probabilityMeasure`), the Markov category
    `CategoryTheory.MarkovCategory.BorelStoch` of standard Borel spaces and Markov kernels,
    deterministic characterization via measurable functions
    (`CategoryTheory.MarkovCategory.deterministic_iff_exists_measurable_eq`), and
    `CategoryTheory.MarkovCategory.instStronglyRepresentableMarkovCategoryBorelStoch` via regular
    conditional distributions (`ProbabilityTheory.Kernel.condKernel`).
- **Probability, monoidal powers, and Gaussian conditioning (`Mathlib` & `TauCeti`)**:
  - `Convexity.StdSimplex` and `CategoryTheory.Kleisli` for the finitely supported real
    distribution category `Papers.arxiv_2305_02826.Dist`.
  - `TauCeti.Probability.samplingKernel`, `ProbabilityTheory.Kernel.probabilityMeasure`,
    `TauCeti.Probability.deFinettiEquiv`, and `TauCeti.tensorPow` for Giry sampling, de Finetti
    representations on `MeasureTheory.ProbabilityMeasure`, and iterated monoidal powers.
  - `ProbabilityTheory.multivariateGaussian`, `EuclideanSpace.gaussianCondMean`,
    `Matrix.gaussianCondCov`, `Matrix.covariancePseudoInverse`, and
    `EuclideanSpace.gaussianCondKernel` for the correlated-noise Kalman filter in
    `CategoryTheory.MarkovCategory.BorelStoch`.

## Formalization Notes

During formalization of `arXiv:2305.02826v2` (`act2023.tex`), four
statement-level refinements were identified, each documented collegially below and accompanied by
public counterexamples and sharp repaired theorems verified under standard Lean axioms inside
`namespace Papers.arxiv_2305_02826`:

1. **Example 2.8 (`act2023.tex:1901–1975`, Eq. (21) in `arXiv:2305.02826v2`): Prior-mean offset and posterior covariance positivity in the Kalman filter**
   - In `act2023.tex:1903–1966`, $(H, \kappa)$ in $\mathbf{BorelStoch}$ has $I = 1$, $H = \mathbb{R}^n$,
     $O = \mathbb{R}^m$, and $\kappa(\cdot \mid h) \sim \mathscr{N}(A h, \Sigma)$ for
     $A = \binom{A_O}{A_H}$ and covariance $\Sigma$, with prior $p \sim \mathscr{N}(\bar h, \Sigma_p)$
     and predicted covariance
     $\Sigma' := A \Sigma_p A^{\mathsf{T}} + \Sigma = \bigl(\begin{smallmatrix} \Sigma'_{OO} & \Sigma'_{OH} \\ \Sigma'_{HO} & \Sigma'_{HH} \end{smallmatrix}\bigr)$.
     Eq. (21) (`act2023.tex:1932`) cites the zero-mean Gaussian conditioning formula from Fritz
     (2020, Example 11.8) and `act2023.tex:1964` writes the update map on
     $S = \mathbb{R}^n \times \mathrm{PD}_n(\mathbb{R})$ (`act2023.tex:1938`) as
     $u((\bar h, \Sigma_p), o) = (\Sigma'_{HO} {\Sigma'_{OO}}^{-} o,\; \Sigma'_{HH} - \Sigma'_{HO} {\Sigma'_{OO}}^{-} \Sigma'_{OH})$,
     omitting the predicted-mean offset $A_H \bar h - \Sigma'_{HO} {\Sigma'_{OO}}^{-} A_O \bar h$
     when $\bar s = A \bar h = (A_O \bar h, A_H \bar h) \neq 0$. For $n = m = 1$, $A_O = 0$,
     $A_H = 1$, $\Sigma = I_2 \succ 0$, $\bar h = 1$, and $\Sigma_p = 1 \succ 0$, we have
     $\Sigma'_{HO} = 0$, so the unshifted expression returns posterior mean $0$ whereas
     $h' \sim \mathscr{N}(1, 2)$ is independent of $o$ and has posterior mean $1$, failing Eq. (19)
     (`act2023.tex:1966`).
   - Additionally, `act2023.tex:1905` allows general positive-semidefinite noise $\Sigma \succeq 0$
     while `act2023.tex:1938` takes $S = \mathbb{R}^n \times \mathrm{PD}_n(\mathbb{R})$. When
     $\Sigma$ is only positive semidefinite (e.g., $n = m = 1$, $A_O = A_H = 1$, $\Sigma = 0$, and
     $\Sigma_p = 1 \succ 0$), the generalized Schur complement
     $\Sigma'_{HH} - \Sigma'_{HO} {\Sigma'_{OO}}^{-} \Sigma'_{OH} = 1 - 1 = 0$ is positive
     semidefinite rather than strictly positive definite.
   - **Counterexamples (`KalmanFilter.lean`):**
     `Papers.arxiv_2305_02826.kalmanPaperUnshiftedMean_counterexample_eq_zero`,
     `Papers.arxiv_2305_02826.kalmanPosteriorMean_counterexample_eq_one`,
     `Papers.arxiv_2305_02826.not_kalman_jacobs_filtering_eq_paperUnshifted_pd`,
     `Papers.arxiv_2305_02826.not_exists_hom_bayesianFilterComb_paperUnshifted_pd`,
     `Papers.arxiv_2305_02826.kalmanPosteriorCov_noiseless_eq_zero`, and
     `Papers.arxiv_2305_02826.not_posDef_kalmanPosteriorCov_noiseless`.
   - **Repaired statements & witness (`KalmanFilter.lean`):**
     `Papers.arxiv_2305_02826.kalman_prediction_disintegration` and
     `Papers.arxiv_2305_02826.isConditional_kalman_prediction` (with affine-shifted mean
     $A_H \bar h + \Sigma'_{HO} {\Sigma'_{OO}}^{-} (o - A_O \bar h)$);
     `Papers.arxiv_2305_02826.kalmanFilterPSD`,
     `Papers.arxiv_2305_02826.kalman_jacobs_filtering_eq_psd`, and
     `Papers.arxiv_2305_02826.kalmanFilterToBayesianFilterPSD` for arbitrary $\Sigma \succeq 0$ on
     positive-semidefinite covariances; and `Papers.arxiv_2305_02826.posDef_kalmanPosteriorCov`,
     `Papers.arxiv_2305_02826.kalmanFilterPD`,
     `Papers.arxiv_2305_02826.kalman_jacobs_filtering_eq_pd`,
     `Papers.arxiv_2305_02826.kalmanFilterToBayesianFilterPD`, and positive witness
     `Papers.arxiv_2305_02826.kalmanFilterPD_positive_witness` on strictly positive-definite
     covariances when $\Sigma \succ 0$.

2. **Section 2.1 (`act2023.tex:2195–2212` in `arXiv:2305.02826v2`): Terminality of the nonparametric Bernoulli sampling generator on exchangeable generators**
   - In `act2023.tex:2195–2212`, the Jacobs–Staton de Finetti terminality claim is stated for the
     unrestricted generator category $\mathbf{Generator}(\{0,1\})$ (`act2023.tex:1990`) rather than the
     full subcategory $\mathbf{ExchangeableGenerator}(\{0,1\})$ of exchangeable generators
     (`act2023.tex:2152–2194`). Non-exchangeable generators such as a deterministic bit-toggle
     machine fail two-step marginal swap invariance and admit no morphism into
     $\mathrm{samp}_{\{0,1\}}^\circ$.
   - **Counterexamples (`DeFinettiObstruction.lean`):**
     `Papers.arxiv_2305_02826.marginalFst_generatorTwoStep_swap_of_hom`,
     `Papers.arxiv_2305_02826.isEmpty_isTerminal_sampGenerator_borelStoch_bool`,
     `Papers.arxiv_2305_02826.isEmpty_isTerminal_sampGeneratorStochBool`,
     `Papers.arxiv_2305_02826.isEmpty_isTerminal_combToMealy_sampGenerator_borelStoch_bool`, and
     `Papers.arxiv_2305_02826.isEmpty_isTerminal_combToMealy_sampGeneratorStochBool`.
   - **Repaired statements & witness (`ExchangeableGenerators.lean`, `DeFinettiTrajectory.lean`, `DeFinettiTerminality.lean`):**
     `Papers.arxiv_2305_02826.isTerminal_sampGeneratorExchStochBool` (in
     `Papers.arxiv_2305_02826.ExchangeableGenerator Stoch.{0} CategoryTheory.MarkovCategory.boolStoch`)
     and `Papers.arxiv_2305_02826.isTerminal_sampGeneratorExchBorelBool` (in
     `Papers.arxiv_2305_02826.ExchangeableGenerator CategoryTheory.MarkovCategory.BorelStoch.{0} (CategoryTheory.MarkovCategory.BorelStoch.of Bool)`),
     proved via Ionescu–Tulcea trajectory kernels and the strong law of large numbers, with
     non-degenerate 2-coin mixture witness
     `Papers.arxiv_2305_02826.nonempty_unique_hom_twoCoinMixtureExchBorel`.

3. **Section 2 (`act2023.tex:1749`), Proposition 3.2 (`act2023.tex:2290–2354`, Eqs. (28)–(29)), Appendix A.2 (`act2023.tex:2493–2558`, Eq. (35)), and Appendix A.5 (`act2023.tex:3550–3780`, Eqs. (43)–(45) in `arXiv:2305.02826v2`): Pointed / split-epimorphic input domain condition**
   - Cancelling $\varepsilon_I \colon I \to 1$ in Eq. (35) (`act2023.tex:2496–2557`) to conclude
     $\alpha^\bullet = f \mathbin{;} \beta^\bullet$ requires $\varepsilon_I$ to be split epimorphic
     (`CategoryTheory.IsSplitEpi`, e.g., via a point $1 \to I$, or
     `Nonempty (CategoryTheory.Kleisli.of I)` in `Papers.arxiv_2305_02826.Dist`). When
     $I = \varnothing$ and $O = \{0, 1\}$, any state map defines a comb morphism regardless of
     $\alpha^\bullet, \beta^\bullet$ and $\mathbf{CombMachine}(\varnothing, \{0,1\})$ is not equivalent
     to $\mathbf{MooreMachine}(\varnothing, \{0,1\})$. Moreover, in $\mathbf{Dist}$ with $I = \varnothing$
     and $O = \{0, 1\}$, an output-first controlled stochastic process $p = (p_{n+1})_{n \ge 0}$
     has arbitrary $p_1 \colon 1 \to O$ and unique $p_{n+2} \colon \varnothing \to O^{n+2}$ for
     $n \ge 0$, so $T \cong \Delta(\{0, 1\})$ has infinitely many elements while every
     deterministic map $S \to T$ trivially satisfies the comb morphism condition on
     $\varnothing \times S = \varnothing$; hence $(T, \omega)$ admits multiple morphisms from a
     1-state unifilar comb machine and is not terminal in $\mathbf{UnifilarComb}(\varnothing, \{0,1\})$.
   - **Counterexamples (`CartesianMoore.lean`, `DistTransducers.lean`):**
     `Papers.arxiv_2305_02826.emptyInputCombReadoutNe`,
     `Papers.arxiv_2305_02826.isEmpty_combEquivMoore_empty_bool`,
     `Papers.arxiv_2305_02826.isEmpty_unifilarCombEquivMoore_empty_bool`,
     `Papers.arxiv_2305_02826.not_isSplitEpi_discard_empty`,
     `Papers.arxiv_2305_02826.nontrivial_outputFirstCSP_empty_bool`, and
     `Papers.arxiv_2305_02826.isEmpty_isTerminal_transducerComb_empty_bool`.
   - **Repaired statements & witness (`Machines.lean`, `CartesianMoore.lean`, `FilteringAdjunction.lean`, `DistTransducers.lean`, `FilteringExamples.lean`):**
     `Papers.arxiv_2305_02826.CombMachine.Hom.readout_eq` and
     `Papers.arxiv_2305_02826.combEquivMoore` under `[CategoryTheory.IsSplitEpi ε[I]]` (with
     non-vacuity witness `Papers.arxiv_2305_02826.combEquivMoore_types_bool_roundtrip`);
     `Papers.arxiv_2305_02826.isTerminalTransducerCombDist` under
     `[Nonempty (CategoryTheory.Kleisli.of I)]` (with positive witness
     `Papers.arxiv_2305_02826.nonempty_unique_hom_transducerDist_noisyBit`); and
     `Papers.arxiv_2305_02826.unitTerminalUnifilarCombDist` /
     `Papers.arxiv_2305_02826.isTerminalUnitUnifilarCombDist` (the 1-state terminal unifilar comb
     machine on `Dist.of PUnit` when `IsEmpty (CategoryTheory.Kleisli.of I)` and
     `Nonempty (CategoryTheory.Kleisli.of O)`). Meanwhile,
     `Papers.arxiv_2305_02826.forgetUnifilarCombAdj`,
     `Papers.arxiv_2305_02826.jacobs_filtering_eq` (resolving marginalization at
     `act2023.tex:1749` unconditionally via `Papers.arxiv_2305_02826.CombMachine.Hom.gasSource_readout_eq`),
     and `Papers.arxiv_2305_02826.isTerminalTransducerMealyDist` hold unconditionally for all $I$.

4. **Appendix A.1 (Eq. (34), `act2023.tex:2475–2490` in `arXiv:2305.02826v2`): Vanishing and strict uniqueness of $f^\diamond$ outside the marginal support**
   - In Appendix A.1 (Eq. (34), `act2023.tex:2476–2487`; note that `dist-is-strongly-representable`
     is the subsection label for Appendix A.1 rather than Eq. (34)), after deriving
     $p_{x,a}(y) = f(x, y \mid a) / f^\bullet(x \mid a)$ for $f^\bullet(x \mid a) > 0$ (Eq. (33)),
     the `otherwise` branch ($f^\bullet(x \mid a) = 0$) is described as "arbitrary" subject to
     $\sum_{x,p} f^\diamond(x, p \mid a) = 1$, and `act2023.tex:2489` states that all choices for
     $f^\diamond$ are $f^\bullet$-g.a.s. equal. However, any $g \colon A \to X \otimes PY$
     satisfying $g \mathbin{;} (\mathrm{id}_X \otimes \mathrm{samp}_Y) = f$ has $X$-marginal
     $\sum_{p \in PY} g(x, p \mid a) = f^\bullet(x \mid a)$, so nonnegativity forces
     $g(x, p \mid a) = 0$ identically whenever $f^\bullet(x \mid a) = 0$. Thus $f^\diamond$ itself
     is strictly unique (as required by Eq. (5)), whereas conditionals $c(\cdot \mid x, a)$ may vary
     outside the marginal support (all being $f^\bullet$-g.a.s. equal). Strong representability of
     $\mathbf{Dist}$ holds unconditionally.
   - **Witness and statements (`DistCategory.lean`):**
     `Papers.arxiv_2305_02826.dist_no_nonzero_outside_marginal_support_bool`,
     `Papers.arxiv_2305_02826.dist_eq_zero_outside_marginal_support`,
     `Papers.arxiv_2305_02826.dist_eq_zero_outside_marginal_support_of_comp_samp`,
     `Papers.arxiv_2305_02826.distCondDist_unique`, and
     `Papers.arxiv_2305_02826.instStronglyRepresentableMarkovCategoryDist`.

## Section-to-Module Mapping

| Paper section (`act2023.tex`) | Lean module | Main results formalized (in `Papers.arxiv_2305_02826` unless qualified) |
| :--- | :--- | :--- |
| Section 1.1 & Appendix A.1 (Eqs. (30)–(34)) | `Papers/arxiv_2305_02826/DistCategory.lean` | `stdSimplexMonad`, `Dist`, Markov category instances, `deterministic_dist_iff`, `instStronglyRepresentableMarkovCategoryDist`, `distCondDist_unique`, and marginal-support vanishing (`dist_eq_zero_outside_marginal_support`) |
| Section 1.1 (Def. 1.2, Eq. (3)), Section 2 (Defs. 2.1–2.4, Eqs. (7)–(9)) & Appendix A.2 (Eq. (35)) | `Papers/arxiv_2305_02826/Machines.lean` | `gasSource`, `IsGASEq`, `MealyMachine`, `CombMachine`, `combToMealy`, `CombMachine.IsUpdateMap`, `UnifilarMealy`, `UnifilarComb`, `forgetUnifilarMealy`, `forgetUnifilarComb`, `CombMachine.Hom.gasSource_readout_eq`, and `CombMachine.Hom.readout_eq` |
| Section 2 (Moore & Cartesian remarks) & Appendix A.2 | `Papers/arxiv_2305_02826/CartesianMoore.lean` | `MooreMachine`, Cartesian equivalences (`mealyEquivUnifilarMealy`, `combEquivUnifilarComb`, `combEquivMoore`, `unifilarCombEquivMoore`), separating `Stoch.{0}` witnesses, and empty-input sharpness (`emptyInputCombReadoutNe`, `isEmpty_combEquivMoore_empty_bool`, `isEmpty_unifilarCombEquivMoore_empty_bool`) |
| Section 2 (Def. 2.5, Prop. 2.6, Thm. 2.7, Eqs. (10)–(20)) & Section 3 (monad algebra) | `Papers/arxiv_2305_02826/FilteringAdjunction.lean` | `bayesianFilterComb`, `forgetUnifilarCombAdj` ($F \dashv B$ with unit `CategoryTheory.MarkovCategory.dirac` and counit `CategoryTheory.MarkovCategory.samp`), `beliefMDP`, unconditional Jacobs filtering equations (`jacobs_filtering_eq`, `jacobs_filtering_mealy_eq`), `bayesianFilterMealy`, `forgetUnifilarMealyAdj`, and unique terminal Eilenberg–Moore algebras (`terminalExpectedBehaviourAlgebraComb`, noting the typographical $F \mathbin{;} B$ for $B \mathbin{;} F$ at `act2023.tex:2367`) |
| Appendix A.3 (Eqs. (36)–(38)) | `Papers/arxiv_2305_02826/SequenceFiltering.lean` | Iterated monoidal powers via `TauCeti.tensorPow`, `MealyMachine.seqStep`, `chainedUpdate`, `seqJointRun`, general unifilar chained-conditional theorems (`UnifilarMealy.isConditionalDeterministic_seqStep`), and sequence Bayesian filtering (`isConditional_seqJointRun_chainedUpdate_samp`, `isGASEq₂_detLift_chainedUpdate_samp`) |
| Section 2.1 (Eqs. (22)–(26)) & Appendix A.4 (Eqs. (39)–(42)) | `Papers/arxiv_2305_02826/BayesianInference.lean` | `Generator`, `UnifilarGenerator`, terminal-input equivalences `combUnitInputEquivMealy` & `unifilarCombUnitInputEquivMealy` (noting the typographical $\mathbf{UnifilarMachine}(1, X)$ for $\mathbf{CombMachine}(1, X)$ at `act2023.tex:1990`), `statModelComb` ($f^\circ$, Eq. (22)), `bayesUpdateMap` & `isGASEq_bayesUpdateMap_of_isUpdateMap` ($\mathrm{Bayes}_f =_{\mathrm{g.a.s.}} (f^\dagger_{\mathrm{samp}})^\square$, Eq. (23)), `IsConjugatePrior` (Eq. (24)), `sampGenerator` ($\mathrm{Bayes}_X$, Eq. (25)), and exchangeability (`isExchangeable_statModelComb`, `isExchangeable_bayesianFilter`, Eq. (26)) |
| Section 2.1 (de Finetti obstruction) | `Papers/arxiv_2305_02826/DeFinettiObstruction.lean` | General Markov-category obstruction (`marginalFst_generatorTwoStep_swap_of_hom`) and counterexamples refuting unrestricted $\mathbf{Generator}(\{0, 1\})$ terminality in `CategoryTheory.MarkovCategory.BorelStoch.{0}`, `Stoch.{0}`, and `MealyMachine` |
| Section 2.1 (exchangeable generators & SLLN readout) | `Papers/arxiv_2305_02826/ExchangeableGenerators.lean` | Full subcategory `ExchangeableGenerator`, shift-invariant empirical-frequency readout `empFreqBool`, `map_empFreqBool_deFinettiBarycenter`, and $n$-step exchangeable runs `generatorRun` |
| Section 2.1 (Ionescu–Tulcea trajectory kernel) | `Papers/arxiv_2305_02826/DeFinettiTrajectory.lean` | `pathKernel`, `pathKernel_oneStep`, `map_prefixProj_succ_of_oneStep`, and `exchangeableLaw_pathKernel` |
| Section 2.1 (repaired Jacobs–Staton terminality) | `Papers/arxiv_2305_02826/DeFinettiTerminality.lean` | `isTerminal_sampGeneratorExchStochBool`, `isTerminal_sampGeneratorExchBorelBool`, and 2-coin mixture witness `nonempty_unique_hom_twoCoinMixtureExchBorel` |
| Section 2 (Example 2.8, Eq. (21)) & Section 3 (`CategoryTheory.MarkovCategory.BorelStoch` non-existence) | `Papers/arxiv_2305_02826/KalmanFilter.lean` | `kalmanDynamicalMachine`, `kalman_prediction_disintegration`, `kalmanFilterPSD`, `kalmanFilterPD`, `kalmanFilterToBayesianFilterPSD`, `kalmanFilterToBayesianFilterPD`, Example 2.8 counterexamples, positive witness `kalmanFilterPD_positive_witness`, Borel–Cantor diagonalization (`isEmpty_isTerminal_unifilarMealy_borelStoch_real_bool`), and `BorelStochCountableTransducerConjecture` |
| Section 3 (Def. 3.1, Prop. 3.2, Eqs. (27)–(29)) & Appendix A.5 (Eqs. (43)–(45)) | `Papers/arxiv_2305_02826/DistTransducers.lean` | `OutputFirstCSP`, `InputFirstCSP` (noting the diagram wire-index label $n$ vs $n-1$ at `act2023.tex:2253, 2270`), `transducerUnifilarCombDist`, `isTerminalTransducerCombDist` (`[Nonempty (CategoryTheory.Kleisli.of I)]`), empty-input counterexample & 1-state repair (`isEmpty_isTerminal_transducerComb_empty_bool`, `isTerminalUnitUnifilarCombDist`), unconditional Mealy terminality (`isTerminalTransducerMealyDist`), and convex mixtures (`OutputFirstCSP.mixture`, `terminalFrom_bayesianFilterTransducerCombDist`) |
| Section 2, Section 2.1, Section 3, Appendices A.3–A.4 (witnesses) | `Papers/arxiv_2305_02826/FilteringExamples.lean` | Concrete non-degenerate `Dist.{0}` witnesses (`noisyBitCombDist`, `not_deterministic_beliefMDP_noisyBitCombDist`, `bscBayesInv`, `noisyBitPriorGenerator`, `noisyBitInterpretationComb`, `transducerExpectedBehaviourAlgebra_a_apply`, `noisyBitExpectedBehaviourAlgebra`, `isConditional_seqJointRun_noisyBit_two`, `nonempty_unique_hom_transducerDist_noisyBit`) |
| Top-level umbrella | `Papers/arxiv_2305_02826/` | Re-exports all thirteen modules of the formalization |
