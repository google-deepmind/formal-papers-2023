# Sylow Branching Coefficients and Hook Partitions (`arXiv:2301.07580v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Complete Lean 4 formalization of Eugenio Giannelli and Giada Volpato, *Sylow branching coefficients
and hook partitions* (`arXiv:2301.07580v1`), proved entirely under **standard Lean axioms**
(`propext`, `Classical.choice`, `Quot.sound`) with zero `sorry`s and zero custom axioms.

## Formalization Notes

All notes below refer to the compiled LaTeX source `main.tex`
of `arXiv:2301.07580v1` (Eugenio Giannelli and Giada Volpato, *Sylow branching coefficients and
hook partitions*, 2023-01-18). Every theorem, proposition, and lemma of the paper holds as stated;
the items below record minor typographical slips, boundary conventions, and proof-step adjustments
needed during formalization.

### 1. Statement-Level Boundary & Range Clarifications

### 1.1 Observation 5.15 (`main.tex:723–726`): exact equality at $n = 4$
Observation 5.15 remarks that the majority of hook partitions in $\mathcal{H}(n)$ lie in
$\bar{\mathcal{B}}_n(T_n^{\alpha_n}) = \mathcal{H}_n^{\alpha_n}$.
- For every $n \ge 1$ with $n \ne 4$, this holds as a strict majority:
  $|\mathcal{H}(n)| < 2 |\mathcal{H}_n^{\alpha_n}|$
  (`natCard_hookPartitions_lt_two_mul_hookDegreeSet_alphaNat` in `MaxDegreeBounds.lean`).
- At $n = 4$, $|\mathcal{H}(4)| = 4$, $\alpha_4 = 1$, $T_4^1 = \tau_2 = 3$, and
  $|\bar{\mathcal{B}}_4(3)| = 2 \cdot 3 - 4 = 2 = |\mathcal{H}(4)| / 2$ (exactly half rather than
  strictly more than half). This boundary case is verified formally in
  `natCard_hookPartitions_eq_two_mul_hookDegreeSet_four` (`MaxDegreeBounds.lean`), while weak
  dominance $|\mathcal{H}(n)| \le 2 |\mathcal{H}_n^{\alpha_n}|$ holds for all $n \ge 1$
  (`natCard_hookPartitions_le_two_mul_hookDegreeSet_alphaNat`).

### 1.2 Example 4.3 (`main.tex:283`): upper bound on $x$
Line 283 writes $x \in [1, 2^n]$ for the hook partition $(2^n - x, 1^x) \in \mathcal{H}(2^n)$.
For $x = 2^n$, the first part $2^n - x = 0$ is not a positive part; the intended range is
$x \in [1, 2^n - 1]$ (with $x = 0$ noted separately at line 301). In `HookLR.lean`,
`littlewoodRichardsonCoeff_hookPartition_twoPow` takes $1 \le x < 2^n$, and
`littlewoodRichardsonCoeff_hookPartition_zero` handles $x = 0$.

### 1.3 Lemma 4.5 (`lem: hook-1`, `main.tex:327`): $P_n$ typo and $n \ge 1$
Line 327 writes $\chi^{(2^n - 1, 1)} \downarrow_{P_n}$ where $P_{2^n}$ is intended (and $n \ge 1$
so $(2^n - 1, 1)$ is a valid partition of $2^n$). `LinearBranching.lean` proves Lemma 4.5 for
$n \ge 1$ and $P_{2^n}$ (`branchingCoeff_sylowTwoPow_hookOne`, `character_res_sylowTwoPow_hookOne`,
`exists_decomp_sylow_twoPow_hookOne`).

### 1.4 Definition 5.12 & Proposition 5.14 (`main.tex:680–686, 713–721`): $\tau_0 = 1$ for odd $n$
Definition 5.12 lists $\tau_1 = 2, \tau_2 = 3, \tau_3 = 7, \tau_4 = 13, \tau_5 = 26$ and the
closed form for $n \ge 6$. When $n$ is odd in Proposition 5.14, its binary expansion includes
$2^0 = 1$, requiring $\tau_0 = 1$ (since $T_1^0 = 1$). `SylowDegrees.lean` defines `tauBound 0 = 1`,
under which Proposition 5.14 holds verbatim for all $n \ge 1$.

### 2. Minor Proof-Step & Typographical Notes

1. **Proposition 5.3 proof (`main.tex:408`)**: the inductive step writes $|\mathrm{Lin}(P_{2^t})| =
   2^t > 2$ and $L, L' \in \mathrm{Lin}(P_{2^t})$ where $P_{2^{t-1}}$ (with
   $|\mathrm{Lin}(P_{2^{t-1}})| = 2^{t-1} \ge 8 > 2$) is intended; `SylowDegrees.lean` uses
   $P_{2^{t-1}}$.
