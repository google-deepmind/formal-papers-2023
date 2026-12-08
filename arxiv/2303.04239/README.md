# Yet Another Quantitative Harris Theorem (`arXiv:2303.04239`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Christopher DuPre, *Yet Another Quantitative Harris Theorem* (`arXiv:2303.04239`), compiled from `YetAnotherQuantiativeHarrisTheorem.tex` (322 lines).

## Formalization Notes

Source: `YetAnotherQuantiativeHarrisTheorem.tex` (`arXiv:2303.04239`, Christopher DuPre, *Yet Another Quantitative Harris Theorem*).

### 1. Statement Discrepancy in Corollary 2.4 (`MainCor`, `YetAnotherQuantiativeHarrisTheorem.tex:112–130`)

### Compiled Statement

Corollary 2.4 (`MainCor`, `YetAnotherQuantiativeHarrisTheorem.tex:112–130`) assumes:

1. $\sup_{x \in C} \mathbb{E}_x\left[\sum_{k=0}^{\tau_C - 1} V(\Phi^k) r_1^k\right] \le M_0 < \infty$ for some $r_1 > 1$, and
2. $\inf_{x \in C} \mathbb{P}_x\{\tau_B \le N_0\} \ge c$ for some $N_0 \ge 1$ and $c > 0$,

and concludes for arbitrary initial state $x$ that for every $r_2 < \rho$ there exists $D$ depending only on $(r_1, M_0, c, N_0, r_2)$ such that
$$\frac{\mathbb{E}_x[r_2^{\tau_B}] - 1}{r_2 - 1} \le \mathbb{E}_x\left[\sum_{k=0}^{\tau_B - 1} V(\Phi^k) r_2^k\right] \le D V(x).$$

### Discrepancy and Counterexample

Because both hypotheses constrain only trajectories starting in $C$, nothing in the literal hypotheses of Corollary 2.4 prevents trajectories starting at $x \notin C$ from never reaching $C$ or $B$.

* **Formal counterexample (`Papers.arxiv_2303_04239.mainCor_counterexample`, in `ReturnStopping.lean`)**: verified under standard Lean axioms (`propext`, `Classical.choice`, `Quot.sound`) on the two-state space `Bool` with the identity Markov kernel `Kernel.id`, `C = B = {false}`, `V ≡ 1`, `r₁ = 2`, `M₀ = 1`, `N₀ = 1`, and `c = 1`. Every stated hypothesis of Corollary 2.4 holds on `C`, yet starting from `x = true ∉ C`, `firstReturnTime {false} = ⊤` `ℙ_true`-almost surely and
  `∫⁻ ω, weightedSumUpTo V r₂ (firstReturnTime B ω) ω ∂markovChainLaw (Measure.dirac true) κ = ⊤`
  for every `r₂ > 1`.

### Adjusted formulations and Downstream Completeness

Both Appendices B and C actually apply Corollary 2.4 in settings where a Foster–Lyapunov drift condition (`Theorem 2.3`, `CReturnTimes`) gives a global return-time bound on `τ_C` for every `x`. Accordingly, `TransferTools.lean` formalizes three adjusted formulations under standard Lean axioms:

1. **`Papers.arxiv_2303_04239.mainCor_on_set`** (and `lintegral_weightedReturnSum_le_on_set`): under the exact literal hypotheses of Corollary 2.4, the geometric return-time transfer bound holds for all `x ∈ C` with explicit rate `mainCorRate r₁ M₀ c N₀ > 1` and constant `mainCorSetConst M₀ c N₀ r₂`.
2. **`Papers.arxiv_2303_04239.mainCor_global`** (and `lintegral_weightedReturnSum_le_global`): adding a global `τ_C` moment bound `∀ x, ∫⁻ ω, weightedSumUpTo V r₁ (firstReturnTime C ω) ω ∂ℙ_x ≤ ENNReal.ofReal (M₁ * V x)` yields the global transfer bound for all `x : S` with explicit constant `mainCorConst M₀ M₁ c N₀ r₂`.
3. **`Papers.arxiv_2303_04239.mainCor_of_drift`**: combines Theorem 2.3 (`cReturnTimes`) and `mainCor_global` whenever `IsFosterDrift κ V lam b C`, `IsQuantPetite κ C B N₀ c`, and `∀ x ∈ C, V x ≤ M_C` hold, recovering every downstream application in Appendix B (`KendallRenewal.lean`), Appendix C (`SplitChain.lean`), and Theorem 2.1 (`HarrisTheorem.lean`).

## Source & Attribution

