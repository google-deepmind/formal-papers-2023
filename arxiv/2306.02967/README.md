# Synthesis of Distributed Protocols by Enumeration Modulo Isomorphisms

> This formalization is of v2 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of the theoretical results in Sections 2–4 of Derek Egolf and Stavros Tripakis, *Synthesis of Distributed Protocols by Enumeration Modulo Isomorphisms* (`arXiv:2306.02967v2`). All definitions, algorithms, lemmas, properties, and theorems are formalized unconditionally under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) inside `namespace Papers.arxiv_2306_02967`. Section 5 and the Appendix present empirical synthesis experiments (ABP and 2PC benchmarks) and protocol diagrams rather than formal theorems and are outside the formal scope.

## Source & Attribution

- **Title**: *Synthesis of Distributed Protocols by Enumeration Modulo Isomorphisms*
- **Author(s)**: Derek Egolf, Stavros Tripakis
- **Copyright**: Copyright © 2023 Derek Egolf, Stavros Tripakis (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2306.02967 (`arXiv:2306.02967v2`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Architecture & Upstream Reuse

The formalization builds directly on canonical upstream libraries without duplicating them:

- **Labeled Transition Systems and infinite runs**: `Cslib.Automata.NA` (extending `Cslib.LTS` with initial states `start : Set Q`), `Cslib.Automata.NA.Run`, `Cslib.LTS.OmegaExecution` (`extract_mTr`, `flatten_mTr`, `append`), and `Cslib.ωSequence`.
- **Propositional logic syntax and semantics**: `Cslib.Logic.PL.Proposition`, `Cslib.Logic.PL.Proposition.subst`, `Cslib.Logic.finiteAnd`, `Cslib.Logic.finiteOr`, and `Cslib.Logic.PL.Proposition.eval`.
- **State permutations**: `Equiv.Perm` and `Equiv.Perm.ofSubtype` from `Mathlib`.

### Modules

- `Papers/arxiv_2306_02967/`: Top-level export umbrella.
- `Papers/arxiv_2306_02967/PropLogic.lean`: Boolean satisfaction, finite conjunction/disjunction (`bigAnd`, `bigOr`), syntactic variable renaming (`renameVars`), exact assignment formulas (`exactFormula`), and equivalence-class formulas (`eqClassFormula`).
- `Papers/arxiv_2306_02967/LTS.lean`: LTS infinite trace language `traceLanguage`, completions `IsCompletion`, state permutations `IsPermOn` and `defaultPermutableStates`, LTS isomorphisms `IsomorphicUpTo`/`Isomorphic`, equivalence-relation and trace-preservation lemmas, propositional transition encoding `TransVar` and `completionFormula`, assignment isomorphisms `AsgnIso`, and Problems 1–5.
- `Papers/arxiv_2306_02967/GCG.lean`: Proper generalizers `IsProper`, GCG execution state `GCGState`, small-step operational semantics `GCGStep`/`GCGPartialRun`/`GCGCompleteRun` of Algorithm 1, termination (step bound, non-existence of infinite runs, well-founded accessibility), soundness and completeness, and terminating oracle-driven execution `execGCG`.
- `Papers/arxiv_2306_02967/GCGIso.lean`: Standing invariance predicates, Algorithm 2 (`GCGIsoStep`, `GCGIsoPartialRun`, `GCGIsoCompleteRun`, `execGCGIso`), Properties 1–4 (`PropertySol`, `PropertyCand`, `PropertyGen`, `PropertyPru`), inverse generalizer and invertibility (`invGeneralizer`, `IsInvertible`, `IsInvertibleOnBad`), equivalence closure `equivClosure`, and permuters (`IsPermuter`, `IsStrongPermuter`, `permuterClosure`).
- `Papers/arxiv_2306_02967/ConcreteLTS.lean`: Syntactic state-permutation action (`permuteVar`, `permuteAsgn`, `permuteFormula`), model-set image theorem, equivariant generalizers and invertibility, concrete safety and reachable-bad-lasso liveness generalizers (`gammaSafe`, `gammaLive`, `gammaLTS`) with finite-state Büchi lasso equivalence (`noBadLasso_iff_no_infOcc_run`), concrete syntactic permuter (`permLTS`, `permClosureLTS`), and end-to-end correctness theorem `concrete_lts_permuter_full_correctness`.
- `Papers/arxiv_2306_02967/Witnesses.lean`: Exact syntactic verification of the 4-state Section 4.4 example (`optExample_permuteFormula_eq`), joint intended-domain non-vacuity witness (`headline_joint_nonvacuity_witness`), and compiling counterexample (`thm_permuter_unconstrained_invertible_counterexample`).

## Main Results & Paper Correspondence

| Paper item (`arXiv:2306.02967v2`) | Lean declaration(s) in `Papers.arxiv_2306_02967` |
| :--- | :--- |
| Problems 1–4 (Section 2) | `IsModelChecker`, `SolvesSynthesis`, `SolvesCompletion`, `SolvesCompletionEnum` |
| Algorithm 1 (Section 3.1) | `GCGStep`, `GCGPartialRun`, `GCGCompleteRun`, `execGCG` |
| Lemma 1 (Section 3.1) | `gcg_step_bound`, `gcg_no_infinite_run`, `gcg_acc_init`, `execGCG_completeRun` |
| Theorem 1 (Section 3.1) | `gcg_sound`, `gcg_complete`, `gcg_sol_eq`, `gcg_solves_completionEnum` |
| Section 3.2 LTS encoding & $\gamma_{\mathrm{LTS}}$ | `TransVar`, `ltsOfAsgn`, `completionFormula`, `satisfies_completionFormula_iff`, `gammaSafe`, `gammaLive`, `gammaLTS`, `gammaSafe_isProper`, `gammaLTS_isProper` |
| Lemma 2 (Section 4.1) | `isomorphicUpTo_equivalence`, `isomorphic_equivalence`, `asgnIso_equivalence` |
| Lemma 3 (Section 4.1) | `isomorphicUpTo_traceLanguage_eq`, `isomorphic_traceLanguage_eq`, `traceSpec_isoInvariant` |
| Problem 5 (Section 4.2) | `SolvesCompletionEnumModIso`, `gcgIso_solves_completionEnumModIso` |
| Algorithm 2 (Section 4.2) | `GCGIsoStep`, `GCGIsoPartialRun`, `GCGIsoCompleteRun`, `execGCGIso` |
| Property 1 (Section 4.3) | `PropertySol`, `propertySol_iff_ncard_le_one`, `gcgIso_property_sol` |
| Property 2 (Section 4.3) | `PropertyCand`, `propertyCand_iff_ncard_le_one`, `propertyCand_imp_sol` |
| Property 3 & Theorem 2 (Section 4.3) | `PropertyGen`, `MaintainsPropertyGen`, `gcgIso_property_cand_of_gen` |
| Property 4 & Theorem 3 (Section 4.3) | `PropertyPru`, `invGeneralizer`, `IsInvertible`, `gcgIso_property_pru_of_gen`, `gcgIso_property_pru_of_gen_onBad` |
| Theorem 4 (Section 4.4) | `thm_correctness` |
| Theorem 5 (Section 4.4) | `thm_properties123` |
| Theorem 6 (Section 4.4) | `equivClosure_isInvertible`, `thm_property4` |
| Theorem 7 (Section 4.4) | `thm_permuter_correctness`, `thm_permuter_properties123`, `thm_permuter_property4_invariant`, `thm_permuter_invertibleOnBad`, `thm_permuter_invertible_of_strongPermuter` |
| Section 4.4 syntactic permuter $\pi_{\mathrm{LTS}}$ | `permuteFormula`, `eval_permuteFormula`, `models_permuteFormula_eq_image`, `permLTS`, `permLTS_isStrongPermuter`, `permClosureLTS_equiv_equivClosure`, `concrete_lts_permuter_full_correctness`, `optExample_permuteFormula_eq` |

## Formalization Notes

### Theorem 7 (Section 4.4, `arXiv:2306.02967v2`) and Unconstrained Invertibility

In Section 4.4, a permuter $\pi$ is specified only on violating completions:
$\forall \rho \vDash \Phi, \forall \sigma \simeq \rho,\, M_\rho \nvDash \psi \to \pi(\rho, \gamma(\sigma)) \equiv \gamma(\rho)$.
In the proof of Theorem 7, the authors write that $\gamma_\pi(\rho) \equiv \overset{\simeq}{\gamma}(\rho)$ for any $\rho$, and conclude that Theorems 4, 5, and 6 all transfer to $\gamma_\pi$.

Under the literal definition of the inverse generalizer $\gamma^{-1}(\tau)$ over all assignments (Section 4.3) and the guarded permuter condition (Section 4.4), every operational property of $\mathrm{gcg}_\simeq[\Phi, \psi, \gamma_\pi]$ transfers unconditionally because the algorithm invokes $\gamma_\pi(\rho)$ only when $\rho \vDash \Phi$ and $M_\rho \nvDash \psi$:

- `Papers.arxiv_2306_02967.thm_permuter_correctness` (soundness, termination, completeness modulo isomorphisms),
- `Papers.arxiv_2306_02967.thm_permuter_properties123` (Properties 1, 2, and invariant Property 3), and
- `Papers.arxiv_2306_02967.thm_permuter_property4_invariant` (invariant Property 4)

all hold without extra assumptions. However, on correct completions ($M_\rho \vDash \psi$), `IsPermuter` imposes no constraint on $\pi(\rho, \cdot)$, so the unguarded equivalence $\gamma_\pi(\rho) \equiv \overset{\simeq}{\gamma}(\rho)$ and unconstrained invertibility of $\gamma_\pi$ (Theorem 6, Part 1) do not follow in full generality. We prove the compiling counterexample `Papers.arxiv_2306_02967.thm_permuter_unconstrained_invertible_counterexample` under standard Lean axioms on a 3-state LTS (`Fin 3`, initial state `0`, permutable states `{1, 2}`) with trace-safety specification $\llbracket M \rrbracket \subseteq \emptyset$ and base generalizer $\gamma_{\mathrm{safe}}$, satisfying every standing and local hypothesis.

Two sharp repairs restore Part 1 of Theorem 6 for $\gamma_\pi$:

1. Restricting invertibility to violating completions (`IsInvertibleOnBad`, which is all that Theorem 3 consumes): proved unconditionally under `IsPermuter` in `Papers.arxiv_2306_02967.thm_permuter_invertibleOnBad`.
2. Requiring the unguarded permuter equivalence $\pi(\rho, \gamma(\sigma)) \equiv \gamma(\rho)$ for all $\rho$ and $\sigma \simeq \rho$ (`IsStrongPermuter`): proved in `Papers.arxiv_2306_02967.thm_permuter_invertible_of_strongPermuter`. In particular, the concrete syntactic LTS permuter `permLTS` satisfies `IsStrongPermuter` (`permLTS_isStrongPermuter`), so the concrete instantiation `concrete_lts_permuter_full_correctness` enjoys unconstrained invertibility of $\gamma_\pi$ as well as all Properties 1–4.

### Set of Pruned Assignments (`GCGState.pruned`)

In Section 3.1, a parenthetical remark writes $\mathsf{Pruned} = \llbracket \Phi \rrbracket \setminus \mathsf{Cand}$ at termination, while Properties 3 and 4 (Section 4.3) require that a generalized bad candidate $\sigma \in \mathsf{Cand} \setminus \mathsf{Sol}$ is included in $\mathsf{Pruned}$ (by self-inclusion $\sigma \vDash \gamma(\sigma)$) and that only returned solutions $\tau' \in \mathsf{Sol}$ are exempted in Property 4. Defining `GCGState.pruned Φ₀ st` as `{ τ | Satisfies Φ₀ τ ∧ ¬ Satisfies st.formula τ ∧ τ ∉ st.sol }` matches the operational pruning steps and satisfies Properties 3 and 4 cleanly, with `st.pruned Φ₀ = models Φ₀ \ st.sol` upon termination.