2. **Theorem 5.10 proof (`main.tex:553, 566–568`)**: the proof states base cases $n \in \{1, 2\}$,
   while the $k = 2$ argument uses $2^{n-1}/2 < 2^{n-1} - 3$ and $a_{n-1}^2 = 2$, which hold for
   $n \ge 4$ (and fail at $n = 3$). In `NonlinearThresholds.lean`, $n = 3$ is verified directly
   from Example 5.1 (`SmallExamples.lean`), and the inductive step starts at $n \ge 4$.
3. **Theorem 5.10 proof, Case 2 (`main.tex:595–601`)**: choosing $\theta_1 \notin \{\psi_2, \psi_3\}$
   and $\theta_2 \ne \psi_1$ still allows $\{\theta_1, \psi_2\} = \{\theta_2, \psi_1\}$ when
   $\psi_1 = \theta_1$ and $\psi_2 = \theta_2$; additionally, taking $\mu_1 = \lambda_1 - t_{n-1}^w$
   directly can violate the column-length bound of $\bar{\mathcal{B}}_{2^{n-1}}(t_{n-1}^w - 1)$,
   and applying Lemma 5.7 to $t_{n-1}^i - 1$ requires $t_{n-1}^i \ge 2^{n-2} + 2$ for $n \ge 4$.
   `NonlinearThresholds.lean` proves $t_m^h \ge 2^{m-1} + 2$ inductively for $m \ge 3$, applies
   Lemma 5.7 to obtain $\mu, \nu$ directly, and uses the case-complete 2-by-3 unordered-pair lemma
   `exists_three_pairs_of_two_three` (`three_le_natCard_sylowTwoPow_of_two_three`).
4. **Theorem 5.11(2) proof (`main.tex:672`)**: the proof asserts without loss of generality that
   a maximizing tuple $(j_1, \dots, j_r)$ for $T_n^k$ has $j_1 > 1$. When $k \ge 2$, a tuple with
   all $j_i \le 1$ cannot maximize $\sum_i t_{n_i}^{j_i}$ because the binary exponents are strictly
   decreasing, so two distinct indices $a < b$ satisfy $j_a = j_b = 1$ with $n_a \ge 3$, and
   replacing $(j_a, j_b) = (1, 1)$ by $(2, 0)$ strictly increases the sum by $1$ (since
   $t_{n_a}^2 = t_{n_a}^1 = 2^{n_a} - 1$ and $t_{n_b}^0 = 2^{n_b} = t_{n_b}^1 + 1$). This step is
   proved explicitly in `NonlinearThresholds.lean`.
5. **Proposition 5.13 proof (`main.tex:696`)**: line 696 prints $(t_n^{\alpha_{2^n}},
   1^{n - t_n^{\alpha_{2^n}}})$ where $(t_n^{\alpha_{2^n}}, 1^{2^n - t_n^{\alpha_{2^n}}})$ is
   intended. `MaxDegreeBounds.lean` verifies all base cases $n \le 6$ explicitly, including showing
   that $(51, 1^{13}) \in \mathcal{H}_{64}^{23}$ has at least three distinct degree-$2^{23}$
   constituents via $(26, 1^6) \times (25, 1^7)$.

## Source & Attribution

- **Title**: Sylow branching coefficients and hook partitions
- **Authors**: Eugenio Giannelli, Giada Volpato
- **Version formalized**: `arXiv:2301.07580v1` (submitted 2023-01-18), compiled TeX source in
  `main.tex`
