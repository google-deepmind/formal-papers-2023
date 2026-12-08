# Elementary Proof of QAOA Convergence (`arXiv:2302.04968`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of *Elementary Proof of QAOA Convergence* by Lennart Binkowski, Gereon
Koßmann, Timo Ziegler, and René Schwonnek (`arXiv:2302.04968`). Every definition, lemma,
proposition, corollary, and theorem in the source paper (`main.tex`) is proved
unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`), with
two minor statement refinements documented in [`## Formalization Notes`](#formalization-notes).

## Source & Attribution

- **Title**: *Elementary Proof of QAOA Convergence*
- **Author(s)**: Lennart Binkowski, Gereon Koßmann, Timo Ziegler, René Schwonnek
- **Copyright**: Copyright © 2023 Lennart Binkowski, Gereon Koßmann, Timo Ziegler, René Schwonnek (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2302.04968 (`arXiv:2302.04968v1`); DOI: https://doi.org/10.1088/1367-2630/ad59bb
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Module Structure

All declarations live under `namespace Papers.arxiv_2302_04968` and are re-exported by
`Papers/arxiv_2302_04968/`:

- `Papers/arxiv_2302_04968/Defs.lean`: Combinatorial optimization problems (`CombinatorialOptProblem`),
  qubit Hilbert space (`QubitSpace N`), feasible and optimal subspaces (`solutionSpace`,
  `optimalSpace`), phase separator Hamiltonians and gates (Definition 1), coordinate
  irreducibility (Definition 3), mixer Hamiltonians (Definition 5), mixing families
  (Definition 8), simultaneous and sequential mixers (Definition 10), QAOA circuits/states,
  linearly interpolating Hamiltonians, and quasi-adiabatic evolution built on
  `TauCeti.dysonSeriesLeft`.
- `Papers/arxiv_2302_04968/PerronMixing.lean`: Perron–Frobenius theorem (Theorem 4, built on
  `TauCeti.LinearAlgebra.Matrix.PerronFrobenius`), diagonal perturbations of irreducible
  matrices (Corollary 6), mixing-family vs. sum-mixer equivalence (Proposition 9, with forward
  direction, sharp biconditional, and counterexample to the literal converse), simplicity of
  the largest eigenvalue of `H_{lin(B,C)}(t)|_𝒮` on `[0, 1)`, and standard unconstrained QAOA
  mixer properties.
- `Papers/arxiv_2302_04968/Adiabatic.lean`: Unitary evolution ODE and Teufel's adiabatic
  theorem without a spectral gap condition (Theorem 2).
- `Papers/arxiv_2302_04968/KatoSplitting.lean`: Local real-analytic spectral splitting
  (Kato's Theorem II.6.1 for real symmetric families, using
  `TauCeti.Analysis.InnerProductSpace.Spectral.Projection` and
  `TauCeti.Analysis.InnerProductSpace.Positive.FunctionalCalculus`).
- `Papers/arxiv_2302_04968/AnalyticPerturbation.lean`: Global `C^ω` continuation of a simple
  largest eigenvalue on `[0, 1]`, complexification lift, and construction of the `C²`
  top-eigenvalue projection curve `P₁(t)` for `H_{lin(B,C)}(t)|_𝒮`.
- `Papers/arxiv_2302_04968/Trotter.lean`: Unitary product approximation (Lemma 11), time
  discretization of quasi-adiabatic evolution, and the multivariate Lie–Trotter product formula.
- `Papers/arxiv_2302_04968/Convergence.lean`: Convergence of QAA (Theorem 7 in sharp projection
  and distance forms, plus a counterexample to literal vector convergence), convergence of QAOA
  for simultaneous and sequential mixers (Theorem 12), specialization to original unconstrained
  QAOA, and a non-degenerate constrained 2-qubit joint witness.

## Formalized Results

| Paper item (`main.tex`) | Label | Lean declaration(s) |
| :--- | :--- | :--- |
| Definition 1 (`main.tex:247-257`) | `definition:PhaseSeparator` | `Papers.arxiv_2302_04968.IsPhaseSeparatorHamiltonian`, `phaseSeparatorGate`, `objectiveHamiltonian_isPhaseSeparator` |
| Theorem 2 (`main.tex:270-285`) | `theorem:AdiabaticTheorem` | `Papers.arxiv_2302_04968.adiabatic_theorem` |
| Definition 3 (`main.tex:293-296`) | `definition:Irreducibility` | `Papers.arxiv_2302_04968.IsCoordIrreducible` |
| Theorem 4 (`main.tex:298-300`) | `theorem:PerronFrobenius` | `Papers.arxiv_2302_04968.perron_frobenius` |
| Definition 5 (`main.tex:305-307`) | `definition:Mixer` | `Papers.arxiv_2302_04968.IsMixerHamiltonian` |
| Corollary 6 (`main.tex:311-314`) | `corollary:IrreducibleMatrices` | `Papers.arxiv_2302_04968.isCoordIrreducible_diag_add` |
| Theorem 7 / QAA (`main.tex:316-323`) | `theorem:ConvergenceOfQAA` | `Papers.arxiv_2302_04968.qaa_convergence_projection`, `qaa_convergence_dist`, `qaa_limit_not_exists_counterexample` |
| Definition 8 (`main.tex:399-401`) | `definition:MixingFamily` | `Papers.arxiv_2302_04968.IsMixingFamily` |
| Proposition 9 (`main.tex:413-415`) | `proposition:EquivalenceOfMixingProperties` | `Papers.arxiv_2302_04968.isMixerHamiltonian_sum_of_isMixingFamily`, `isMixingFamily_iff_isMixerHamiltonian_sum`, `not_isMixingFamily_of_isMixerHamiltonian_sum_counterexample` |
| Definition 10 (`main.tex:467-477`) | `definition:Mixer2` | `Papers.arxiv_2302_04968.simultaneousMixer`, `sequentialMixer` |
| Lemma 11 (`main.tex:490-500`) | `lemma:ProductApproximation` | `Papers.arxiv_2302_04968.unitary_prod_approx` |
| Theorem 12 / QAOA (`main.tex:516-528`) | `theorem:ConvergenceOfQAOA` | `Papers.arxiv_2302_04968.qaoa_convergence_simultaneous`, `qaoa_convergence_sequential`, `standard_qaoa_convergence` |
| Joint non-vacuity witness | — | `Papers.arxiv_2302_04968.constrained_two_qubit_joint_witness` |

## Formalization Notes

During formalization of `arXiv:2302.04968` (`main.tex`), two
statements required minor sharpening relative to their literal wording; in both cases the
intended mathematical content and all downstream theorems hold verbatim.

1. **Global dynamical phase in the QAA convergence statement
   (`theorem:ConvergenceOfQAA`, Theorem 7, `main.tex:316-323` and proof `main.tex:357-358`).**
   Equation (13) literally writes $\lim_{T \to \infty} U_T(1)\ket{\iota} \in \mathcal{S}_{\mathrm{opt}}$,
   and the proof step at `main.tex:358` rewrites $\lim_{T \to \infty} (\mathbb{1} - P_1(1)) U_T(1)\ket{\iota} = 0$
   as $\lim_{T \to \infty} U_T(1)\ket{\iota} = P_1(1) \lim_{T \to \infty} U_T(1)\ket{\iota}$.
   However, the state $U_T(1)\ket{\iota}$ accumulates a dynamical global phase
   $e^{-i T \int_0^1 \lambda_{\max}(t)\,dt}$ that oscillates as $T \to \infty$, so the vector
   limit $\lim_{T \to \infty} U_T(1)\ket{\iota}$ need not exist in $\mathcal{H}$.
   - **Witness**: `Papers.arxiv_2302_04968.qaa_limit_not_exists_counterexample` constructs an
     unconstrained 1-qubit COP with constant objective $f \equiv 1$, standard mixer $B = \sigma_x$,
     phase separator $C = \mathbb{1}$, and unit-norm highest energy state $\ket{\iota} = \ket{+}$,
     for which all hypotheses of Theorem 7 hold while
     $U_T(1)\ket{+} = e^{-i T}\ket{+}$ has no limit as $T \to \infty$.
   - **Sharp statements proved**: `Papers.arxiv_2302_04968.qaa_convergence_projection` proves
     the exact conclusion established at `main.tex:357` and consumed in the proof of QAOA
     convergence (`main.tex:535`), namely
     $\lim_{T \to \infty} (\mathbb{1} - P_{\mathrm{end}}) U_T(1)\ket{\iota} = 0$ for a nonzero
     orthogonal projection $P_{\mathrm{end}}$ with $\operatorname{im}(P_{\mathrm{end}}) \subseteq \mathcal{S}_{\mathrm{opt}}$,
     and `Papers.arxiv_2302_04968.qaa_convergence_dist` deduces
     $\lim_{T \to \infty} \operatorname{dist}(U_T(1)\ket{\iota}, \mathcal{S}_{\mathrm{opt}}) = 0$.

2. **Converse direction of mixing-family equivalence
   (`proposition:EquivalenceOfMixingProperties`, Proposition 9, `main.tex:413-415`).**
   The proposition states that a family of Hamiltonians $\{B_i\}_{i \in I}$ is a mixing family
   if and only if $B_I = \sum_{i \in I} B_i$ is a mixer Hamiltonian. The forward direction holds
   unconditionally (`Papers.arxiv_2302_04968.isMixerHamiltonian_sum_of_isMixingFamily`), which
   is the direction used in Theorem 12 (`main.tex:532`). For the converse, non-negativity and
   feasibility-preservation of the sum $B_I$ do not force each individual summand $B_i$ to be
   entrywise non-negative or feasibility-preserving (negative entries can cancel in the sum).
   - **Witness**: `Papers.arxiv_2302_04968.not_isMixingFamily_of_isMixerHamiltonian_sum_counterexample`
     exhibits an unconstrained 1-qubit COP with self-adjoint operators $B_0 = 2\sigma_x$ and
     $B_1 = -\sigma_x$ whose sum $B_0 + B_1 = \sigma_x$ is a mixer Hamiltonian while $\{B_0, B_1\}$
     is not a mixing family because $B_1$ has negative matrix entries.
   - **Sharp statement proved**: `Papers.arxiv_2302_04968.isMixingFamily_iff_isMixerHamiltonian_sum`
     proves the exact equivalence assuming each $B_i$ is self-adjoint, preserves $\mathcal{S}$,
     and is entrywise non-negative on $\mathcal{S}$.

3. **Non-vacuity.** `Papers.arxiv_2302_04968.constrained_two_qubit_joint_witness` jointly
   instantiates all hypotheses of Theorems 7 and 12 on a strictly constrained 2-qubit COP with
   three feasible bitstrings, two degenerate optimal solutions (producing a level crossing at
   $t = 1$), a non-commuting 2-element mixing family with individually reducible terms, and an
   explicit unit-norm highest energy state.
