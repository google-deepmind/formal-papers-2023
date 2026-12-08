# Better Prefix Authentication (`arXiv:2308.15058v1`)

> This formalization is of v1 of the paper on arXiv — see [`formalization.yaml`](formalization.yaml) for details. The author(s) may have revised or updated the work since then on arXiv or elsewhere, e.g. a journal publication. Any remarks here refer only to our attempt to formalize this specific version.

Lean 4 formalization of Aljoscha Meyer, *Better Prefix Authentication* (`arXiv:2308.15058v1`),
covering linking schemes, prefix authentication, the binary and ternary skip list linking schemes
(`SLLS_2` and `SLLS_3`), arbitrary integer-base generalizations `SLLS_b` (`b ≥ 2`), their
structural isomorphisms to Buldas–Laud antimonotone schemes and recursive graph products, bounded
timestamping rounds, exact positional certificate sizes, Table 1, base-`3` optimality, and
complete ternary tree inefficiency.

## Source & Attribution

- **Title**: *Better Prefix Authentication*
- **Author(s)**: Aljoscha Meyer
- **Copyright**: Copyright © 2023 Aljoscha Meyer (retained under CC BY 4.0).
- **Source**: https://arxiv.org/abs/2308.15058v1 (`arXiv:2308.15058v1`)
- **Source Paper License**: Creative Commons Attribution 4.0 International (CC BY 4.0) (https://creativecommons.org/licenses/by/4.0/, legal code: https://creativecommons.org/licenses/by/4.0/legalcode)
- **Disclaimer of Warranties**: Provided as-is without warranties of any kind (Section 5 of CC BY 4.0; see https://creativecommons.org/licenses/by/4.0/legalcode).
- **Modifications / Adaptation Notice**: These Lean 4 modules and companion `README.md` are an AI-generated mathematical formalization adapted from the source preprint. No endorsement by or affiliation with the original authors or copyright holders is implied.

## Modules

All declarations live under `namespace Papers.arxiv_2308_15058` and are re-exported from
`Papers/arxiv_2308_15058/`:

- `Papers/arxiv_2308_15058/LinkingScheme.lean`: Acyclic digraphs, shortest dipaths, linking schemes,
  hash labelings, label reconstruction from out-neighborhoods, prefix authentication under
  collision-resistant hashing, the linear baseline scheme, and non-crossing antimonotone graphs
  (greedy shortest-path uniqueness, jump-edge closure, and three-segment pool inclusion).
- `Papers/arxiv_2308_15058/SkipList.lean`: `maxpow` via Mathlib's `padicValNat`, base-`b` skip
  list linking schemes `SLLS_b` (`b ≥ 2`), linear rank order isomorphism `SkipVertex b ≃o ℕ+`,
  longest-path vertex count, non-crossing antimonotonicity, vertebra barriers, out-degree bound
  `≤ 2`, and linear prefix-subgraph vertex bound `≤ 2n + (n - 1) / (b - 1) < 3n`.
- `Papers/arxiv_2308_15058/CertificatePool.lean`: Generations `⌈log_b n⌉`, vertebrae, spines,
  shortest-path splitting at vertebrae, certificate pool validity, jump-edge closure, and exposed
  predecessor reduction for all `SLLS_b`.
- `Papers/arxiv_2308_15058/CertificateSize.lean`: Exact closed-form characterizations of descending,
  ascending, and full certificate pools, the general positional certificate size theorem
  `b * ⌈log_b n⌉` for all `b ≥ 2, n ≥ 2` (and `1` at `n = 1`), specializations to `SLLS_2` and
  `SLLS_3`, and the recursive core-block shift isomorphism (`Digraph.induce`).
- `Papers/arxiv_2308_15058/AntimonotoneIso.lean`: Recursive `b`-fold antimonotone graph products
  (`G_simple` at `b = 2`, `G_opt` at `b = 3`), exact `RelIso` between `SLLS_b \ ℕ` and the
  product limit, explicit `RelIso` `SLLS_2 \ ℕ ≃r G_{ls2}^+ \ ℕ`, and inverse coordinate formulas
  along the longest path.
- `Papers/arxiv_2308_15058/Counterexamples.lean`: Standard-Lean-axiom counterexamples witnessing
  the compiled-TeX discrepancies noted below.
- `Papers/arxiv_2308_15058/TimestampRounds.lean`: Bounded timestamping rounds of length `N = 2 ^ T`
  in `SLLS_2`, pool validity across same-generation and cross-generation pairs, exact intra-round
  positional certificate size `T + 1`, and inter-round positional certificate size `T + 2`.
- `Papers/arxiv_2308_15058/Comparison.lean`: Asymptotic ratio `log 8 / log 9 ∈ (0.9463, 0.9465)`,
  counterexample and sharp repairs for the `SLLS_3` vs `SLLS_2` comparison thresholds, full
  verification of all 54 rows of Table 1, optimality of base `3` among all integer bases `b ≥ 2`,
  and exact `4 * d - 1` out-neighborhood size for complete ternary trees.

## Main Results

| Source (`main.tex`) | Mathematical Statement | Lean Declaration |
| --- | --- | --- |
| §3 (`L458-476`) | Linking schemes, hash-labeling existence, label determination from `N⁺(S)`, prefix authentication | `LinkingScheme`, `exists_hashLabeling_of_measure`, `hashLabeling_eq_of_eq_on_outNeighborhood`, `prefix_authenticated_of_injective_hash` |
| §3 (`L478`, Table 2) | Linear linking scheme validity and positional certificate size `n` | `linearLinkingScheme`, `linearPool_isCertificatePool`, `linearPositionalCert_card` |
| §3–4 (`L480, 541`) | Non-crossing antimonotone greedy shortest path and jump-edge closure | `AntimonotoneGraph`, `greedyPath_isShortestDipath`, `jump_mem_threeSegmentPool`, `greedyPath_subset_pool_union` |
| §4–5 (`L499-504, 604-610, 681`) | `SLLS_b` (`b ≥ 2`) is a linking scheme with out-degree `≤ 2` and `< 3n` vertices | `sllsLinkingScheme`, `sllsOut_card_le_two`, `prefixVertices_card_le`, `slls_prefixVertices_card_lt_three_mul` |
| §4–5 (`L517-519, 624, 681`) | `SLLS_b \ ℕ ≃r G_b^∞`, `SLLS_2 \ ℕ ≃r G_{ls2}^+ \ ℕ`, longest-path & inverse maps | `sllsInternal_longest_path_length`, `sllsInternal_relIso_recursive`, `slls2Internal_relIso_gls2`, `inv_slls2_pos`, `inv_slls2_level` |
| §4–5 (`L521, 537, 541, 626-628`) | Spine shortest path, certificate pool validity, jump closure | `spinePath_eq_sllsShortestPath`, `sllsCertPool_isCertificatePool`, `sllsCertPool_jump_closed` |
| §4–5 (`L537, 572, 628, 630, 681`) | Exact positional certificate size `b ⌈log_b n⌉` (`n ≥ 2`), `1` (`n = 1`); core shift `RelIso` | `sllsPositionalCert_card`, `sllsPositionalCert_card_one`, `slls2PositionalCert_card`, `slls3PositionalCert_card`, `sllsCoreBlock_shift_relIso` |
| §4.1 (`L576-598`) | Bounded rounds (`N = 2^T`): pool validity, intra-round `T + 1`, inter-round validity & `T + 2` | `roundCertPool_contains_shortestPath`, `roundPositionalCert_card`, `interRoundCertPool_contains_shortestPath`, `interRoundPositionalCert_card` |
| §5 (`L639`) | Asymptotic ratio `(3 log_3 x) / (2 log_2 x) = log 8 / log 9 ∈ (0.9463, 0.9465)` | `ratio_slls3_slls2`, `ratio_slls3_slls2_bounds` |
| §5 (`L639`) | Sharp comparison thresholds: `≤` for `n > 2^16`, `<` for `n > 2^27` | `slls3_le_slls2_of_gt_pow_16`, `slls2_lt_slls3_at_pow_16`, `slls3_lt_slls2_of_gt_pow_27`, `slls3_eq_slls2_at_pow_27` |
| §5 (Table 1, `L647-673`) | Exact verification of all 54 boundary rows and 9 highlighted rows of Table 1 | `sllsPositionalCert_card_eq_formula`, `table1_entries_verified`, `table1_highlighted_rows` |
| §5 (`L681`) | Base `3` uniquely minimizes `b / log b` and eventually beats every `b ≠ 3` | `three_div_log_three_lt`, `two_div_log_two_eq_four`, `two_div_log_two_lt_of_ge_five`, `tendsto_sllsb_div_log`, `slls3_eventually_lt_sllsb` |
| §6 (`L687-694`, Fig. 13) | Complete ternary tree two-path out-neighborhood has exact size `4 d - 1` | `ternaryTwoPathPool_out_card` |

## Upstream Reuse

The formalization builds directly on canonical upstream carriers from `Mathlib`, `TauCeti`, and
`CslibFrontier`:

- `Digraph` (`Mathlib.Combinatorics.Digraph.Basic`)
- `Digraph.induce` (`TauCeti.Combinatorics.Digraph.Basic`)
- `Digraph.IsDipath` (`CslibFrontier.Foundations.Combinatorics.Digraph.Connectivity`)
- `RelIso` (`Mathlib.Order.RelIso.Basic`), `OrderIso` (`Mathlib.Order.Hom.Basic`)
- `padicValNat` (`Mathlib.Data.Nat.PadicVal.Basic`), `Nat.clog` (`Mathlib.Data.Nat.Log`), `ℕ+` (`Mathlib.Data.PNat.Basic`)
- `Real.logb`, `Real.log` (`Mathlib.Analysis.SpecialFunctions.Log.Base`)

## Formalization Notes

During formalization of `arXiv:2308.15058v1`, five minor discrepancies in the LaTeX source
(`main.tex`) were identified, witnessed by standard-Lean-axiom counterexamples, and paired with
sharp repairs that preserve all downstream claims:

1. **Antimonotonicity condition (`main.tex:480`, `arXiv:2308.15058v1`)**: The text states
   `n < m ⇒ f(n) ≥ f(m)`, which does not hold for the simple antimonotone scheme at `(4, 5)`
   under either the literal formula (`Papers.arxiv_2308_15058.not_antitone_f2Literal`) or its
   repaired `+1` shift (`Papers.arxiv_2308_15058.not_antitone_f2Repaired`). The non-crossing
   condition `∀ u v, f(u) < v < u → f(u) ≤ f(v)` (`Papers.arxiv_2308_15058.AntimonotoneGraph`)
   is the exact hypothesis used in the jump-edge closure proof (`main.tex:541`) and holds for all
   `SLLS_b` (`Papers.arxiv_2308_15058.slls_nonCrossing`).

2. **Off-by-one in `f_2` (`main.tex:483-486`) and inverse-map offset (`main.tex:519`,
   `arXiv:2308.15058v1`)**: The literal display gives `f_2(1) = -1`
   (`Papers.arxiv_2308_15058.f2Literal_one_neg`), creates a crossing at `(4, 5)`
   (`Papers.arxiv_2308_15058.f2Literal_crosses`), and yields an internal digraph not isomorphic
   to `G_{slls2} \ ℕ` (`Papers.arxiv_2308_15058.not_relIso_slls2_gls2Literal`). Shifting by `+1`
   to `f2Repaired` restores non-crossing antimonotonicity and gives the exact `RelIso`
   `Papers.arxiv_2308_15058.slls2Internal_relIso_gls2`. For the inverse map (`main.tex:519`),
   the base vertex `m = 1` has `0` edges on its longest path to `1` yet first coordinate `1`, so
   the exact first coordinate is `1 + #{x ∈ {2, ..., m} | f_2^+(x) = x - 1}`
   (`Papers.arxiv_2308_15058.inv_slls2_pos`, `Papers.arxiv_2308_15058.inv_slls2_level`).

3. **Spine edges and literal `E_{slls3}` display (`main.tex:501-502, 606-608`, `arXiv:2308.15058v1`)**:
   The edge displays for `E_{slls2}` and `E_{slls3}` omit the spine edges
   `((b^k, k), (b^(k-1), k-1))` (`k ≥ 1`), and `E_{slls3}` additionally omits the sink edges
   `((n, 0), n)` and writes a third union term `((n + 2·3^k, k), (n + 3^k, maxpow_3(n)))` whose
   target can lie outside `V_{slls3}` (for `n = 3, k = 0`, `¬ 3^1 ∣ 4`, proved in
   `Papers.arxiv_2308_15058.slls3Literal_target_not_valid`). Without spine edges,
   `G_{slls2}^{no-spine} \ ℕ` is not isomorphic to `G_{ls2}^+ \ ℕ`
   (`Papers.arxiv_2308_15058.not_relIso_slls2NoSpine_gls2`), every path from `(4, 2)` to
   `(1, 0)` in `SLLS_2^{no-spine}` has length at least `5 ≠ 3`
   (`Papers.arxiv_2308_15058.slls2NoSpine_spine_dist_ge_five`), and the `SLLS_3^{no-spine}`
   certificate pool at `n = 4` has out-neighborhood cardinality `7 ≠ 6 = 3 ⌈log_3 4⌉`
   (`Papers.arxiv_2308_15058.slls3NoSpine_certSize_at_four`). Including the spine edges in
   `SkipVertex.jumpTarget?` restores all isomorphisms, spine lengths, bounded-round sizes, and the
   exact `b ⌈log_b n⌉` certificate size formula for all bases `b ≥ 2`.

4. **Strict vs. non-strict comparison threshold for `SLLS_3` vs. `SLLS_2` (`main.tex:639`,
   `arXiv:2308.15058v1`)**: The text states that for all `n > 2^{16}`, `3 ⌈log_3 n⌉` is strictly less
   than `2 ⌈log_2 n⌉`. This strict inequality fails at `n ∈ {2^{18}, 2^{21}, 2^{24}, 2^{27}}`
   where the two values coincide (`36, 42, 48, 54`, visible in Table 1 itself; proved in
   `Papers.arxiv_2308_15058.not_slls3_lt_slls2_of_gt_pow_16` and
   `Papers.arxiv_2308_15058.slls3_eq_slls2_at_pow_18` through `slls3_eq_slls2_at_pow_27`). The
   sharp repairs are non-strict `≤` for all `n > 2^{16}` (`slls3_le_slls2_of_gt_pow_16`, sharp by
   `slls2_lt_slls3_at_pow_16`) and strict `<` for all `n > 2^{27}`
   (`slls3_lt_slls2_of_gt_pow_27`, sharp by `slls3_eq_slls2_at_pow_27`).

5. **Minor prose notation typos in the core-recursion exposition (`main.tex:543, 561, 563, 630`,
   `arXiv:2308.15058v1`)**: The prose refers to the generation-`t` core middle as `(2^t - t, t - 2)`
   (`L543`, not a valid `SLLS_2` vertex at `t = 3` since `¬ 2 ∣ 5`) and `(2^t - 2^{t-1}, t - 2)`
   (`L561, 563`, equal to the previous vertebra position `2^{t-1}` rather than `3 · 2^{t-2}`), and
   describes generation `t` of `SLLS_3` (`L630`) starting at `(3^t, t - 2)` in three parts whereas
   `3^t - 2 · 3^{t-1} = 3^{t-1}` leaves `b - 1 = 2` top-level blocks `(3^{t-1}, 2·3^{t-1}]` and
   `(2·3^{t-1}, 3^t]` while lower levels split into `b = 3` sub-blocks (witnessed at `t = 3` by
   `Papers.arxiv_2308_15058.core_middle_prose_counterexample`). Our formalization proves both the
   exact core-block shift isomorphism (`Papers.arxiv_2308_15058.sllsCoreBlock_shift_relIso`) and
   the exact `b ⌈log_b n⌉` certificate size theorem
   (`Papers.arxiv_2308_15058.sllsPositionalCert_card`) for all `b ≥ 2`.