- **URL**: https://arxiv.org/abs/2301.07580
- **Copyright & License**: Original paper copyright (c) 2023 the author(s), licensed under CC BY 4.0
  (https://creativecommons.org/licenses/by/4.0/), provided without warranties (see
  https://creativecommons.org/licenses/by/4.0/legalcode).
- **Adaptation notice**: Adapted (AI-generated Lean 4 formalization) from the source above;
  mathematical statements and proofs were translated and formalized in Lean 4 inside
  `namespace Papers.arxiv_2301_07580`. No endorsement by the original authors is implied.

## Canonical Upstream Carriers

All definitions and theorems are stated directly on canonical `Mathlib`, `TauCeti`, and
`PaperLib` carriers:

- `Nat.Partition`, `YoungDiagram`, `Nat.Partition.hookPartition`
- `TauCeti.spechtModuleℂ`, `TauCeti.spechtChar`, `TauCeti.littlewoodRichardsonCoeff`
- `TauCeti.irreducibleCharacters`, `TauCeti.irreducibleConstituents`
- `TauCeti.PermutationWreathProduct`, `TauCeti.PermutationWreathProduct.iteratedCyclicWreath`,
  `TauCeti.PermutationWreathProduct.iteratedCyclicWreathToPerm`
- `Sylow 2 (Equiv.Perm (Fin n))`

## Module Overview

All declarations live in `namespace Papers.arxiv_2301_07580` and are re-exported by
`Papers/arxiv_2301_07580/`:

| Module | Contents |
|:--- |:--- |
| `CharacterBasics.lean` | Sylow branching coefficients (`branchingCoeff`), Frobenius reciprocity, Clifford/Gallagher helpers |
| `WreathTensor.lean` | External tensor products, wreath tensor extensions $\tilde{\phi}$ and $\mathcal{X}(\phi; \psi)$, 2-cycle trace formula |
| `WreathCyclic.lean` | Irreducible characters of $G \wr C_p$ and $G \wr C_2$ (`wreathIndChar`, `wreathExtendChar`) |
| `MultiLR.lean` | Multi-factor Littlewood–Richardson coefficients (`multiLR`), Lemma 2.1 |
| `PartitionBoxes.lean` | Square-grid boxes $\mathcal{B}_n(t)$ (`partitionBox`), LR star products (`lrStar`, `multiLRStar`), Lemma 2.2 |
| `HookLR.lean` | Hook partitions $\mathcal{H}(n)$, Lemmas 4.1 & 4.2, Example 4.3, hook boxes $\bar{\mathcal{B}}_n(t)$ and $\Diamond$ (Lemma 5.7), Murnaghan–Nakayama $n$-cycle sign |
| `SylowTwo.lean` | Iterated wreath Sylow $2$-subgroups $P_{2^n}$ and binary-expansion Sylow $2$-subgroups $P_n$, linear characters $\mathcal{X}(x_1, \dots, x_n)$, $2^n$-cycle vanishing |
| `LinearBranching.lean` | Theorems 3.1 & 3.2 (unique linear constituent of $\chi^\lambda\downarrow_{P_{2^n}}$), Theorem 4.4 (all linear Sylow branching coefficients), Lemma 4.5 (full decomposition of $\chi^{(2^n-1, 1)}\downarrow_{P_{2^n}}$) |
| `SylowDegrees.lean` | Degree sets $\mathcal{H}_n^k$, maximal exponents $\alpha_{2^t}$ / $\alpha_n$ (Def 5.2), Proposition 5.3 ($\mathrm{cd}(P_n)$), Lemmas 5.8 & 5.9, threshold sequence $\tau_n$ (Def 5.12) |
| `SmallExamples.lean` | Lemma 5.4 ($a_n^x = \min\{x, 2^n - 1 - x\}$), Example 5.1 ($n = 2, 4, 8$ including exact constituent counts for $(6,1^2)$ and $(5,1^3)$) |
| `NonlinearInclusion.lean` | Theorem 5.5 ($\mathcal{H}_n^k \subseteq \mathcal{H}_n^{k-1}$ and antitonicity) |
| `NonlinearThresholds.lean` | Theorem 5.10 ($\mathcal{H}_{2^n}^k = \bar{\mathcal{B}}_{2^n}(t_n^k)$ and $\ge 3$ constituents on $\bar{\mathcal{B}}_{2^n}(t_n^k - 1)$), Theorem 5.11 (generic $n$) |
| `MaxDegreeBounds.lean` | Proposition 5.13 ($T_{2^n}^{\alpha_{2^n}} = \tau_n$ and $\ge 3$ constituents for $n \ge 6$), Proposition 5.14 ($T_n^{\alpha_n} = \sum \tau_{n_i}$), Observation 5.15, concrete witnesses ($n = 4, 12, 64$) |

## Source-to-Lean Correspondence

| Paper item (`main.tex` line) | Lean declaration(s) | Module |
|:--- |:--- |:--- |
| Lemma 2.1 (`lem: LR_prop`, 195) | `rowLen_zero_le_add_of_littlewoodRichardsonCoeff_ne_zero`, `rowLen_zero_le_sum_of_multiLR_ne_zero` | `MultiLR.lean` |
| Lemma 2.2 (`lem: B star`, 212) | `partitionBox_lrStar_eq`, `multiLRStar_partitionBox_eq` | `PartitionBoxes.lean` |
| Theorem 3.1 (`thm: GMcKay`, 227) | `existsUnique_linearConstituent_sylow_twoPow_hookPartition` | `LinearBranching.lean` |
| Theorem 3.2 (`lem: unique_linear`, 234) | `uniqueLinearHookChar`, `branchingCoeff_sylowTwoPow_hookPartition_linear`, `uniqueLinearConstituent_sylowTwoPow_hookPartition` | `LinearBranching.lean` |
| Lemma 4.1 (`lem: hook-hooks`, 259) | `mem_hookPartitions_of_littlewoodRichardsonCoeff_ne_zero`, `mem_hookPartitions_of_multiLR_ne_zero` | `HookLR.lean` |
| Lemma 4.2 (`lem: diff`, 268) | `littlewoodRichardsonCoeff_hookPartition`, `multiLR_hookPartition_eq_intBinom` | `HookLR.lean` |
| Example 4.3 (282) | `hookRestrictionSet`, `littlewoodRichardsonCoeff_hookPartition_twoPow`, `littlewoodRichardsonCoeff_hookPartition_zero` | `HookLR.lean` |
| Theorem 4.4 (`thm: 4.3`, 310) | `branchingCoeff_hookPartition_binaryLinearChar`, `exists_sylow_linearChar_bijection_branchingCoeff` | `LinearBranching.lean` |
| Lemma 4.5 (`lem: hook-1`, 326) | `hookOneConstituent`, `branchingCoeff_sylowTwoPow_hookOne`, `character_res_sylowTwoPow_hookOne`, `exists_decomp_sylow_twoPow_hookOne` | `LinearBranching.lean` |
| Example 5.1 (`ex: n=1,2,3`, 372) | `characterDegrees_sylowTwo_two`, `hookDegreeSet_two_zero`, `characterDegrees_sylowTwo_four`, `hookDegreeSet_four_zero`, `hookDegreeSet_four_one`, `character_res_sylowTwoPow_four_zero`, `character_res_sylowTwoPow_four_one`, `characterDegrees_sylowTwo_eight`, `hookDegreeSet_eight_zero`, `hookDegreeSet_eight_one`, `hookDegreeSet_eight_two`, `natCard_sylowConstituents_eight_two`, `natCard_sylowConstituents_eight_three` | `SmallExamples.lean` |
| Definition 5.2 (`def: alphan`, 390) | `alphaTwoPow`, `alphaNat`, `alphaNat_eq_sum_of_strictAnti` | `SylowDegrees.lean` |
| Proposition 5.3 (`prop: cd_n`, 396) | `characterDegrees_sylowTwo_eq`, `three_le_card_maxDegree_sylowTwo` | `SylowDegrees.lean` |
| Lemma 5.4 (`lem: a_n^x`, 432) | `degTwoConstituentCount`, `degTwoConstituentCount_eq_min`, `hookDegreeSet_twoPow_one` | `SmallExamples.lean` |
| Theorem 5.5 (`thm: inclusion`, 473) | `hookDegreeSet_twoPow_step`, `hookDegreeSet_antitone` | `NonlinearInclusion.lean` |
| Definition 5.6 (506) | `hookBox`, `hookDiamond`, `multiHookDiamond` | `HookLR.lean` |
| Lemma 5.7 (`lem: B-diamond`, 511) | `hookBox_hookDiamond_eq_nat`, `hookBox_hookDiamond_eq`, `multiHookDiamond_hookBox_eq` | `HookLR.lean` |
| Lemma 5.8 (`lem: O_diamond_2power`, 525) | `hookDiamond_hookDegreeSet_twoPow_succ_subset`, `hookDiamond_hookDegreeSet_twoPow_subset` | `SylowDegrees.lean` |
| Lemma 5.9 (`lem: O_diamond_general`, 535) | `multiHookDiamond_hookDegreeSet_subset` | `SylowDegrees.lean` |
| Theorem 5.10 (`thm: 2_power`, 545) | `hookThresholdTwoPow`, `hookThresholdTwoPow_spec`, `exists_hookBox_twoPow` | `NonlinearThresholds.lean` |
| Theorem 5.11 (`thm: generic_case`, 644) | `hookThreshold`, `hookThreshold_spec`, `exists_hookBox_generic` | `NonlinearThresholds.lean` |
| Definition 5.12 (680) | `tauBound`, `tauBound_eq_of_six_le`, `tauBound_succ_of_six_le` | `SylowDegrees.lean` |
| Proposition 5.13 (`prop: bound_2power`, 690) | `hookDegreeSet_twoPow_alphaTwoPow`, `hookThresholdTwoPow_alphaTwoPow`, `hookThreshold_twoPow_alphaTwoPow`, `three_le_natCard_alphaTwoPow_of_six_le` | `MaxDegreeBounds.lean` |
| Proposition 5.14 (`prop: bound_n`, 713) | `hookDegreeSet_alphaNat_eq_hookBox_sum_tauBound`, `hookThreshold_alphaNat_eq_sum_tauBound` | `MaxDegreeBounds.lean` |
| Observation 5.15 (723) | `hookBox_hookThreshold_alphaNat_subset`, `natCard_hookPartitions_le_two_mul_hookDegreeSet_alphaNat`, `natCard_hookPartitions_lt_two_mul_hookDegreeSet_alphaNat`, `natCard_hookPartitions_eq_two_mul_hookDegreeSet_four` | `MaxDegreeBounds.lean` |
