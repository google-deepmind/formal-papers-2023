# Sum-of-Squares Lower Bounds for the Minimum Circuit Size Problem

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Per Austrin and Kilian Risse, *"Sum-of-Squares Lower Bounds for the
Minimum Circuit Size Problem"* (`arXiv:2311.12994`, 2023), verified under standard Lean axioms
(`propext`, `Classical.choice`, `Quot.sound`).

## Source & Attribution

- **Title**: *Sum-of-Squares Lower Bounds for the Minimum Circuit Size Problem*
- **Author(s)**: Per Austrin, Kilian Risse
- **Copyright**: Copyright © 2023 Per Austrin, Kilian Risse (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2311.12994 (`arXiv:2311.12994v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Overview and Module Structure

The formalization establishes every result across Sections 1–6 and Appendix A of `arXiv:2311.12994`
inside `namespace Papers.arxiv_2311_12994`, exported via `Papers/arxiv_2311_12994/`:

- **`Papers/arxiv-2311.12994/Defs.lean`** (Sections 1.1, 2, 2.1, 2.2): explicit bipartite graph
  families (`ExplicitBipartiteFamily`, Definition 2.1), `(r, d, c)`-expanders (`IsExpander`,
  Definition 2.2), Guruswami–Umans–Vadhan explicit unbalanced expanders (`expander_existence` and
  `expander_explicit_family`, Theorem 2.3), polynomial-size neighbor and selector circuits
  (`explicit_neighbor_circuit` and `explicit_selector_circuit`, Claim 2.4), Boolean slice functions
  and Berkowitz's slice lemma (`berkowitz_slice_monotone`, Lemma 2.5), Boolean-vanishing polynomial
  decomposition (`zero_mod_bool`, Claim 2.6), Sum-of-Squares proofs/refutations (`SosProof`,
  `SosRefutation`, Definition 2.7), Grigoriev's XOR-CSP degree lower bound together with a verified
  boundary counterexample at arity `k = 4` (`sosXor_degree_lower_bound`,
  `sosXor_three_uniform_degree_lower_bound`, `sosXor_two_expander_counterexample`,
  `sosXor_two_expander_no_omega_r`, Theorem 2.8), the Atserias–Hakoniemi size-degree trade-off
  (`size_degree_tradeoff` and `size_degree_tradeoff_active`, Theorem 2.9), variable and polynomial
  substitution monotonicity (`subformula_refute_le`, `sos_degree_polySubst`,
  `sosRefuteDeg_polySubst`, Lemmas 2.11 and 2.13), and the errorless heuristic circuit classes
  `heuristicClass` ($\mathcal{F}_n(s, t)$) and `monotoneSliceHeuristicClass`
  ($\mathcal{M}_n(\ell, s, t)$).
- **`Papers/arxiv-2311.12994/CircuitEncoding.lean`** (Section 2.3): the polynomial encodings
  `circuitFormula` ($\mathrm{Circuit}_s(f)$, axioms (1)–(13)) and `monotoneCircuitFormula`
  ($\mathrm{Circuit}_s^{\mathrm{mon}}(f)$) over twin literals on `CircuitVar n s`, exact `{0, 1}`
  satisfiability equivalence with `Cslib` De Morgan and monotone circuits and `Cslib.MCSP`
  (`isTwinSatisfiable_circuitFormula_iff`, `isTwinSatisfiable_monotoneCircuitFormula_iff`,
  `mcsp_bridge_circuitFormula`), and universal Shannon truth-table satisfiability for $s \ge 5 \cdot 2^n$.
- **`Papers/arxiv-2311.12994/Restrictions.lean`** (Section 3 and Section 5 transfer): natural,
  $k$-determined, and $m$-independent variable substitutions (`IsNaturalSubst`, `IsKDetermined`,
  `IsMIndependent`, Definitions 3.1–3.3), the lifted polynomial substitution `liftPolySubst`
  (Definition 3.5), the transfer-formula decomposition (`tau_rho_decomposition`, Claim 3.6), the
  circuit-to-polynomial SoS degree reduction (`circuit_to_poly_degree_lower_bound`, Lemma 3.4) and
  its monotone analogue (`monotone_circuit_to_poly_degree_lower_bound`), and transfer to
  Grigoriev's XOR-CSP degree lower bound (`expander_degree_of_transferFormula`).
- **`Papers/arxiv-2311.12994/GadgetTemplate.lean`** (Sections 4–5 template): local multilinear
  Lagrange interpolation (`boolFuncOnPoly`) and the compositional parametric circuit builder
  (`SymCircuit`, `SymProg`, `SymCircuit.restriction_spec`) certifying naturality,
  $m$-independence, per-gate $k$-determinedness, monotone compatibility, and active twin variable
  bounds.
- **`Papers/arxiv-2311.12994/ExpanderSetup.lean`** (Sections 4–5 expander and counting machinery):
  polynomial-parameter instantiation of Guruswami–Umans–Vadhan expanders and selector circuits
  (`exists_guv_expander_for_size`), the shared Atserias–Hakoniemi numerical exponent bound
  (`size_lower_bound_of_restricted_expander`), and circuit-counting / comparator primitives for
  constructing hard errorless heuristic functions.
- **`Papers/arxiv-2311.12994/GeneralLowerBounds.lean`** (Section 4): the Figure 1 general
  restriction lemma (`exists_general_restriction_of_selectors`, `exists_general_restriction`,
  Lemma 4.1), the general $\Omega_\varepsilon(s^{1-\varepsilon})$ SoS degree lower bound
  (`main_degree_lower_bound`, Theorem 1.1), the general $\exp(\Omega_\varepsilon(s^{2-\varepsilon}/t))$
  SoS size lower bound on $\mathcal{F}_n(s/2, t)$ (`main_size_lower_bound`, Theorem 1.3), and an
  unconditional hard-function witness `exists_hard_function_in_heuristicClass`.
- **`Papers/arxiv-2311.12994/MonotoneLowerBounds.lean`** (Section 5): slice monotonization
  (`toSlice_monotone_circuit`, Claim 5.1), the Figure 2 dual-rail monotone restriction lemma
  (`exists_monotone_restriction_of_selectors`, `exists_monotone_restriction`, Lemma 5.2), the
  monotone $\Omega_\varepsilon(s^{1-\varepsilon})$ SoS degree lower bound on $\mathcal{M}_n(\ell)$
  (`main_monotone_degree_lower_bound`, Theorem 1.4), the monotone
  $\exp(\Omega_\varepsilon(s^{2-\varepsilon}/t))$ SoS size lower bound on
  $\mathcal{M}_n(\ell, s/10, t)$ (`main_monotone_size_lower_bound`, Theorem 1.5), and an
  unconditional hard middle-slice witness `exists_hard_slice_in_monotoneSliceHeuristicClass`.
- **`Papers/arxiv-2311.12994/UpperBound.lean`** (Section 6): explicit $O(s)$ (degree $6 s + 2$)
  Nullstellensatz and Sum-of-Squares refutations of every unsatisfiable $\mathrm{Circuit}_s(f)$
  (`circuitFormula_degree_upper_bound`, Proposition 1.2) and $\mathrm{Circuit}_s^{\mathrm{mon}}(f)$
  (`monotoneCircuitFormula_degree_upper_bound`).
- **`Papers/arxiv-2311.12994/CnfEncoding.lean`** (Appendix A): Razborov's width-$\le 4$ CNF
  encoding $\mathrm{Circuit}_s^{\mathrm{CNF}}(f)$ (`CnfCircuitVar`, `cnfClausePoly`,
  `circuitCnfClauses`, `circuitCnfFormula`, `circuitCnfClauses_width_le_four`) and exact `{0, 1}`
  satisfiability equivalence with size-$s$ Boolean circuits
  (`isTwinSatisfiable_circuitCnfFormula_iff`).
- **`Papers/arxiv-2311.12994/CnfReduction.lean`** (Appendix A): the linear SoS degree reduction
  from $\mathrm{Circuit}_s^{\mathrm{CNF}}(f)$ to $\mathrm{Circuit}_s(f)$
  (`cnf_to_poly_degree_reduction`, Proposition A.1) and the resulting
  $\Omega_\varepsilon(s^{1-\varepsilon})$ CNF SoS degree lower bound
  (`cnf_main_degree_lower_bound`).

Shared textbook foundations reside in `PaperLib.Computability.Circuit.MonotoneSlice`,
`PaperLib.Computability.ProofComplexity.SumOfSquares.{Basic,SizeDegree,XorExpander}`,
and `PaperLib.Combinatorics.SpectralGraph.{ParvareshVardyCode,ParvareshVardyArithmetic,ParvareshVardyExpander}`.

## Main Results Correspondence

| Paper statement (`arXiv:2311.12994`) | Lean declaration (`Papers.arxiv_2311_12994`) | Module |
| :--- | :--- | :--- |
| Theorem 1.1 (`thm:main-degree`) | `main_degree_lower_bound` | `GeneralLowerBounds.lean` |
| Proposition 1.2 (§6 upper bound) | `circuitFormula_degree_upper_bound`, `monotoneCircuitFormula_degree_upper_bound` | `UpperBound.lean` |
| Theorem 1.3 (`thm:main-size`) | `main_size_lower_bound` | `GeneralLowerBounds.lean` |
| Theorem 1.4 (`thm:main-monotone-degree`) | `main_monotone_degree_lower_bound` | `MonotoneLowerBounds.lean` |
| Theorem 1.5 (`thm:main-monotone-size`) | `main_monotone_size_lower_bound` | `MonotoneLowerBounds.lean` |
| Theorem 2.3 (`thm:expander`) | `expander_existence`, `expander_explicit_family` | `Defs.lean` |
| Claim 2.4 (`claim:explicit neigh`) | `explicit_neighbor_circuit`, `explicit_selector_circuit` | `Defs.lean` |
| Lemma 2.5 (`lem:slice`) | `berkowitz_slice_monotone` | `Defs.lean` |
| Claim 2.6 (`claim:0 mod bool`) | `zero_mod_bool` | `Defs.lean` |
| Theorem 2.8 (`thm:sos-xor`) | `sosXor_degree_lower_bound`, `sosXor_three_uniform_degree_lower_bound` | `Defs.lean` |
| Theorem 2.9 (`thm:tradeoff`) | `size_degree_tradeoff`, `size_degree_tradeoff_active` | `Defs.lean` |
| Lemma 2.11 (`lem:subformula`) | `subformula_refute_le` | `Defs.lean` |
| Lemma 2.13 (`lem:sos degree polynomial substitution`) | `sos_degree_polySubst`, `sosRefuteDeg_polySubst` | `Defs.lean` |
| Section 2.3 encoding `Circuit_s(f)` | `circuitFormula`, `monotoneCircuitFormula`, `isTwinSatisfiable_circuitFormula_iff`, `mcsp_bridge_circuitFormula` | `CircuitEncoding.lean` |
| Lemma 3.4 (`lem:circuit-to-poly`) | `circuit_to_poly_degree_lower_bound`, `monotone_circuit_to_poly_degree_lower_bound` | `Restrictions.lean` |
| Claim 3.6 (`claim:tau-rho`) | `tau_rho_decomposition` | `Restrictions.lean` |
| Lemma 4.1 (`lem:restriction`) | `exists_general_restriction`, `exists_general_restriction_of_selectors` | `GeneralLowerBounds.lean` |
| Claim 5.1 (`clm:to-slice`) | `toSlice_monotone_circuit` | `MonotoneLowerBounds.lean` |
| Lemma 5.2 (`lem:restriction-monotone`) | `exists_monotone_restriction`, `exists_monotone_restriction_of_selectors` | `MonotoneLowerBounds.lean` |
| Appendix A 4-CNF `Circuit_s^CNF(f)` | `circuitCnfFormula`, `circuitCnfClauses_width_le_four`, `isTwinSatisfiable_circuitCnfFormula_iff` | `CnfEncoding.lean` |
| Proposition A.1 (`prop:cnf-poly`) | `cnf_to_poly_degree_reduction`, `cnf_main_degree_lower_bound` | `CnfReduction.lean` |

## Formalization Notes

- **Expansion threshold in Theorem 2.8 (`thm:sos-xor`, `preliminaries.tex:203-209`, `arXiv:2311.12994`)**:
  Theorem 2.8 quotes Grigoriev's Sum-of-Squares degree lower bound $\Omega(r)$ for XOR-CSP
  instances $\Phi(G, b)$ over arbitrary $(r, k, 2)$-expanders. While $c = 2 > 3/2$ ensures
  positive unique-neighbor expansion for $3$-uniform XOR-CSPs (formalized verbatim in
  `Papers.arxiv_2311_12994.sosXor_three_uniform_degree_lower_bound`), for left degree $k \ge 4$
  an unscaled expansion factor $c = 2 \le k / 2$ does not force unique neighbors: the disjoint
  union of $m \ge 1$ copies of $K_{2, 4}$ is a $(2 m, 4, 2)$-expander on $4 m$ variables with an
  unsatisfiable XOR-CSP refutable in constant degree $4$, verified under standard Lean axioms in
  `Papers.arxiv_2311_12994.sosXor_two_expander_counterexample` and
  `Papers.arxiv_2311_12994.sosXor_two_expander_no_omega_r`. Replacing $(r, k, 2)$ with the
  standard unique-neighbor threshold $(r, k, (1/2 + \delta) k)$ for any $\delta > 0$ yields the
  lower bound $\delta k r \le d$ (`Papers.arxiv_2311_12994.sosXor_degree_lower_bound`,
  following Grigoriev 2001 and Schoenebeck 2008). Because the Guruswami–Umans–Vadhan expanders of
  Theorem 2.3 (`preliminaries.tex:59-70`) achieve expansion $(1 - \varepsilon) k$ for any
  $\varepsilon > 0$ (in particular $(3/4) k$ at $\varepsilon = 1/4$, i.e., $\delta = 1/4$), every
  downstream proof and all four headline lower bounds (Theorems 1.1, 1.3, 1.4, and 1.5) hold with
  unchanged statements.