- **Title**: *Yet Another Quantitative Harris Theorem*
- **Author(s)**: Christopher DuPre
- **Copyright**: Copyright © 2023 Christopher DuPre (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2303.04239v1 (`arXiv:2303.04239v1`); arXiv math.PR (2023)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion [Formalization Notes](#formalization-notes) files are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Formalization Scope and Verification

* **Namespace & Axioms**: All declarations reside inside `namespace Papers.arxiv_2303_04239` and are verified under **standard Lean axioms** (`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s.
* **Coverage**: Formalizes every definition, intermediate construction, lemma, theorem, and corollary in Section 2 and Appendices A–C of `YetAnotherQuantiativeHarrisTheorem.tex`, including:
  * **Theorem 2.3 (`cReturnTimes`)**: Foster–Lyapunov exponential return-time moment bound (Meyn–Tweedie Theorem 15.2.5).
  * **Corollary 2.4 (`MainCor`)**: Formal counterexample (`mainCor_counterexample`) showing why the global `∀ x` claim requires a global `τ_C` assumption outside `C`, together with adjusted formulations (`mainCor_on_set`, `mainCor_global`, `mainCor_of_drift`) logged in `## Formalization Notes`.
  * **Theorem 2.2 (`mainKendallTheorem`)**: Coupling proof of quantitative Kendall-type geometric convergence for zero-delay discrete renewal sequences.
  * **Theorem 2.1 (`mainTheorem`, `mainTheorem_bounded`)**: Full decoupled Quantitative Harris Theorem for all `n : ℕ` (including `n = 0`), with explicit constants `harrisConst` and `harrisGamma ∈ (0, 1)` depending exclusively on `(δ, lam, b, N₀, c, M_U, M_C)`, plus an explicit non-degenerate decoupled `Bool` witness (`exists_harrisTheorem_witness`, `U ≠ C`, non-constant `V`).

To build and verify the paper module:

```bash
lake build
lake exe axioms --module 'Papers.arxiv_2303_04239'
```

## Module Map

* `Papers/arxiv_2303_04239/`: Root module importing all 11 submodules below.
* `Papers/arxiv-2303.04239/Defs.lean`: Core definitions (`weightedNorm`, `IsWeightedBounded`, `splitV`, `splitAtom`, `splitSmallSet`, `kernelPowFun`, `IsQuantSmallSet`, `IsFosterDrift`, `IsQuantPetite`, `IsAtom`, `tabooMeasure`, `IsIncrementDist`, `incrementMeasure`, `renewalSeq`, `seqConv`, `delayedRenewalSeq`, `stationaryDelay`, `stationaryLimit`, `forwardRecurrenceKernel`, `coupledForwardKernel`, `couplingTime`, `splicedCoord`, `splitMeasure`, `splitKernel`).
* `Papers/arxiv-2303.04239/DriftTools.lean`: Weighted trajectory sums (`weightedSumUpTo`, `realWeightedReturnSum`), iterated return stopping times (`nthReturn`), and Theorem 2.3 (`cReturnTimes`, `lintegral_weightedReturnSum_le_of_fosterDrift`).
* `Papers/arxiv-2303.04239/ReturnStopping.lean`: Counterexample to the unguarded global reading of Corollary 2.4 (`mainCor_counterexample`), effective transfer constants (`mainCorRate`, `mainCorSetConst`, `mainCorConst`, `mainCorDriftRate`, `mainCorDriftConst`), and strong Markov stopping-time lemmas (`setLIntegral_nthReturn_mul_le`, `weightedSumUpTo_firstReturnTime_le_tsum_nthReturn`).
* `Papers/arxiv-2303.04239/TransferTools.lean`: Adjusted formulations of Corollary 2.4 (`mainCor_on_set`, `mainCor_global`, `mainCor_of_drift`).
* `Papers/arxiv-2303.04239/RenewalCoupling.lean`: Bridge between `forwardRecurrenceKernel` and `countdownKernel`, stationary delay measure `eMeasure` (`invariant_eMeasure`, `delayedRenewalSeq_stationaryDelay_eq`), and spliced-path coupling (`markovChainLaw_map_splicedCoord`, `tsum_abs_renewalSeq_sub_mul_pow_le`).
* `Papers/arxiv-2303.04239/KendallRenewal.lean`: Lyapunov function `kendallV`, Foster–Lyapunov drift and petiteness for `coupledForwardKernel`, and Theorem 2.2 (`mainKendallTheorem`).
* `Papers/arxiv-2303.04239/SplitChain.lean`: Explicit split-chain constants (`harrisURate`, `harrisUConst`, `harrisAlphaPetiteConst`, `harrisSplitRate`, `harrisSplitConst`, `splitAtomReturnStepBound`) and moment transfers `C → U → splitSmallSet U → splitAtom U` (`splitReturnAtom_moment_bound`, `splitReturnAtom_untop_integrable_le`).
* `Papers/arxiv-2303.04239/SplitRegeneration.lean`: Atom verification (`isAtom_splitAtom`), inductive taboo law (`tabooMeasure_succ`), regenerative decompositions (`kernel_pow_eq_taboo_add_regenerative`, `kernel_pow_inter_eq_sum_taboo`, `kernel_pow_eq_taboo_add_atom_regenerative`), Kac split invariant measure `splitInvariantMeasure` and marginal `marginalInvariantMeasure` (`invariant_measures_properties`, `integral_splitInvariantMeasure_eq_tsum_taboo`), and the `n`-step intertwining identity `splitKernel_pow_comp_splitMeasure`.
* `Papers/arxiv-2303.04239/AtomRenewal.lean`: Effective Harris theorem constants (`harrisAtomMomentBound`, `harrisRate`, `harrisGamma`, `harrisSplitSeriesBound`, `harrisConst`), atom return-time increment distribution `atomReturnDist`, and exact identifications `renewalSeq_atomReturnDist_eq` and `stationaryLimit_atomReturnDist_eq`.
* `Papers/arxiv-2303.04239/SplitConvergence.lean`: Exponential-moment bounds on taboo `splitV` integrals (`tabooMeasure_splitV_summable_le`), regenerative expansion of `∫ g d((K ^ n) p)` (`splitKernel_pow_integrable_and_integral_eq`), and geometric error series decay (`splitKernel_pow_sub_splitInvariant_tsum_le`).
* `Papers/arxiv-2303.04239/HarrisTheorem.lean`: Bounded-observable bounds (`isWeightedBounded_of_bounded`, `weightedNorm_le_of_bounded`), Theorem 2.1 (`mainTheorem_unit_norm`, `mainTheorem`, `mainTheorem_bounded`), and non-degenerate decoupled `Bool` witness (`exists_harrisTheorem_witness`).

## Source-to-Lean Correspondence

| Source Reference (`YetAnotherQuantiativeHarrisTheorem.tex`) | Lean Declaration(s) |
|:--- |:--- |
| Section 2, `L73–75` (`‖ϕ‖_V`) | `weightedNorm`, `IsWeightedBounded`, `isWeightedBounded_of_bounded`, `weightedNorm_le_of_bounded` |
| Theorem 2.1 (`MainTheorem`, `L76–90`) | `mainTheorem`, `mainTheorem_unit_norm`, `mainTheorem_bounded`, `exists_harrisTheorem_witness` |
| Theorem 2.2 (`MainKendallTheorem`, `L93–99`) | `mainKendallTheorem` |
| Theorem 2.3 (`CReturnTimes`, `L104–110`) | `cReturnTimes`, `lintegral_weightedReturnSum_le_of_fosterDrift` |
| Corollary 2.4 (`MainCor`, `L112–130`) | `mainCor_counterexample` (`## Formalization Notes`), `mainCor_on_set`, `mainCor_global`, `mainCor_of_drift` |
| Appendix B (`L131–216`) | `predMeasure`, `eMeasure`, `splicedCoord`, `kendallV`, `isFosterDrift_coupledForwardKernel`, `isQuantPetite_coupledForwardKernel` |
| Appendix C (`L217–320`) | `splitMeasure`, `splitKernel`, `isAtom_splitAtom`, `tabooMeasure`, `kernel_pow_eq_taboo_add_atom_regenerative`, `splitInvariantMeasure`, `marginalInvariantMeasure`, `atomReturnDist`, `splitKernel_pow_sub_splitInvariant_tsum_le` |

## Minor Exposition Notes on the Source TeX

The compiled TeX contains several minor typographical slips in auxiliary formulas that do not affect the truth of Theorems 2.1, 2.2, or 2.3:

* `L66` prints `P^N(y, ·)` and `P^N(x, f)` in the display defining `P^n`.
* `L187–188` repeats the branch condition `a = 1, b ≠ 1` on the third and fourth rows where `a ≠ 1, b = 1` and `a = 1, b = 1` are intended; `L199` writes `b ≠ 0` for `b ≠ 1`.
* `L201` defines the threshold `M` as a `⌈·⌉`, so `M ≥ 2` is used in `KendallRenewal.lean` (`kendallThreshold`, clamped below by `2`) to keep `C` nonempty when `M ≤ 1`.
* `L262` prints `{}_B P^{N+1}` inside the right-hand integral where `{}_B P^N` is intended (`tabooMeasure_succ`).
* `L267` prints `{}_B P^n(x, C)` for `{}_B P^n(x, A)` (`kernel_pow_eq_taboo_add_regenerative`).
* `L300` and `L306–307` bound `∑_{n=1}^{τ_α} V̂(Φ^n) r^n` using `r^{τ_α}` plus `∑_{n=0}^{τ_α - 1} V̂(Φ^n) r^n` (formalized cleanly in `splitReturnAtom_moment_bound` via `∑_{n=1}^{τ_α - 1} + V̂(Φ^{τ_α}) r^{τ_α}`).
