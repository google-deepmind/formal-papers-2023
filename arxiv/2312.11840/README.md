# Measurement Reduction for Expectation Values via Fine-Grained Commutativity (`arXiv:2312.11840`)

> This formalization is of v3 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 (`v4.36.0`) formalization of the mathematical definitions, lemmas, corollaries, and
theorems in Ben DalFavero, Rahul Sarkar, Jeremiah Rowland, Daan Camps, Nicolas Sawaya, and
Ryan LaRose, *Measurement reduction for expectation values via fine-grained commutativity*
(`arXiv:2312.11840`).

All theorems in this formalization are proved unconditionally under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`), with zero `sorry`s and zero megatheorem axioms.
The sole statement requiring a side-condition repair relative to the source preprint is Theorem 3
(`thm:number-k-commuting`, `main.tex:281-288`); see [Formalization Notes](#formalization-notes)
below for the exact counterexample and repaired characterization.

## Source & Attribution

- **Title**: *Measurement reduction for expectation values via fine-grained commutativity*
- **Author(s)**: Ben DalFavero, Rahul Sarkar, Jeremiah Rowland, Daan Camps, Nicolas Sawaya, Ryan LaRose
- **Copyright**: Copyright © 2023 Ben DalFavero, Rahul Sarkar, Jeremiah Rowland, Daan Camps, Nicolas Sawaya, Ryan LaRose (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2312.11840 (`arXiv:2312.11840v3`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Upstream Carriers Reused

- `PaperLib.InformationTheory.Coding.StabilizerCode.Defs`: `InformationTheory.Coding.PauliOp`
  (phase, binary symplectic vectors, matrix semantics, symplectic bilinear form, commutation
  characterization) and `InformationTheory.Coding.StabilizerCode`.
- `CslibFrontier.Computability.Circuit.Quantum.Basic` & `GateMatrix`: `Cslib.Quantum.Gate`,
  `Cslib.Quantum.Circuit`, `Cslib.Quantum.place`, `Cslib.Quantum.Circuit.IsOver`,
  `Cslib.Quantum.Circuit.matrix`, `Cslib.Quantum.Gate.hadamard`, and `Cslib.Quantum.Gate.cnot`.

## Module Structure

All declarations live under `namespace Papers.arxiv_2312_11840` and are exported by
`Papers/arxiv_2312_11840/`:

| Module | Contents |
| :--- | :--- |
| `Papers.arxiv_2312_11840.Defs` | Core definitions: `SameModPhase`, `reindexPauli`, `restrictSlice`, `KCommute`, `BlockTupleCommute`, `CliffordGroup`, `IsDiagonalizedBy`, `cliffordGateBasis` (`{CNOT, H, S, I}`), and `cliffordReachable`. |
| `Papers.arxiv_2312_11840.KCommutativity` | Section 2: basic properties of $k$-commutativity, Theorem 1 (`kCommute_mul` + counterexamples), Theorem 2 (`largest_size_blockTupleCommute`), Corollary 1 (`corollary_1_global`, `corollary_1_block`), and Theorem 3 (exact repaired formula + counterexample). |
| `Papers.arxiv_2312_11840.CliffordGroup` | Appendix A Clifford structure: Clifford membership of `{CNOT, H, S, I}`, the $(n^2 + n + 1)^d$ gate-reachability bound (`cliffordReachable_finite_and_ncard_le`), and Appendix Lemma 1 (`clifford_diag_subgroup`). |
| `Papers.arxiv_2312_11840.CliffordLowerBound` | Appendix A counting lemmas and Section 2 diagonalization lower bound: Appendix Lemma 3 (`lem_helper3`), Appendix Lemma 2 (`lem_helper2`), and Theorem 4 (`clifford_diagonalization_lower_bound`) with a non-vacuity witness. |
| `Papers.arxiv_2312_11840.MeasurementReduction` | Section 3 framework: `PauliHamiltonian`, `ValidKGrouping`, $\hat{R}$ metric (`rHat`), single-group upper bounds, `maxRHat`, `minGroups`, `kStar`, `kStarMinGroups`, `sortedInsertion`, and the Crawford et al. example (`crawford_rhat_vs_ngroups_example`). |
| `Papers.arxiv_2312_11840.BaconShor` | Section 4: `baconShorCode : StabilizerCode`, Lemma 1 (`baconShor_colWise_kCommute`), Corollary 2 (`baconShor_rowWise_kCommute`), Theorem 5 (`baconShorHamiltonian_kStar_eq`, `baconShorPeriodicHamiltonian_kStar_eq`, `baconShor_kStar_isBigO_sqrt`), 1D TFIM, and 1D hardcore Bose-Hubbard models. |

## Statement Correspondence

| Source Item (`main.tex`) | Lean Declaration(s) (`Papers.arxiv_2312_11840.*`) |
| :--- | :--- |
| Definition 1: $k$-commutativity (`def:k-commutativity`, L216–220) | `KCommute`, `kCommute_one_iff`, `kCommute_self_iff`, `commute_of_kCommute`, `kCommute_refl`, `kCommute_symm`, `not_transitive_kCommute` |
| Example $XXYY$ and $ZZXX$ $2$-commute (L221) | `example_XXYY_ZZXX_twoCommute` |
| Theorem 1: $[P, Q]_k = 0 \implies [P, Q]_{ck} = 0$ + converse/non-multiple counterexamples (L226–234) | `kCommute_mul`, `kCommute_converse_and_nonmultiple_counterexamples` |
| Variable-block $(k_1, \dots, k_m)$-commutativity (L236) | `BlockTupleCommute`, `blockTupleCommute_const_iff` |
| Theorem 2: largest $(k_1, \dots, k_m)$-commuting set has size $2^n$ (`thm:largest-size`, L239–259) | `card_le_two_pow_of_blockTupleCommute`, `exists_blockTupleCommute_card_eq_two_pow`, `largest_size_blockTupleCommute` |
| Corollary 1: maximal commuting set size $2^n$ (i) globally and (ii) $2^{k_i}$ per block (L263–276) | `corollary_1_global`, `corollary_1_block`, `card_blockRestrict_image_eq_two_pow` |
| Theorem 3: count of $(k_1, \dots, k_m)$-commuting Paulis (`thm:number-k-commuting`, L281–288; see Formalization Notes) | `commutingModPhaseCount_eq_div`, `number_blockTupleCommuting_of_forall_ne_zero`, `number_blockTupleCommuting_eq_iff`, `number_k_commuting_counterexample` |
| Theorem 4: Clifford gate-count lower bound for diagonalizing $r$ commuting Paulis (`thm:lower-bound`, L292–298, L559–585) | `clifford_diagonalization_lower_bound`, `clifford_diagonalization_lower_bound_witness` |
| Clifford group $\mathcal{C}_n$ and reachability bound $\|\mathcal{U}\| \le (n^2 + n + 1)^d$ (L503, L562) | `CliffordGroup`, `cliffordGateBasis`, `cliffordReachable`, `cliffordReachable_subset_cliffordGroup`, `cliffordReachable_finite_and_ncard_le` |
| Appendix Lemma 1: Paulis diagonalized by $U \in \mathcal{C}_n$ form a commuting subgroup of size $2^n$ (`lem:helper1`, L507–534) | `clifford_diag_subgroup`, `diagSymplecticSubspace`, `finrank_diagSymplecticSubspace` |
| Appendix Lemma 2: count of unordered $r$-element independent commuting Pauli sets (`lem:helper2`, L538–545) | `factorial_mul_ncard_commIndepPauliSets`, `lem_helper2` |
| Appendix Lemma 3: count of unordered $r$-element linearly independent subsets of $\mathbb{F}_2^t$ (`lem:helper3`, L549–555) | `factorial_mul_ncard_indepSubsets`, `lem_helper3` |
| Sorted insertion, $\hat{R}$ metric, and Crawford et al. example (`eqn:rhat`, L323–333) | `rHat`, `rHat_le_singleGroup`, `rHat_lt_singleGroup_of_two_le_card`, `sortedInsertion`, `sortedInsertion_valid`, `crawford_rhat_vs_ngroups_example` |
| Bacon-Shor stabilizer group & Hamiltonian (`eqn:bacon_shor_hamiltonian`, L310–321) | `baconShorStabilizer`, `baconShorStabilizer_eq_periodic`, `baconShorCode`, `baconShorHamiltonian`, `baconShorPeriodicHamiltonian` |
| Lemma 1: Bacon-Shor stabilizers $M$-commute column-wise (`thm:Bacon-Shor row-wise`, L395–403) | `baconShor_colWise_kCommute` |
| Corollary 2: Bacon-Shor stabilizers $N$-commute row-wise (`thm:Bacon-Shor column-wise`, L407–410) | `baconShor_rowWise_kCommute` |
| Theorem 5: $k^*(n) = O(\sqrt{n})$ for square-lattice Bacon-Shor Hamiltonian (L415–417) | `baconShorHamiltonian_kStar_eq`, `baconShorPeriodicHamiltonian_kStar_eq`, `baconShorHamiltonian_sortedInsertion_threshold`, `baconShor_kStar_isBigO_sqrt`, `baconShor_twoByTwo_witness` |
| Section 4: 1D TFIM $k^*(n) = O(1)$ and 2 groups (`eq:transverse_ising`, L432–436) | `tfimHamiltonian`, `tfim_kCommute_iff_one`, `tfim_kStar_eq_one`, `tfim_kStar_isBigO_one`, `tfim_minGroups_eq_two` |
| Section 4: 1D hardcore Bose-Hubbard 3 groups and constant threshold (L454–458) | `hardcoreBoseHubbard`, `hardcoreBoseHubbard_minGroups_eq_three`, `hardcoreBoseHubbard_kStarMinGroups_eq_one`, `hardcoreBoseHubbard_kStarMinGroups_isBigO_one` |

## Formalization Notes

### Theorem 3 (`thm:number-k-commuting`, `main.tex:281-288`, `arXiv:2312.11840`)

The statement of Theorem 3 in `main.tex:281-288` (`arXiv:2312.11840`) asserts that for any
$n$-qubit Pauli string $P$ and any block partition $k_1 + \dots + k_m = n$, the number of
distinct (modulo phase factors) $n$-qubit Pauli strings that $(k_1, \dots, k_m)$-commute with $P$
is $4^n / 2^m$. This formula requires the additional hypothesis that the restriction of $P$ to
every block $j \in \{0, \dots, m - 1\}$ is non-identity.

If a block $j$ has trivial restriction $P_j = I$, then all $4^{k_j}$ Pauli strings on block $j$
commute with $P_j$ (rather than $4^{k_j} / 2$), multiplying the total count by $2$ for each
identity block. Specifically, for $n = 2$, $P = X \otimes I$ (which is globally non-identity), and
block sizes $k = (1, 1)$, block $0$ has $2$ commuting single-qubit Paulis and block $1$ has $4$,
yielding $8 \neq 4 = 4^2 / 2^2$ distinct $(1, 1)$-commuting Paulis modulo phases. This
counterexample is proved under standard Lean axioms in
`Papers.arxiv_2312_11840.number_k_commuting_counterexample`.

In general, letting $m_{\mathrm{nz}}(P) = \text{activeBlockCount}\; ks\; P$ denote the number of
blocks on which $P$ acts nontrivially, the exact count is $4^n / 2^{m_{\mathrm{nz}}(P)}$
(`Papers.arxiv_2312_11840.commutingModPhaseCount_eq_div`). It equals $4^n / 2^m$ whenever $P$
acts nontrivially on every block
(`Papers.arxiv_2312_11840.number_blockTupleCommuting_of_forall_ne_zero`), and indeed equals
$4^n / 2^m$ if and only if every block restriction of $P$ is nontrivial
(`Papers.arxiv_2312_11840.number_blockTupleCommuting_eq_iff`).

### Conventions Verified Against the Source Preprint

- **Identity padding in Definition 1 (`main.tex:214-220`)**: Following the identity-padding
  convention noted in `main.tex:214,220` when $k \nmid n$, `KCommute` checks commutativity on all
  $k$-qubit slices $[i k, (i + 1) k)$ for $i \in \mathbb{N}$ (equivalently $i < \lceil n / k \rceil$,
  which agrees identically with $i < n / k$ whenever $k \mid n$; see `kCommute_iff_lt_ceil` and
  `kCommute_iff_lt_div_of_dvd`). This ensures that $k$-commutativity implies full commutativity for
  all $k > 0$ (`commute_of_kCommute`).
- **Bacon-Shor stabilizer indexing (`main.tex:312-321, 395-417`)**: On an $M \times N$ lattice,
  each $X$-stabilizer acts across all $N$ columns on two adjacent rows and each $Z$-stabilizer acts
  across all $M$ rows on two adjacent columns (as in the proof of Lemma 1 at `main.tex:402`). For
  $M, N \ge 2$, the $M - 1$ / $N - 1$ open independent generators and the $M$ / $N$ periodic
  generators (cf. `eqn:bacon_shor_hamiltonian`, `main.tex:313`) generate the exact same stabilizer
  subgroup (`baconShorStabilizer_eq_periodic`), and Theorem 5 (`k*(M^2) = M`, hence
  $k^*(n) = O(\sqrt{n})$) is proved for both `baconShorHamiltonian` and
  `baconShorPeriodicHamiltonian`.

## Verification

Build and check via:

```bash
lake build
lake exe module-system Papers.arxiv_2312_11840
lake exe axioms --module Papers.arxiv_2312_11840
lake exe runLinter --no-build
```
